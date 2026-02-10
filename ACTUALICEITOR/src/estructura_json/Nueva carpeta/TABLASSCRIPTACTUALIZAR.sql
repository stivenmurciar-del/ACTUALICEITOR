ALTER TABLE [dbo].[T_KARELE] ADD [COSTO_UNITARIO_KARELE] real;
GO
ALTER TABLE [dbo].[T_KARELE] ADD [IVA_KARELE] real;
GO
ALTER TABLE [dbo].[T_KARELE] ADD [CODCC_DEPEN_KARELE] nvarchar(8);
GO
ALTER TABLE [dbo].[T_KARELE] ADD [OBSSAL_DEPEN_KARELE] nvarchar(200);
GO
ALTER TABLE [dbo].[T_KARELE] ADD [ID_CONV_KARELE] int;
GO
ALTER TABLE [dbo].[T_ESP] ADD [CITASWEB] bit;
GO
ALTER TABLE [dbo].[T_ESP] ADD [DURACION_CITAS_WEB] int;
GO
CREATE TABLE [dbo].[aa_personitas] (
  [TIPO_ID] nvarchar(255),
  [NUM_ID] nvarchar(-1),
  [PRIM_AP] nvarchar(-1),
  [SEG_AP] nvarchar(-1),
  [PRIM_NOM] nvarchar(-1),
  [SEG_NOM] nvarchar(-1),
  [TARJPROF] nvarchar(255),
  [CIUDAD_TARJ] nvarchar(255),
  [DIRECCION] nvarchar(255),
  [TELEFONO] float,
  [CELULAR] float,
  [BEEPER] nvarchar(-1),
  [CIUDAD_RES] nvarchar(-1),
  [CARGO] float,
  [MAIL] nvarchar(-1)
);
GO
CREATE TABLE [dbo].[aaaa_OPC_PRG] (
  [ID_OPC_PRG] nvarchar(4),
  [ID_GRP_OPC_PRG] nvarchar(4),
  [NOM_OPC_PRG] nvarchar(70),
  [PAGINA_OPCION] nvarchar(300),
  [EST_OPC] bit
);
GO
CREATE TABLE [dbo].[sysdiagrams] (
  [name] nvarchar(128),
  [principal_id] int,
  [diagram_id] int,
  [version] int,
  [definition] varbinary
);
GO
ALTER TABLE [dbo].[T_FIN_CONS] ADD [COD_APLICA_RIPS] nvarchar(4);
GO
CREATE TABLE [dbo].[systranschemas] (
  [tabid] int,
  [startlsn] binary,
  [endlsn] binary,
  [typeid] int
);
GO
CREATE TABLE [dbo].[change_tables] (
  [object_id] int,
  [version] int,
  [source_object_id] int,
  [capture_instance] nvarchar(128),
  [start_lsn] binary,
  [end_lsn] binary,
  [supports_net_changes] bit,
  [has_drop_pending] bit,
  [role_name] nvarchar(128),
  [index_name] nvarchar(128),
  [filegroup_name] nvarchar(128),
  [create_date] datetime,
  [partition_switch] bit
);
GO
CREATE TABLE [dbo].[T_GRP_MODALIDADSERVICIO] (
  [ID_GRP] bigint,
  [NOM_GRP] nvarchar(100),
  [COD_GRP] nvarchar(50)
);
GO
CREATE TABLE [dbo].[ddl_history] (
  [source_object_id] int,
  [object_id] int,
  [required_column_update] bit,
  [ddl_command] nvarchar(-1),
  [ddl_lsn] binary,
  [ddl_time] datetime
);
GO
CREATE TABLE [dbo].[lsn_time_mapping] (
  [start_lsn] binary,
  [tran_begin_time] datetime,
  [tran_end_time] datetime,
  [tran_id] varbinary,
  [tran_begin_lsn] binary
);
GO
CREATE TABLE [dbo].[captured_columns] (
  [object_id] int,
  [column_name] nvarchar(128),
  [column_id] int,
  [column_type] nvarchar(128),
  [column_ordinal] int,
  [is_computed] bit,
  [masking_function] nvarchar(4000)
);
GO
CREATE TABLE [dbo].[T_DETALLE_TRASLADO] (
  [ID_DETALLE_TRASLADO] bigint,
  [ID_ARQUEO] bigint,
  [ID_DET_ARQUEO] bigint,
  [NU_RECAJA] bigint,
  [VLR_DESCONTADO] float,
  [FechaRegistro] datetime,
  [ID_FRM_PAGO] int
);
GO
ALTER TABLE [dbo].[T_UNID_NEGOC] ADD [TDOC_NTRASLADO_INV_UNEG] nvarchar(1);
GO
ALTER TABLE [dbo].[T_UNID_NEGOC] ADD [DOC_NTRASLADO_INV_UNEG] nvarchar(1);
GO
ALTER TABLE [dbo].[T_UNID_NEGOC] ADD [CONS_NTRASLADO_INV_UNEG] int;
GO
CREATE TABLE [dbo].[index_columns] (
  [object_id] int,
  [column_name] nvarchar(128),
  [index_ordinal] tinyint,
  [column_id] int
);
GO
ALTER TABLE [dbo].[T_KARMED] ADD [COSTO_UNITARIO_KARMED] real;
GO
ALTER TABLE [dbo].[T_KARMED] ADD [IVA_KARMED] real;
GO
ALTER TABLE [dbo].[T_KARMED] ADD [CODCC_DEPEN_KARmed] nvarchar(8);
GO
ALTER TABLE [dbo].[T_KARMED] ADD [OBSSAL_DEPEN_KARMED] nvarchar(200);
GO
ALTER TABLE [dbo].[T_KARMED] ADD [ID_CONV_KARMED] int;
GO
ALTER TABLE [dbo].[T_MEDXBODEGA] ADD [COSTO_UNITARIO_MEDXBOD] real;
GO
ALTER TABLE [dbo].[T_MEDXBODEGA] ADD [IVA_MEDXBOD] real;
GO
ALTER TABLE [dbo].[T_MEDXBODEGA] ADD [INVIMA_MEDXBOD] nvarchar(80);
GO
CREATE TABLE [dbo].[T_CAUSAEXTERNAATENCION] (
  [ID] bigint,
  [NOM] nvarchar(400),
  [COD] nvarchar(50)
);
GO
CREATE TABLE [dbo].[RES256] (
  [Registro tipo] float,
  [Consecutivo] nvarchar(255),
  [Tipo de documento usuario] nvarchar(255),
  [NRO IDENTIFICACION] nvarchar(255),
  [Fecha de nacimiento] nvarchar(255),
  [Sexo del usuario] nvarchar(255),
  [Primer apellido] nvarchar(255),
  [Segundo apellido] nvarchar(255),
  [Primer nombre] nvarchar(255),
  [Segundo nombre] nvarchar(255),
  [ID CONV Código del APB] nvarchar(255),
  [CODIGO CUPS] nvarchar(255),
  [FECHA SOLICITUD] datetime,
  [La cita fue asignada] nvarchar(255),
  [FECHA ASIGNAC] datetime,
  [FECHA SOL PCTE] datetime,
  [NOM_CONV] nvarchar(255),
  [ID_CONV] bigint
);
GO
ALTER TABLE [dbo].[T_MEDICOS] ADD [CITAWEB] bit;
GO
ALTER TABLE [dbo].[T_MEDICOS] ADD [ESPECIALIDAD] varchar(50);
GO
CREATE TABLE [dbo].[cie102015] (
  [Capitulo] nvarchar(255),
  [Codigo] nvarchar(255),
  [Descripcion] nvarchar(255),
  [Observacion] nvarchar(255),
  [Estado] float
);
GO
ALTER TABLE [dbo].[T_INCAP_FORMS] ADD [TP_ORG] nvarchar(100);
GO
ALTER TABLE [dbo].[T_INCAP_FORMS] ADD [RETRO_INCA] nvarchar(100);
GO
ALTER TABLE [dbo].[T_RIPS_MVTO] ADD [MODALIDAD_SERVICIO] nvarchar(100);
GO
CREATE TABLE [dbo].[SIEXCEL] (
  [TIPO] nvarchar(255),
  [COMPROBANTE] float,
  [CONSECUTIVO] float,
  [SECUENCIA] float,
  [FECHA] datetime,
  [ESTADO] float,
  [TERCERO] float,
  [SUCURSAL] float,
  [CUENTA] float,
  [DOCUMENTO] nvarchar(255),
  [NROCOMPROBANTE] nvarchar(255),
  [NRODOCUMENTO] float,
  [VENCIMIENTO] float,
  [FECHARDO] datetime,
  [DESCRIPCION] nvarchar(255),
  [CENTROCTOS] float,
  [SUBCCTOS] float,
  [NATURALEZA] nvarchar(255),
  [SALDO] float,
  [F20] nvarchar(255),
  [F21] nvarchar(255),
  [CODINTERNO] bigint,
  [ID_CONV] bigint,
  [ID_PCTE] bigint,
  [ID_TERCERO] bigint
);
GO
CREATE TABLE [dbo].[AAAA] (
  [NOM_SER] nvarchar(-1)
);
GO
CREATE TABLE [dbo].[T_PERIODONTOGRAMA] (
  [ID] bigint,
  [FECHA] datetime,
  [ID_PACIENTE] bigint,
  [ID_ADMISION] bigint,
  [ID_HISTORIA] bigint
);
GO
CREATE TABLE [dbo].[T_PERIODONTO_DETALLE] (
  [ID] bigint,
  [ID_PERIODONTOGRAMA] bigint,
  [DIENTE] int,
  [AUSENCIA] bit,
  [MOVILIDAD] int,
  [IMPLANTE] bit,
  [FURCA_V] int,
  [FURCA_P] int,
  [FURCA_P2] int,
  [SANGRADO_V] bit,
  [SANGRADO_V1] bit,
  [SANGRADO_V2] bit,
  [SANGRADO_P] bit,
  [SANGRADO_P1] bit,
  [SANGRADO_P2] bit,
  [PLACA_V] bit,
  [PLACA_V1] bit,
  [PLACA_V2] bit,
  [PLACA_P] bit,
  [PLACA_P1] bit,
  [PLACA_P2] bit,
  [MARGEN_GINGIVAL_V] int,
  [MARGEN_GINGIVAL_V1] int,
  [MARGEN_GINGIVAL_V2] int,
  [MARGEN_GINGIVAL_P] int,
  [MARGEN_GINGIVAL_P1] int,
  [MARGEN_GINGIVAL_P2] int,
  [PROFUN_SONDAJE_V] int,
  [PROFUN_SONDAJE_V1] int,
  [PROFUN_SONDAJE_V2] int,
  [PROFUN_SONDAJE_P] int,
  [PROFUN_SONDAJE_P1] int,
  [PROFUN_SONDAJE_P2] int,
  [NOTA] nvarchar(-1)
);
GO
CREATE TABLE [dbo].[EndPointsServicios] (
  [IdEndPointServicio] int,
  [NombreServicio] nvarchar(50),
  [EndPointServicio] nvarchar(100),
  [Observaciones] nvarchar(100),
  [FechaGrabacion] datetime
);
GO
CREATE TABLE [dbo].[copia_medicamento] (
  [ID_MED] bigint,
  [DES_COM_MED] nvarchar(100),
  [COD_RIPS_MED] nvarchar(20),
  [CODALT_MED] nvarchar(20),
  [COD_ALTER2_MED] nvarchar(40)
);
GO
CREATE TABLE [dbo].[T_DOC_FTP_CERTIFICA] (
  [ID] int,
  [ID_UNEG] int,
  [TP_DOC] nvarchar(50),
  [ID_HISTORIA] nvarchar(50),
  [URL] nvarchar(300),
  [ESTADO] char(1),
  [FECHA_ENVIO] datetime,
  [FECHA_EDICION] datetime
);
GO
ALTER TABLE [dbo].[T_NSALIDAxMVTOS] ADD [COD_BODEGA_DESTINO] nvarchar(4);
GO
CREATE TABLE [dbo].[HISTORICO_RECAJA_DOCPCTE_X_DOCNOOPER] (
  [ID_RECAJA_DOCPCTE_X_DOCNOOPER] bigint,
  [ID_RECAJA_DOCPCTE] bigint,
  [NU_RECAJA] int,
  [ID_UNEG_RECAJA] int,
  [PRE_FACPAC] nvarchar(8),
  [FAC_RECAUDO_NUMERO] nvarchar(100),
  [NU_FACPAC] bigint,
  [ID_UNEG_FACPAC] int,
  [VLR_CRUCE] decimal,
  [USR_CRUCE] nvarchar(40),
  [FECHA_GEN] datetime,
  [ID_UNEG_CRUCE] int
);
GO
CREATE TABLE [dbo].[T_FAC_NOPER_ENTIDADES] (
  [ID_UNEG_NOPER] int,
  [NU_NOPER] bigint,
  [TIPO_ENTIDAD] varchar(10),
  [ID_TERCERO] bigint,
  [ID_PACIENTE] bigint,
  [ID_PERSONAL_IDENTIF] nvarchar(20),
  [ID_PERSONAL_UNEG] int,
  [TIPO_DOC_PACIENTE] nvarchar(2),
  [TIPO_DOC_PERSONAL] nvarchar(2),
  [FECHA_REGISTRO] datetime,
  [USR_REGISTRO] nvarchar(20),
  [NUM_DOC_PACIENTE] nvarchar(20),
  [NUM_DOC_PERSONAL] nvarchar(20)
);
GO
ALTER TABLE [dbo].[T_CONCEPTOS_NO_OPER] ADD [TP_IMP_IVA] int;
GO
CREATE TABLE [dbo].[T_LINEA_ORDEN_PYP] (
  [ID_LINEA_ORDEN_PYP] bigint,
  [ID_LINEA] bigint,
  [ID_ACT] bigint,
  [FECHA_ACT] datetime,
  [OBSERVACION] nvarchar(500),
  [ID_UNEG] int,
  [REFUERZO] nvarchar(2),
  [TP_REFUERZO] nvarchar(2),
  [POSICION] smallint,
  [NOM_DOSIS] nvarchar(30),
  [ACT_DEMANDA] nvarchar(2),
  [ACT_VACUNA_ACTXPCTE] nvarchar(2)
);
GO
CREATE TABLE [dbo].[T_CUENTASXCOBRAR_ENTIDADES] (
  [ID_CXC] bigint,
  [TIPO_ENTIDAD] varchar(10),
  [ID_TERCERO] bigint,
  [ID_PACIENTE] bigint,
  [ID_PERSONAL_IDENTIF] nvarchar(20),
  [ID_PERSONAL_UNEG] int,
  [TIPO_DOC_PACIENTE] nvarchar(2),
  [TIPO_DOC_PERSONAL] nvarchar(2),
  [NUM_DOC_PACIENTE] nvarchar(20),
  [NUM_DOC_PERSONAL] nvarchar(20),
  [FECHA_REGISTRO] datetime,
  [USR_REGISTRO] nvarchar(20)
);
GO
ALTER TABLE [dbo].[T_SUB_ESP] ADD [CITASWEB] bit;
GO
CREATE TABLE [dbo].[T_TRASLADO_PRODUCTOS] (
  [ID_TRAS_PROD] bigint,
  [FECH_TRAS_PROD] datetime,
  [COD_BOD_PROD] nvarchar(4),
  [COD_CC_PROD] nvarchar(4),
  [NU_DOC_PROD] int,
  [TP_PRODUCT_PROD] int,
  [OBSERVACIONES_PROD] varchar(200),
  [COD_BOD_DESTINO_PROD] nvarchar(4),
  [USUARIO_PROD] nvarchar(20),
  [USUARIO_ACEPT_PROD] nvarchar(20)
);
GO
ALTER TABLE [dbo].[T_EVE_CATAS] ADD [ID_COND_ACC] nvarchar(100);
GO
CREATE TABLE [dbo].[ParametrosFormaPagoSesion] (
  [id] int,
  [SessionId] uniqueidentifier,
  [idrecaja] int,
  [uneg] int,
  [idFormaPago] int,
  [UsadoEnSegundaEjecucion] bit,
  [FechaCreacion] datetime
);
GO
ALTER TABLE [dbo].[T_VEH_EVENTO] ADD [ID_TP_VEHICULO] int;
GO
ALTER TABLE [dbo].[T_VEH_EVENTO] ADD [IdAtencionSiras] nvarchar(25);
GO
CREATE TABLE [dbo].[T_DETALLE_TRASLADO_PRODUCTOS] (
  [ID_DET_TRAS_DET_PROD] bigint,
  [ID_TRAS_DET_PROD] bigint,
  [ID_PROD_DET_PRID] bigint,
  [CANTIDAD_DET_TRASLADO] float,
  [CANTIDAD_ACEPTADA] float,
  [CANTIDAD_RECHAZADA] float,
  [ID_ESTADO_TRAS] int,
  [COSTO_TOTAL_PROD] real,
  [LOTE] nvarchar(40),
  [FECHA_VENCIMIENTO] datetime,
  [INVIMA] nvarchar(40)
);
GO
CREATE TABLE [dbo].[ValoresPrevios] (
  [idrecaja] int,
  [uneg] int,
  [idFormaPago] int
);
GO
CREATE TABLE [dbo].[T_TP_VEHICULO] (
  [ID_TP_VEHICULO] bigint,
  [COD_TP_VEHICULO] nvarchar(20),
  [DESC_TP_VEHICULO] nvarchar(20),
  [ESTADO] bit
);
GO
CREATE TABLE [dbo].[T_HISTORICO_DETALLE_TRASLADO_PRODUCTOS] (
  [ID_DET_TRAS_DET_PROD] bigint,
  [ID_TRAS_DET_PROD] bigint,
  [ID_PROD_DET_PRID] bigint,
  [CANTIDAD_DET_TRASLADO] float,
  [CANTIDAD_ACEPTADA] float,
  [CANTIDAD_RECHAZADA] float,
  [ID_ESTADO_TRAS] int,
  [COSTO_TOTAL_PROD] real,
  [LOTE] nvarchar(40),
  [FECHA_VENCIMIENTO] datetime,
  [INVIMA] nvarchar(40)
);
GO
ALTER TABLE [dbo].[T_CON_FTP] ADD [PERFIL] nvarchar(50);
GO
ALTER TABLE [dbo].[T_ODONTO_TRATAMIENTO] ADD [TP_SUPERFICIE_TRATAMIENTO] nvarchar(2);
GO
ALTER TABLE [dbo].[T_ODONTO_DX_TRATAMIENTO] ADD [TP_SUPERFICIE_DX_TRATAMIENTO] nvarchar(2);
GO
CREATE TABLE [dbo].[T_NOTA_RIPS] (
  [ID] uniqueidentifier,
  [TP_DOCUMENTO] int,
  [NUM_INTERNO] bigint,
  [CONS_CONTABLE] bigint,
  [ESTADO] int
);
GO
CREATE TABLE [dbo].[T_NOTA_AJUSTE_RIPS] (
  [ID] bigint,
  [ID_UNEG] int,
  [NUMERO_NOTAAJUSTE] nvarchar(50),
  [NUMERO] bigint,
  [PREFIJO] nvarchar(50),
  [CONSECUTIVO] nvarchar(50),
  [FECHA_MODIFICACION] datetime
);
GO
CREATE TABLE [dbo].[T_NOTA_AJUSTE_RIPSXAUTORIZACION] (
  [ID] bigint,
  [ID_NOTA_AJUSTE_RIPS] bigint,
  [ID_MOVIMIENTO_RIPS] bigint,
  [CODIGO_SERVICIO] nvarchar(100),
  [GRUPO_RIPS] nvarchar(100),
  [NUM_AUTORIZACION] nvarchar(200)
);
GO
ALTER TABLE [dbo].[T_SER] ADD [CITAWEB] bit;
GO
CREATE TABLE [dbo].[T_NOTASINREFERENCIA] (
  [ID_NOTASINREFERENCIA] bigint,
  [ID_UNEG] int,
  [NUM] bigint,
  [PRE] nvarchar(50),
  [FECHA] datetime,
  [DIAS_VENCE] int,
  [OBSERVACION] nvarchar(50),
  [USR] nvarchar(50),
  [FECHA_SIS] datetime,
  [FECHA_VENCE] datetime,
  [NUM_ANUL] bigint,
  [ID_TERCERO] bigint,
  [VALOR_IVA] bigint,
  [SUB_TOTAL] bigint,
  [TOTAL_FAC] bigint,
  [TOTLETR_FAC] nvarchar(-1)
);
GO
CREATE TABLE [dbo].[T_NOTASINREFERENCIAXMVTO] (
  [ID_NOTASINREFERENCIAXMVTO] bigint,
  [ID_UNEG] int,
  [NUM] bigint,
  [NOMBRE] nvarchar(500),
  [CANTIDA_CONXDOC] bigint,
  [VALOR_CONXDOC] bigint,
  [OBSERVACION_CONXDOC] nvarchar(500),
  [VALOR_IVA] bigint,
  [VALOR_TOTAL_CONXDOC] bigint
);
GO
ALTER TABLE [dbo].[T_DET_ARQUEO] ADD [CodigoManejo] nvarchar(100);
GO
ALTER TABLE [dbo].[T_ELEXBODEGA] ADD [COSTO_UNITARIO_ELEXBOD] real;
GO
ALTER TABLE [dbo].[T_ELEXBODEGA] ADD [IVA_ELEXBOD] real;
GO
ALTER TABLE [dbo].[T_ELEXBODEGA] ADD [INVIMA_ELEXBOD] nvarchar(80);
GO
