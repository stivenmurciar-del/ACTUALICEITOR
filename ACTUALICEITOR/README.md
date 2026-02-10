# ACTUALICEITOR

Aplicación en Python para sincronizar y comparar bases de datos (pruebas y producción), generando scripts y archivos JSON para igualar estructuras y objetos (tablas, procedimientos, vistas, funciones).

## Funcionalidades principales
- Conexión a base de datos de pruebas (test de conexión).
- Exportación de estructura y objetos a JSON (tablas, SPs, vistas, funciones).
- Generación de scripts DELETE/CREATE para SPs, vistas y funciones.
- Comparación de tablas entre JSON y base de datos de producción, generando scripts para igualar estructuras y datos.
- Interfaz gráfica fácil de usar.

## Requisitos
- Python 3.8+
- Bibliotecas: tkinter, pyodbc, json, (otras según motor de base de datos)

## Uso
1. Ejecuta la aplicación.
2. Ingresa los parámetros de conexión de la base de datos de pruebas y testea la conexión.
3. Exporta la estructura y objetos a JSON.
4. Conéctate a la base de datos de producción y compara con los JSON generados.
5. Genera y revisa los scripts sugeridos para igualar las bases de datos.

## Nota
- Personaliza los scripts según el motor de base de datos (ejemplo: SQL Server, MySQL, PostgreSQL).
- Reemplaza los datos de conexión y ajusta los scripts según tus necesidades.
