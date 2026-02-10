import tkinter as tk
from tkinter import messagebox
from tkinter import ttk
from tkinter import messagebox

class MainApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Actualiceitor - Sincronizador de Bases de Datos")
        self.geometry("600x400")
        self.create_widgets()

    def create_widgets(self):
        from tkinter import ttk
        style = ttk.Style()
        style.theme_use('clam')
        style.configure('TFrame', background='#f4f6fa')
        style.configure('TLabel', background='#f4f6fa', font=('Segoe UI', 10))
        style.configure('TButton', font=('Segoe UI', 10, 'bold'))
        style.configure('TEntry', font=('Segoe UI', 10))

        # Título principal
        self.title_label = ttk.Label(self, text="Actualiceitor 3000", font=("Segoe UI", 18, "bold"), anchor="center")
        self.title_label.grid(row=0, column=0, columnspan=2, pady=(15, 5), sticky="ew")

        # Frame PRUEBAS
        frame_pruebas = ttk.Frame(self, padding=15)
        frame_pruebas.grid(row=1, column=0, padx=10, pady=10, sticky="nsew")
        ttk.Label(frame_pruebas, text="Conexión PRUEBAS", font=("Segoe UI", 11, "bold")).grid(row=0, column=0, columnspan=2, pady=(0,8))
        ttk.Label(frame_pruebas, text="Servidor:").grid(row=1, column=0, sticky="e")
        self.server_entry = ttk.Entry(frame_pruebas)
        self.server_entry.grid(row=1, column=1, pady=2)
        ttk.Label(frame_pruebas, text="Base de datos:").grid(row=2, column=0, sticky="e")
        self.db_entry = ttk.Entry(frame_pruebas)
        self.db_entry.grid(row=2, column=1, pady=2)
        ttk.Label(frame_pruebas, text="Usuario:").grid(row=3, column=0, sticky="e")
        self.user_entry = ttk.Entry(frame_pruebas)
        self.user_entry.grid(row=3, column=1, pady=2)
        ttk.Label(frame_pruebas, text="Contraseña:").grid(row=4, column=0, sticky="e")
        self.pw_entry = ttk.Entry(frame_pruebas, show="*")
        self.pw_entry.grid(row=4, column=1, pady=2)
        self.test_btn = ttk.Button(frame_pruebas, text="Testear conexión PRUEBAS", command=self.test_connection)
        self.test_btn.grid(row=5, column=0, columnspan=2, pady=10)
        self.export_btn = ttk.Button(frame_pruebas, text="Exportar estructura a JSON (PRUEBAS)", state="disabled", command=self.export_structure)
        self.export_btn.grid(row=6, column=0, columnspan=2, pady=10)

        # Frame PRODUCCIÓN
        frame_prod = ttk.Frame(self, padding=15)
        frame_prod.grid(row=1, column=1, padx=10, pady=10, sticky="nsew")
        ttk.Label(frame_prod, text="Conexión PRODUCCIÓN", font=("Segoe UI", 11, "bold")).grid(row=0, column=0, columnspan=2, pady=(0,8))
        ttk.Label(frame_prod, text="Servidor:").grid(row=1, column=0, sticky="e")
        self.prod_server_entry = ttk.Entry(frame_prod)
        self.prod_server_entry.grid(row=1, column=1, pady=2)
        ttk.Label(frame_prod, text="Base de datos:").grid(row=2, column=0, sticky="e")
        self.prod_db_entry = ttk.Entry(frame_prod)
        self.prod_db_entry.grid(row=2, column=1, pady=2)
        ttk.Label(frame_prod, text="Usuario:").grid(row=3, column=0, sticky="e")
        self.prod_user_entry = ttk.Entry(frame_prod)
        self.prod_user_entry.grid(row=3, column=1, pady=2)
        ttk.Label(frame_prod, text="Contraseña:").grid(row=4, column=0, sticky="e")
        self.prod_pw_entry = ttk.Entry(frame_prod, show="*")
        self.prod_pw_entry.grid(row=4, column=1, pady=2)
        self.test_prod_btn = ttk.Button(frame_prod, text="Testear conexión PRODUCCIÓN", command=self.test_connection_prod)
        self.test_prod_btn.grid(row=5, column=0, columnspan=2, pady=10)
        self.select_json_btn = ttk.Button(frame_prod, text="Seleccionar JSON de tablas", command=lambda: self.select_json_file())
        self.select_json_btn.grid(row=6, column=0, columnspan=2, pady=10)
        self.compare_btn = ttk.Button(frame_prod, text="Comparar con Producción", state="disabled", command=self.compare_with_production)
        self.compare_btn.grid(row=7, column=0, columnspan=2, pady=20)
        self.selected_json_path = None

        def select_json_file(self):
            from tkinter import filedialog
            json_path = filedialog.askopenfilename(title="Selecciona el JSON de tablas", filetypes=[("JSON files", "*.json")])
            if json_path:
                self.selected_json_path = json_path
                self.compare_btn.config(state="normal")
            else:
                self.selected_json_path = None
                self.compare_btn.config(state="disabled")
    def test_connection_prod(self):
        import pyodbc
        server = self.prod_server_entry.get()
        database = self.prod_db_entry.get()
        username = self.prod_user_entry.get()
        password = self.prod_pw_entry.get()
        conn_str = f'DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={server};DATABASE={database};UID={username};PWD={password}'
        try:
            conn = pyodbc.connect(conn_str)
            conn.close()
            from tkinter import messagebox
            messagebox.showinfo("Conexión PRODUCCIÓN", "Conexión exitosa")
        except Exception as e:
            from tkinter import messagebox
            messagebox.showerror("Error de conexión PRODUCCIÓN", str(e))

        # Barra de progreso
        self.progress_var = tk.DoubleVar()
        self.progress_bar = ttk.Progressbar(self, variable=self.progress_var, maximum=100)
        self.progress_bar.grid(row=2, column=0, columnspan=2, sticky="ew", padx=20, pady=10)
        self.progress_label = ttk.Label(self, text="")
        self.progress_label.grid(row=3, column=0, columnspan=2)

    def compare_with_production(self):
        import pyodbc, json
        from tkinter import filedialog, messagebox
        json_path = self.selected_json_path
        if not json_path:
            messagebox.showerror("Error", "Primero selecciona el archivo JSON de tablas.")
            return
        with open(json_path, "r", encoding="utf-8") as f:
            pruebas_tablas = json.load(f)
        # Pedir datos de conexión a producción
        prod_server = self.prod_server_entry.get()
        prod_db = self.prod_db_entry.get()
        prod_user = self.prod_user_entry.get()
        prod_pw = self.prod_pw_entry.get()
        conn_str = f'DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={prod_server};DATABASE={prod_db};UID={prod_user};PWD={prod_pw}'
        try:
            conn = pyodbc.connect(conn_str)
            cursor = conn.cursor()
            cursor.execute("SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE='BASE TABLE'")
            prod_tablas = [row.TABLE_NAME for row in cursor.fetchall()]
            prod_tablas_info = {}
            for tabla in prod_tablas:
                cursor.execute(f"SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='{tabla}'")
                columnas = [dict(zip([column[0] for column in cursor.description], row)) for row in cursor.fetchall()]
                prod_tablas_info[tabla] = columnas
            # Comparar y generar script
            script = ""
            for tabla, columnas in pruebas_tablas.items():
                if tabla not in prod_tablas_info:
                    # Script para crear tabla completa
                    cols = []
                    for col in columnas:
                        col_def = f"[{col['COLUMN_NAME']}] {col['DATA_TYPE']}"
                        if col['CHARACTER_MAXIMUM_LENGTH'] and col['DATA_TYPE'] in ['varchar','nvarchar','char','nchar']:
                            col_def += f"({col['CHARACTER_MAXIMUM_LENGTH']})"
                        cols.append(col_def)
                    script += f"CREATE TABLE [dbo].[{tabla}] (\n  " + ",\n  ".join(cols) + "\n);\nGO\n"
                else:
                    # Buscar columnas faltantes
                    prod_cols = {c['COLUMN_NAME']: c for c in prod_tablas_info[tabla]}
                    for col in columnas:
                        if col['COLUMN_NAME'] not in prod_cols:
                            col_def = f"[{col['COLUMN_NAME']}] {col['DATA_TYPE']}"
                            if col['CHARACTER_MAXIMUM_LENGTH'] and col['DATA_TYPE'] in ['varchar','nvarchar','char','nchar']:
                                col_def += f"({col['CHARACTER_MAXIMUM_LENGTH']})"
                            script += f"ALTER TABLE [dbo].[{tabla}] ADD {col_def};\nGO\n"
            # Guardar script
            save_path = filedialog.asksaveasfilename(title="Guardar script de diferencias", defaultextension=".sql", filetypes=[("SQL files", "*.sql")])
            if save_path:
                with open(save_path, "w", encoding="utf-8") as f:
                    f.write(script)
                messagebox.showinfo("Comparación completada", f"Script guardado en {save_path}")
            conn.close()
        except Exception as e:
            messagebox.showerror("Error de comparación", str(e))

    def test_connection(self):
        import pyodbc
        server = self.server_entry.get()
        database = self.db_entry.get()
        username = self.user_entry.get()
        password = self.pw_entry.get()
        conn_str = f'DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={server};DATABASE={database};UID={username};PWD={password}'
        try:
            conn = pyodbc.connect(conn_str)
            conn.close()
            messagebox.showinfo("Conexión", "Conexión exitosa")
            self.export_btn.config(state="normal")
            self.compare_btn.config(state="normal")
        except Exception as e:
            messagebox.showerror("Error de conexión", str(e))
    def export_structure(self):
        import pyodbc, json, os
        server = self.server_entry.get()
        database = self.db_entry.get()
        username = self.user_entry.get()
        password = self.pw_entry.get()
        conn_str = f'DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={server};DATABASE={database};UID={username};PWD={password}'
        try:
            conn = pyodbc.connect(conn_str)
            cursor = conn.cursor()
            os.makedirs("estructura_json", exist_ok=True)
            steps = 4
            current = 0
            # Tablas
            self.progress_label.config(text="Exportando tablas...")
            self.progress_var.set((current/steps)*100)
            self.update()
            cursor.execute("SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE='BASE TABLE'")
            tablas = [row.TABLE_NAME for row in cursor.fetchall()]
            tablas_info = {}
            for i, tabla in enumerate(tablas):
                cursor.execute(f"SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='{tabla}'")
                columnas = [dict(zip([column[0] for column in cursor.description], row)) for row in cursor.fetchall()]
                tablas_info[tabla] = columnas
                if len(tablas) > 0:
                    self.progress_var.set((i/len(tablas))*20)
                    self.progress_label.config(text=f"Exportando tablas... {int((i/len(tablas))*100)}%")
                    self.update()
            with open("estructura_json/tablas.json", "w", encoding="utf-8") as f:
                json.dump(tablas_info, f, indent=2, ensure_ascii=False)
            current += 1
            # Procedimientos almacenados
            self.progress_label.config(text="Exportando procedimientos...")
            self.progress_var.set((current/steps)*100)
            self.update()
            cursor.execute("SELECT name, OBJECT_DEFINITION(object_id) as definition FROM sys.procedures")
            sps_rows = cursor.fetchall()
            sps = {}
            sps_script = ""
            for i, row in enumerate(sps_rows):
                drop = f"IF OBJECT_ID('[dbo].[{row.name}]', 'P') IS NOT NULL DROP PROCEDURE [dbo].[{row.name}];\nGO\n"
                create = row.definition + "\nGO\n"
                sps[row.name] = row.definition
                sps_script += drop + create
                if len(sps_rows) > 0:
                    self.progress_var.set(20 + (i/len(sps_rows))*20)
                    self.progress_label.config(text=f"Exportando procedimientos... {int((i/len(sps_rows))*100)}%")
                    self.update()
            with open("estructura_json/procedimientos.json", "w", encoding="utf-8") as f:
                json.dump(sps, f, indent=2, ensure_ascii=False)
            with open("estructura_json/procedimientos.sql", "w", encoding="utf-8") as f:
                f.write(sps_script)
            current += 1
            # Vistas
            self.progress_label.config(text="Exportando vistas...")
            self.progress_var.set((current/steps)*100)
            self.update()
            cursor.execute("SELECT name, OBJECT_DEFINITION(object_id) as definition FROM sys.views")
            vistas_rows = cursor.fetchall()
            vistas = {}
            vistas_script = ""
            for i, row in enumerate(vistas_rows):
                drop = f"IF OBJECT_ID('[dbo].[{row.name}]', 'V') IS NOT NULL DROP VIEW [dbo].[{row.name}];\nGO\n"
                create = row.definition + "\nGO\n"
                vistas[row.name] = row.definition
                vistas_script += drop + create
                if len(vistas_rows) > 0:
                    self.progress_var.set(40 + (i/len(vistas_rows))*20)
                    self.progress_label.config(text=f"Exportando vistas... {int((i/len(vistas_rows))*100)}%")
                    self.update()
            with open("estructura_json/vistas.json", "w", encoding="utf-8") as f:
                json.dump(vistas, f, indent=2, ensure_ascii=False)
            with open("estructura_json/vistas.sql", "w", encoding="utf-8") as f:
                f.write(vistas_script)
            vistas = {}
            vistas_script = ""
            vistas_rows = cursor.fetchall()
            for i, row in enumerate(vistas_rows):
                drop = f"IF OBJECT_ID('[dbo].[{row.name}]', 'V') IS NOT NULL DROP VIEW [dbo].[{row.name}];\nGO\n"
                create = row.definition + "\nGO\n"
                vistas[row.name] = row.definition
                vistas_script += drop + create
                if len(vistas_rows) > 0:
                    self.progress_var.set(40 + (i/len(vistas_rows))*20)
                    self.progress_label.config(text=f"Exportando vistas... {int((i/len(vistas_rows))*100)}%")
                    self.update()
            with open("estructura_json/vistas.json", "w", encoding="utf-8") as f:
                json.dump(vistas, f, indent=2, ensure_ascii=False)
            with open("estructura_json/vistas.sql", "w", encoding="utf-8") as f:
                f.write(vistas_script)
            current += 1
            # Funciones
            self.progress_label.config(text="Exportando funciones...")
            self.progress_var.set((current/steps)*100)
            self.update()
            cursor.execute("SELECT name, OBJECT_DEFINITION(object_id) as definition FROM sys.objects WHERE type IN ('FN','IF','TF')")
            funciones = {}
            funciones_script = ""
            funciones_rows = cursor.fetchall()
            for i, row in enumerate(funciones_rows):
                drop = f"IF OBJECT_ID('[dbo].[{row.name}]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[{row.name}];\nGO\n"
                create = row.definition + "\nGO\n"
                funciones[row.name] = row.definition
                funciones_script += drop + create
                if len(funciones_rows) > 0:
                    self.progress_var.set(60 + (i/len(funciones_rows))*40)
                    self.progress_label.config(text=f"Exportando funciones... {int((i/len(funciones_rows))*100)}%")
                    self.update()
            with open("estructura_json/funciones.json", "w", encoding="utf-8") as f:
                json.dump(funciones, f, indent=2, ensure_ascii=False)
            with open("estructura_json/funciones.sql", "w", encoding="utf-8") as f:
                f.write(funciones_script)
            self.progress_label.config(text="Exportación completada.")
            self.progress_var.set(100)
            self.update()
            conn.close()
            messagebox.showinfo("Exportación", "Estructura exportada a carpeta 'estructura_json'.")
        except Exception as e:
            self.progress_label.config(text="")
            self.progress_var.set(0)
            messagebox.showerror("Error de exportación", str(e))

if __name__ == "__main__":
    app = MainApp()
    app.mainloop()
