IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetFactSinLote]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetFactSinLote];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetFactSinLote 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en facturacion y sin lote  
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetFactSinLote] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
 
				select distinct	 
						cxc.id_cxc, 
						un.id_uneg, 
						un.nom_uneg, 
						un.nom_uneg as nom_uneg_lote, 
						ter.id_tercero, 
						ter.nom_tercero, 
						isnull(ap.id_apb, 0) as id_apb, 
						isnull(ap.nom_apb, '') as nom_apb, 
						cxc.cod_int_cont, 
						cxc.tp_doc_cont, 
						cxc.nu_tp_cont, 
						cxc.cons_cont, 
						(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.cons_cont)),' ') 
						) as doc_contable,	 
						cxc.fecha_gen, 
						cxc.fecha_venc_gen,  
						cxc.fecha_radicacion, 
						cxc.fecha_venc_rad, 
						cxc.vlr_total, 
						cxc.vlr_db_cont, 
						cxc.vlr_cr_cont, 
						cxc.vlr_recaudo_cont, 
						cxc.vlr_glosado, 
						cxc.vlr_sin_glosa, 
						cxc.saldo, 
						0 as id_estado_rad, 
						'Sin Lote' as nombre_estado_rad, 
						histo.id_est_cta, 
						'En Facturacion' as nom_est_cta 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
						left join t_apb ap on ter.id_tercero = ap.id_tercero	 
				where	cxc.id_uneg = @iduneg  
						and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
						and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and cxc.ind_anulacion ='0' 
						and histo.id_est_cta = '1' 
						and cxc.nu_facapb = 0 
						and cxc.tp_doc = '1' 
						and cxc.saldo <> 0 
 
 
return 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetGlosa]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetGlosa];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetGlosa 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en glosa 
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetGlosa] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@estadorad		nvarchar(2), 
	@uneglote		smallint, 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
if @uneglote = 0  
begin 
 
insert into @tblcxc 
	select	distinct 
						cxc.id_cxc, 
						un.id_uneg, 
						un.nom_uneg, 
						(	select	t_unid_negoc.nom_uneg 
							from	t_unid_negoc 
							where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
						) as nom_uneg_lote,	 
						ter.id_tercero, 
						ter.nom_tercero, 
						isnull(ap.id_apb, 0) as id_apb, 
						isnull(ap.nom_apb, '') as nom_apb, 
						cxc.cod_int_cont, 
						cxc.tp_doc_cont, 
						cxc.nu_tp_cont, 
						cxc.cons_cont, 
						(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.cons_cont)),' ') 
						) as doc_contable,	 
						cxc.fecha_gen, 
						cxc.fecha_venc_gen,  
						cxc.fecha_radicacion, 
						cxc.fecha_venc_rad, 
						cxc.vlr_total, 
						cxc.vlr_db_cont, 
						cxc.vlr_cr_cont, 
						cxc.vlr_recaudo_cont, 
						cxc.vlr_glosado, 
						cxc.vlr_sin_glosa, 
						cxc.saldo, 
						isnull(histoglo.estado, 0) as id_estado_rad, 
						(	case  
									when histoglo.estado = '1' then 'Recibida' 
									when histoglo.estado = '2' then 'Eliminada' 
									when histoglo.estado = '3' then 'Relacionada' 
									when histoglo.estado = '4' then 'Clasificada' 
									when histoglo.estado = '5' then 'Analizada' 
							end 
						) as nombre_estado_rad, 
						histo.id_est_cta, 
						'Glosada' as nom_est_cta					 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
						left join t_apb ap on ter.id_tercero = ap.id_tercero	 
						inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
						inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
						inner join t_glosa_cxc glc on cxc.id_cxc = glc.id_cxc  
						inner join t_histo_glosa_cxc histoglo on glc.id_glosa_cxc = histoglo.id_glosa_cxc  
				where	cxc.id_uneg = @iduneg  
						and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
						and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and historad.id_histo_rad = rad.id_historad  
						and glc.id_histo_glosa_cxc = histoglo.id_histo_glosa_cxc  
						and histoglo.estado = @estadorad  
						and historad.id_estado_rad = '3' 
						and histo.id_est_cta = '3'			 
						and cxc.ind_anulacion ='0' 
						and histoglo.estado <> '2' 
						and cxc.saldo <> 0 
						 
end 
else 
begin 
 
insert into @tblcxc 
	select	distinct 
						cxc.id_cxc, 
						un.id_uneg, 
						un.nom_uneg, 
						(	select	t_unid_negoc.nom_uneg 
							from	t_unid_negoc 
							where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
						) as nom_uneg_lote,	 
						ter.id_tercero, 
						ter.nom_tercero, 
						isnull(ap.id_apb, 0) as id_apb, 
						isnull(ap.nom_apb, '') as nom_apb, 
						cxc.cod_int_cont, 
						cxc.tp_doc_cont, 
						cxc.nu_tp_cont, 
						cxc.cons_cont, 
						(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.cons_cont)),' ') 
						) as doc_contable,	 
						cxc.fecha_gen, 
						cxc.fecha_venc_gen,  
						cxc.fecha_radicacion, 
						cxc.fecha_venc_rad, 
						cxc.vlr_total, 
						cxc.vlr_db_cont, 
						cxc.vlr_cr_cont, 
						cxc.vlr_recaudo_cont, 
						cxc.vlr_glosado, 
						cxc.vlr_sin_glosa, 
						cxc.saldo, 
						isnull(histoglo.estado, 0) as id_estado_rad, 
						(	case  
									when histoglo.estado = '1' then 'Recibida' 
									when histoglo.estado = '2' then 'Eliminada' 
									when histoglo.estado = '3' then 'Relacionada' 
									when histoglo.estado = '4' then 'Clasificada' 
									when histoglo.estado = '5' then 'Analizada' 
							end 
						) as nombre_estado_rad, 
						histo.id_est_cta, 
						'Glosada' as nom_est_cta					 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
						left join t_apb ap on ter.id_tercero = ap.id_tercero	 
						inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
						inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
						inner join t_glosa_cxc glc on cxc.id_cxc = glc.id_cxc  
						inner join t_histo_glosa_cxc histoglo on glc.id_glosa_cxc = histoglo.id_glosa_cxc  
				where	cxc.id_uneg_lote = @iduneg  
						and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
						and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and historad.id_histo_rad = rad.id_historad  
						and glc.id_histo_glosa_cxc = histoglo.id_histo_glosa_cxc  
						and histoglo.estado = @estadorad  
						and historad.id_estado_rad = '3' 
						and histo.id_est_cta = '3'			 
						and cxc.ind_anulacion ='0' 
						and histoglo.estado <> '2' 
						and cxc.saldo <> 0 
						 
end						 
return 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetRecParcCartera]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetRecParcCartera];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetRecParcCartera 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan recaudadas parcialmente en cartera  
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetRecParcCartera] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
	--Recaudo Parcial Cartera  
	select	distinct 
			cxc.id_cxc, 
			un.id_uneg, 
			un.nom_uneg, 
			(	select	t_unid_negoc.nom_uneg 
				from	t_unid_negoc 
				where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
			) as nom_uneg_lote, 
			ter.id_tercero, 
			ter.nom_tercero, 
			isnull(ap.id_apb, 0) as id_apb, 
			isnull(ap.nom_apb, '') as nom_apb, 
			cxc.cod_int_cont, 
			cxc.tp_doc_cont, 
			cxc.nu_tp_cont, 
			cxc.cons_cont, 
			(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
				isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
				isnull((convert(nvarchar, cxc.cons_cont)),' ') 
			) as doc_contable,	 
			cxc.fecha_gen, 
			cxc.fecha_venc_gen,  
			cxc.fecha_radicacion, 
			cxc.fecha_venc_rad, 
			cxc.vlr_total, 
			cxc.vlr_db_cont, 
			cxc.vlr_cr_cont, 
			cxc.vlr_recaudo_cont, 
			cxc.vlr_glosado, 
			cxc.vlr_sin_glosa, 
			cxc.saldo, 
			isnull(historad.id_estado_rad, 0) as id_estado_rad, 
			( 
				case  
					when historad.id_estado_rad = '0' then 'En Lote' 
					when historad.id_estado_rad = '1' then 'Recibida' 
					when historad.id_estado_rad = '2' then 'Enviada' 
					when historad.id_estado_rad = '3' then 'Confirmada' 
					when historad.id_estado_rad = '4' then 'Devuelta' 
					when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
					when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
				else 
					'En Lote'			 
				end 
			) as nombre_estado_rad, 
			histo.id_est_cta, 
			( 
				case 
					when histo.id_est_cta = 2 then 'Recaudo Parcial' 
					when histo.id_est_cta = 4 then 'Recaudo Total' 
				end 
			)	 
			as nom_est_cta						 
	from	t_cuentasxcobrar cxc 
			inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
			inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
			inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
			left join t_apb ap on ter.id_tercero = ap.id_tercero	 
			inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
			inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
	where	cxc.id_uneg_lote = @iduneg  
			and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
			and cxc.fecha_gen between @fechainicial and @fechafinal 
			and	cxc.id_histocuenta = histo.id_histo_cta  
			and historad.id_histo_rad = rad.id_historad  
			and historad.id_estado_rad ='3' 
			and histo.id_est_cta = '2'			 
			and cxc.saldo <> 0			 
			and cxc.ind_anulacion ='0' 
			and cxc.vlr_recaudo_cont <> 0 
						 
	return 
	 
	end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetRecParcFact]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetRecParcFact];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetRecParcFact 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan recaudadas parcialmente en facturacion  
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetRecParcFact] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
--Recaudo Parcial Facturacion 
					select	distinct 
						cxc.id_cxc, 
						un.id_uneg, 
						un.nom_uneg, 
						(	select	t_unid_negoc.nom_uneg 
							from	t_unid_negoc 
							where	t_unid_negoc.id_uneg = un.id_uneg 
						) as nom_uneg_lote, 
						ter.id_tercero, 
						ter.nom_tercero, 
						isnull(ap.id_apb, 0) as id_apb, 
						isnull(ap.nom_apb, '') as nom_apb, 
						cxc.cod_int_cont, 
						cxc.tp_doc_cont, 
						cxc.nu_tp_cont, 
						cxc.cons_cont, 
						(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
							isnull((convert(nvarchar, cxc.cons_cont)),' ') 
						) as doc_contable,	 
						cxc.fecha_gen, 
						cxc.fecha_venc_gen,  
						cxc.fecha_radicacion, 
						cxc.fecha_venc_rad, 
						cxc.vlr_total, 
						cxc.vlr_db_cont, 
						cxc.vlr_cr_cont, 
						cxc.vlr_recaudo_cont, 
						cxc.vlr_glosado, 
						cxc.vlr_sin_glosa, 
						cxc.saldo, 
						0 as id_estado_rad, 
						'Sin Radicar' as nombre_estado_rad, 
						histo.id_est_cta, 
						( 
							case 
								when histo.id_est_cta = 1 then 'Recaudo Parcial' 
								when histo.id_est_cta = 4 then 'Recaudo Total' 
							end 
						)	 
						as nom_est_cta						 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
						left join t_apb ap on ter.id_tercero = ap.id_tercero	 
				where	isnull(cxc.id_uneg_lote, cxc.id_uneg) = @iduneg 
						and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
						and cxc.fecha_gen between @fechainicial and @fechafinal 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and histo.id_est_cta = '1' 
						and cxc.ind_anulacion ='0' 
						and cxc.saldo <> 0	 
						and cxc.vlr_recaudo_cont <> 0 
						and cxc.id_cxc not in ( select id_cxc from t_radicacion_cxc ) 
						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetRecTotalCartera]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetRecTotalCartera];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetRecTotalCartera 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan Recaudadas Total en Cartera 
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetRecTotalCartera] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
		--Recaudo Total Cartera  
		select	distinct 
				cxc.id_cxc, 
				un.id_uneg, 
				un.nom_uneg, 
				(	select	t_unid_negoc.nom_uneg 
					from	t_unid_negoc 
					where	t_unid_negoc.id_uneg = un.id_uneg 
				) as nom_uneg_lote,	 
				ter.id_tercero, 
				ter.nom_tercero, 
				isnull(ap.id_apb, 0) as id_apb, 
				isnull(ap.nom_apb, '') as nom_apb, 
				cxc.cod_int_cont, 
				cxc.tp_doc_cont, 
				cxc.nu_tp_cont, 
				cxc.cons_cont, 
				(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.cons_cont)),' ') 
				) as doc_contable,	 
				cxc.fecha_gen, 
				cxc.fecha_venc_gen,  
				cxc.fecha_radicacion, 
				cxc.fecha_venc_rad, 
				cxc.vlr_total, 
				cxc.vlr_db_cont, 
				cxc.vlr_cr_cont, 
				cxc.vlr_recaudo_cont, 
				cxc.vlr_glosado, 
				cxc.vlr_sin_glosa, 
				cxc.saldo, 
				isnull(historad.id_estado_rad, 0) as id_estado_rad, 
				( 
					case  
						when historad.id_estado_rad = '0' then 'En Lote' 
						when historad.id_estado_rad = '1' then 'Recibida' 
						when historad.id_estado_rad = '2' then 'Enviada' 
						when historad.id_estado_rad = '3' then 'Confirmada' 
						when historad.id_estado_rad = '4' then 'Devuelta' 
						when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
						when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
					else 
						'En Lote'			 
					end 
				) as nombre_estado_rad, 
				histo.id_est_cta, 
				( 
					case 
						when histo.id_est_cta = 2 then 'Recaudo Parcial' 
						when histo.id_est_cta = 4 then 'Recaudo Total' 
					end 
				)	 
				as nom_est_cta						 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				left join t_apb ap on ter.id_tercero = ap.id_tercero	 
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg_lote = @iduneg  
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between @fechainicial and @fechafinal 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and historad.id_estado_rad ='3' 
				and cxc.saldo = 0 
				and histo.id_est_cta = '4'			 
				and cxc.ind_anulacion ='0' 
				and cxc.vlr_recaudo_cont <> 0 
				 
return			 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetRecTotalFact]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetRecTotalFact];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetRecTotalFact 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan recaudadas Total en Facturacion 
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetRecTotalFact] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
	--Recaudo Total Facturacion 
		select	distinct 
			cxc.id_cxc, 
			un.id_uneg, 
			un.nom_uneg, 
			(	select	t_unid_negoc.nom_uneg 
				from	t_unid_negoc 
				where	t_unid_negoc.id_uneg = un.id_uneg 
			) as nom_uneg_lote, 
			ter.id_tercero, 
			ter.nom_tercero, 
			isnull(ap.id_apb, 0) as id_apb, 
			isnull(ap.nom_apb, '') as nom_apb, 
			cxc.cod_int_cont, 
			cxc.tp_doc_cont, 
			cxc.nu_tp_cont, 
			cxc.cons_cont, 
			(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
				isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
				isnull((convert(nvarchar, cxc.cons_cont)),' ') 
			) as doc_contable,	 
			cxc.fecha_gen, 
			cxc.fecha_venc_gen,  
			cxc.fecha_radicacion, 
			cxc.fecha_venc_rad, 
			cxc.vlr_total, 
			cxc.vlr_db_cont, 
			cxc.vlr_cr_cont, 
			cxc.vlr_recaudo_cont, 
			cxc.vlr_glosado, 
			cxc.vlr_sin_glosa, 
			cxc.saldo, 
			0 as id_estado_rad, 
			'Sin Radicar' as nombre_estado_rad, 
			histo.id_est_cta, 
			( 
				case 
					when histo.id_est_cta = 1 then 'Recaudo Parcial' 
					when histo.id_est_cta = 4 then 'Recaudo Total' 
				end 
			)	 
			as nom_est_cta						 
	from	t_cuentasxcobrar cxc 
			inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
			inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
			inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
			left join t_apb ap on ter.id_tercero = ap.id_tercero	 
	where	isnull(cxc.id_uneg_lote, cxc.id_uneg) = @iduneg 
			and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
			and cxc.fecha_gen between @fechainicial and @fechafinal 
			and	cxc.id_histocuenta = histo.id_histo_cta  
			and histo.id_est_cta = '4' 
			and cxc.ind_anulacion ='0' 
			and cxc.saldo = 0	 
			and cxc.vlr_recaudo_cont <> 0 
			and cxc.id_cxc not in ( select id_cxc from t_radicacion_cxc ) 
			 
return 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCFact]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCFact];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCFact 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en facturacion  
Modificado por:	Yamir Sierra 
Fecha:			31-03-2014 
Descripcion:	Incorpora el campo dias_promedio_estado, que detemrina el promedio de la cantidad de dias 
				que se encuentra en ese estado 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCFact] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@uneglote		smallint,  
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
	 
) 
 
returns @tblcxc table	(	id_est_cta				nvarchar(2) not null, 
							id_estado_rad			int not null, 
							id_uneg					int not null, 
							fecha_inicial			datetime  null, 
							fecha_final				datetime  null, 
							nom_est_cta				nvarchar(20) not null, 
							nombre_estado_rad		nvarchar(20) not null, 
							ruta					nvarchar(100) not null, 
							num_idcxc				bigint not null, 
							saldo					float not null, 
							dias_promedio			int not null, 
							uneg_lote				smallint, 
							-- YSierra			31/03/2014			Mantis 3891 
							dias_promedio_estado	int not null 
 ) 
as 
begin 
 
	 
if 	@uneglote = 0 
begin 			 
insert into @tblcxc 
	select distinct 
		t1.id_est_cta, 
		t1.id_estado_rad, 
		t1.id_uneg, 
		t1.fecha_inicial, 
		t1.fecha_final, 
		t1.nom_est_cta, 
		t1.nombre_estado_rad, 
		t1.ruta, 
		isnull(count( distinct t1.id_cxc),0) as num_idcxc, 
		isnull(sum(t1.saldo),0) as saldo, 
		isnull(avg(datediff(day, t1.fecha_gen_cxc, getdate())),0) as dias_promedio, 
		t1.uneg_lote, 
		-- Ysierra			31/03/2014		Mantis 3891 
		isnull(avg(datediff(day, t1.fecha_histo_cta, getdate())),0) as dias_promedio_estado 
		-- 
		from ( 
				select	distinct 
						histo.id_est_cta, 
						@iduneg as id_uneg, 
						@fechainicial as fecha_inicial, 
						@fechafinal as fecha_final, 
						'Facturada' as nom_est_cta, 
						(	case when cxc.tp_doc = '3'  then 0 
							else case when cxc.nu_facapb <>  0 then 0 
									  else -1 end 	 
							end  
						) as id_estado_rad,					 
						(	case when cxc.tp_doc = '3'  then 'En Lote'	 
							else case when cxc.nu_facapb <>  0 then 'En Lote' 
									  else 'Sin Lote' end 	 
							end  
						) as nombre_estado_rad, 
						( select	ruta  
							from	t_estado_rad  
							where	id_estado_rad = 0 
						) as ruta, 
						cxc.saldo, 
						(	case when cxc.tp_doc = '3'  then cxc.fecha_gen_cxc	 
							else case when cxc.nu_facapb <>  0 then cxc.fecha_gen_cxc 
									  else cxc.fecha_gen end 	 
							end  
						)	as fecha_gen_cxc, 
						cxc.id_cxc, 
						-- Ysierra			31/03/2014		Mantis 3891 
						histo.fecha_histo_cta,  
						-- 
						@uneglote as uneg_lote							 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				where	cxc.id_uneg = @iduneg  
						and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
						and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and cxc.ind_anulacion ='0' 
						and histo.id_est_cta = '1' 
						and cxc.saldo <> 0 
			) t1 
 
	group by	t1.id_est_cta, 
				t1.id_uneg, 
				t1.id_estado_rad, 
				t1.fecha_inicial, 
				t1.fecha_final, 
				t1.nom_est_cta, 
				t1.nombre_estado_rad, 
				t1.ruta, 
				t1.uneg_lote 				 
 
end 
else 
begin 
 
insert into @tblcxc 
	select distinct 
		t1.id_est_cta, 
		t1.id_estado_rad, 
		t1.id_uneg, 
		t1.fecha_inicial, 
		t1.fecha_final, 
		t1.nom_est_cta, 
		t1.nombre_estado_rad, 
		t1.ruta, 
		isnull(count( distinct t1.id_cxc),0) as num_idcxc, 
		isnull(sum(t1.saldo),0) as saldo, 
		isnull(avg(datediff(day, t1.fecha_gen_cxc, getdate())),0) as dias_promedio, 
		t1.uneg_lote, 
		-- Ysierra			31/03/2014		Mantis 3891 
		isnull(avg(datediff(day, t1.fecha_histo_cta, getdate())),0) as dias_promedio_estado 
		-- 
		from ( 
 
				select	distinct 
						histo.id_est_cta, 
						@iduneg as id_uneg, 
						@fechainicial as fecha_inicial, 
						@fechafinal as fecha_final, 
						'Facturada' as nom_est_cta, 
						(	case when cxc.tp_doc = '3'  then 0 
							else case when cxc.nu_facapb <>  0 then 0 
									  else -1 end 	 
							end  
						) as id_estado_rad,					 
						(	case when cxc.tp_doc = '3'  then 'En Lote'	 
							else case when cxc.nu_facapb <>  0 then 'En Lote' 
									  else 'Sin Lote' end 	 
							end  
						) as nombre_estado_rad, 
						( select	ruta  
							from	t_estado_rad  
							where	id_estado_rad = 0 
						) as ruta, 
						cxc.saldo, 
						(	case when cxc.tp_doc = '3'  then cxc.fecha_gen_cxc	 
							else case when cxc.nu_facapb <>  0 then cxc.fecha_gen_cxc 
									  else cxc.fecha_gen end 	 
							end  
						)	as fecha_gen_cxc, 
						cxc.id_cxc, 
						-- Ysierra			31/03/2014		Mantis 3891 
						histo.fecha_histo_cta,  
						-- 
						@uneglote as uneg_lote							 
				from	t_cuentasxcobrar cxc 
						inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
						inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				where	cxc.id_uneg_lote = @iduneg  
						and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
						and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
						and	cxc.id_histocuenta = histo.id_histo_cta  
						and cxc.ind_anulacion ='0' 
						and histo.id_est_cta = '1' 
						and cxc.saldo <> 0 
			) t1 
 
	group by	t1.id_est_cta, 
				t1.id_uneg, 
				t1.id_estado_rad, 
				t1.fecha_inicial, 
				t1.fecha_final, 
				t1.nom_est_cta, 
				t1.nombre_estado_rad, 
				t1.ruta, 
				t1.uneg_lote 				 
 
end 
			 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCGlosa]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCGlosa];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCGlosa 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en glosa  
Modificado por:	Yamir Sierra 
Fecha:			31-03-2014 
Descripcion:	Incorpora el campo dias_promedio_estado, que detemrina el promedio de la cantidad de dias 
				que se encuentra en ese estado 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCGlosa] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@uneglote		smallint,  
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_est_cta			nvarchar(2) not null, 
							id_estado_rad		int not null, 
							id_uneg				int not null, 
							fecha_inicial		datetime  null, 
							fecha_final			datetime  null, 
							nom_est_cta			nvarchar(20) not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							ruta				nvarchar(100) not null, 
							num_idcxc			bigint not null, 
							vlr_glosa           float not null, 
							dias_promedio		int not null, 
							uneg_lote			smallint, 
							-- YSierra			31/03/2014			Mantis 3891 
							dias_promedio_estado	int not null 
 ) 
as 
begin 
 
if @uneglote = 0  
begin 
insert into @tblcxc 
	select	distinct 
				histo.id_est_cta, 
				isnull(histoglo.estado, 0) as  id_estado_rad, 
				@iduneg as id_uneg, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				'Glosada' as nom_est_cta, 
				( case when histoglo.estado = '1' then 'Recibida' 
					   when histoglo.estado = '2' then 'Eliminada' 
					   when histoglo.estado = '3' then 'Relacionada' 
					   when histoglo.estado = '4' then 'Clasificada' 
					   when histoglo.estado = '5' then 'Analizada' end 
				) as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count(distinct cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(glc.valor_glosa ),0) as vlr_glosa, 
				isnull(avg(datediff(day, histoglo.fecha_reg, getdate())),0) as dias_promedio, 
				@uneglote as uneg_lote, 
				-- YSierra			31/03/2014			Mantis 3891						 
				isnull(avg(datediff(day, histo.FECHA_HISTO_CTA, getdate())),0) as dias_promedio_estado 
				-- 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
				inner join t_glosa_cxc glc on cxc.id_cxc = glc.id_cxc  
				inner join t_histo_glosa_cxc histoglo on glc.id_glosa_cxc = histoglo.id_glosa_cxc  
		where	cxc.id_uneg = @iduneg  
				and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and glc.id_histo_glosa_cxc = histoglo.id_histo_glosa_cxc   
				and historad.id_estado_rad = '3' 
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '3' 
				and histoglo.estado <> '2' 
				and cxc.saldo <> 0 
	group by	histo.id_est_cta, 
				cxc.id_uneg_lote, 
				histoglo.estado 
				 
end 
else 
begin 
 
insert into @tblcxc 
	select	distinct 
				histo.id_est_cta, 
				isnull(histoglo.estado, 0) as  id_estado_rad, 
				@iduneg as id_uneg, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				'Glosada' as nom_est_cta, 
				(case when histoglo.estado = '1' then 'Recibida' 
					  when histoglo.estado = '2' then 'Eliminada' 
					  when histoglo.estado = '3' then 'Relacionada' 
					  when histoglo.estado = '4' then 'Clasificada' 
					  when histoglo.estado = '5' then 'Analizada' end 
				) as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count(cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(glc.valor_glosa ),0) as vlr_glosa, 
				isnull(avg(datediff(day, histoglo.fecha_reg, getdate())),0) as dias_promedio, 
				@uneglote as uneg_lote, 
				-- YSierra			31/03/2014			Mantis 3891						 
				isnull(avg(datediff(day, histo.FECHA_HISTO_CTA, getdate())),0) as dias_promedio_estado 
				-- 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
				inner join t_glosa_cxc glc on cxc.id_cxc = glc.id_cxc  
				inner join t_histo_glosa_cxc histoglo on glc.id_glosa_cxc = histoglo.id_glosa_cxc  
		where	cxc.id_uneg_lote = @iduneg  
				and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and glc.id_histo_glosa_cxc = histoglo.id_histo_glosa_cxc   
				and historad.id_estado_rad = '3' 
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '3' 
				and histoglo.estado <> '2' 
				and cxc.saldo <> 0 
	group by	histo.id_est_cta, 
				cxc.id_uneg_lote, 
				histoglo.estado 
 
end 
 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCRecaudo]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCRecaudo];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCRecaudo 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente con recaudo  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCRecaudo] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
 
) 
 
returns @tblcxc table	(	id_est_cta			nvarchar(2) not null, 
							id_estado_rad		int not null, 
							id_uneg_lote		int not null, 
							fecha_inicial		datetime not null, 
							fecha_final			datetime not null, 
							nom_est_cta			nvarchar(20) not null, 
							ind_recaudo_total	int not null, 
							ind_cartera			int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							ruta				nvarchar(100) not null, 
							num_idcxc			bigint not null, 
							vlr_total           float not null, 
							dias_promedio		int not null 
							 
 ) 
as 
begin 
 
insert into @tblcxc 
		--Recaudos Facturacion 
		select	distinct 
				4 as id_est_cta, 
				0 as id_estado_rad, 
				isnull(cxc.id_uneg_lote, cxc.id_uneg) as id_uneg_lote, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				( 
					case 
						when histo.id_est_cta = 1 then 'Recaudo Parcial' 
						when histo.id_est_cta = 4 then 'Recaudo Total' 
					end 
				)	 
				as nom_est_cta, 
				( 
					case 
						when histo.id_est_cta = 1 then 0 
						when histo.id_est_cta = 4 then 1						 
					end 
				)	 
				as ind_recaudo_total, 
				0 as ind_cartera, 
				'Sin Radicar' as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count(cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(cxc.vlr_recaudo_cont),0) as vlr_total, 
				isnull(avg(datediff(day, cxc.fecha_gen_cxc, getdate())),0) as dias_promedio								 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
		where	isnull(cxc.id_uneg_lote, cxc.id_uneg) = @iduneg 
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between @fechainicial and @fechafinal 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and histo.id_est_cta in ('1', '4') 
				and cxc.ind_anulacion ='0' 
				and cxc.vlr_recaudo_cont <> 0 
				and cxc.id_cxc not in ( select id_cxc from t_radicacion_cxc ) 
	group by	histo.id_est_cta, 
				cxc.id_uneg, 
				cxc.id_uneg_lote 
				 
insert into @tblcxc 
		--Recaudos Cartera 
		select	distinct 
				4 as id_est_cta, 
				isnull(historad.id_estado_rad, 0) as  id_estado_rad, 
				cxc.id_uneg_lote, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				( 
					case 
						when histo.id_est_cta = 2 then 'Recaudo Parcial' 
						when histo.id_est_cta = 3 then 'Glosada' 
						when histo.id_est_cta = 4 then 'Recaudo Total' 
					end 
				)	 
				as nom_est_cta, 
				( 
					case 
						when histo.id_est_cta = 2 then 0 
						when histo.id_est_cta = 4 then 1 
						when histo.id_est_cta = 3 then 2 
					end 
				)	 
				as ind_recaudo_total, 
				1 as ind_cartera, 
				( 
					case  
							when historad.id_estado_rad = '0' then 'En Lote' 
							when historad.id_estado_rad = '1' then 'Recibida' 
							when historad.id_estado_rad = '2' then 'Enviada' 
							when historad.id_estado_rad = '3' then 'Confirmada' 
							when historad.id_estado_rad = '4' then 'Devuelta' 
							when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
							when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
					end 
				) as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count(cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(cxc.vlr_recaudo_cont),0) as vlr_total, 
				isnull(avg(datediff(day, cxc.fecha_gen_cxc, getdate())),0) as dias_promedio								 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg_lote = @iduneg 
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between @fechainicial and @fechafinal 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				--and historad.id_estado_rad = '3' 
				and histo.id_est_cta <> '3'		 
				and cxc.ind_anulacion ='0' 
				and cxc.vlr_recaudo_cont <> 0 
	group by	histo.id_est_cta, 
				cxc.id_uneg_lote, 
				id_estado_rad 
 
return 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerUltimaFechaRad]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerUltimaFechaRad];
GO
/***************************************************************************************************** 
Creado por:		Raul Bobadilla 
Fecha:			18-11-2010 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la ultima fecha de radicacion de un lote por uneg 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerUltimaFechaRad] 
( 
	@iduneg			int, 
	@numlote		bigint, 
	@estado			int 
) 
 returns datetime 
 
AS 
 
begin 
 declare @fecha datetime 
 
		set @fecha=(	select top 1 
								historad.fecha_entrega_rad 
						from    t_cuentasxcobrar as cxc  
								inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
								inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
								inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
								inner join t_convenios cn on cxc.id_conv = cn.id_conv 
								inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
								inner join	t_histo_radicacion_cxc historad on rad.id_radicacion= historad.id_radicacion 
								left join t_apb ap on ter.id_tercero = ap.id_tercero  
						where	cxc.nu_facapb = isnull(@numlote, cxc.nu_facapb)  
								and cxc.id_uneg_lote = isnull(@iduneg,cxc.id_uneg_lote)  
								and historad.id_estado_rad in(	select	t2.id_estado_rad  
									from	t_secuencia_rad t2  
									where	t2.num_sec in ( select	(t1.num_sec - 1) as sec  
															from	t_secuencia_rad t1 
															where	t1.id_estado_rad = @estado 
															) 
								)	 
						order by	historad.fecha_entrega_rad desc		   
					) 
					 
		 
		return @fecha 
end 

GO
IF OBJECT_ID('[dbo].[fnValidarCIE]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnValidarCIE];
GO
-- ============================================= 
-- Author:		Juan Gabriel Muñoz LIVE IT 
-- Create date: 20 Julio de 2013 
-- Description:	Cetralizar validacion de CIE, se llama desde el procedimiento spBorrarDatosTem 
-- ============================================= 
CREATE FUNCTION [dbo].[fnValidarCIE]  
( 
	-- Add the parameters for the function here 
	@idhistoria bigint 
) 
RETURNS BIT 
AS 
BEGIN 
	DECLARE @Valido AS BIT 
	SET @Valido = 0 
	IF EXISTS 
	( 
		SELECT	T_HISTO_DX.ID_HISTDX 
		FROM	T_HISTO_DX  
				INNER JOIN T_INFO_DX ON T_INFO_DX.ID_INFDX = T_HISTO_DX.ID_INFDX_HISTDX  
					AND T_HISTO_DX.ID_HISTDX = T_INFO_DX.ID_HISTDX_INFDX 
		WHERE	(T_HISTO_DX.ID_HTA_HISTDX = @idhistoria)  
				AND (T_HISTO_DX.IDCATEG_HISTDX = 1)  
				AND (T_HISTO_DX.EST_HISTDX = 1) 
	) 
	BEGIN 
		SET @Valido = 1 
	END 
	RETURN @Valido 
END 

GO
IF OBJECT_ID('[dbo].[fnValidarRIPS]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnValidarRIPS];
GO
-- ============================================= 
-- Author:		Juan Gabriel Muñoz LIVE IT 
-- Create date: 20 Julio de 2013 
-- Description:	Cetralizar validacion de RIPS, se llama desde el procedimiento spBorrarDatosTem 
-- ============================================= 
CREATE FUNCTION [dbo].[fnValidarRIPS]  
( 
	-- Add the parameters for the function here 
	@idhistoria bigint 
) 
RETURNS BIT 
AS 
BEGIN 
	DECLARE @Valido AS BIT 
	SET @Valido = 0 
	IF EXISTS(SELECT T_RIPS_MVTO.ID_HIST_RIPS FROM T_RIPS_MVTO WHERE T_RIPS_MVTO.ID_HIST_RIPS =@idhistoria) 
	BEGIN 
		SET @Valido = 1 
	END 
	RETURN @Valido 
END 

GO
IF OBJECT_ID('[dbo].[fnValoraLetras]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnValoraLetras];
GO
/***************************************************************************************************** 
Creado por:		Raul Bobadilla 
Fecha:			12-03-2009 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna el valor en letras de un numero 
				Tipo:  1 = 'Pesos', 2 = 'Sin Formato' 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnValoraLetras] 
( 
	@Numero NUMERIC(20,2),   
	@Tipo	nvarchar(1) 
) 
 returns varchar(500) 
 
AS 
 
begin 
    DECLARE  @lnEntero INT, 
    @lcRetorno VARCHAR(512), 
    @lnTerna INT, 
    @lcMiles VARCHAR(512), 
    @lcCadena VARCHAR(512), 
    @lnUnidades INT, 
    @lnDecenas INT, 
    @lnCentenas INT, 
    @lnFraccion INT 
 
    set @lnEntero = CAST(@Numero AS INT) 
    set @lnFraccion = (@Numero - @lnEntero) * 100 
    set @lcRetorno = '' 
    set @lnTerna = 1 
 
    WHILE @lnEntero > 0 
         BEGIN /* WHILE */ 
        -- Recorro terna por terna 
		   set @lcCadena = '' 
		   set @lnUnidades = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
		   set @lnDecenas = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
		   set @lnCentenas = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
 
		   -- Analizo las unidades 
		   set @lcCadena = 
		   CASE /* UNIDADES */ 
			WHEN @lnUnidades = 1 AND @lnTerna = 1 THEN 'uno ' + @lcCadena 
			WHEN @lnUnidades = 1 AND @lnTerna <> 1 THEN 'un ' + @lcCadena 
			WHEN @lnUnidades = 2 THEN 'dos ' + @lcCadena 
			WHEN @lnUnidades = 3 THEN 'tres ' + @lcCadena 
			WHEN @lnUnidades = 4 THEN 'cuatro ' + @lcCadena 
			WHEN @lnUnidades = 5 THEN 'cinco ' + @lcCadena 
			WHEN @lnUnidades = 6 THEN 'seis ' + @lcCadena 
			WHEN @lnUnidades = 7 THEN 'siete ' + @lcCadena 
			WHEN @lnUnidades = 8 THEN 'ocho ' + @lcCadena 
			WHEN @lnUnidades = 9 THEN 'nueve ' + @lcCadena 
		   ELSE  
			@lcCadena 
		   END /* UNIDADES */ 
     
    -- Analizo las decenas 
    set @lcCadena = 
		CASE /* DECENAS */ 
			WHEN @lnDecenas = 1 THEN 
				CASE @lnUnidades 
					WHEN 0 THEN 'diez ' 
					WHEN 1 THEN 'once ' 
					WHEN 2 THEN 'doce ' 
					WHEN 3 THEN 'trece ' 
					WHEN 4 THEN 'catorce ' 
					WHEN 5 THEN 'quince ' 
				ELSE 'dieci' + @lcCadena 
				END 
			WHEN @lnDecenas = 2 AND @lnUnidades = 0 THEN 'veinte ' + @lcCadena 
			WHEN @lnDecenas = 2 AND @lnUnidades <> 0 THEN 'veinti' + @lcCadena 
			WHEN @lnDecenas = 3 AND @lnUnidades = 0 THEN 'treinta ' + @lcCadena 
			WHEN @lnDecenas = 3 AND @lnUnidades <> 0 THEN 'treinta y ' + @lcCadena 
			WHEN @lnDecenas = 4 AND @lnUnidades = 0 THEN 'cuarenta ' + @lcCadena 
			WHEN @lnDecenas = 4 AND @lnUnidades <> 0 THEN 'cuarenta y ' + @lcCadena 
			WHEN @lnDecenas = 5 AND @lnUnidades = 0 THEN 'cincuenta ' + @lcCadena 
			WHEN @lnDecenas = 5 AND @lnUnidades <> 0 THEN 'cincuenta y ' + @lcCadena 
			WHEN @lnDecenas = 6 AND @lnUnidades = 0 THEN 'sesenta ' + @lcCadena 
			WHEN @lnDecenas = 6 AND @lnUnidades <> 0 THEN 'sesenta y ' + @lcCadena 
			WHEN @lnDecenas = 7 AND @lnUnidades = 0 THEN 'setenta ' + @lcCadena 
			WHEN @lnDecenas = 7 AND @lnUnidades <> 0 THEN 'setenta y ' + @lcCadena 
			WHEN @lnDecenas = 8 AND @lnUnidades = 0 THEN 'ochenta ' + @lcCadena 
			WHEN @lnDecenas = 8 AND @lnUnidades <> 0 THEN 'ochenta y ' + @lcCadena 
			WHEN @lnDecenas = 9 AND @lnUnidades = 0 THEN 'noventa ' + @lcCadena 
			WHEN @lnDecenas = 9 AND @lnUnidades <> 0 THEN 'noventa y ' + @lcCadena 
		ELSE  
			@lcCadena 
		END /* DECENAS */ 
      
    -- Analizo las centenas 
    set @lcCadena = 
		CASE /* CENTENAS */ 
		  WHEN @lnCentenas = 1 AND @lnUnidades = 0 AND @lnDecenas = 0 THEN 'cien ' + @lcCadena 
		  WHEN @lnCentenas = 1 AND NOT(@lnUnidades = 0 AND @lnDecenas = 0) THEN 'ciento ' + @lcCadena 
		  WHEN @lnCentenas = 2 THEN 'doscientos ' + @lcCadena 
		  WHEN @lnCentenas = 3 THEN 'trescientos ' + @lcCadena 
		  WHEN @lnCentenas = 4 THEN 'cuatrocientos ' + @lcCadena 
		  WHEN @lnCentenas = 5 THEN 'quinientos ' + @lcCadena 
		  WHEN @lnCentenas = 6 THEN 'seiscientos ' + @lcCadena 
		  WHEN @lnCentenas = 7 THEN 'setecientos ' + @lcCadena 
		  WHEN @lnCentenas = 8 THEN 'ochocientos ' + @lcCadena 
		  WHEN @lnCentenas = 9 THEN 'novecientos ' + @lcCadena 
		ELSE  
			@lcCadena 
		END /* CENTENAS */ 
 
		-- Analizo la terna 
		set @lcCadena = 
		 CASE /* TERNA */ 
		  WHEN @lnTerna = 1 THEN @lcCadena 
		  WHEN @lnTerna = 2 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) THEN @lcCadena + ' mil ' 
		  WHEN @lnTerna = 3 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) AND 
		  @lnUnidades = 1 AND @lnDecenas = 0 AND @lnCentenas = 0 THEN @lcCadena + ' millon ' 
		  WHEN @lnTerna = 3 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) AND 
		  NOT (@lnUnidades = 1 AND @lnDecenas = 0 AND @lnCentenas = 0) THEN @lcCadena + ' millones ' 
		  WHEN @lnTerna = 4 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) THEN @lcCadena + ' mil millones ' 
		 ELSE '' 
		 END /* TERNA */ 
 
		-- Armo el retorno terna a terna 
		set @lcRetorno = @lcCadena + @lcRetorno 
		set @lnTerna = @lnTerna + 1 
		END /* WHILE */ 
 
if @tipo = '1' 
begin 
	if (@lnFraccion)>0 
	set @lcretorno = RTRIM(@lcRetorno) + ' PESOS MONEDA CORRIENTE c/' + CONVERT(NVARCHAR(2),(@lnFraccion)) + 'Cvs.'  
	else 
	set @lcretorno = RTRIM(@lcRetorno) + ' PESOS MONEDA CORRIENTE c/00Cvs.'  
end  
 
if @tipo = '2' 
begin 
	set @lcretorno = RTRIM(@lcRetorno) 
end 	 
 
return @lcretorno 
end 

GO
IF OBJECT_ID('[dbo].[fn_ag_bloqueosxdia]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_ag_bloqueosxdia];
GO
/****************************ARCHIVOC:\eSaludDesarrollo\HSJ\Scripts\2. Funciones\fn_ag_bloqueosxdia.sql****************************/ 
CREATE FUNCTION [dbo].[fn_ag_bloqueosxdia] 
( 
	@TPIDPERSON NVARCHAR(2), 
	@IDPERS NVARCHAR(10), 
	@IDCLASECITA int = NULL, 
	@idesp nvarchar(3) = NULL, 
	@idSubEsp bigint = NULL 
) 
 
RETURNS @tblbloqueoxdia TABLE(idturno int, tpidpers nvarchar(2), numidpers nvarchar(10), fechaini datetime, 
fechafin datetime,id_uneg int,NOM_UNEG nvarchar(50),id_area nvarchar(4),nom_area nvarchar(50), id_cc nvarchar(4), 
nom_cc nvarchar(50), observacion nvarchar(500), id_clacit int, id_esp nvarchar(3), id_cons int, id_subesp bigint,  
nom_clacit nvarchar(100), nom_esp nvarchar(100), nom_cons nvarchar(50), nom_subesp nvarchar(100), idagenda int) 
 
AS 
 
BEGIN 
DECLARE @fechInic datetime,@fechafin datetime, @idturn int, @tpidpers nvarchar(2), @idnumpers nvarchar(10),@iduneg int, 
@idarea nvarchar(4),@idcc nvarchar(4),@nomuneg nvarchar(50), @nomarea nvarchar(50), @nomcc nvarchar(50), 
@observacion nvarchar(500), @id_clacit int, @id_esp nvarchar(3), @id_cons int, @id_subesp bigint,  
@nom_clacit nvarchar(100), @nom_esp nvarchar(100), @nom_cons nvarchar(50), @nom_subesp nvarchar(100), @idagenda int 
 
declare @tbltemp table(idturno int,tpidpers nvarchar(2), numidpers nvarchar(10), fechini datetime, fechfin datetime,  
id_uneg int,NOM_UNEG nvarchar(50),id_area nvarchar(4),nom_area nvarchar(50), id_cc nvarchar(4),nom_cc nvarchar(50), 
observacion nvarchar(500), id_clacit int, id_esp nvarchar(3), id_cons int, id_subesp bigint, nom_clacit nvarchar(100),  
nom_esp nvarchar(100), nom_cons nvarchar(50), nom_subesp nvarchar(100), idagenda int) 
 
declare crs cursor for  
	select  
		distinct  
			ID_UNEG, 
			NOM_UNEG, 
			ID_AREA, 
			NOM_AREA, 
			T_CC.ID_CC, 
			T_CC.NOM_CC, 
			ID_TURNO, 
			t_personal.TP_ID_PERS, 
			t_personal.IDENTIF_PERS, 
			fecha_inicial, 
			fecha_final,  
			OBSERVACION,  
			ID_CLASE_CITA,  
			ID_ESPECIALIDAD,  
			ID_CONSULTORIO,  
			ID_SUBESPECIALIDAD,  
			nom_grpser,  
			nom_esp,  
			nom_cons,  
			nombre_sub_esp,  
			0  
	from  
		T_BLOQUEO_TURNO 
	INNER JOIN  
		T_HISTO_BLOQUEO ON T_HISTO_BLOQUEO.ID_BLOQUEO = T_BLOQUEO_TURNO.ID AND  
		T_HISTO_BLOQUEO.ESTADO = T_BLOQUEO_TURNO.ESTADO_ACTUAL 
	inner join  
		t_personal on t_personal.TP_ID_PERS=T_BLOQUEO_TURNO.TP_ID_PERS and  
		t_personal.IDENTIF_PERS=T_BLOQUEO_TURNO.IDENTIF_PERS 
	INNER JOIN  
		T_CC ON T_CC.ID_CC=T_BLOQUEO_TURNO.ID_CC 
	INNER JOIN  
		T_AREA ON T_CC.ID_AREA_CC=T_AREA.ID_AREA 
	INNER JOIN  
		T_UNID_NEGOC ON T_AREA.ID_UNEG_AREA=T_UNID_NEGOC.ID_UNEG  
	LEFT OUTER JOIN  
		T_GRUPOSER ON T_GRUPOSER.ID_GRPSER = T_BLOQUEO_TURNO.ID_CLASE_CITA 
	LEFT OUTER JOIN  
		T_ESP ON T_ESP.ID_ESP = T_BLOQUEO_TURNO.ID_ESPECIALIDAD 
	LEFT OUTER JOIN  
		T_CONSULTORIOS ON T_CONSULTORIOS.COD_CONS = T_BLOQUEO_TURNO.ID_CONSULTORIO 
	LEFT OUTER JOIN  
		T_SUB_ESP ON T_SUB_ESP.ID_SUB_ESP = T_BLOQUEO_TURNO.ID_SUBESPECIALIDAD 
	WHERE  
		t_personal.TP_ID_PERS=@TPIDPERSON and t_personal.IDENTIF_PERS=@IDPERS AND estado_actual=1 
		AND T_BLOQUEO_TURNO.ID_CLASE_CITA = ISNULL(@IDCLASECITA,ID_CLASE_CITA) 
		AND T_BLOQUEO_TURNO.ID_ESPECIALIDAD = ISNULL(@idesp,ID_ESPECIALIDAD) 
		AND T_BLOQUEO_TURNO.ID_SUBESPECIALIDAD = ISNULL(@idSubEsp,ID_SUBESPECIALIDAD) 
		--AND T_GRUPOSER.ESTADO_GRPSER = 1 
/*ABRO EL CURSOR*/ 
OPEN crs  
 
FETCH NEXT FROM crs INTO @iduneg ,@nomuneg ,@idarea ,@nomarea ,@idcc ,@nomcc ,@idturn,@tpidpers,@idnumpers,@fechInic, 
@fechafin, @observacion, @id_clacit, @id_esp, @id_cons, @id_subesp, @nom_clacit, @nom_esp, @nom_cons, @nom_subesp,  
@idagenda 
 
declare @fechafinalBloq datetime 
declare @dif bigint 
 
While @fechInic<=@fechafin 
begin 
	set @dif = DATEDIFF(day, @fechafin, @fechInic) 
	set @fechafinalBloq=dateadd(day,@dif,@fechafin) 
 
	INSERT INTO @tblbloqueoxdia VALUES (@idturn,@tpidpers,@idnumpers,@fechInic, @fechafinalBloq, @iduneg ,@nomuneg , 
	@idarea ,@nomarea ,@idcc ,@nomcc, @observacion, @id_clacit, @id_esp, @id_cons, @id_subesp, @nom_clacit, @nom_esp,  
	@nom_cons, @nom_subesp, @idagenda) 
 
	set @fechInic=DATEADD(day,1,@fechInic) 
	set @fechafinalBloq=DATEADD(day,1,@fechafinalBloq) 
end 
 
while  @@fetch_status=0 
begin 
	FETCH NEXT FROM crs INTO @iduneg ,@nomuneg ,@idarea ,@nomarea ,@idcc ,@nomcc ,@idturn,@tpidpers,@idnumpers, 
	@fechInic, @fechafin, @observacion, @id_clacit, @id_esp, @id_cons, @id_subesp, @nom_clacit, @nom_esp, @nom_cons,  
	@nom_subesp, @idagenda 
 
	While @fechInic<=@fechafin 
	begin 
		set @dif = DATEDIFF(day, @fechafin, @fechInic) 
		set @fechafinalBloq=dateadd(day,@dif,@fechafin) 
 
		INSERT INTO @tblbloqueoxdia VALUES (@idturn,@tpidpers,@idnumpers,@fechInic, @fechafinalBloq, @iduneg , 
		@nomuneg ,@idarea ,@nomarea ,@idcc ,@nomcc, @observacion, @id_clacit, @id_esp, @id_cons, @id_subesp,  
		@nom_clacit, @nom_esp, @nom_cons, @nom_subesp, @idagenda) 
 
		set @fechInic=DATEADD(day,1,@fechInic) 
		set @fechafinalBloq=DATEADD(day,1,@fechafinalBloq) 
	end 
end 
 
CLOSE crs 
DEALLOCATE crs 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_ag_citasxdia]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_ag_citasxdia];
GO
CREATE FUNCTION [dbo].[fn_ag_citasxdia] 
( 
	@TPIDPERSON NVARCHAR(2), 
	@IDPERS NVARCHAR(20), 
	@IDCLASECITA int = NULL, 
	@idesp nvarchar(3) = NULL, 
	@idSubEsp bigint = NULL, 
	@fecha_Inicial datetime, 
	@fecha_Final datetime 
) 
 
RETURNS @tblcitasxdia TABLE(idturno int, tpidpers nvarchar(2), numidpers nvarchar(10), fechaini datetime, 
fechafin datetime, id_uneg int, NOM_UNEG nvarchar(50), id_area nvarchar(4), nom_area nvarchar(50), id_cc nvarchar(4), 
nom_cc nvarchar(50), id_clacit int, id_esp nvarchar(3), id_cons int, id_subesp bigint, nom_clacit nvarchar(100),  
nom_esp nvarchar(100), nom_cons nvarchar(50), nom_subesp nvarchar(100), idagenda int) 
 
AS 
 
BEGIN 
	INSERT INTO @tblcitasxdia 
		SELECT 
			0,		--idturno 
			T_PERSONAL.TP_ID_PERS, 
			T_PERSONAL.IDENTIF_PERS, 
			T_INFO_CITAS.FECHA_INI, 
			T_INFO_CITAS.FECHA_FIN, 
			t_info_citas.id_uneg, 
			T_UNID_NEGOC.NOM_UNEG, 
			0,--id_area	bigint, 
			'',--nom_area	 
			'',--id_cc	 
			'',--dnom_cc	 
			T_INFO_CITAS.ID_CLASE_CITA, 
			T_INFO_CITAS.ID_ESP_CITA, 
			T_INFO_CITAS.ID_CONS_CITA,  
			T_INFO_CITAS.ID_SUBESP_CITA, 
			'',--nom_clacit 
			'',--nom_esp  
			'',--nom_cons  
			'',--nom_subesp  
			0--idagenda int			    
			FROM          
				T_INFO_CITAS 
				INNER JOIN T_HISTO_CITAS ON T_INFO_CITAS.ID_CITA = T_HISTO_CITAS.ID_CITA  
				INNER JOIN T_PACIENTES ON T_INFO_CITAS.IDEN_PCTE = T_PACIENTES.NUM_ID_PCTE 
					AND T_INFO_CITAS.TPID_PCTE = T_PACIENTES.TP_ID_PCTE  
				INNER JOIN T_SER ON T_INFO_CITAS.COD_SER = T_SER.COD_SER  
				INNER JOIN T_MEDICOS ON T_INFO_CITAS.COD_MD_HISTOC = T_MEDICOS.COD_MD_MEDS  
				INNER JOIN T_PERSONAL ON T_MEDICOS.TP_IDMD_MEDS = T_PERSONAL.TP_ID_PERS 
					AND T_MEDICOS.IDENT_MD_MEDS = T_PERSONAL.IDENTIF_PERS 
				INNER JOIN T_UNID_NEGOC ON T_INFO_CITAS.ID_UNEG = T_UNID_NEGOC .ID_UNEG 
			WHERE 
				T_PERSONAL.TP_ID_PERS = @TPIDPERSON 
				AND T_PERSONAL.IDENTIF_PERS = @IDPERS 
				AND T_HISTO_CITAS.ID_HISTORIAL = T_INFO_CITAS.ID_HISTORIAL 
				--AND T_INFO_CITAS.FECHA_INI < DATEADD(DAY, 1, CONVERT(DATETIME, CONVERT(char(12), @fecha_Final, 103), 103)) 
				--AND T_INFO_CITAS.FECHA_FIN > CONVERT(DATETIME, CONVERT(char(12), @fecha_Inicial, 103), 103) 
				AND T_INFO_CITAS.FECHA_INI BETWEEN @fecha_Inicial and @fecha_Final 
				AND ESTADO <> 3 
				AND T_INFO_CITAS.ID_CLASE_CITA = ISNULL(@IDCLASECITA, ID_CLASE_CITA) 
				AND T_INFO_CITAS.ID_ESP_CITA = ISNULL(@idesp,ID_ESP_CITA) 
				AND T_INFO_CITAS.ID_SUBESP_CITA = ISNULL(@idSubEsp,ID_SUBESP_CITA) 
 
		UNION 
 
		SELECT   
			0,		--idturno 
			T_PERSONAL.TP_ID_PERS, 
			T_PERSONAL.IDENTIF_PERS, 
			T_INFO_CITAS.FECHA_INI, 
			T_INFO_CITAS.FECHA_FIN, 
			t_info_citas.id_uneg, 
			T_UNID_NEGOC.NOM_UNEG, 
			0,--id_area	bigint, 
			'',--nom_area	 
			'',--id_cc	 
			'',--dnom_cc	 
			T_INFO_CITAS.ID_CLASE_CITA, 
			T_INFO_CITAS.ID_ESP_CITA, 
			T_INFO_CITAS.ID_CONS_CITA,  
			T_INFO_CITAS.ID_SUBESP_CITA, 
			'',--nom_clacit 
			'',--nom_esp  
			'',--nom_cons  
			'',--nom_subesp  
			0--idagenda int		 
			FROM          
				T_INFO_CITAS  
				INNER JOIN T_HISTO_CITAS ON T_INFO_CITAS.ID_CITA = T_HISTO_CITAS.ID_CITA  
				INNER JOIN T_PACIENTE_CITAS ON T_INFO_CITAS.IDEN_PCTE = T_PACIENTE_CITAS.IDEN_PCTECITS 
					AND T_INFO_CITAS.TPID_PCTE = T_PACIENTE_CITAS.TP_IDEN_PCTECITS  
				INNER JOIN T_SER ON T_INFO_CITAS.COD_SER = T_SER.COD_SER  
				INNER JOIN T_MEDICOS ON T_INFO_CITAS.COD_MD_HISTOC = T_MEDICOS.COD_MD_MEDS  
				INNER JOIN T_PERSONAL ON T_MEDICOS.TP_IDMD_MEDS = T_PERSONAL.TP_ID_PERS 
					AND T_MEDICOS.IDENT_MD_MEDS = T_PERSONAL.IDENTIF_PERS 
				INNER JOIN T_UNID_NEGOC ON T_INFO_CITAS.ID_UNEG = T_UNID_NEGOC .ID_UNEG 
			WHERE 
				T_PERSONAL.TP_ID_PERS = @TPIDPERSON 
				AND T_PERSONAL.IDENTIF_PERS = @IDPERS 
				AND T_HISTO_CITAS.ID_HISTORIAL = T_INFO_CITAS.ID_HISTORIAL 
				--AND T_INFO_CITAS.FECHA_INI < DATEADD(DAY, 1, CONVERT(DATETIME, CONVERT(char(12), @fecha_Final, 103), 103)) 
				--AND T_INFO_CITAS.FECHA_FIN > CONVERT(DATETIME, CONVERT(char(12), @fecha_Inicial, 103), 103) 
				AND T_INFO_CITAS.FECHA_INI BETWEEN @fecha_Inicial and @fecha_Final 
				AND ESTADO <> 3 
				AND T_INFO_CITAS.ID_CLASE_CITA = ISNULL(@IDCLASECITA, ID_CLASE_CITA) 
				AND T_INFO_CITAS.ID_ESP_CITA = ISNULL(@idesp,ID_ESP_CITA) 
				AND T_INFO_CITAS.ID_SUBESP_CITA = ISNULL(@idSubEsp,ID_SUBESP_CITA) 
			ORDER BY  
				T_INFO_CITAS.FECHA_INI 
 
		RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_ag_turnosxdia]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_ag_turnosxdia];
GO
/*  
Modificado por: Julio Bonilla 
Fecha:			29/11/2010 
*/ 
CREATE FUNCTION [dbo].[fn_ag_turnosxdia] 
( 
	@TPIDPERSON NVARCHAR(2), 
	@IDPERS NVARCHAR(10), 
	@IDCLASECITA int = NULL, 
	@idesp nvarchar(3) = NULL, 
	@idSubEsp bigint = NULL, 
	@fecha_Inicial datetime, 
	@fecha_Final datetime 
) 
RETURNS @tblturnoxdia TABLE(idturno int, tpidpers nvarchar(2), numidpers nvarchar(10), fechaini datetime, 
fechafin datetime, id_uneg int, NOM_UNEG nvarchar(50), id_area nvarchar(4), nom_area nvarchar(50), id_cc nvarchar(4), 
nom_cc nvarchar(50), id_clacit int, id_esp nvarchar(3), id_cons int, id_subesp bigint, nom_clacit nvarchar(100),  
nom_esp nvarchar(100), nom_cons nvarchar(50), nom_subesp nvarchar(100), idagenda int) 
AS 
BEGIN 
 
 
declare @tbltemp1 table(tidagenda int,tidturno int, ttpidpers nvarchar(2), tnumidpers nvarchar(10),  
tfechaini datetime, tfechafin datetime, tid_uneg int, tNOM_UNEG nvarchar(50), tid_area nvarchar(4), tnom_area nvarchar(50),  
tid_cc nvarchar(4),tnombre_cc nvarchar(50),tid_clacit int, tid_esp nvarchar(3), tid_cons int, tid_subesp bigint,  
tnom_clacit nvarchar(100), tnom_esp nvarchar(100), tnom_cons nvarchar(50), tnom_subesp nvarchar(100)) 
 
declare @tbltemp table(RowID INT IDENTITY(1, 1),  tidagenda int,tidturno int, ttpidpers nvarchar(2), tnumidpers nvarchar(10),  
tfechaini datetime, tfechafin datetime, tid_uneg int, tNOM_UNEG nvarchar(50), tid_area nvarchar(4), tnom_area nvarchar(50),  
tid_cc nvarchar(4),tnombre_cc nvarchar(50),tid_clacit int, tid_esp nvarchar(3), tid_cons int, tid_subesp bigint,  
tnom_clacit nvarchar(100), tnom_esp nvarchar(100), tnom_cons nvarchar(50), tnom_subesp nvarchar(100)) 
 
insert into @tbltemp1-- 
select  
		tur.id_turperscc, 
		tur.id_turno, 
		tur.TP_ID_PERS, 
		tur.IDENTIF_PERS, 
		tur.fechin_pers_cc, 
		tur.fechfin_pers_cc, 
		null,null,null,null, 
		tur.ID_CC, 
		null, 
		tur.id_cla_cita_pers_cc,  
		tur.id_esp_pers_cc,  
		tur.id_cons_pers_cc,  
		tur.id_subesp_pers_cc,  
		null,null,null,null  
 from t_tur_pers_cc tur 
where tur.TP_ID_PERS = @TPIDPERSON and tur.IDENTIF_PERS = @IDPERS  
AND ((tur.FECHIN_PERS_CC >=@fecha_inicial AND tur.FECHFIN_PERS_CC <=@fecha_final) 
or (tur.FECHIN_PERS_CC <=@fecha_inicial AND tur.FECHFIN_PERS_CC >=@fecha_inicial) 
or (tur.FECHIN_PERS_CC <=@fecha_final AND tur.FECHFIN_PERS_CC >=@fecha_final)) 
 
IF @@ROWCOUNT > 0 
BEGIN 
	update @tbltemp1  
	set  
		tid_uneg=t_unid_negoc.id_uneg, 
		tnom_uneg = t_unid_negoc.nom_uneg, 
		tid_area = T_AREA.ID_AREA, 
		tnom_area = t_area.nom_area, 
		tnombre_cc = T_CC.NOM_CC 
	from @tbltemp1 
	inner join t_CC  on (tID_CC = t_CC.ID_CC)  
	inner join 	T_AREA ON (T_CC.ID_AREA_CC = T_AREA.ID_AREA) 
	inner join t_unid_negoc ON T_AREA.ID_UNEG_AREA = T_UNID_NEGOC.ID_UNEG 
 
	delete from @tbltemp1 where tidturno in (select id_tur from t_turnos where estado_tur = 0) 
 
	if @IDCLASECITA is not null 
	begin 
		delete from @tbltemp1 where tid_clacit <> @IDCLASECITA 
	end  
 
	update @tbltemp1  
	set tnom_clacit = T_GRUPOSER.NOM_GRPSER 
	from @tbltemp1 
	inner join T_GRUPOSER on tid_clacit = T_GRUPOSER.ID_GRPSER  
	where T_GRUPOSER.ESTADO_GRPSER = 1 
  
	if @idesp is not null 
	begin 
		delete from @tbltemp1 where tid_esp <> @idesp 
	end  
  
	update @tbltemp1 
	set tnom_esp = t_esp.nom_esp 
	from @tbltemp1 
	inner join t_esp on tid_esp = T_esp.ID_esp  
  
	update @tbltemp1  
	set tnom_cons = t_consultorios.nom_cons 
	from @tbltemp1 
	inner join t_consultorios  
	on tid_cons = t_consultorios.cod_cons 
 
	if @idSubEsp is not null 
	begin 
		delete from @tbltemp1 where tid_subesp <> @idSubEsp 
	end  
 
	update @tbltemp1  
	set tnom_subesp = t_sub_esp.NOMBRE_SUB_ESP 
	from @tbltemp1 
	inner join t_sub_esp on tid_subesp = t_sub_esp.ID_SUB_ESP 
 
END 
 
insert into @tbltemp 
select * from @tbltemp1 
 
declare @count int 
declare @iRow int 
declare @fechaini datetime 
declare @fechafin datetime 
delete from @tbltemp1 
 
SET @count = @@ROWCOUNT 
 
SET @iRow = 1 
	 
WHILE @iRow <= @count 
BEGIN			 
	SELECT  
		@fechaini = tfechaini,  
		@fechafin = tfechafin 
	FROM  
		@tbltemp 
	WHERE  
		RowId = @iRow 
 
	While @fechaini <= @fechafin 
	begin		 
		set @fecha_Final = (select dateadd(minute, datediff(minute, @fechaini, @fechafin) % 1440, @fechaini)) 
		 
		insert into @tblturnoxdia 
			SELECT  
				tidturno as idturno,ttpidpers as tpidpers,  
				tnumidpers as numidpers,@fechaini, @fecha_Final,tid_uneg as id_uneg,tNOM_UNEG as NOM_UNEG, 
				tid_area as id_area,tnom_area as nom_area, tid_cc as id_cc,tnombre_cc as nom_cc, 
				tid_clacit as id_clacit,tid_esp as id_esp,tid_cons as id_cons, tid_subesp as id_subesp, 
				tnom_clacit as nom_clacit, tnom_esp as nom_esp,  
				tnom_cons as nom_cons, tnom_subesp as nom_subesp,tidagenda as idagenda 
			FROM  
				@tbltemp 
			WHERE  
				RowId = @iRow and tfechaini <= @fecha_Final and tfechafin >= @fecha_Inicial 
 
		set @fechaini = DATEADD(day,1,@fechaini) 
	END 
 
	SET @iRow = @iRow +1 
end 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_diagramobjects]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_diagramobjects];
GO

	CREATE FUNCTION dbo.fn_diagramobjects() 
	RETURNS int
	WITH EXECUTE AS N'dbo'
	AS
	BEGIN
		declare @id_upgraddiagrams		int
		declare @id_sysdiagrams			int
		declare @id_helpdiagrams		int
		declare @id_helpdiagramdefinition	int
		declare @id_creatediagram	int
		declare @id_renamediagram	int
		declare @id_alterdiagram 	int 
		declare @id_dropdiagram		int
		declare @InstalledObjects	int

		select @InstalledObjects = 0

		select 	@id_upgraddiagrams = object_id(N'dbo.sp_upgraddiagrams'),
			@id_sysdiagrams = object_id(N'dbo.sysdiagrams'),
			@id_helpdiagrams = object_id(N'dbo.sp_helpdiagrams'),
			@id_helpdiagramdefinition = object_id(N'dbo.sp_helpdiagramdefinition'),
			@id_creatediagram = object_id(N'dbo.sp_creatediagram'),
			@id_renamediagram = object_id(N'dbo.sp_renamediagram'),
			@id_alterdiagram = object_id(N'dbo.sp_alterdiagram'), 
			@id_dropdiagram = object_id(N'dbo.sp_dropdiagram')

		if @id_upgraddiagrams is not null
			select @InstalledObjects = @InstalledObjects + 1
		if @id_sysdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 2
		if @id_helpdiagrams is not null
			select @InstalledObjects = @InstalledObjects + 4
		if @id_helpdiagramdefinition is not null
			select @InstalledObjects = @InstalledObjects + 8
		if @id_creatediagram is not null
			select @InstalledObjects = @InstalledObjects + 16
		if @id_renamediagram is not null
			select @InstalledObjects = @InstalledObjects + 32
		if @id_alterdiagram  is not null
			select @InstalledObjects = @InstalledObjects + 64
		if @id_dropdiagram is not null
			select @InstalledObjects = @InstalledObjects + 128
		
		return @InstalledObjects 
	END
	
GO
IF OBJECT_ID('[dbo].[fn_CalculoCXPxMed]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_CalculoCXPxMed];
GO
/***************************************************************************************************** 
Nombre :		fn_CalculoCXPxMed 
Creado por:		Jully Montoya 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna el valor de la cuenta x pagar al medico 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_CalculoCXPxMed] 
( 
	@COD_MED NVARCHAR(4), 
	@CONV_CONF BIGINT, 
	@CTO_SER NVARCHAR(2), 
	@SER_CONF BIGINT, 
	@VEC_AMBITO NVARCHAR(1) 
) 
 
RETURNS FLOAT 
AS 
BEGIN 
declare @valor float 
set @valor=( 
	SELECT  TOP 1 CH.VALOR_CONF_HON 
		 FROM	T_CONF_HONORARIOS ch 
	where (ch.ID_SER_CONF_HON = @SER_CONF  or ch.ID_SER_CONF_HON is null) 
		AND (ch.COD_CTO_SER_CONF_HON = @CTO_SER  or ch.COD_CTO_SER_CONF_HON is null) 
		AND (ch.COD_MED_CONF_HON = @COD_MED  or ch.COD_MED_CONF_HON is null) 
		AND (ch.ID_CONV_CONF_HON = @CONV_CONF  or ch.ID_CONV_CONF_HON is null) 
		AND (ch.AMBITO_CONF_HON = @VEC_AMBITO  or ch.AMBITO_CONF_HON =0) 
	 ORDER BY ID_CONF_HONXSER DESC	 
) 
 RETURN @valor 
END 

GO
IF OBJECT_ID('[dbo].[fn_CalculoCxPxMedxQx]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_CalculoCxPxMedxQx];
GO
/***************************************************************************************************** 
Nombre :		fn_CalculoCXPxMed 
Creado por:		Jully Montoya 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna el valor de la cuenta x pagar al medico x servicios Qx 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_CalculoCxPxMedxQx] 
( 
	@COD_MED NVARCHAR(8), 
	@CONV_CONF BIGINT, 
	@CTO_HON INT, 
	@TIPO_HON NVARCHAR(2),	 
	@VEC_AMBITO CHAR(1) 
) 
 
RETURNS FLOAT 
AS 
BEGIN 
declare @valor float 
set @valor=( 
	SELECT TOP 1  
		CH.VALOR_CONF_HON_QX 
 FROM	T_CONF_HON_QX ch 
			where (ch.ID_CTO_HON_QX = @CTO_HON  or ch.ID_CTO_HON_QX is null) 
				AND (ch.ID_TP_HON_QX = @TIPO_HON  or ch.ID_TP_HON_QX is null) 
		AND  (ch.COD_MEDICO = @COD_MED  or ch.COD_MEDICO is null) 
		AND (ch.ID_CONV_CONF_HON_QX = @CONV_CONF  or ch.ID_CONV_CONF_HON_QX is null) 
		AND (ch.AMBITO_CONF_HON_QX = @VEC_AMBITO  or ch.AMBITO_CONF_HON_QX =0) 
ORDER BY ID_CONF_HONXSER DESC	 
) 
 RETURN @valor 
END 

GO
IF OBJECT_ID('[dbo].[fn_CalculoTipoVlrxMed]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_CalculoTipoVlrxMed];
GO
/***************************************************************************************************** 
Nombre :		fn_CalculoTipoVlrxMed 
Creado por:		Jully Montoya 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna el tipo de valor configurados para la cuenta x pagar al medico 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_CalculoTipoVlrxMed] 
( 
	@COD_MED NVARCHAR(4), 
	@CONV_CONF BIGINT, 
	@CTO_SER NVARCHAR(2), 
	@SER_CONF BIGINT, 
	@VEC_AMBITO NVARCHAR(1) 
) 
 
RETURNS FLOAT 
AS 
BEGIN 
declare @tpvlr char 
set @tpvlr=( 
	SELECT  TOP 1 CH.TP_VAL_CONF_HON 
		 FROM	T_CONF_HONORARIOS ch 
	where (ch.ID_SER_CONF_HON = @SER_CONF  or ch.ID_SER_CONF_HON is null) 
		AND (ch.COD_CTO_SER_CONF_HON = @CTO_SER  or ch.COD_CTO_SER_CONF_HON is null) 
		AND (ch.COD_MED_CONF_HON = @COD_MED  or ch.COD_MED_CONF_HON is null) 
		AND (ch.ID_CONV_CONF_HON = @CONV_CONF  or ch.ID_CONV_CONF_HON is null) 
		AND (ch.AMBITO_CONF_HON = @VEC_AMBITO  or ch.AMBITO_CONF_HON =0) 
  ORDER BY ID_CONF_HONXSER DESC	 
) 
 RETURN @tpvlr 
END 

GO
IF OBJECT_ID('[dbo].[fn_CalculoTipoVlrxMedxQx]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_CalculoTipoVlrxMedxQx];
GO
/***************************************************************************************************** 
Nombre :		fn_CalculoCXPxMed 
Creado por:		Jully Montoya 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna el tipo valor configurado para la cuenta x pagar al medico x servicios Qx 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_CalculoTipoVlrxMedxQx] 
( 
	@COD_MED NVARCHAR(8), 
	@CONV_CONF BIGINT, 
	@CTO_HON INT, 
	@TIPO_HON NVARCHAR(2),	 
	@VEC_AMBITO CHAR(1) 
) 
 
RETURNS FLOAT 
AS 
BEGIN 
declare @tpvlr char 
set @tpvlr=( 
	SELECT TOP 1  
		CH.TP_VAL_CONF_HON_QX 
	FROM	T_CONF_HON_QX ch 
			where (ch.ID_CTO_HON_QX = @CTO_HON  or ch.ID_CTO_HON_QX is null) 
				AND (ch.ID_TP_HON_QX = @TIPO_HON  or ch.ID_TP_HON_QX is null) 
		AND  (ch.COD_MEDICO = @COD_MED  or ch.COD_MEDICO is null) 
		AND (ch.ID_CONV_CONF_HON_QX = @CONV_CONF  or ch.ID_CONV_CONF_HON_QX is null) 
		AND (ch.AMBITO_CONF_HON_QX = @VEC_AMBITO  or ch.AMBITO_CONF_HON_QX =0) 
ORDER BY ID_CONF_HONXSER DESC	 
) 
 RETURN @tpvlr 
END 

GO
IF OBJECT_ID('[dbo].[fn_consDetalleHistoMedicam]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_consDetalleHistoMedicam];
GO
/*  
CREADO [ydaza] 01/08/2011 mantis(4717), trae el histórico de los medicamentos 
 
MODIFICADO:	JUAN CARLOS REYES 
FECHA:		18/11/2011 - MANTIS(4780) 
 
*/ 
CREATE FUNCTION [dbo].[fn_consDetalleHistoMedicam] 
( 
	@idMed bigint,  
	@idAdmision BIGINT, 
	@idLinea BIGINT, 
	@tipo BIGINT, 
	@estado nvarchar(6) 
	 
)  
 
--- TIPO 0: PROGRAMADO 
----TIPO 1:NO PROGRAMADO 
 
RETURNS @HISTOMEDICAMENTO TABLE 
( 
ORDEN int, 
FECHA datetime,  
CANTIDAD float,  
CANTDOSIS float, 
CANTADMIN NVARCHAR(100), 
ESTADO NVARCHAR(100), 
USUARIO NVARCHAR(100), 
IDADMISION bigint, 
CODESTADO NVARCHAR(6), 
COD_MED BIGINT, 
ID_LINEA BIGINT, 
NOM_MED NVARCHAR(200), 
TIPO BIGINT, 
OBSERVACION NVARCHAR(1000) 
) 
AS 
BEGIN 
IF ((@tipo =0) and (@estado='-1') ) ---PROGRAMADO 
BEGIN 
INSERT INTO @HISTOMEDICAMENTO 
SELECT VHM.ORDEN,VHM.FECHA, VHM.CANTIDAD,VHM.CANTDOSIS, VHM.CANTADMIN,VHM.ESTADO,VHM.USUARIO,VHM.IDADMISION,VHM.CODESTADO, VHM.COD_MED, VHM.ID_LINEA,VHM.NOM_MED ,'0' as tipo, OBSERVACION  
FROM view_histo_med_prog AS VHM 
WHERE VHM.COD_MED=@idMed AND VHM.IDADMISION= @idAdmision AND VHM.ID_LINEA= @idLinea  
END 
ELSE 
IF ((@tipo =0) and (@estado<>'-1') ) 
BEGIN 
INSERT INTO @HISTOMEDICAMENTO 
SELECT VHM.ORDEN,VHM.FECHA, VHM.CANTIDAD,VHM.CANTDOSIS, VHM.CANTADMIN,VHM.ESTADO,VHM.USUARIO,VHM.IDADMISION,VHM.CODESTADO, VHM.COD_MED, VHM.ID_LINEA,VHM.NOM_MED, '0' as tipo, OBSERVACION   
FROM view_histo_med_prog AS VHM 
WHERE VHM.COD_MED=@idMed AND VHM.IDADMISION= @idAdmision AND VHM.ID_LINEA= @idLinea  AND VHM.CODESTADO=@estado 
END 
ELSE 
IF ((@tipo =1) and (@estado='-1')) 
BEGIN 
INSERT INTO @HISTOMEDICAMENTO 
SELECT VHMN.ORDEN,VHMN.FECHA, VHMN.CANTIDAD,VHMN.CANTDOSIS, VHMN.CANTADMIN,VHMN.ESTADO,VHMN.USUARIO,VHMN.IDADMISION,VHMN.CODESTADO, VHMN.COD_MED, VHMN.ID_LINEA,VHMN.NOM_MED, '1' as tipo, OBSERVACION   
FROM view_histo_med_noprog AS VHMN 
WHERE  VHMN.IDADMISION= @idAdmision AND VHMN.ID_LINEA= @idLinea  
END 
IF ((@tipo =1) and (@estado<>'-1')) 
BEGIN 
INSERT INTO @HISTOMEDICAMENTO 
SELECT VHMN.ORDEN,VHMN.FECHA, VHMN.CANTIDAD,VHMN.CANTDOSIS, VHMN.CANTADMIN,VHMN.ESTADO,VHMN.USUARIO,VHMN.IDADMISION,VHMN.CODESTADO, VHMN.COD_MED, VHMN.ID_LINEA,VHMN.NOM_MED, '1' as tipo, OBSERVACION   
FROM view_histo_med_noprog AS VHMN 
WHERE VHMN.IDADMISION= @idAdmision AND VHMN.ID_LINEA= @idLinea  AND VHMN.CODESTADO=@estado 
END 
 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_cdc_get_all_changes_...]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_cdc_get_all_changes_...];
GO

	create function cdc.[fn_cdc_get_all_changes_...](
		@from_lns binary(10),
		@to_lsn binary(10),
		@row_filter_options nvarchar(30)
	)
	returns table
	return	
		select 0 as 'col' 
GO
IF OBJECT_ID('[dbo].[fn_cdc_get_net_changes_...]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_cdc_get_net_changes_...];
GO

	create function cdc.[fn_cdc_get_net_changes_...](
		@from_lns binary(10),
		@to_lsn binary(10),
		@row_filter_options nvarchar(30)
	)
	returns table
	return	
		select 0 as 'col' 
GO
IF OBJECT_ID('[dbo].[fn_facturasGeneradasIngresoUneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_facturasGeneradasIngresoUneg];
GO
CREATE FUNCTION [dbo].[fn_facturasGeneradasIngresoUneg] 
( 
	@iduneg			int = null, 
	@tpser			char(1) = null, 
	--@estadomvto		char(1) = null, 
	@ambito			char(1) = null, 
	@capitacion		bit = 0, 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
) 
returns @TMP table 
( 
	id_uneg				int, 
	nom_uneg			nvarchar(50), 
	Consecutivo			nvarchar(400), 
	Dcto_Contable		nvarchar(400), 
	Fecha_Generacion	datetime, 
	Fecha_Contable		datetime, 
	Ident_Pcte			nvarchar(50), 
	Nom_Pcte			nvarchar(200), 
	nom_apb				nvarchar(100), 
	Valor				real, 
	tipo_atencion		nvarchar(20)/*, 
	tipo_servicio		nvarchar(20), 
	estado_mvto			nvarchar(20)	*/	  
) 
AS 
BEGIN 
	INSERT INTO @TMP 
	select distinct 
						un.id_uneg, 
						un.nom_uneg, 
						(	fa.pref_facapb  +   
							convert(nvarchar(15),fa.nu_facapb) 
						) as Consecutivo, 
						(	fac.tp_doc_cont + ' ' +  
							convert(nvarchar(15),fac.nu_doc_cont) + ' ' +  
							convert(nvarchar(15),fac.cons_doc_cont)  
						) as Dcto_Contable, 
						fa.fech_facapb as Fecha_Generacion, 
						fa.fech_cont_facapb as Fecha_Contable, 
						'' as Ident_Pcte, 
						'Varios' as Nom_Pcte, 
						ap.nom_apb, 
						sum(mv.vl_tot_mvto) as Valor, 
						(	case 	 
								when ad.tp_aten_adm='1'then 'AMBULATORIO' 
								when ad.tp_aten_adm='2'then 'HOSPITALIZACION' 
								when ad.tp_aten_adm='3'then 'URGENCIAS' 
							end   
						) as tipo_atencion/*, 
						(	case  
								when mv.tp_ser_mvto = '1' then 'SERVICIOS' 
								when mv.tp_ser_mvto = '2' then 'MEDICAMENTOS' 
								when mv.tp_ser_mvto = '3' then 'ELEMENTOS' 
							end 
						) as tipo_servicio, 
						(	case 
								when mv.nofac_mvto = '0' then 'NO FACTURABLE' 
								when mv.nofac_mvto = '1' then 'SIN FACTURAR' 
								when mv.nofac_mvto = '2' then 'REVISADOS' 
								when mv.nofac_mvto = '3' then 'ANULADO' 
								when mv.nofac_mvto = '4' then 'FACTURADO' 
							end 
						) as estado_mvto*/ 
				from	t_mvtos mv 
						left outer join t_cc cc on mv.codcc_mvto = cc.id_cc 
						left outer join t_area ar on cc.id_area_cc = id_area 
						left outer join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
						right outer join t_fac_pac fp on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
							and fp.ID_UNEG_FACPAC = ad.ID_UNEG_ADM  
						inner join t_facpacxfacapb fpa on fp.nu_facpac = fpa.nu_facpac_facpacxfacapb 
							and fp.pre_facpac = fpa.pre_facpac_facpacxfacapb 
							and fp.id_uneg_facpac = fpa.id_uneg 
						inner join t_fac_apb fa on fpa.nu_facapb_facpacxfacapb = fa.nu_facapb 
							and	fpa.pre_facapb_facpacxfacapb = fa.pref_facapb  
							and fa.id_uneg = fpa.id_uneg 
						INNER join t_facapb_cont fac on fa.nu_facapb = fac.nu_facapb_cont 
						inner join t_unid_negoc un on un.id_uneg = fa.id_uneg 
							and fa.id_uneg = fac.id_uneg_facapb_cont 
						inner join t_convenios cn on fp.ID_CONV_FACPAC = cn.id_conv 
								inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
				where	un.id_uneg = isnull(@iduneg, un.id_uneg) 
						--and cn.crearcxc_docpac_conv = 0 
						and fa.FECH_FACAPB between @fechainicial and  @fechafinal 
						and IND_CAP_CONV = 0 
						and ind_cap_conv = @capitacion 
--						AND isnull(mv.tp_ser_mvto,'') = isnull(@tpser,'') 
--						and	isnull(mv.nofac_mvto,'') = isnull(@estadomvto,'') 
						and isnull(mv.tp_ser_mvto,'') = isnull(@tpser,isnull(mv.tp_ser_mvto,'')) 
						--and	isnull(mv.nofac_mvto,'') = isnull(@estadomvto,isnull(mv.nofac_mvto,'')) 
						AND AD.TP_ATEN_ADM = ISNULL(@ambito,AD.TP_ATEN_ADM) 
			group by	un.id_uneg, 
						un.nom_uneg, 
						(	fa.pref_facapb  +   
							convert(nvarchar(15),fa.nu_facapb) 
						), 
						(	fac.tp_doc_cont + ' ' +  
							convert(nvarchar(15),fac.nu_doc_cont) + ' ' +  
							convert(nvarchar(15),fac.cons_doc_cont)  
						), 
						fa.fech_facapb, 
						fa.fech_cont_facapb, 
						ap.nom_apb,  
						ad.tp_aten_adm, 
						fac.tp_doc_cont,  
						fac.nu_doc_cont, 
						fac.cons_doc_cont 
						/*, 
						mv.tp_ser_mvto, 
						mv.nofac_mvto*/ 
	INSERT INTO @TMP 
	select distinct 
						un.id_uneg, 
						un.nom_uneg, 
						(	fp.pre_facpac  +   
							convert(nvarchar(15),fp.nu_facpac) 
						) as Consecutivo, 
						(	fpc.tp_doc_cont + ' ' +  
							convert(nvarchar(15),fpc.nu_doc_cont) + ' ' +  
							convert(nvarchar(15),fpc.cons_doc_cont)  
						) as Dcto_Contable, 
						fp.fech_facpac as Fecha_Generacion, 
						fp.fech_cont_facpac as Fecha_Contable, 
						(	pc.tp_id_pcte + ' ' + 
							pc.num_id_pcte 
						) as Ident_Pcte, 
						(	pc.pri_apell_pcte + ' ' + 
							pc.seg_apell_pcte + ' ' + 
							pc.pri_nom_pcte + ' ' + 
							pc.seg_nom_pcte 
						) as Nom_Pcte,	 
						ap.nom_apb, 
						sum(mv.vl_tot_mvto) as Valor, 
						(	case 	 
								when ad.tp_aten_adm='1'then 'AMBULATORIO' 
								when ad.tp_aten_adm='2'then 'HOSPITALIZACION' 
								when ad.tp_aten_adm='3'then 'URGENCIAS' 
							end   
						) as tipo_atencion/*, 
						(	case  
								when mv.tp_ser_mvto = '1' then 'SERVICIOS' 
								when mv.tp_ser_mvto = '2' then 'MEDICAMENTOS' 
								when mv.tp_ser_mvto = '3' then 'ELEMENTOS' 
							end 
						) as tipo_servicio, 
						(	case 
								when mv.nofac_mvto = '0' then 'NO FACTURABLE' 
								when mv.nofac_mvto = '1' then 'SIN FACTURAR' 
								when mv.nofac_mvto = '2' then 'REVISADOS' 
								when mv.nofac_mvto = '3' then 'ANULADO' 
								when mv.nofac_mvto = '4' then 'FACTURADO' 
							end 
						) as estado_mvto*/ 
				from	t_mvtos mv 
						left outer join t_cc cc on mv.codcc_mvto = cc.id_cc 
						left outer join t_area ar on cc.id_area_cc = id_area 
						left outer join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
						right outer join t_fac_pac fp on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.ID_CONV_FACPAC = cn.id_conv	 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						inner join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
						inner  join t_adxfac axf on fp.id_uneg_facpac = axf.id_uneg_adxfac 
							and fp.pre_facpac = axf.pref_factpac_adxfac 
							and fp.nu_facpac = axf.nu_factpac_adxfac 
							and ad.id_amsion = axf.id_admis_adxfac 
						left outer join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte 
 
				where	cn.crearcxc_docpac_conv = 1 
						and un.id_uneg = isnull(@iduneg, un.id_uneg) 
						and fp.FECH_FACPAC between @fechainicial and @fechafinal 
						and IND_CAP_CONV = 0 
						and ind_cap_conv = @capitacion 
--						AND isnull(mv.tp_ser_mvto,'') = isnull(@tpser,'') 
--						and	isnull(mv.nofac_mvto,'') = isnull(@estadomvto,'') 
						and isnull(mv.tp_ser_mvto,'') = isnull(@tpser,isnull(mv.tp_ser_mvto,'')) 
						--and	isnull(mv.nofac_mvto,'') = isnull(@estadomvto,isnull(mv.nofac_mvto,'')) 
						AND AD.TP_ATEN_ADM = ISNULL(@ambito,AD.TP_ATEN_ADM) 
 
			group by	un.id_uneg, 
						un.nom_uneg, 
						(	fp.pre_facpac  +   
							convert(nvarchar(15),fp.nu_facpac) 
						), 
						(	fpc.tp_doc_cont + ' ' +  
							convert(nvarchar(15),fpc.nu_doc_cont) + ' ' +  
							convert(nvarchar(15),fpc.cons_doc_cont)  
						), 
						fp.fech_facpac, 
						fp.fech_cont_facpac, 
						(	pc.tp_id_pcte + ' ' + 
							pc.num_id_pcte 
						), 
						(	pc.pri_apell_pcte + ' ' + 
							pc.seg_apell_pcte + ' ' + 
							pc.pri_nom_pcte + ' ' + 
							pc.seg_nom_pcte 
						),	 
						ap.nom_apb,  
						ad.tp_aten_adm, 
						fpc.tp_doc_cont,  
						fpc.nu_doc_cont, 
						fpc.cons_doc_cont 
						/*, 
						mv.tp_ser_mvto, 
						mv.nofac_mvto*/ 
			order by	Consecutivo 
 
RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fn_cdc_get_all_changes_ ... ]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_cdc_get_all_changes_ ... ];
GO

	create function cdc.[fn_cdc_get_all_changes_ ... ](
		@from_lns binary(10),
		@to_lsn binary(10),
		@row_filter_options nvarchar(30)
	)
	returns table
	return	
		select 0 as 'col' 
GO
IF OBJECT_ID('[dbo].[fn_generardetcontablerecaja]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontablerecaja];
GO
CREATE FUNCTION [dbo].[fn_generardetcontablerecaja] 
( 
	@iduneg int, 
	@consecdoccon bigint, 
	@tpdocumcont nvarchar(1), 
	@numtpdoccont smallint 
 
) 
RETURNS @TEMPTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
AS 
BEGIN 
 
 
 
DECLARE @IDSUC INT 
DECLARE @CODALTUNEG NVARCHAR(20) 
DECLARE @TPIDAPB NVARCHAR(1) 
DECLARE @NITAPB NVARCHAR(13) 
--DECLARE @tpdocumcont nvarchar(3) 
--DECLARE @numtpdoccont smallint 
DECLARE @TPCONV int 
DECLARE @DESCUENTO FLOAT 
DECLARE @VLR FLOAT 
declare @tpdoccruce char 
declare @numtpdoccruce smallint 
declare @consecdoccruce bigint 
DECLARE @IDTERCERO BIGINT 
 
SET @IDTERCERO = 0 
 
SET @IDTERCERO = ISNULL( (SELECT ID_TERCERO FROM T_RECAJA WHERE NU_RECAJA = @consecdoccon AND  ID_UNEG = @iduneg),0) 
 
/*SE MIRA SI ES PARTICULAR EL RECIBO DE CAJA*/ 
SET @TPCONV = (select T_CONVENIOS.ID_TP_CONV 
			FROM t_convenios  
			where t_convenios.id_conv IN  
			(SELECT t_recaja.ID_CONV_RECAJA  
					FROM T_RECAJA  
				WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
				NUDOC_RECAJA= @numtpdoccont) 
		) 
IF @TPCONV= 8  
BEGIN 
/*SI ES PARTICULAR EL DESCUENTO ES CERO, YA QUE SE CONTABILIZA EN LA FACTURA PACIENTE*/ 
	SET @DESCUENTO=0 
END 
ELSE 
BEGIN 
	/* 
	MIRO SI MI RECIBO DE CAJA PAGA ALGUNA FACTURA COMO RECAUDO (NO COMO ANTICIPO) Y ES EL PRIMERO. DE SER ASI A ESTE RECIBO LE MUEVO EL DESCUENTO 
	DE LO CONTRARIO EL DESCUENTO ES CERO 
	*/ 
	/*SI ES EL PAGO DE UNA FACTURA PACIENTE, SE MIRA SI EL PRIMER RECIBO DE CAJA QUE SE GENERÓ ES EL QUE ESTOY CREANDO (POR ESO SE ORDENA POR FECHA)*/ 
	IF (SELECT  TOP 1 NU_RECAJA FROM T_RECAJA  
		WHERE NU_FACPAC_RECAJA IN  
			(SELECT NU_FACPAC_RECAJA  
			FROM T_RECAJA  
			WHERE NU_RECAJA = @consecdoccon and TPDOC_RECAJA = @tpdocumcont AND  
				NUDOC_RECAJA= @numtpdoccont) 
		AND (T_RECAJA.TIPO_RECAJA = '1' OR T_RECAJA.TIPO_RECAJA = '5')AND T_RECAJA.ID_UNEG=@iduneg 
		AND (T_RECAJA.NUM_ANUL_RECAJA=0 OR T_RECAJA.NUM_ANUL_RECAJA IS NULL) 
		ORDER BY FECH_RECAJA ASC) = @consecdoccon 
	BEGIN 
			/*SI ES, EL DESCUENTO ES LO REGISTRADO EN LA FACTURA PACIENTE*/ 
			SET @DESCUENTO=(select  t_fac_pac.valdes_sub_facpac   
				from t_fac_pac  
				INNER JOIN T_RECAJA ON T_RECAJA.NU_FACPAC_RECAJA = T_FAC_PAC.NU_FACPAC 
				WHERE T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and T_RECAJA.ID_UNEG = T_FAC_PAC.ID_UNEG_FACPAC and TPDOC_RECAJA = @tpdocumcont AND  
						NUDOC_RECAJA= @numtpdoccont) 
	END 
	ELSE 
	BEGIN 
		/*SI NO LO ES EL DESCUENTO ES CERO*/ 
		SET @DESCUENTO=0 
	END 
END 
 
 
 
SET @VLR = (SELECT T_RECAJA.VAL_RECAJA FROM T_RECAJA WHERE T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg) 
 
--SET @tpdocumcont = (SELECT TDOC_RC_UNEG  
--		FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG=@iduneg) 
 
 
--SET @numtpdoccont = (SELECT DOC_RC_UNEG 
--		FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG=@iduneg) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
 
SET @IDSUC = (SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV IN  
			(SELECT t_recaja.ID_CONV_RECAJA  
					FROM T_RECAJA  
				WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
					NUDOC_RECAJA= @numtpdoccont) 
		) 
 
IF  @IDTERCERO = 0  
BEGIN 
SET @TPIDAPB = (select  TIPO_DOC_APB   
			from t_apb 
			inner join t_sucursal_apb on t_apb.ID_APB = t_sucursal_apb.ID_APB_SUC 
			inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
			where t_convenios.id_conv IN  
			(SELECT t_recaja.ID_CONV_RECAJA  
					FROM T_RECAJA  
				WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
				NUDOC_RECAJA= @numtpdoccont) 
		) 
 
SET @NITAPB =(select  nit_apb   
			from t_apb 
			inner join t_sucursal_apb on t_apb.ID_APB = t_sucursal_apb.ID_APB_SUC 
			inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
			where t_convenios.id_conv IN 
			 (SELECT t_recaja.ID_CONV_RECAJA  
					FROM T_RECAJA  
				WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
					NUDOC_RECAJA= @numtpdoccont) 
		) 
 
 
END 
ELSE 
BEGIN 
	SET @TPIDAPB = ISNULL((	SELECT	T_APB.TIPO_DOC_APB   
							FROM	T_RECAJA  
									INNER JOIN T_TERCERO ON T_RECAJA.ID_TERCERO = T_TERCERO.ID_TERCERO 
									INNER JOIN T_APB ON T_TERCERO.ID_TERCERO = T_APB.ID_TERCERO 
							WHERE	T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
									NUDOC_RECAJA= @numtpdoccont),1) 
 
	SET @NITAPB =ISNULL((		SELECT  T_APB.nit_apb   
						FROM	T_RECAJA  
								INNER JOIN T_TERCERO ON T_RECAJA.ID_TERCERO = T_TERCERO.ID_TERCERO 
								INNER JOIN T_APB ON T_TERCERO.ID_TERCERO = T_APB.ID_TERCERO 
						WHERE	T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
								NUDOC_RECAJA= @numtpdoccont),(SELECT IDEN_EMP FROM T_EMP)) 
END 
 
 
 
set @tpdoccruce = ISNULL(( 
		SELECT T_FACPAC_CONT.TP_DOC_CONT 
		FROM T_FACPAC_CONT , T_RECAJA  
		WHERE T_FACPAC_CONT.NU_FACPAC_CONT=T_RECAJA.NU_FACPAC_RECAJA  
		AND T_FACPAC_CONT.ID_UNEG_FPA_CONT =T_RECAJA.ID_UNEG	 
		and NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg 
	),@tpdocumcont)  
 
set @numtpdoccruce = ISNULL(( 
		SELECT T_FACPAC_CONT.NU_DOC_CONT 
		FROM T_FACPAC_CONT , T_RECAJA 
		WHERE T_FACPAC_CONT.NU_FACPAC_CONT=T_RECAJA.NU_FACPAC_RECAJA  
		AND T_FACPAC_CONT.ID_UNEG_FPA_CONT =T_RECAJA.ID_UNEG	 
		and NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg 
	), @numtpdoccont) 
 
 
set @consecdoccruce =ISNULL(( 
		SELECT T_FACPAC_CONT.CONS_DOC_CONT 
		FROM T_FACPAC_CONT , T_RECAJA 
		WHERE T_FACPAC_CONT.NU_FACPAC_CONT=T_RECAJA.NU_FACPAC_RECAJA  
		AND T_FACPAC_CONT.ID_UNEG_FPA_CONT =T_RECAJA.ID_UNEG	 
		and NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg 
	),@consecdoccon)  
 
 
	INSERT INTO @TEMPTABLE 
	select @iduneg, 
	@tpdocumcont AS TDOC_RC_UNEG, 
	@consecdoccon AS NU_RECAJA, 
	@numtpdoccont AS DOC_RC_UNEG, 
	--	ISNULL(T_FORMAPAGO.CTA_CONTABLE,'N.P. (99999)') AS CTA_CTASFRMPAGO, 
	ISNULL(CTA_CONTABLE,'N.P. (99999)') AS CTA_CTASFRMPAGO, 
	( 
		CASE  
			WHEN  @IDTERCERO = 0 THEN 	(SELECT T_PACIENTES.TP_ID_PCTE 
											FROM T_PACIENTES  
											WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE) 
			ELSE 
			'' 
		END	 
	) AS TP_IDEPCTE_MOVCONT, 
	( 
		CASE  
			WHEN @IDTERCERO = 0 THEN (select  t_sucursal_apb.CD_ALT_SUC  
										from t_sucursal_apb  
										inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
										where t_convenios.id_conv IN 
											 (SELECT t_recaja.ID_CONV_RECAJA  
													FROM T_RECAJA  
												WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg)) 
			ELSE 
				'' 
		END  
	) AS CD_ALT_SUC, 
	( 
		CASE  
			WHEN @IDTERCERO = 0 THEN (	SELECT T_PACIENTES.NUM_ID_PCTE 
										FROM T_PACIENTES  
										WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE ) 
		ELSE 
			'N.P. (99999)' 
		END 
	) AS IDENT_PCTE_MOVCONT, 
	NOM_FORMA_DE_PAGO, 
	T_RECAJA_FRMPAGO.VL_PAGO, 
	'D', 
	'0', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	@CODALTUNEG, 
	'', 
	'', 
	@TPIDAPB AS TIPO_DOC_APB, 
	@NITAPB AS nit_apb, 
	@tpdoccruce AS TDOC_FPCTE_UNEG, 
	@numtpdoccruce AS DOC_FPCTE_UNEG, 
	@consecdoccruce AS cons_cont_facpac, 
	'1', 
	T_RECAJA.FECH_RECAJA, 
	'', 
	0, 
	0,	 
	0, 
	NULL, 
	NULL 
	FROM T_RECAJA 
	inner join T_RECAJA_FRMPAGO on T_RECAJA_FRMPAGO.NU_RECA_PAGO = T_RECAJA.NU_RECAJA and T_RECAJA_FRMPAGO.ID_UNEG = T_RECAJA.ID_UNEG  
	INNER JOIN T_FORMAPAGO ON T_RECAJA_FRMPAGO.ID_FRM_PAGO = T_FORMAPAGO.ID_FRMPAGO 
	--INNER JOIN T_CTASXFORMAPAGO ON T_CTASXFORMAPAGO.ID_UNEG_CTASFRMPAGO = T_RECAJA_FRMPAGO.ID_UNEG  
	--		AND T_CTASXFORMAPAGO.ID_FRMPAG_CTASFRMPAGO = T_RECAJA_FRMPAGO.ID_FRM_PAGO 
	 WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
	NUDOC_RECAJA= @numtpdoccont 
 
/*************************************************************************** 
AHORA HAGO LOS CARGUES DE LOS RECAUDOS TENIENDO EN CUENTA LOS SIGUIENTES CUIDADOS 
1. sI ES PARTICULAR EL DESCUENTO ES CERO 
2. SI NO ES PARTICULAR DEBE TENER UNA FACTURA ASOCIADA. SI NO LA TIENE EL VALOR DEL DESCUENTO ES CERO 
(PORQUE ES UN ANTICIPO O UNA MULTA) 
3. SI NO ES PARTICULAR Y TIENE UNA FACTURA ASOCIADA, NO DEBEN HABER MAS RECIUBOS DE CAJA PARA ESA FACTURA, UA QUE EL  
PRIMERO FUE EL QUE MOVIO EL DESCUENTO 
 
DADAS ESTAS VALIDACIONES QUE DEPENDEN DE OTROS RECIBOS DE CAJA, NO SE PUEDE HACER UNA 
ACTUALIZACION EN BATCH DE LOS DOCUMENTOS. SE DEBE HACER UNO A UNO 
 
 
 
GENERO CONCEPTO POR RECAUDO 
**************************************************************************/ 
 
	INSERT INTO @TEMPTABLE 
	select @iduneg, 
	@tpdocumcont AS TDOC_RC_UNEG, 
	@consecdoccon AS NU_RECAJA, 
	@numtpdoccont AS DOC_RC_UNEG, 
	CASE WHEN T_RECAJA.TIPO_RECAJA = '2' THEN 
		--MUEVE CUENTA DE ANTICIPOS 
		(select T_UNID_NEGOC.CTA_ANTPCTE_UNEG FROM T_UNID_NEGOC WHERE T_RECAJA.ID_UNEG = T_UNID_NEGOC.ID_UNEG) 
	WHEN T_RECAJA.TIPO_RECAJA = '4' THEN 
		--MUEVE CUENTA DE OTROS INGRESOS 
		(select T_UNID_NEGOC.CTA_COMIS_UNEG FROM T_UNID_NEGOC WHERE T_RECAJA.ID_UNEG = T_UNID_NEGOC.ID_UNEG) 
	WHEN T_RECAJA.TIPO_RECAJA = '6' THEN 
		--MUEVE CUENTA DE CONCEPTOS NO OPERACIONALES 
		ISNULL((SELECT CTA_CONTABLE  
			FROM T_CONCEPTOS_NO_OPER WHERE T_RECAJAXCTO_NOPER.ID_CONCEPTO = T_CONCEPTOS_NO_OPER.ID_CONCEPTO 
		 ),'N.P. (99999)') 
	WHEN T_RECAJA.TIPO_RECAJA = '8' THEN 
		--MUEVE CUENTA DEBITO DE CONCEPTOS NO OPERACIONALES 
		ISNULL((SELECT CTA_DEUDORA 
				 FROM T_CONCEPTOS_NO_OPER  
					WHERE T_FACNOPERXCONCEP.ID_CONCEPTO = T_CONCEPTOS_NO_OPER.ID_CONCEPTO 
				  ),'N.P. (99999)') 
	ELSE 
		( 
		ISNULL((SELECT  CTA_RECAU_CONV  FROM T_CONVENIOS WHERE T_CONVENIOS.ID_CONV IN 
				 (SELECT t_recaja.ID_CONV_RECAJA  
						FROM T_RECAJA  
					WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg)),'N.P. (99999)') 
		) 
	END AS CTA_RECAUDO, 
	( 
		CASE  
			WHEN  @IDTERCERO = 0 THEN 	(SELECT T_PACIENTES.TP_ID_PCTE 
											FROM T_PACIENTES  
											WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE) 
			ELSE 
			'' 
		END	 
	) AS TP_IDEPCTE_MOVCONT, 
	( 
		CASE  
			WHEN  @IDTERCERO = 0 THEN (select  t_sucursal_apb.CD_ALT_SUC  
												from t_sucursal_apb  
												inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
												where t_convenios.id_conv IN 
													 (SELECT t_recaja.ID_CONV_RECAJA  
															FROM T_RECAJA  
														WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg)) 
			ELSE 
				'' 
		END	 
	) AS CD_ALT_SUC, 
	( 
		CASE  
			WHEN @IDTERCERO = 0 THEN (	SELECT T_PACIENTES.NUM_ID_PCTE 
										FROM T_PACIENTES  
										WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE ) 
		ELSE 
			'N.P. (99999)' 
		END 
	) AS IDENT_PCTE_MOVCONT, 
	'RECAUDO', 
	(CASE  
		WHEN T_RECAJA.TIPO_RECAJA = '6' THEN 
			T_RECAJAXCTO_NOPER.VALOR_TOTAL 
		WHEN T_RECAJA.TIPO_RECAJA = '8' THEN 
			T_FACNOPERXCONCEP.VALOR_TOTAL_CONXFAC  
		ELSE 
			@DESCUENTO + @VLR 
	END), 
	'C', 
	'0', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	@CODALTUNEG, 
	'', 
	ISNULL((SELECT DISTINCT T_AREA.COD_ALTER_AREA  
			  FROM T_AREA 
				INNER JOIN T_CC ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
				INNER JOIN T_APERTURA_CAJA ON T_APERTURA_CAJA.ID_UBICACION = T_CC.ID_CC 
				INNER JOIN T_DOCXAPERTURA ON T_DOCXAPERTURA.ID_APERTURA = T_APERTURA_CAJA.ID_APERTURA 
					AND T_RECAJA.NU_RECAJA = T_DOCXAPERTURA.CONSCONT_DOCXAPERTURA 
					AND T_RECAJA.NUDOC_RECAJA = T_DOCXAPERTURA.NUMCONT_DOCXAPERTURA 
					AND T_RECAJA.TPDOC_RECAJA = T_DOCXAPERTURA.TPCONT_DOCXAPERTURA 
			WHERE T_RECAJA.NU_RECAJA = @consecdoccon 
				AND T_RECAJA.ID_UNEG = @iduneg),''), 
	@TPIDAPB AS TIPO_DOC_APB, 
	@NITAPB AS nit_apb, 
		@tpdoccruce AS TDOC_FPCTE_UNEG, 
	@numtpdoccruce AS DOC_FPCTE_UNEG, 
	@consecdoccruce AS cons_cont_facpac, 
	'1', 
	T_RECAJA.FECH_RECAJA, 
	'', 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_RECAJA 
		LEFT JOIN T_RECAJAXCTO_NOPER ON T_RECAJA.NU_RECAJA= T_RECAJAXCTO_NOPER.NU_RECAJA 
				AND T_RECAJA.ID_UNEG= T_RECAJAXCTO_NOPER.ID_UNEG 
		LEFT JOIN T_FACNOPERXCONCEP ON T_FACNOPERXCONCEP.NU_NOOPER = T_RECAJA.NU_FACPAC_RECAJA 
			AND T_RECAJA.ID_UNEG=T_FACNOPERXCONCEP.ID_UNEG_NOOPER  
	 WHERE T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
	NUDOC_RECAJA= @numtpdoccont 
-- 
--/***************************************************************** 
--GENERA DESCUENTOS 
--*****************************************************************/ 
--	 
	INSERT INTO @TEMPTABLE 
	select @iduneg, 
	@tpdocumcont AS TDOC_RC_UNEG, 
	@consecdoccon AS NU_RECAJA, 
	@numtpdoccont AS DOC_RC_UNEG, 
	ISNULL((SELECT  CTA_DESC_CONV  FROM T_CONVENIOS WHERE T_CONVENIOS.ID_CONV IN 
			 (SELECT t_recaja.ID_CONV_RECAJA  
					FROM T_RECAJA  
				WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg)),'N.P. (99999)') AS CTA_RECAUDO, 
	( 
		CASE  
			WHEN  @IDTERCERO = 0 THEN 	(SELECT T_PACIENTES.TP_ID_PCTE 
											FROM T_PACIENTES  
											WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE) 
			ELSE 
			'' 
		END	 
	) AS TP_IDEPCTE_MOVCONT, 
	( 
		CASE  
			WHEN  @IDTERCERO = 0 THEN (select  t_sucursal_apb.CD_ALT_SUC  
												from t_sucursal_apb  
												inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
												where t_convenios.id_conv IN 
													 (SELECT t_recaja.ID_CONV_RECAJA  
															FROM T_RECAJA  
														WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg)) 
			ELSE 
				'' 
		END	 
	) AS CD_ALT_SUC, 
	( 
		CASE  
			WHEN @IDTERCERO = 0 THEN (	SELECT T_PACIENTES.NUM_ID_PCTE 
										FROM T_PACIENTES  
										WHERE T_RECAJA.ID_PCTE=T_PACIENTES.ID_PCTE ) 
		ELSE 
			'N.P. (99999)' 
		END 
	) AS IDENT_PCTE_MOVCONT, 
	'DESCUENTOS', 
	@DESCUENTO , 
	'D', 
	'0', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	'', 
	@CODALTUNEG, 
	'', 
	'', 
	@TPIDAPB AS TIPO_DOC_APB, 
	@NITAPB AS nit_apb, 
	@tpdoccruce AS TDOC_FPCTE_UNEG, 
	@numtpdoccruce AS DOC_FPCTE_UNEG, 
	@consecdoccruce AS cons_cont_facpac, 
	'1', 
	T_RECAJA.FECH_RECAJA, 
	'', 
	0,	 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_RECAJA 
	 WHERE T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
	NUDOC_RECAJA= @numtpdoccont 
 
-- 
--/********AHORA AGREGAMOS EL DETALLE CONTABLE DE LA LEGALIZACION DE  ANTICIPOS**********/ 
--/*SOLO SE LEGALIZA SI ES EL PRIMER ABONO A REALIZAR*/ 
DECLARE @NUMABONOS INT 
DECLARE @PRIMRECAJA BIGINT 
 
SET @NUMABONOS = (SELECT COUNT(T_RECAJA.NU_RECAJA)FROM T_RECAJA WHERE  
		(T_RECAJA.TIPO_RECAJA = '1' OR  T_RECAJA.TIPO_RECAJA = '5')AND 
		T_RECAJA.NU_RECAJA <> @consecdoccon AND 
		T_RECAJA.ID_UNEG = @iduneg AND 
		T_RECAJA.NU_FACPAC_RECAJA IN 
		(SELECT T_FAC_PAC.NU_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccruce 
				AND TP_DOC_CONT=@tpdoccruce AND NU_DOC_CONT=@numtpdoccruce 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
	) 
 
SET @PRIMRECAJA = (SELECT TOP 1 T_RECAJA.NU_RECAJA FROM T_RECAJA WHERE  
		(T_RECAJA.TIPO_RECAJA = '1' OR  T_RECAJA.TIPO_RECAJA = '5')AND 
		T_RECAJA.ID_UNEG = @iduneg AND 
		T_RECAJA.NU_FACPAC_RECAJA IN 
		(SELECT T_FAC_PAC.NU_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccruce 
				AND TP_DOC_CONT=@tpdoccruce AND NU_DOC_CONT=@numtpdoccruce 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
	) 
/*LEGALIZO EL ANTICIPO SI ESTE RECIBO CORRESPONDE AL PRIMER RECIBO GENERADO (VALIDACION GENERADA PARA LA RECONSTRUCCION)*/ 
 
IF @NUMABONOS < '1' OR  @PRIMRECAJA = @consecdoccon 
BEGIN 
DECLARE @SUMANTIC FLOAT 
 
	SET @SUMANTIC = ( 
		SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
		T_RECAJA.TIPO_RECAJA = '2' AND 
		T_RECAJA.NU_RECAJA <> @consecdoccon AND 
		T_RECAJA.ID_UNEG = @iduneg AND 
		T_RECAJA.NU_FACPAC_RECAJA IN 
		(SELECT T_FAC_PAC.NU_FACPAC	 
					FROM  T_FAC_PAC  
					LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
							AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					WHERE T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccruce 
					AND TP_DOC_CONT=@tpdoccruce AND NU_DOC_CONT=@numtpdoccruce 
					AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
	 
	IF @SUMANTIC IS NOT NULL  
	BEGIN 
		IF  @SUMANTIC <>0  
		BEGIN 
			INSERT INTO @TEMPTABLE 
			SELECT * FROM FN_GENERARDETCONTFACPACANTICIPOS(@iduneg,	@tpdoccruce ,@numtpdoccruce ,@consecdoccruce ,@tpdocumcont ,@numtpdoccont, @consecdoccon) 
		END 
	END 
END 
 
 
 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_cdc_get_net_changes_ ... ]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_cdc_get_net_changes_ ... ];
GO

	create function cdc.[fn_cdc_get_net_changes_ ... ](
		@from_lns binary(10),
		@to_lsn binary(10),
		@row_filter_options nvarchar(30)
	)
	returns table
	return	
		select 0 as 'col' 
GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacapb_Capit_Det]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacapb_Capit_Det];
GO
CREATE FUNCTION [dbo].[fn_generardetcontfacapb_Capit_Det] 
 
( 
	@IDUNEG int, 
	@TPDOCCONT nvarchar(3) = NULL, 
	@NUMTPDOC smallint = NULL, 
	@CONSCONT bigint = NULL 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
AS 
 
BEGIN 
 
DECLARE @PORCENTAJECOMISION FLOAT 
DECLARE @CXC NVARCHAR(20) 
DECLARE @CUENTACOMISIONES NVARCHAR(20) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAFACTURA DATETIME 
DECLARE @FECHAVENCIMIENTO DATETIME 
DECLARE @VALORCTAAPB FLOAT 
DECLARE @SUMAINGRESOS FLOAT 
DECLARE @SUMARECAUDO FLOAT 
DECLARE @CTAGANANCIA NVARCHAR(20) 
DECLARE @CTAPERDIDA NVARCHAR(20) 
DECLARE @CTADEFGANPERD NVARCHAR(20) 
DECLARE @NATURGANPERD CHAR(1) 
DECLARE @VALORGANACIAPERDIDA FLOAT 
DECLARE @IDCONV BIGINT 
DECLARE @CODALTCC NVARCHAR(20) 
 
SET @CODALTCC = ISNULL((SELECT  COD_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @IDUNEG),'') 
 
SET @IDCONV = (SELECT TOP 1 T_CONVENIOS.ID_CONV  
				FROM T_FAC_APB 
					INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
						AND	T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
					INNER JOIN T_CONVENIOS ON T_CONVENIOS.ID_CONV = T_FAC_APB.ID_CONV  
				WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT  
					AND T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC  
					AND T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT  
					AND T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG) 
 
SET @CTAGANANCIA = ISNULL((SELECT TOP 1  T_CONVENIOS.CTA_GACAP_CONV  FROM T_CONVENIOS WHERE ID_CONV = @IDCONV),'') 
 
 
SET @CTAPERDIDA = ISNULL((SELECT TOP 1  T_CONVENIOS.CTA_PERCAP_CONV  FROM T_CONVENIOS WHERE ID_CONV = @IDCONV),'') 
 
 
SET @SUMAINGRESOS = isnull((SELECT SUM(VALOR_MOVCONT) 
						FROM T_DETCONTABLE_TMP 
						INNER JOIN T_DOCUM_CONTABLE_TMP ON T_DOCUM_CONTABLE_TMP.ID_MOVCONT = T_DETCONTABLE_TMP.ID_MOVCONT 
						WHERE EXISTS 
								( 
									SELECT  NU_FACPAC_FACPACXFACAPB FROM T_FAC_APB 
									INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
											AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
									INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
											AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
									WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
										T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
										T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
										T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
										AND T_DOCUM_CONTABLE_TMP.NU_DOC_INTERNO  = T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB 
										AND T_DOCUM_CONTABLE_TMP.ID_UNEG_CONT = T_FACPACXFACAPB.ID_UNEG_FACPAC  
								) 
						--AND ID_UNEG_CONT = @IDUNEG 
						AND T_DETCONTABLE_TMP.CARACTERIZACION_MOVCONT = '1'),0) 
 
SET @SUMARECAUDO = ISNULL((SELECT DISTINCT SUM(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
						FROM T_FAC_APB 
							INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
									AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
							INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
									AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
							INNER JOIN T_FAC_PAC ON T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC  
								AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC  
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
								T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
								T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
								T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
						GROUP BY ID_CONV_FACPAC 
					),0) 
 
SET @FECHAFACTURA = (SELECT TOP 1  FECH_CONT_FACAPB FROM T_FAC_APB  
						INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
								AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
									T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
									T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
									T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
					) 
 
 
SET @FECHAVENCIMIENTO = (SELECT TOP 1  FECH_CONT_FACAPB  
						 FROM T_FAC_APB  
							INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
							AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
						 WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
						       T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
							   T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
							   T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
					     ) 
 
 
SET @PORCENTAJECOMISION =ISNULL((SELECT DISTINCT T_CONVENIOS.COMIS_CRSER_CONV FROM T_CONVENIOS WHERE ID_CONV = @IDCONV),0) 
 
SET @VALORCTAAPB = ISNULL((SELECT TOP 1   VALNET_APB_FACAPB  
						FROM T_FAC_APB 
							INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
							AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
						      T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
							  T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
							  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
					),0) 
 
SET @CXC = (SELECT DISTINCT T_CONVENIOS.CTA_CXCANTI_CONV  FROM T_CONVENIOS WHERE ID_CONV = @IDCONV) 
SET @CUENTACOMISIONES = (SELECT CTA_COMIS_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @IDUNEG) 
 
 
SET @TPIDAPB =ISNULL( (SELECT TOP 1 T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE ID_CONV = @IDCONV 
						 ),'') 
SET @NITAPB =ISNULL((SELECT TOP 1 T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE ID_CONV = @IDCONV 
		),'') 
 
 
/*movemos los ingresos detallados*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC , CTA_MOVCONT, 
	'', SUC_MOVCONT, '', DESCRIP_MOVCONT, SUM(VALOR_MOVCONT), 
	NATU_MOVCONT, SUM(VL_BASE_MOVCONT), ID_CC_MOVCONT, ID_BODEGA_MOVCONT, CODAL_INV_MOVCONT, 
	CANT_INV_MOVCONT, CODALT_DEP_MOVCONT, CODALT_BOD_MOVCONT, CODALT_UBI_MOVCONT,CODALT_CC_MOVCONT, 
	ID_AREA_MOVCONT, CODALT_SCC_MOVCONT, TP_IDTER_MOVCONT, IDENT_TER_MOVCONT, @TPDOCCONT, 
	@NUMTPDOC, @CONSCONT, VCT_CON_CAR_MOVCONT, @FECHAVENCIMIENTO, NOM_TERC_MOVCONT, 
	CONCEPTO_NOM_MOVCONT, VARIABLE_ACUM_MOVCONT, NROQUIN_ACUM_MOVCONT,NULL,NULL 
FROM T_DETCONTABLE_TMP 
	INNER JOIN T_DOCUM_CONTABLE_TMP ON T_DOCUM_CONTABLE_TMP.ID_MOVCONT = T_DETCONTABLE_TMP.ID_MOVCONT 
WHERE EXISTS 
( 
	SELECT  NU_FACPAC_FACPACXFACAPB FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
			AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
			AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
	WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
		AND T_DOCUM_CONTABLE_TMP.NU_DOC_INTERNO  = T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB 
		AND T_DOCUM_CONTABLE_TMP.ID_UNEG_CONT = T_FACPACXFACAPB.ID_UNEG_FACPAC  
) 
--AND ID_UNEG_CONT = @IDUNEG 
AND T_DETCONTABLE_TMP.CARACTERIZACION_MOVCONT = '1' 
GROUP BY CTA_MOVCONT, 
	 SUC_MOVCONT, DESCRIP_MOVCONT, VALOR_MOVCONT, 
	NATU_MOVCONT, VL_BASE_MOVCONT, ID_CC_MOVCONT, ID_BODEGA_MOVCONT, CODAL_INV_MOVCONT, 
	CANT_INV_MOVCONT, CODALT_DEP_MOVCONT, CODALT_BOD_MOVCONT, CODALT_UBI_MOVCONT,CODALT_CC_MOVCONT, 
	ID_AREA_MOVCONT, CODALT_SCC_MOVCONT, TP_IDTER_MOVCONT, IDENT_TER_MOVCONT, VCT_CON_CAR_MOVCONT,  NOM_TERC_MOVCONT, 
	CONCEPTO_NOM_MOVCONT, VARIABLE_ACUM_MOVCONT, NROQUIN_ACUM_MOVCONT 
 
 
/*movemos los RECAUDOS A FAVOR DE TERCEROS*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
( 
	SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
			''  
		ELSE  
			CTA_RECAU_CONV  
		END  
	FROM T_CONVENIOS  
	WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
) AS CTA_CUOTA_RECUP, 
'', '', '', 'CUOTA RECUPERACION', SUM(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC) , 
'D', 0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
			AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
			AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
	INNER JOIN T_FAC_PAC ON  
		T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC  
		AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC  
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
GROUP BY ID_CONV_FACPAC 
 
/*movemos las comisiones calculadas con respecto a la totalidad de Recaudos a Favor de Terceros*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
	@CUENTACOMISIONES, '', '', '', 'COMISIONES', SUM(T_FAC_PAC.VAL_COM_FACPAC) , 
	'C', 0, 0, 0, '', 
	'', '', '', '',@CODALTCC, 
	'', '',  
	@TPIDAPB, @NITAPB, 
	@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
			AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
			AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
	INNER JOIN T_FAC_PAC ON  
		T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC  
		AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC  
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
GROUP BY ID_CONV_FACPAC 
 
 
/*AHORA CALCULAMOS LA CUENTA POR COBRAR*/ 
INSERT INTO @DETALLECONTABLE 
VALUES( 
@IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
@CXC, 
'', '', '', 'CUENTA POR COBRAR',@VALORCTAAPB , 
'D', 0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
) 
 
/*AHORA CONTABILIZAMOS LA GANANCIA O PERDIDA POR CAPITACION*/ 
 
SET @VALORGANACIAPERDIDA = @SUMAINGRESOS + (@SUMARECAUDO * @PORCENTAJECOMISION/100) - @SUMARECAUDO  
 
IF @VALORGANACIAPERDIDA < @VALORCTAAPB  
BEGIN 
/*MUEVE GANANCIA*/	 
	SET @CTADEFGANPERD = @CTAGANANCIA 
	SET @NATURGANPERD = 'C' 
END 
ELSE 
BEGIN/*MUEVE PERDIDA*/ 
	SET @CTADEFGANPERD = @CTAPERDIDA 
	SET @NATURGANPERD = 'D' 
END 
 
INSERT INTO @DETALLECONTABLE 
VALUES( 
@IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
@CTADEFGANPERD, 
'', '', '', 'GANANCIA O PERDIDA CAPITACION', ABS(ABS(@VALORGANACIAPERDIDA) - @VALORCTAAPB), 
@NATURGANPERD, 0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
) 
--RETURN  
 
 
/*movemos el detalle credito del cree*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
T_IMP_ESPXCONVENIO.CUENTA_CR, '', '', '', 
CAST(T_IMP_ESPEC.nombre_imp AS NVARCHAR(255)) AS DESCRIP_MOVCONT, 
CAST(T_CXC_IMPUESTO.Valor AS DECIMAL (18,2)) AS VALOR_MOVCONT, 
CAST('C' as NVARCHAR(1)) AS NATU_MOVCONT, 
0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_CUENTASXCOBRAR ON T_FAC_APB.cons_cont_facapb = T_CUENTASXCOBRAR.CONS_CONT and T_FAC_APB.NU_FACAPB = T_CUENTASXCOBRAR.COD_INT_CONT 
									and T_CUENTASXCOBRAR.TP_DOC='2'  
	INNER JOIN T_CXC_IMPUESTO ON T_CUENTASXCOBRAR.id_cxc = T_CXC_IMPUESTO.id_cxc 
	INNER JOIN T_IMP_ESPXCONVENIO ON T_FAC_APB.ID_CONV = T_IMP_ESPXCONVENIO.ID_CONVENIO 
	INNER JOIN T_IMP_ESPEC ON T_IMP_ESPXCONVENIO.ID_IMP = T_IMP_ESPEC.id_imp 
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
--GROUP BY T_FAC_APB.ID_CONV 
GROUP BY T_FAC_APB.FECH_FACAPB, 
	T_IMP_ESPXCONVENIO.CUENTA_CR, 
	T_IMP_ESPEC.nombre_imp,T_CXC_IMPUESTO.Valor 
 
 
 
/*movemos el detalle debito del cree*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
T_IMP_ESPXCONVENIO.CUENTA_DB, '', '', '', 
CAST(T_IMP_ESPEC.nombre_imp AS NVARCHAR(255)) AS DESCRIP_MOVCONT, 
CAST(T_CXC_IMPUESTO.Valor AS DECIMAL (18,2)) AS VALOR_MOVCONT, 
CAST('D' as NVARCHAR(1)) AS NATU_MOVCONT, 
0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_CUENTASXCOBRAR ON T_FAC_APB.cons_cont_facapb = T_CUENTASXCOBRAR.CONS_CONT and T_FAC_APB.NU_FACAPB = T_CUENTASXCOBRAR.COD_INT_CONT 
									and T_CUENTASXCOBRAR.TP_DOC='2'  
	INNER JOIN T_CXC_IMPUESTO ON T_CUENTASXCOBRAR.id_cxc = T_CXC_IMPUESTO.id_cxc 
	INNER JOIN T_IMP_ESPXCONVENIO ON T_FAC_APB.ID_CONV = T_IMP_ESPXCONVENIO.ID_CONVENIO 
	INNER JOIN T_IMP_ESPEC ON T_IMP_ESPXCONVENIO.ID_IMP = T_IMP_ESPEC.id_imp 
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
--GROUP BY T_FAC_APB.ID_CONV 
GROUP BY T_FAC_APB.FECH_FACAPB, 
	T_IMP_ESPXCONVENIO.CUENTA_DB, 
	T_IMP_ESPEC.nombre_imp,T_CXC_IMPUESTO.Valor 
 
 
RETURN  
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacapb_Capit_Unif]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacapb_Capit_Unif];
GO
CREATE FUNCTION [dbo].[fn_generardetcontfacapb_Capit_Unif] 
 
( 
	@IDUNEG int, 
	@TPDOCCONT nvarchar(3) = NULL, 
	@NUMTPDOC smallint = NULL, 
	@CONSCONT bigint = NULL 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
AS 
 
BEGIN 
 
DECLARE @PORCENTAJECOMISION FLOAT 
DECLARE @CXC NVARCHAR(20) 
DECLARE @CUENTACOMISIONES NVARCHAR(20) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAFACTURA DATETIME 
DECLARE @FECHAVENCIMIENTO DATETIME 
DECLARE @VALORCTAAPB FLOAT 
DECLARE @SUMAINGRESOS FLOAT 
DECLARE @SUMARECAUDO FLOAT 
DECLARE @IDDEP NVARCHAR(5) 
DECLARE @IDAREA NVARCHAR(5) 
DECLARE @CODALTAREA NVARCHAR(20) 
DECLARE @CODALTCC NVARCHAR(20) 
DECLARE @CODALTDEP NVARCHAR(10) 
DECLARE @CTAINGRESOS NVARCHAR(20) 
DECLARE @IDCONV BIGINT 
DECLARE @NATURINGRESOS CHAR(1) 
DECLARE @IDSUCURSAL NVARCHAR(20) 
 
SET @IDCONV = (SELECT DISTINCT T_CONVENIOS.ID_CONV  
				FROM T_FAC_APB 
					INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
						AND	T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
					INNER JOIN T_CONVENIOS ON T_CONVENIOS.ID_CONV = T_FAC_APB.ID_CONV  
				WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT  
					AND T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC  
					AND T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT  
					AND T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG) 
 
SET @IDSUCURSAL = ISNULL((SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV = @IDCONV),'') 
 
SET @CTAINGRESOS = ISNULL((SELECT CUENTA_CON_CONVXUNEG FROM T_CONVXUNEG WHERE ID_UNEG_CUNEG = @IDUNEG AND  ID_CONV_UNEG=@IDCONV  ),'') 
 
SET @CODALTDEP = ISNULL((SELECT COD_ALTER_CC FROM T_CONVXUNEG  
					INNER JOIN T_CC ON T_CC.ID_CC =  T_CONVXUNEG.ID_CC_CONVXUNEG 
					WHERE ID_UNEG_CUNEG = @IDUNEG AND  ID_CONV_UNEG=@IDCONV  ),'') 
 
SET @IDDEP = (SELECT ID_CC FROM T_CONVXUNEG  
					INNER JOIN T_CC ON T_CC.ID_CC =  T_CONVXUNEG.ID_CC_CONVXUNEG 
					WHERE ID_UNEG_CUNEG = @IDUNEG AND  ID_CONV_UNEG=@IDCONV  ) 
IF @IDDEP IS NULL 
BEGIN 
	SET @IDDEP = '' 
	SET @IDAREA = '' 
	SET @CODALTAREA = '' 
	 
 
END 
ELSE 
BEGIN 
	SET @IDAREA = ISNULL((SELECT ID_AREA FROM T_CC INNER JOIN T_AREA ON T_AREA.ID_AREA= T_CC.ID_AREA_CC WHERE ID_CC = @IDDEP),'') 
	SET @CODALTAREA =ISNULL((SELECT COD_ALTER_AREA FROM T_CC INNER JOIN T_AREA ON T_AREA.ID_AREA= T_CC.ID_AREA_CC WHERE ID_CC = @IDDEP),'') 
END 
 
SET @CODALTCC = ISNULL((SELECT  COD_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @IDUNEG),'') 
 
SET @SUMARECAUDO = ISNULL((SELECT DISTINCT SUM(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
						FROM T_FAC_APB 
							INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
									AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
							INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
									AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
							INNER JOIN T_FAC_PAC ON T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC  
								AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC  
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
								T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
								T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
								T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
						GROUP BY ID_CONV_FACPAC 
					),0) 
 
SET @FECHAFACTURA = (SELECT  FECH_CONT_FACAPB FROM T_FAC_APB  
						INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
								AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
									T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
									T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
									T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
					) 
 
 
SET @FECHAVENCIMIENTO = (SELECT  FECH_CONT_FACAPB FROM T_FAC_APB  
						INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
								AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
						WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
									T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
									T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
									T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
					) 
 
 
SET @PORCENTAJECOMISION = ISNULL((SELECT DISTINCT T_CONVENIOS.COMIS_CRSER_CONV  FROM T_CONVENIOS WHERE ID_CONV = @IDCONV),0) 
								 
 
SET @VALORCTAAPB = ISNULL(( 
							SELECT DISTINCT  VALNET_APB_FACAPB FROM T_FAC_APB 
								INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
								AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
								WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
									T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
									T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
									T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
							),0) 
 
SET @CXC = ISNULL((SELECT DISTINCT T_CONVENIOS.CTA_CXCANTI_CONV FROM T_CONVENIOS WHERE ID_CONV = @IDCONV),'') 
 
SET @CUENTACOMISIONES = ISNULL((SELECT CTA_COMIS_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @IDUNEG),'') 
 
 
SET @TPIDAPB = ISNULL((SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE ID_CONV = @IDCONV 
				),'') 
SET @NITAPB =ISNULL((SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE ID_CONV = @IDCONV 
				),'') 
 
SET @SUMAINGRESOS = (@VALORCTAAPB + @SUMARECAUDO - @SUMARECAUDO*@PORCENTAJECOMISION	/100) 
IF @SUMAINGRESOS>=0 
	SET @NATURINGRESOS= 'C' 
ELSE 
	SET @NATURINGRESOS ='D' 
 
/*movemos los ingresos detallados*/ 
INSERT INTO @DETALLECONTABLE 
VALUES 
( 
@IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC , @CTAINGRESOS, 
'', @IDSUCURSAL, '', 'INGRESOS UNIFICADOS', @SUMAINGRESOS, 
@NATURINGRESOS, 0, @IDDEP, '', '', 
'', @CODALTDEP, '', '',@CODALTCC, 
@IDAREA, @CODALTAREA, @TPIDAPB, @NITAPB, @TPDOCCONT, 
@NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL) 
 
/*movemos los RECAUDOS A FAVOR DE TERCEROS*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
( 
	SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
			''  
		ELSE  
			CTA_RECAU_CONV  
		END 	FROM T_CONVENIOS  
	WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
) AS CTA_CUOTA_RECUP, 
'', '', '', 'CUOTA RECUPERACION', SUM(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC) , 
'D', 0, '', '', '', 
'', '', '', '',@CODALTCC, 
'', '', @TPIDAPB, @NITAPB, @TPDOCCONT, 
@NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
			AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
			AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
	INNER JOIN T_FAC_PAC ON T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC 
		AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC  
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
GROUP BY ID_CONV_FACPAC 
 
 
/*movemos las comisiones calculadas con respecto a la totalidad de Recaudos a Favor de Terceros*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
@CUENTACOMISIONES, '', '', '', 'COMISIONES', SUM(T_FAC_PAC.VAL_COM_FACPAC) , 
'C', 0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT  
			AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_FACPACXFACAPB ON  T_FAC_APB.NU_FACAPB =  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB  
			AND T_FAC_APB.ID_UNEG =  T_FACPACXFACAPB.ID_UNEG 
		INNER JOIN T_FAC_PAC ON T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB= T_FAC_PAC.NU_FACPAC 
			AND T_FAC_PAC.ID_UNEG_FACPAC = T_FACPACXFACAPB.ID_UNEG_FACPAC 
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
GROUP BY ID_CONV_FACPAC 
 
 
/*AHORA CALCULAMOS LA CUENTA POR COBRAR*/ 
INSERT INTO @DETALLECONTABLE 
VALUES( 
@IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
@CXC, 
'', '', '', 'CUENTA POR COBRAR',@VALORCTAAPB , 
'D', 0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
) 
 
 
/*movemos el detalle credito del cree*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
T_IMP_ESPXCONVENIO.CUENTA_CR, '', '', '', 
CAST(T_IMP_ESPEC.nombre_imp AS NVARCHAR(255)) AS DESCRIP_MOVCONT, 
CAST(SUM(T_CXC_IMPUESTO.Valor) AS DECIMAL (18,2)) AS VALOR_MOVCONT, 
CAST('C' as NVARCHAR(1)) AS NATU_MOVCONT, 
0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_CUENTASXCOBRAR ON T_FAC_APB.cons_cont_facapb = T_CUENTASXCOBRAR.CONS_CONT and T_FAC_APB.NU_FACAPB = T_CUENTASXCOBRAR.COD_INT_CONT 
									and T_CUENTASXCOBRAR.TP_DOC='2'  
	INNER JOIN T_CXC_IMPUESTO ON T_CUENTASXCOBRAR.id_cxc = T_CXC_IMPUESTO.id_cxc 
	INNER JOIN T_IMP_ESPXCONVENIO ON T_FAC_APB.ID_CONV = T_IMP_ESPXCONVENIO.ID_CONVENIO 
	INNER JOIN T_IMP_ESPEC ON T_IMP_ESPXCONVENIO.ID_IMP = T_IMP_ESPEC.id_imp 
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
GROUP BY T_FAC_APB.FECH_FACAPB, 
	T_IMP_ESPXCONVENIO.CUENTA_CR, 
	T_IMP_ESPEC.nombre_imp--,T_CXC_IMPUESTO.Valor 
 
/*movemos el detalle debito del cree*/ 
INSERT INTO @DETALLECONTABLE 
SELECT DISTINCT @IDUNEG, @TPDOCCONT , @CONSCONT, @NUMTPDOC ,  
T_IMP_ESPXCONVENIO.CUENTA_DB, '', '', '', 
CAST(T_IMP_ESPEC.nombre_imp AS NVARCHAR(255)) AS DESCRIP_MOVCONT, 
CAST(SUM(T_CXC_IMPUESTO.Valor) AS DECIMAL (18,2)) AS VALOR_MOVCONT, 
CAST('D' as NVARCHAR(1)) AS NATU_MOVCONT, 
0, 0, 0, '', 
'', '', '', '',@CODALTCC, 
'', '',  
@TPIDAPB, @NITAPB, 
@TPDOCCONT , @NUMTPDOC, @CONSCONT, '1', @FECHAVENCIMIENTO, '',0,0,0,NULL,NULL 
FROM T_FAC_APB 
	INNER JOIN T_FACAPB_CONT ON T_FAC_APB.NU_FACAPB =  T_FACAPB_CONT.NU_FACAPB_CONT AND T_FAC_APB.ID_UNEG =  T_FACAPB_CONT.ID_UNEG_FACAPB_CONT 
	INNER JOIN T_CUENTASXCOBRAR ON T_FAC_APB.cons_cont_facapb = T_CUENTASXCOBRAR.CONS_CONT and T_FAC_APB.NU_FACAPB = T_CUENTASXCOBRAR.COD_INT_CONT 
									and T_CUENTASXCOBRAR.TP_DOC='2'  
	INNER JOIN T_CXC_IMPUESTO ON T_CUENTASXCOBRAR.id_cxc = T_CXC_IMPUESTO.id_cxc 
	INNER JOIN T_IMP_ESPXCONVENIO ON T_FAC_APB.ID_CONV = T_IMP_ESPXCONVENIO.ID_CONVENIO 
	INNER JOIN T_IMP_ESPEC ON T_IMP_ESPXCONVENIO.ID_IMP = T_IMP_ESPEC.id_imp 
WHERE T_FACAPB_CONT.TP_DOC_CONT =@TPDOCCONT AND  
		T_FACAPB_CONT.NU_DOC_CONT = @NUMTPDOC AND 
		T_FACAPB_CONT.CONS_DOC_CONT = @CONSCONT AND  
		T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = @IDUNEG 
--GROUP BY T_FAC_APB.ID_CONV 
GROUP BY T_FAC_APB.FECH_FACAPB, 
	T_IMP_ESPXCONVENIO.CUENTA_DB, 
	T_IMP_ESPEC.nombre_imp--,T_CXC_IMPUESTO.Valor 
 
RETURN  
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpac]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpac];
GO
CREATE FUNCTION [dbo].[fn_generardetcontfacpac] 
 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3) = NULL, 
	@numtpdoccont smallint = NULL, 
	@consecdoccon bigint = NULL, 
	@consecint bigint = NULL 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, CONS_INTERNO_DOC BIGINT, CARACTERIZACION_MOVCONT CHAR(1), 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
AS 
BEGIN 
 
/* 
ESTA CONSULTA SE HACE PARA VERIFICAR LAS CUENTAS DE LOS SERVICIOS A ACREDITAR, 
AGRUPADAS POR CONVEPTO DE SERVICIO, DEPENDENCIA, ESPECIALIDAD Y CUENTA CONTABLE 
*/ 
 
DECLARE @TPIDENTPCTE NVARCHAR(2) 
DECLARE @NUMIDPCTE NVARCHAR(20) 
DECLARE @IDSUC NVARCHAR(20) 
DECLARE @CODALTUNEG NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAVCTO DATETIME 
DECLARE @DIASVCTO INTEGER 
DECLARE @VCTO INTEGER 
DECLARE @IDCONV BIGINT 
 
SET @VCTO = 1 /*PORQUE SE DIFIERE A UNA SOLA CUOTA*/ 
 
/*SE HACE LA ASIGNACION DE ACUERDO AL  TIPO DE CONSECUTIVO QUE SE ESTE ENVIANDO. TODOS LOS PARAMETROS SE DEBEN CONSULTAR POR EL CONSECUTIVO INTERN*/ 
 
 
IF @tpdocumcont IS NOT NULL 
BEGIN 
SET @consecint = (	SELECT DISTINCT NU_FACPAC  
					FROM  T_FAC_PAC  
					INNER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccon 
						AND TP_DOC_CONT = @tpdocumcont 
						AND NU_DOC_CONT = @numtpdoccont 
						AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
					) 
END 
SET @IDCONV = (SELECT DISTINCT T_CONVENIOS.ID_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV IN  
				(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
						AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
) 
 
SET @DIASVCTO = (SELECT DISTINCT T_CONVENIOS.DIAS_VCTO_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = @IDCONV 
) 
 
SET  @FECHAVCTO =   (SELECT DISTINCT DATEADD(day,@DIASVCTO,T_FAC_PAC.FECH_FACPAC) 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			)  
 
SET @TPIDENTPCTE= (SELECT  DISTINCT T_PACIENTES.TP_ID_PCTE   
			FROM T_PACIENTES  
			INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
			INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
			INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
						AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
SET @NUMIDPCTE= (SELECT DISTINCT T_PACIENTES.NUM_ID_PCTE 
			FROM T_PACIENTES  
			INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
			INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
			INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
						AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
 
SET @IDSUC = (SELECT DISTINCT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV = @IDCONV 
		) 
 
SET @CODALTUNEG = (SELECT DISTINCT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = (SELECT DISTINCT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV =@IDCONV 
		) 
SET @NITAPB =(SELECT DISTINCT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV =@IDCONV 
		) 
 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg ,isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''), 
CUENTA_CONT, 
@TPIDENTPCTE , @IDSUC ,  @NUMIDPCTE , 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '1', --Quiere Decir que son Ingresos 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpacserv(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint) 
 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''), 
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '1', --Quiere Decir que son Ingresos 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpacmedele(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint) 
 
 
 
/*INFORMACION SOLO DE QX*/ 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg,isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''), 
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '1', --Quiere Decir que son Ingresos 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacqx(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint) 
 
 
 
 
 
/*ESTA CONSULTA DEVUELVE EL VALOR CALCULADO DE LA BASE DE DEVOLUCION DE IVA */ 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''), 
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '2', --Quiere Decir que es IVA 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpaciva(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint) 
 
 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''), 
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '3', --Quiere Decir que son Descuentos 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpacdesc(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint) 
 
 
 
/*ESTA CONSULTA DEVUELVE EL VALOR DE LAS COMISIONES*/ 
 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg,isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''),  
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '4', --Quiere Decir que son Comisiones 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpaccomis(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon ,@consecint) 
 
 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''),  
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '5', --Quiere Decir que son CxC 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpacctapuente(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon ,@consecint) 
 
 
 
/*ESTA CONSULTA DEVUELVE EL VALOR DE LA CUENTA PUENTE*/ 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, isnull(@tpdocumcont,''), 
isnull(@consecdoccon,''),  
isnull(@numtpdoccont,''),  
CUENTA_CONT, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
DESCRIPCION, 
VALOR,  
NATURALEZA, 
VLBASE, 
ID_CC,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
CODALT_DEP, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
ID_AREA, 
CODALT_SCC, 
@TPIDAPB ,  
@NITAPB,  
isnull(@tpdocumcont,''), 
isnull(@numtpdoccont,''), 
isnull(@consecdoccon,''),  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/, 
@consecint, '6', --Quiere Decir que son Recaudos a Favor de Terceros 
0, 
0, 
0, 
null, 
null 
FROM fn_generardetcontfacpaccuotrec(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon ,@consecint) 
 
 
/*AHORA AGREGAMOS EL DETALLE CONTABLE DE LA LEGALIZACION DE  ANTICIPOS*/ 
/* 
DECLARE @SUMANTIC FLOAT 
 
SET @SUMANTIC = ( 
	SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
	T_RECAJA.TIPO_RECAJA = '2' AND 
	T_RECAJA.NU_FACPAC_RECAJA IN 
	(SELECT T_FAC_PAC.NU_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
	) 
 
IF @SUMANTIC IS NOT NULL 
BEGIN 
	IF  @SUMANTIC <>0  
		BEGIN 
		INSERT INTO @DETALLECONTABLE 
		SELECT * FROM FN_GENERARDETCONTFACPACANTICIPOS(@iduneg,	@tpdocumcont, 	@numtpdoccont , @consecdoccon, default, default, default) 
	END 
END 
*/ 
 
 
RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpacanticipos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpacanticipos];
GO
/* 
Esta funcion se crea para hacer mantenimiento en una sola funcion la parte de  
reconstruccion de documentos de facturas paciente y la generación normal  
(en la parte de anticipos) 
*/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpacanticipos] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint, 
	@tpdocumcontlegaliz nvarchar(3) = null, 
	@numtpdoccontlegaliz smallint = null, 
	@consecdocconlegaliz bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
 
as 
BEGIN 
 
declare @sumaanticipos float 
declare @vlrpagapcte float 
declare @descuentos float 
declare @tpconv int 
DECLARE @vlrctaanticipos float 
declare @recaudos float 
 
DECLARE @TPIDENTPCTE NVARCHAR(2) 
DECLARE @NUMIDPCTE NVARCHAR(20) 
DECLARE @IDSUC NVARCHAR(20) 
DECLARE @CODALTUNEG NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAVCTO DATETIME 
DECLARE @DIASVCTO INTEGER 
DECLARE @VCTO INTEGER 
 
 
/*se agregan estos parametros 
	@@tpdocumcontlegaliz nvarchar(3) = null, 
	@numtpdoccontlegaliz smallint = null, 
	@consecdocconlegaliz bigint = null, 
 
porque no siempre se legaliza sobre una factura paciente, sino tambien sobre una devolucion o sobre un 
recibo de caja, entonces el documento que debe quedar como de legalizacion es la 
devolucion o el recaja 
 
*/ 
if @tpdocumcontlegaliz is  null 
begin 
	set @tpdocumcontlegaliz = @tpdocumcont 
end	 
 
if @numtpdoccontlegaliz is  null 
begin 
	set @numtpdoccontlegaliz = @numtpdoccont 
end 
 
if @consecdocconlegaliz is  null 
begin 
	set @consecdocconlegaliz = @consecdoccon 
end 
 
 
 
 
SET @VCTO = 1 /*PORQUE SE DIFIERE A UNA SOLA CUOTA*/ 
 
SET @DIASVCTO = (SELECT T_CONVENIOS.DIAS_VCTO_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV IN  
				(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
) 
 
SET  @FECHAVCTO =   (SELECT DATEADD(day,@DIASVCTO,T_FAC_PAC.FECH_FACPAC) 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			)  
 
SET @TPIDENTPCTE= (SELECT  T_PACIENTES.TP_ID_PCTE   
			FROM T_PACIENTES  
			INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
			INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
			INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
						AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
			WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
			AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
SET @NUMIDPCTE= (SELECT  T_PACIENTES.NUM_ID_PCTE 
			FROM T_PACIENTES  
			INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
			INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
			INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
						AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
			WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
			AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
 
SET @IDSUC = (SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV IN  
			(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = (SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
						 ) 
SET @NITAPB =(SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
 
SET @sumaanticipos =  
	( 
	SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
	T_RECAJA.TIPO_RECAJA = '2' AND 
	T_RECAJA.NU_FACPAC_RECAJA IN 
	(SELECT T_FAC_PAC.NU_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
	) 
 
 
set @tpconv = (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS  
	INNER JOIN T_FAC_PAC ON T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		 AND T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC 
	 WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg)  
/*IF @tpconv= 8 
BEGIN 
	set @vlrpagapcte = 	( 
				SELECT (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC - T_FAC_PAC.VALDES_SUB_FACPAC)	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
				) 
END 
else 
	BEGIN 
*/			set @vlrpagapcte = 	( 
				SELECT (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
				) 
/*	END 
 
 
*/ 
 
set @descuentos = (		SELECT T_FAC_PAC.VALDES_SUB_FACPAC  
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
				WHERE T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
				AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
				) 
 
 
/*ESTA VALIDACION SE REALIZA CON EL FIN DE IDENTIFICAR CUANDO MUEVO DESCUENTOS Y CUANDO NO*/ 
 
if (@sumaanticipos = (@vlrpagapcte-@descuentos)) 
	begin 
/*SE DEBEN DESCONTAR LOS DESCUENTOS PORQUE SE VAN A CONTABILIZAR 
MAS ADELANTE AQUI MISMO 
*/ 
		set @vlrctaanticipos = (@vlrpagapcte-@descuentos) 
		set @recaudos = @vlrpagapcte 
	end 
else 
/* 
NO SE DEBEN DESCONTAR LOS DESCUENTOS YA QUE SE CONTABILIZAN EN LA NOTA CREDITO 
*/ 
	IF (@sumaanticipos > (@vlrpagapcte-@descuentos)) 
	BEGIN 
		set @vlrctaanticipos = @vlrpagapcte 
		set @recaudos = @vlrpagapcte	 
 
	END 
	ELSE 
 
	begin 
		set @vlrctaanticipos = @sumaanticipos 
		set @recaudos = @sumaanticipos 
	end 
 
 
/* 
NO SE DEBEN DESCONTAR LOS DESCUENTOS YA QUE SE CONTABILIZAN EN EL RECIBO DE CAJA 
*/ 
 
 
--MOVER CUENTA ANTICIPOS CON EL VLRCTAANTI 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
( 
	SELECT T_UNID_NEGOC.CTA_ANTPCTE_UNEG FROM T_UNID_NEGOC  
	WHERE T_UNID_NEGOC.ID_UNEG = T_FAC_PAC.ID_UNEG_FACPAC 
) AS CUENTA_ANTICIPOS,  
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
'ANTICIPOS' AS DESC_CTA_DESCUENTOS,  
@vlrctaanticipos AS VALOR,  
'D' AS NATURALEZA, 
'0' AS VLR_BASE,  
'0' AS CODCC_MVTO,   
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
('N.P. (99999)') AS CODALT_CC, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
('0') AS ID_AREA, 
('N.P. (99999)') AS CODALT_AREA, 
@TPIDAPB ,  
@NITAPB,  
@tpdocumcont, 
@numtpdoccont, 
@consecdoccon,   
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
0, 
0, 
0, 
NULL, 
NULL			 
FROM T_FAC_PAC  
LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
where T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
GROUP BY T_FAC_PAC.ID_UNEG_FACPAC 
 
IF @tpconv= 8 
	BEGIN 
	--MOVER CXC CON VLR PAGAR PCTE 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
		( 
			SELECT  CASE WHEN CTA_PUENCXC_CONV='' OR CTA_PUENCXC_CONV IS NULL THEN  
					'N.P. (99999)'  
				ELSE  
					CTA_PUENCXC_CONV  
				END  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
		) AS CUENTA_PUENTE, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		'LEGALIZACION ANTICIPO' AS DESC_CTA_PUENTE,  
		/*SI LOS ANTICIPOS SON MAYORES O IGUALES AL VALOR A PAGAR POR EL PACIENTE, SE DEBE ENVIAR EL VALOR DEL 
		VALOR A PAGAR POR EL PACIENTE . SI NO, SE ENVIA EL VALOR DEL ANTICIPO*/ 
		CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
				ABS(@recaudos) 
			ELSE 
				0 --ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC))) 
			END  
		AS VALOR, 
		 
		CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
				CASE WHEN (@recaudos)>0 THEN 
					'C' 
				ELSE 
					'D' 
				END 
			ELSE 
				--CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC)) > 0 THEN 
					--'D' 
				--ELSE 
					'C' 
				--END 
			END  
		AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'0' AS CODCC_MVTO,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		('N.P. (99999)') AS CODALT_CC, 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG, 		('0') AS ID_AREA, 
		('N.P. (99999)') AS CODALT_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		@tpdocumcont ,  
		@numtpdoccont , 
		@consecdoccon,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
		0, 
		0,	 
		0, 
		NULL, 
		NULL 
		FROM T_FAC_PAC  
		LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
		where T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
		AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		--AND T_MVTOS.IVA_MVTO <>0 
 
	END 
ELSE 
	BEGIN 
	--MOVER RECAUDO A FAVOR DE TERCEROS CON VLR PAGAR PCTE 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
	( 
		SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE  
				CTA_RECAU_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CTA_CUOTA_RECUP, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	'LEGALIZACION ANTICIPO' AS DESC_CTA_CUOTA_RECUP, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		0 
	ELSE 
		(@recaudos)  
	END AS VALOR, 
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'0' AS CODCC_MVTO,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	('N.P. (99999)') AS CODALT_CC, 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC, 
	@CODALTUNEG AS CODALT_UNEG,  
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	@tpdocumcont ,  
	@numtpdoccont , 
	@consecdoccon,   
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_FAC_PAC  
		LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
		where T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
		AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
 
 
	if (@sumaanticipos = (@vlrpagapcte - @descuentos)) 
		begin 
			INSERT INTO @DETALLECONTABLE 
			SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
			( 
				SELECT CASE WHEN CTA_DESC_CONV='' OR CTA_DESC_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_DESC_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
			) AS CUENTA_DESCUENTOS,  
			@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
			'DESCUENTOS' AS DESC_CTA_DESCUENTOS,  
			SUM(T_FAC_PAC.VALDES_SUB_FACPAC) AS VALOR,  
			'D' AS NATURALEZA, 
			'0' AS VLR_BASE,  
			'0' AS CODCC_MVTO,   
			'' AS ID_BOD,  
			'' AS CODALT_INV,  
			'' AS CANT_INV, 
			('N.P. (99999)') AS CODALT_CC, 
			'' AS CODALT_BOD,  
			'' AS CODALT_UBIC,  
			@CODALTUNEG,  
			('0') AS ID_AREA, 
			('N.P. (99999)') AS CODALT_AREA, 
			@TPIDAPB ,  
			@NITAPB,  
			@tpdocumcont, 
			@numtpdoccont, 
			@consecdoccon,   
			@VCTO,  
			@FECHAVCTO,  
			'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
			0,		 
			0, 
			0, 
			NULL, 
			NULL 
			FROM T_FAC_PAC  
			LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
			INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
			where T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccon 
			AND TP_DOC_CONT=@tpdocumcont AND NU_DOC_CONT=@numtpdoccont 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			GROUP BY T_FAC_PAC.ID_CONV_FACPAC 
 
 
 
			 
		 
		end 
	END 
 
 
 
		 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpaccomis]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpaccomis];
GO
CREATE FUNCTION [dbo].[fn_generardetcontfacpaccomis] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)=null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint = null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		CASE WHEN CTA_COMIS_UNEG='' OR CTA_COMIS_UNEG IS NULL THEN  
			'N.P. (99999)'  
		ELSE  
			CTA_COMIS_UNEG  
		END 
	) AS CTA_COMISION, 
	'COMISIONES' AS DESCRIPCION, 
	SUM(T_FAC_PAC.VAL_COM_FACPAC) AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_FAC_PAC  
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.ID_CONV_FACPAC, CTA_COMIS_UNEG 
END  
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		CASE WHEN CTA_COMIS_UNEG='' OR CTA_COMIS_UNEG IS NULL THEN  
			'N.P. (99999)'  
		ELSE  
			CTA_COMIS_UNEG  
		END 
	) AS CTA_COMISION, 
	'COMISIONES' AS DESCRIPCION, 
	SUM(T_FAC_PAC.VAL_COM_FACPAC) AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_FAC_PAC  
		--LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.ID_CONV_FACPAC,CTA_COMIS_UNEG 
END 
 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpacctapuente]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpacctapuente];
GO
/***************************************************************************************************** 
 
 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpacctapuente] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)= null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint= null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
 
DECLARE @MUEVEINGCXC BIT 
 
SET @MUEVEINGCXC =  (SELECT  CONT_ING_CXC   FROM T_UNID_NEGOC WHERE ID_UNEG = @iduneg) 
 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		SELECT CASE WHEN T_CONVENIOS.FRMPAG_CONV='0' THEN 
			( 
			SELECT CASE WHEN @MUEVEINGCXC = 1 THEN 
				(SELECT  CASE WHEN CTA_CXCANTI_CONV='' OR CTA_CXCANTI_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_CXCANTI_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC) 
			ELSE 
				(SELECT  CASE WHEN CTA_PUENCXC_CONV='' OR CTA_PUENCXC_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_PUENCXC_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC) 
			END 
			 
			) 
		else 
			( 
			SELECT  CASE WHEN t_convenios.CTA_ANT_CONV='' OR t_convenios.CTA_ANT_CONV IS NULL THEN  
					'N.P. (99999)'  
				ELSE  
					t_convenios.CTA_ANT_CONV 
				END  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
			) 
		end from T_CONVENIOS WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CUENTA_PUENTE, 
	'CUENTA  CXC' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
			ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC - T_FAC_PAC.VALDES_SUB_FACPAC )) 
		ELSE 
			ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC))) 
		END  
	AS VALOR, 
 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
			CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC - T_FAC_PAC.VALDES_SUB_FACPAC )>0 THEN 
				'D' 
			ELSE 
				'C' 
			END 
		ELSE 
			CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC)) > 0 THEN 
				'D' 
			ELSE 
				'C' 
			END 
		END  
	AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_FAC_PAC  
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont   
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.ID_CONV_FACPAC, CTA_COMIS_UNEG, 
		T_FAC_PAC.VALBRUT_FACPAC, T_FAC_PAC.IVA_FACPAC, T_FAC_PAC.VAL_CMOD_FACPAC, T_FAC_PAC.VAL_COP_FACPAC, 
		T_FAC_PAC.VALDES_SUB_FACPAC,T_FAC_PAC.VAL_COM_FACPAC 
 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		SELECT CASE WHEN T_CONVENIOS.FRMPAG_CONV='0' THEN 
			( 
			SELECT CASE WHEN @MUEVEINGCXC = 1 THEN 
				(SELECT  CASE WHEN CTA_CXCANTI_CONV='' OR CTA_CXCANTI_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_CXCANTI_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC) 
			ELSE 
				(SELECT  CASE WHEN CTA_PUENCXC_CONV='' OR CTA_PUENCXC_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_PUENCXC_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC) 
			END 
			 
			) 
		else 
			( 
			SELECT  CASE WHEN t_convenios.CTA_ANT_CONV='' OR t_convenios.CTA_ANT_CONV IS NULL THEN  
					'N.P. (99999)'  
				ELSE  
					t_convenios.CTA_ANT_CONV 
				END  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
			) 
		end from T_CONVENIOS WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CUENTA_PUENTE, 
	'CUENTA  CXC' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
			ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC - T_FAC_PAC.VALDES_SUB_FACPAC )) 
		ELSE 
			ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC))) 
		END  
	AS VALOR, 
 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
			CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC - T_FAC_PAC.VALDES_SUB_FACPAC )>0 THEN 
				'D' 
			ELSE 
				'C' 
			END 
		ELSE 
			CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC)) > 0 THEN 
				'D' 
			ELSE 
				'C' 
			END 
		END  
	AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
 
 
	FROM  T_FAC_PAC  
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.ID_CONV_FACPAC, CTA_COMIS_UNEG, 
		T_FAC_PAC.VALBRUT_FACPAC, T_FAC_PAC.IVA_FACPAC, T_FAC_PAC.VAL_CMOD_FACPAC, T_FAC_PAC.VAL_COP_FACPAC, 
		T_FAC_PAC.VALDES_SUB_FACPAC,T_FAC_PAC.VAL_COM_FACPAC 
END 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpaccuotrec]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpaccuotrec];
GO
/*le quite el join con mvtos*/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpaccuotrec] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)=null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint=null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE  
				CTA_RECAU_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CTA_CUOTA_RECUP, 
 
	'CUOTA RECUPERACION' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		0 
	ELSE 
		(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
	END AS VALOR, 
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
 
	FROM  T_FAC_PAC  
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY  T_FAC_PAC.ID_CONV_FACPAC, T_FAC_PAC.VAL_CMOD_FACPAC, T_FAC_PAC.VAL_COP_FACPAC 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE  
				CTA_RECAU_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CTA_CUOTA_RECUP, 
 
	'CUOTA RECUPERACION' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		0 
	ELSE 
		(T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
	END AS VALOR, 
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_FAC_PAC 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY  T_FAC_PAC.ID_CONV_FACPAC, T_FAC_PAC.VAL_CMOD_FACPAC, T_FAC_PAC.VAL_COP_FACPAC 
 
END 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpacdesc]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpacdesc];
GO
/***************************************************************************************************** 
Manuel Figueredo 
11 de Mayo de 2012 
Mantis 5282: Se coloca la siguiente regla de negocio: Si una factura contiene servicios provenientes de un solo cenro de costo, 
ese centro de costo es el que se le envia a Contabilidad en la cuenta de descuentos. Si tiene mas de uno,  
no se le envia nada.  Esta solicitud fue a raiz de Radda Cassab. El cambio consiste en agregar una tabla 
temporal que consulte los centros de costos asociados a los servicios facturados, y realiza la validacion  
sobre esa tabla temporal. 
******************************************************************************************************/ 
/***************************************************************************************************** 
Modificado por: Jose Sepulveda 
Fecha: 16/10/2015 
Descripción: Se valida que no genere el error de substring y que cuando el dato sea null no genere error. 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpacdesc] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)= null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint = null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
 
declare @T_INFO_CC TABLE(ID_CC nvarchar(5), CODALT_CC nvarchar(20),id_area nvarchar(5),codalt_area nvarchar(20)) 
declare @ID_CC nvarchar(5) 
declare @CODALT_CC nvarchar(20) 
declare @id_area nvarchar(5) 
declare @codalt_area nvarchar(20) 
declare @conteo int 
 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
 
	INSERT INTO @T_INFO_CC  
	SELECT DISTINCT cc.ID_CC,cc.COD_ALTER_CC, ar.ID_AREA, ar.COD_ALTER_AREA 
	FROM T_MVTOS mvto 
	inner join T_MVTOSXFACPAC mvfp on mvto.id_mvto=mvfp.IDMVTO_MVTOXFACPAC 
	inner join t_fac_pac fp on mvfp.UNEGFACPAC_MVTOXFACPAC = fp.ID_UNEG_FACPAC 
			and mvfp.NUFACPAC_MVTOXFACPAC = fp.NU_FACPAC 
			and mvfp.PREFACPAC_MVTOXFACPAC = fp.PRE_FACPAC 
	inner join t_facpac_cont fpc on fp.ID_UNEG_FACPAC= fpc.ID_UNEG_FPA_CONT 
			and fp.NU_FACPAC= fpc.NU_FACPAC_CONT 
	inner join t_cc cc on mvto.CODCC_MVTO = cc.id_cc 
	inner join t_area ar on cc.ID_AREA_CC = ar.ID_AREA 
	where  fpc.CONS_DOC_CONT = @consecdoccon 
			AND fpc.TP_DOC_CONT = @tpdocumcont 
			AND fpc.NU_DOC_CONT = @numtpdoccont 
			AND fp.ID_UNEG_FACPAC=@iduneg 
	set @conteo = (select count(*) from @T_INFO_CC) 
	if (@conteo =1) 
	begin 
		set @ID_CC =(select ID_CC from  @T_INFO_CC) 
		set @CODALT_CC =(select CODALT_CC from  @T_INFO_CC) 
		set @id_area =(select ID_AREA from  @T_INFO_CC) 
		set @codalt_area =(select codalt_area from  @T_INFO_CC) 
	end 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
	SELECT CASE WHEN CTA_DESC_CONV='' OR CTA_DESC_CONV IS NULL THEN  
			'N.P. (99999)'  
		ELSE  
			CTA_DESC_CONV  
		END  
	FROM T_CONVENIOS  
	WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC  
	) AS CUENTA_DESCUENTOS, 
	'DESCUENTOS' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		T_FAC_PAC.VALDES_SUB_FACPAC 
	ELSE 
		0 
	END AS VALOR,   
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	ISNULL(@ID_CC,'N.P. (99999)') AS CODCC_MVTO,  
	ISNULL(@CODALT_CC,'N.P. (99999)') AS CODALT_CC, 
	ISNULL(@id_area,'N.P. (99999)') AS ID_AREA, 
	ISNULL(@codalt_area,'N.P. (99999)') AS CODALT_AREA 
	FROM T_FAC_PAC  
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.NU_FACPAC, T_FAC_PAC.ID_CONV_FACPAC ,T_FAC_PAC.ID_CONV_FACPAC, T_FAC_PAC.VALDES_SUB_FACPAC 
END 
ELSE 
BEGIN 
 
	INSERT INTO @T_INFO_CC  
	SELECT DISTINCT cc.ID_CC,cc.COD_ALTER_CC, ar.ID_AREA, ar.COD_ALTER_AREA 
	FROM T_MVTOS mvto 
	inner join T_MVTOSXFACPAC mvfp on mvto.id_mvto=mvfp.IDMVTO_MVTOXFACPAC 
	inner join t_fac_pac fp on mvfp.UNEGFACPAC_MVTOXFACPAC = fp.ID_UNEG_FACPAC 
			and mvfp.NUFACPAC_MVTOXFACPAC = fp.NU_FACPAC 
			and mvfp.PREFACPAC_MVTOXFACPAC = fp.PRE_FACPAC 
	inner join t_facpac_cont fpc on fp.ID_UNEG_FACPAC= fpc.ID_UNEG_FPA_CONT 
			and fp.NU_FACPAC= fpc.NU_FACPAC_CONT 
	inner join t_cc cc on mvto.CODCC_MVTO = cc.id_cc 
	inner join t_area ar on cc.ID_AREA_CC = ar.ID_AREA 
	WHERE fp.NU_FACPAC = @consecint	AND fp.ID_UNEG_FACPAC=@iduneg 
	set @conteo = (select count(*) from @T_INFO_CC) 
	if (@conteo =1) 
	begin 
		set @ID_CC =(select ID_CC from  @T_INFO_CC) 
		set @CODALT_CC =(select CODALT_CC from  @T_INFO_CC) 
		set @id_area =(select ID_AREA from  @T_INFO_CC) 
		set @codalt_area =(select codalt_area from  @T_INFO_CC) 
	end 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	( 
		SELECT CASE WHEN CTA_DESC_CONV='' OR CTA_DESC_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE  
				CTA_DESC_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC  
	) AS CUENTA_DESCUENTOS, 
	'DESCUENTOS' AS DESCRIPCION, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		T_FAC_PAC.VALDES_SUB_FACPAC 
	ELSE 
		0 
	END AS VALOR,   
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE,  
	ISNULL(@ID_CC,'N.P. (99999)') AS CODCC_MVTO,  
	ISNULL(@CODALT_CC,'N.P. (99999)') AS CODALT_CC, 
	ISNULL(@id_area,'N.P. (99999)') AS ID_AREA, 
	ISNULL(@codalt_area,'N.P. (99999)') AS CODALT_AREA 
 
	FROM T_FAC_PAC 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint	AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	GROUP BY T_FAC_PAC.NU_FACPAC, T_FAC_PAC.ID_CONV_FACPAC ,T_FAC_PAC.ID_CONV_FACPAC, T_FAC_PAC.VALDES_SUB_FACPAC 
END 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpaciva]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpaciva];
GO
/***************************************************************************************************** 
Procedimiento:	 fn_generardetcontfacpaciva 
Modificado por:	 Jully Montoya 
Fecha:			 01-02-2011 
Descripcion Mod: Se cambia el valor total del movimiento T_MVTOS por el valor total de T_MVTOSXFACPAC 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpaciva] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)= null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint = null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	ISNULL(( 
		SELECT  CASE WHEN CTA_IVA_CONV='' OR CTA_IVA_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE 	 
				CTA_IVA_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_MVTOS.ID_CONV_MVTO) 
	,'N.P.(99999)') AS CUENTA_IVA, 
	'IVA' AS DESCRIPCION, 
	SUM(T_MVTOS.IVA_MVTO) AS VALOR,   
	'C' AS NATURALEZA,  
	(SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)) AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT= @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.IVA_MVTO <>0 
	GROUP BY T_MVTOS.NU_FACPAC_MVTO, T_MVTOS.ID_CONV_MVTO 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	ISNULL(( 
		SELECT  CASE WHEN CTA_IVA_CONV='' OR CTA_IVA_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE 	 
				CTA_IVA_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_MVTOS.ID_CONV_MVTO) 
	,'N.P.(99999)') AS CUENTA_IVA, 
	'IVA' AS DESCRIPCION, 
	SUM(T_MVTOS.IVA_MVTO) AS VALOR,   
	'C' AS NATURALEZA,  
	(SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)) AS VLR_BASE,  
	'0' AS CODCC_MVTO,  
	('N.P (99999)') AS CODALT_CC, 
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.IVA_MVTO <>0 
	GROUP BY T_MVTOS.NU_FACPAC_MVTO, T_MVTOS.ID_CONV_MVTO 
 
END 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpacmedele]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpacmedele];
GO
/***************************************************************************************************** 
Procedimiento:	 fn_generardetcontfacpacmedele 
Modificado por:	 Jully Montoya 
Fecha:			 01-02-2011 
Descripcion Mod: Se cambia el valor total del movimiento T_MVTOS por el valor total de T_MVTOSXFACPAC 
******************************************************************************************************/ 
/***************************************************************************************************** 
Modificado por: Jose Sepulveda 
Fecha: 16/10/2015 
Descripción: Se valida que no genere el error de substring y que cuando el dato sea null no genere error. 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpacmedele] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3) = null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint = null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	ISNULL((CASE WHEN T_MVTOS.COD_CTO_SER_MVTO='09' OR T_MVTOS.COD_CTO_SER_MVTO='11' THEN 
		( 
			SELECT DISTINCT T_CONF_UNEGELE.CTA_ING_CCELE 
			FROM T_CONF_UNEGELE 
			WHERE T_CONF_UNEGELE.ID_GRPCELE_CCELE IN (SELECT DISTINCT T_ELEMENTOS.CD_GRPCONT_ELE FROM T_ELEMENTOS WHERE T_MVTOS.CODSER_MVTO = T_ELEMENTOS.CD_ELE) 
				AND T_CONF_UNEGELE.ID_CONFUN_CCELE IN (SELECT T_AREA.ID_UNEG_AREA FROM T_AREA INNER JOIN T_CC ON T_CC.ID_AREA_CC = T_AREA.ID_AREA WHERE T_CC.ID_CC= T_MVTOS.CODCC_MVTO) 
				AND T_CONF_UNEGELE.ID_CC = T_MVTOS.CODCC_MVTO 
		) 
	WHEN T_MVTOS.COD_CTO_SER_MVTO='12' OR T_MVTOS.COD_CTO_SER_MVTO='13' THEN 
		(SELECT DISTINCT T_CONF_UNEGMED.CTA_ING_CCMED 
			FROM T_CONF_UNEGMED 
			WHERE T_CONF_UNEGMED.ID_GRPCMED_CCMED IN (SELECT DISTINCT T_MEDICAMENTO.ID_GRPCONT_MED FROM T_MEDICAMENTO WHERE T_MVTOS.CODSER_MVTO = T_MEDICAMENTO.ID_MED) 
				AND T_CONF_UNEGMED.ID_CONFUN_CCMED IN (SELECT T_AREA.ID_UNEG_AREA FROM T_AREA INNER JOIN T_CC ON T_CC.ID_AREA_CC = T_AREA.ID_AREA WHERE T_CC.ID_CC= T_MVTOS.CODCC_MVTO) 
				AND T_CONF_UNEGMED.ID_CC = T_MVTOS.CODCC_MVTO 
		) 
	ELSE 
		NULL 
	END),'N.P. (99999)') AS CUENTA_SERVICIOS, 
	(SELECT T_CTO_SER.NOM_CTOSER FROM T_CTO_SER WHERE T_CTO_SER.ID_CTOSER= T_MVTOS.COD_CTO_SER_MVTO)  AS DESCRIPCION, 
	SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)  AS VALOR, --[Jully Montoya] 01/02/2011 
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT= @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO IN('09','11','12','13') 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA, T_AREA.COD_ALTER_AREA, CODSER_MVTO 
	 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	ISNULL((CASE WHEN T_MVTOS.COD_CTO_SER_MVTO='09' OR T_MVTOS.COD_CTO_SER_MVTO='11' THEN 
		( 
			SELECT DISTINCT T_CONF_UNEGELE.CTA_ING_CCELE 
			FROM T_CONF_UNEGELE 
			WHERE T_CONF_UNEGELE.ID_GRPCELE_CCELE IN (SELECT DISTINCT T_ELEMENTOS.CD_GRPCONT_ELE FROM T_ELEMENTOS WHERE T_MVTOS.CODSER_MVTO=T_ELEMENTOS.CD_ELE) 
				AND T_CONF_UNEGELE.ID_CONFUN_CCELE IN (SELECT T_AREA.ID_UNEG_AREA FROM T_AREA INNER JOIN T_CC ON T_CC.ID_AREA_CC = T_AREA.ID_AREA WHERE T_CC.ID_CC= T_MVTOS.CODCC_MVTO) 
				AND T_CONF_UNEGELE.ID_CC = T_MVTOS.CODCC_MVTO 
		) 
	WHEN T_MVTOS.COD_CTO_SER_MVTO='12' OR T_MVTOS.COD_CTO_SER_MVTO='13' THEN 
		(SELECT DISTINCT T_CONF_UNEGMED.CTA_ING_CCMED 
			FROM T_CONF_UNEGMED 
			WHERE T_CONF_UNEGMED.ID_GRPCMED_CCMED IN (SELECT DISTINCT T_MEDICAMENTO.ID_GRPCONT_MED FROM T_MEDICAMENTO WHERE T_MVTOS.CODSER_MVTO = T_MEDICAMENTO.ID_MED) 
				AND T_CONF_UNEGMED.ID_CONFUN_CCMED IN (SELECT T_AREA.ID_UNEG_AREA FROM T_AREA INNER JOIN T_CC ON T_CC.ID_AREA_CC = T_AREA.ID_AREA WHERE T_CC.ID_CC= T_MVTOS.CODCC_MVTO) 
				AND T_CONF_UNEGMED.ID_CC = T_MVTOS.CODCC_MVTO 
		) 
	ELSE 
	NULL 
	END),'N.P. (99999)') AS CUENTA_SERVICIOS, 
	( 
		SELECT T_CTO_SER.NOM_CTOSER FROM T_CTO_SER WHERE T_CTO_SER.ID_CTOSER= T_MVTOS.COD_CTO_SER_MVTO 
	)  AS DESCRIPCION, 
	SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)  AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg	 
		AND T_MVTOS.COD_CTO_SER_MVTO IN('09','11','12','13') 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA, T_AREA.COD_ALTER_AREA, CODSER_MVTO 
END 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacpacserv]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacpacserv];
GO
/***************************************************************************************************** 
Procedimiento:	 fn_generardetcontfacpacserv 
Modificado por:	 Jully Montoya 
Fecha:			 01-02-2011 
Descripcion Mod: Se cambia el valor total del movimiento T_MVTOS por el valor total de T_MVTOSXFACPAC 
******************************************************************************************************/ 
/***************************************************************************************************** 
Procedimiento:	 fn_generardetcontfacpacserv 
Modificado por:	 Jully Montoya 
Fecha:			 19-04-2011 
Descripcion Mod: Se incluye el indicador de cuentas por pagar de honorarios medicos para que afecte  
				 la cuenta paciente 
******************************************************************************************************/ 
/***************************************************************************************************** 
Modificado por: Jose Sepulveda 
Fecha: 16/10/2015 
Descripción: Se valida que no genere el error de substring y que cuando el dato sea null no genere error. 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacpacserv] 
( 
	@iduneg int = NULL, 
	@tpdocumcont nvarchar(3) = NULL, 
	@numtpdoccont smallint = NULL, 
	@consecdoccon bigint = NULL, 
	@consecint bigint = NULL 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
 
DECLARE @IndContCxP bit  
set @indcontcxp = (select CONT_ING_CXP from t_unid_negoc where id_uneg = @iduneg) 
 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	isnull( 
		(SELECT DISTINCT  T_CONF_UNEGSER.CTA_INGSER_CCUNSER 
			FROM T_CONF_UNEGSER  
			WHERE T_CONF_UNEGSER.CD_CTOSER_CCUNSER= T_MVTOS.COD_CTO_SER_MVTO 
				AND T_CONF_UNEGSER.ID_CC_CCUNSER = T_MVTOS.CODCC_MVTO 
				AND T_CONF_UNEGSER.ID_ESP_CCUNSER = T_MVTOS.CODESP_MVTO)  
	,'N.P. (99999)' 
	) AS CUENTA_SERVICIOS, 
	( 
		SELECT T_CTO_SER.NOM_CTOSER FROM T_CTO_SER WHERE T_CTO_SER.ID_CTOSER= T_MVTOS.COD_CTO_SER_MVTO 
	)  AS DESCRIPCION, 
	(  CASE  
			WHEN  @indcontcxp = 0 THEN 	ABS(SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)) 
			ELSE 
				 ABS(SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC - T_MVTOS.CXP_MED_MVTO)) 
		END	 
	)AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO NOT IN ('04','09','11','12','13') 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA,	T_AREA.COD_ALTER_AREA 
 
 IF @IndContCxP <> 0 
  BEGIN 
   INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	isnull( 
		(SELECT DISTINCT  T_CONFCONT_SOCMED.CTA_INGR_SOCMED 
			FROM T_CONFCONT_SOCMED 
			WHERE T_CONFCONT_SOCMED.ID_CTOSER = T_MVTOS.COD_CTO_SER_MVTO 
				AND T_CONFCONT_SOCMED.ID_CCXSOC = T_MVTOS.CODCC_MVTO 
				AND T_CONFCONT_SOCMED.ID_ESP = T_MVTOS.CODESP_MVTO)  
	, 
	'N.P. (99999)' 
	)  
	AS CUENTA_SERVICIOS, 
	isnull((SELECT  DISTINCT NOM_TERCERO 
		    	FROM T_TERCERO 
			INNER JOIN T_SOCIEDAD_MED ON T_SOCIEDAD_MED.ID_TERCERO = T_TERCERO.ID_TERCERO 
			INNER JOIN T_CONFCONT_SOCMED ON T_CONFCONT_SOCMED.ID_SOCMED= T_SOCIEDAD_MED.ID_SOCIEDAD_MED  
			WHERE T_CONFCONT_SOCMED.ID_CTOSER = T_MVTOS.COD_CTO_SER_MVTO 
				AND T_CONFCONT_SOCMED.ID_CCXSOC = T_MVTOS.CODCC_MVTO 
				AND T_CONFCONT_SOCMED.ID_ESP = T_MVTOS.CODESP_MVTO 
			) 
	, 
	'N.P. (99999)' 
	) AS DESCRIPCION, 
	SUM(T_MVTOS.CXP_MED_MVTO)  AS VALOR, --MENOS LA SUMATORIA  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT = @tpdocumcont 
		AND NU_DOC_CONT = @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO NOT IN ('04','09','11','12','13') 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA,	T_AREA.COD_ALTER_AREA 
   END  
END 
 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER PARA TODOS LOS CONCEPTOS EXCEPTO LOS 9,13,11 Y 12 
	isnull( 
		(SELECT DISTINCT  T_CONF_UNEGSER.CTA_INGSER_CCUNSER 
			FROM T_CONF_UNEGSER  
			WHERE T_CONF_UNEGSER.CD_CTOSER_CCUNSER= T_MVTOS.COD_CTO_SER_MVTO 
				AND T_CONF_UNEGSER.ID_CC_CCUNSER = T_MVTOS.CODCC_MVTO 
				AND T_CONF_UNEGSER.ID_ESP_CCUNSER = T_MVTOS.CODESP_MVTO)  
	,'N.P. (99999)' 
	) AS CUENTA_SERVICIOS, 
	( 
 	 SELECT T_CTO_SER.NOM_CTOSER FROM T_CTO_SER WHERE T_CTO_SER.ID_CTOSER= T_MVTOS.COD_CTO_SER_MVTO 
	)  AS DESCRIPCION, 
	SUM(T_MVTOSXFACPAC.VL_TOT_MVTOXFACPAC)  AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint  
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO NOT IN ('04','09','11','12','13') 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC,T_AREA.ID_AREA,	T_AREA.COD_ALTER_AREA 
END 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacqx]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacqx];
GO
/***************************************************************************************************** 
Modificado por: Jose Sepulveda 
Fecha: 16/10/2015 
Descripción: Se valida que no genere el error de substring y que cuando el dato sea null no genere error. 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontfacqx] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3)= null, 
	@numtpdoccont smallint = null, 
	@consecdoccon bigint = null,	 
	@consecint bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	CUENTA_CONT NVARCHAR(20) NOT NULL,  
	DESCRIPCION NVARCHAR(255) NOT NULL,  
	VALOR FLOAT NOT NULL,  
	NATURALEZA NVARCHAR(1) NOT NULL,  
	VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL,  
	CODALT_DEP NVARCHAR(20) NOT NULL,  
	ID_AREA  NVARCHAR(5) NOT NULL,  
	CODALT_SCC NVARCHAR(20) NOT NULL 
) 
 
AS 
BEGIN 
IF @tpdocumcont IS NOT  NULL 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
	--CONSULTA DE CUENTAS A MOVER 
	CASE WHEN T_MVTOS.COD_CTO_SER_MVTO='04' THEN 
	( 
		ISNULL((SELECT T_CONFQX_CONTABLE.CUENTA_CONTABLE  
		FROM T_CONFQX_CONTABLE  
		WHERE T_CONFQX_CONTABLE.ID_CC_CCUNSER = T_MVTOS.CODCC_MVTO 
			AND T_CONFQX_CONTABLE.ID_ESP_CCUNSER = T_MVTOS.CODESP_MVTO 
			AND T_CONFQX_CONTABLE.ID_CTOLIQ =T_MVTO_QX.ID_CTOLIQ),'N.P.(99999)')  
	)END AS CUENTA_SERVICIOS, 
	( 
		SELECT T_CTOLIQ_SOAT.NOM_CTOLIQ_SOAT FROM T_CTOLIQ_SOAT WHERE T_MVTO_QX.ID_CTOLIQ= T_CTOLIQ_SOAT.ID_CTOLIQ_SOAT 
	)AS DESCRIPCION,  
	SUM(T_MVTO_QX.VALOR) AS VALOR,  
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
	ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
	ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
	ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTO_QX ON T_MVTO_QX.ID_MVTO = T_MVTOS.ID_MVTO 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		INNER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FACPAC_CONT.CONS_DOC_CONT = @consecdoccon 
		AND TP_DOC_CONT= @tpdocumcont 
		AND NU_DOC_CONT= @numtpdoccont 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO='04' 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA,	T_AREA.COD_ALTER_AREA, T_MVTO_QX.ID_CTOLIQ 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT  
		--CONSULTA DE CUENTAS A MOVER 
		CASE WHEN T_MVTOS.COD_CTO_SER_MVTO='04' THEN 
		( 
			ISNULL((SELECT T_CONFQX_CONTABLE.CUENTA_CONTABLE  
			FROM T_CONFQX_CONTABLE  
			WHERE T_CONFQX_CONTABLE.ID_CC_CCUNSER = T_MVTOS.CODCC_MVTO 
			AND T_CONFQX_CONTABLE.ID_ESP_CCUNSER = T_MVTOS.CODESP_MVTO 
			AND T_CONFQX_CONTABLE.ID_CTOLIQ =T_MVTO_QX.ID_CTOLIQ),'N.P.(99999)')  
		)END AS CUENTA_SERVICIOS, 
		( 
			SELECT T_CTOLIQ_SOAT.NOM_CTOLIQ_SOAT FROM T_CTOLIQ_SOAT WHERE T_MVTO_QX.ID_CTOLIQ= T_CTOLIQ_SOAT.ID_CTOLIQ_SOAT 
		) AS DESCRIPCION,  
		SUM(T_MVTO_QX.VALOR)  AS VALOR,  
		'C' AS NATURALEZA, 
		'0' AS VLR_BASE, 
		ISNULL(T_MVTOS.CODCC_MVTO,'N.P. (99999)') ,  
		ISNULL(T_CC.COD_ALTER_CC,'N.P (99999)'), 
		ISNULL(T_AREA.ID_AREA,'N.P. (99999)'), 
		ISNULL(CONVERT(NVARCHAR(20),T_AREA.COD_ALTER_AREA),'N.P. (99999)') AS COD_ALTER_AREA 
	FROM T_MVTOS 
		INNER JOIN T_MVTO_QX ON T_MVTO_QX.ID_MVTO = T_MVTOS.ID_MVTO 
		INNER JOIN T_MVTOSXFACPAC ON T_MVTOSXFACPAC.IDMVTO_MVTOXFACPAC = T_MVTOS.ID_MVTO 
		INNER JOIN T_FAC_PAC ON T_FAC_PAC.ID_UNEG_FACPAC = T_MVTOSXFACPAC.UNEGFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.NU_FACPAC = T_MVTOSXFACPAC.NUFACPAC_MVTOXFACPAC 
			AND T_FAC_PAC.PRE_FACPAC = T_MVTOSXFACPAC.PREFACPAC_MVTOXFACPAC 
		LEFT OUTER JOIN T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC 
		LEFT OUTER JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA 
	WHERE T_FAC_PAC.NU_FACPAC = @consecint 
		AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		AND T_MVTOS.COD_CTO_SER_MVTO='04' 
	GROUP BY COD_CTO_SER_MVTO,T_MVTOS.CODESP_MVTO, T_MVTOS.CODCC_MVTO,T_CC.COD_ALTER_CC, 
		T_AREA.ID_AREA,	T_AREA.COD_ALTER_AREA, T_MVTO_QX.ID_CTOLIQ 
 
END 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontnotconsignacion]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontnotconsignacion];
GO
/***************************************************************************************************** 
Procedimiento:	fn_generardetcontnotconsignacion 
Creado por:		Raul Bobadilla 
Fecha:			30-01-2009 
Descripcion:	Inserta informacion del detalle del documento contable para consignaciones 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontnotconsignacion] 
( 
	@iduneg				int, 
	@tpdocumcont		nvarchar(3) = null, 
	@numtpdoccont		smallint= null, 
	@consecdoccon		bigint = null 
) 
 
RETURNS @TEMPDETCONTABLE TABLE 
( 
	ID_UNEG					INT NOT NULL,  
	COD_DOCCONT				NVARCHAR(3) NOT NULL,  
	NUM_DOCCONT				BIGINT NOT NULL,  
	NUM_TPDOCCONT			SMALLINT NOT NULL, 
	CUENTA_CONT				NVARCHAR(20) NOT NULL,  
	TP_IDPCTE				NVARCHAR(2) NOT NULL,  
	CDALT_SUC				NVARCHAR(20) NOT NULL,  
	IDENT_PCTE				NVARCHAR(50) NOT NULL, 
	DESCRIPCION				NVARCHAR(255) NOT NULL,  
	VALOR					FLOAT NOT NULL,  
	NATURALEZA				NVARCHAR(1) NOT NULL,  
	VLBASE					INT NOT NULL, 
	ID_CC					NVARCHAR(5) NOT NULL,  
	ID_BODEGA				NVARCHAR(4) NOT NULL,  
	CODALT_INV				NVARCHAR(20) NOT NULL,  
	CANT_INV				INT NOT NULL, 
	CODALT_DEP				NVARCHAR(20) NOT NULL,  
	CODALT_BODEGA			NVARCHAR(20) NOT NULL,  
	CODALT_UBIC				NVARCHAR(3) NOT NULL,  
	CODALT_CC				NVARCHAR(20) NOT NULL,  
	ID_AREA					NVARCHAR(5) NOT NULL,  
	CODALT_SCC				NVARCHAR(20) NOT NULL,  
	TP_ID_TER				NVARCHAR(2) NOT NULL, 
	IDENT_TERC				NVARCHAR(20) NOT NULL,  
	TP_CON_CAR				NVARCHAR(1) NOT NULL,  
	COM_CON_CAR				SMALLINT NOT NULL,  
	NUM_CON_CAR				BIGINT NOT NULL, 
	VCT_CONCAR				SMALLINT NOT NULL,  
	FECHA_CONT				DATETIME NOT NULL,  
	NOM_TERC_MOVCONT		NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT	INT NULL,  
	VARIABLE_ACUM_MOVCONT	DECIMAL (5,2) NULL,  
	NROQUIN_ACUM_MOVCONT	INT NULL, 
	NUM_LOTE_MOVCONT		NVARCHAR(16) NULL, 
	FECHA_VENC_MOVCONT		DATETIME NULL 
) 
 
 
 
AS 
 
BEGIN 
 
	DECLARE @ID_UNEG				INT 
	DECLARE @COD_DOCCONT			NVARCHAR(3) 
	DECLARE @NUM_DOCCONT			BIGINT 
	DECLARE @NUM_TPDOCCONT			SMALLINT 
	DECLARE @CUENTA_CONT			NVARCHAR(20) 
	DECLARE @TP_IDPCTE				NVARCHAR(2) 
	DECLARE @CDALT_SUC				NVARCHAR(20) 
	DECLARE @IDENT_PCTE				NVARCHAR(50) 
	DECLARE @DESCRIPCION			NVARCHAR(255) 
	DECLARE @VALOR					FLOAT 
	DECLARE @NATURALEZA				NVARCHAR(1) 
	DECLARE @VLBASE					INT 
	DECLARE @ID_CC					NVARCHAR(5) 
	DECLARE @ID_BODEGA				NVARCHAR(4) 
	DECLARE @CODALT_INV				NVARCHAR(20) 
	DECLARE @CANT_INV				INT 
	DECLARE @CODALT_DEP				NVARCHAR(20) 
	DECLARE @CODALT_BODEGA			NVARCHAR(20) 
	DECLARE @CODALT_UBIC			NVARCHAR(3) 
	DECLARE @CODALT_CC				NVARCHAR(20) 
	DECLARE @ID_AREA				NVARCHAR(5) 
	DECLARE @CODALT_SCC				NVARCHAR(20) 
	DECLARE @TP_ID_TER				NVARCHAR(2) 
	DECLARE @IDENT_TERC				NVARCHAR(20) 
	DECLARE @TP_CON_CAR				NVARCHAR(1) 
	DECLARE @COM_CON_CAR			SMALLINT 
	DECLARE @NUM_CON_CAR			BIGINT 
	DECLARE @VCT_CONCAR				SMALLINT 
	DECLARE @FECHA_CONT				DATETIME 
	DECLARE @NOM_TERC_MOVCONT		NVARCHAR(30) 
	DECLARE @CONCEPTO_NOM_MOVCONT	INT 
	DECLARE @VARIABLE_ACUM_MOVCONT	DECIMAL (5,2)  
	DECLARE @NROQUIN_ACUM_MOVCONT	INT 
	DECLARE @NUM_LOTE_MOVCONT		NVARCHAR(16) 
	DECLARE @FECHA_VENC_MOVCONT		DATETIME  
 
 
	SET @ID_UNEG = @iduneg 
	SET @COD_DOCCONT = @tpdocumcont  
	SET @NUM_DOCCONT = @consecdoccon 
	SET @NUM_TPDOCCONT = @numtpdoccont 
	SET @CUENTA_CONT = (ISNULL((SELECT  NO_CTA_CONTABLE FROM	T_REG_CONSIG  
																INNER JOIN	T_CTA_BANCARIA ON T_REG_CONSIG.ID_CTA_BANCARIA = T_CTA_BANCARIA.ID_CTA_BANCARIA   
																WHERE T_REG_CONSIG.CONSDOCCONT_CONSIG = @consecdoccon),'N.P. (99999)') ) 
	SET @TP_IDPCTE = '' 
	SET @CDALT_SUC = '' 
	SET @IDENT_PCTE	= 'N.P. (99999)' 
	SET @DESCRIPCION = 'CONSIGNACION ' 
	SET @VALOR = (SELECT VALOR_REG_CONSIG FROM T_REG_CONSIG WHERE  CONSDOCCONT_CONSIG = @consecdoccon) 
	SET @NATURALEZA = 'D' 
	SET @VLBASE = 0 
	SET @ID_CC = '' 
	SET @ID_BODEGA = '' 
	SET @CODALT_INV	= '' 
	SET @CANT_INV = '' 
	SET @CODALT_DEP	= '' 
	SET @CODALT_BODEGA = ''  
	SET @CODALT_UBIC = '' 
	SET @CODALT_CC = (SELECT COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg) 
	SET @ID_AREA = '' 
	SET @CODALT_SCC = ''  
	SET @TP_ID_TER = 1 
	SET @IDENT_TERC	= (SELECT IDEN_EMP FROM T_EMP) 
	SET @TP_CON_CAR	= '' 
	SET @COM_CON_CAR = '' 
	SET @NUM_CON_CAR = '' 
	SET @VCT_CONCAR	= 1 
	SET @FECHA_CONT	= (SELECT FECH_REG_REG_CONSIG FROM T_REG_CONSIG WHERE CONSDOCCONT_CONSIG = @consecdoccon) 
	SET @NOM_TERC_MOVCONT = (SELECT NOM_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @iduneg ) 
	SET @CONCEPTO_NOM_MOVCONT = 0 
	SET @VARIABLE_ACUM_MOVCONT = 0 
	SET @NROQUIN_ACUM_MOVCONT = 0 
	SET @NUM_LOTE_MOVCONT	= NULL 
	SET @FECHA_VENC_MOVCONT	= NULL 
 
 
 
	INSERT INTO @TEMPDETCONTABLE	(	ID_UNEG, 
										COD_DOCCONT, 
										NUM_DOCCONT, 
										NUM_TPDOCCONT, 
										CUENTA_CONT, 
										TP_IDPCTE, 
										CDALT_SUC, 
										IDENT_PCTE, 
										DESCRIPCION, 
										VALOR, 
										NATURALEZA, 
										VLBASE, 
										ID_CC, 
										ID_BODEGA, 
										CODALT_INV, 
										CANT_INV, 
										CODALT_DEP, 
										CODALT_BODEGA, 
										CODALT_UBIC, 
										CODALT_CC, 
										ID_AREA, 
										CODALT_SCC, 
										TP_ID_TER, 
										IDENT_TERC, 
										TP_CON_CAR, 
										COM_CON_CAR, 
										NUM_CON_CAR, 
										VCT_CONCAR, 
										FECHA_CONT, 
										NOM_TERC_MOVCONT, 
										CONCEPTO_NOM_MOVCONT, 
										VARIABLE_ACUM_MOVCONT, 
										NROQUIN_ACUM_MOVCONT, 
										NUM_LOTE_MOVCONT, 
										FECHA_VENC_MOVCONT 
									) 
						VALUES		(	@ID_UNEG, 
										@COD_DOCCONT, 
										@NUM_DOCCONT, 
										@NUM_TPDOCCONT, 
										@CUENTA_CONT, 
										@TP_IDPCTE, 
										@CDALT_SUC, 
										@IDENT_PCTE, 
										@DESCRIPCION, 
										@VALOR, 
										@NATURALEZA, 
										@VLBASE, 
										@ID_CC, 
										@ID_BODEGA, 
										@CODALT_INV, 
										@CANT_INV, 
										@CODALT_DEP, 
										@CODALT_BODEGA, 
										@CODALT_UBIC, 
										@CODALT_CC, 
										@ID_AREA, 
										@CODALT_SCC, 
										@TP_ID_TER, 
										@IDENT_TERC, 
										@TP_CON_CAR, 
										@COM_CON_CAR, 
										@NUM_CON_CAR, 
										@VCT_CONCAR, 
										@FECHA_CONT, 
										@NOM_TERC_MOVCONT, 
										@CONCEPTO_NOM_MOVCONT, 
										@VARIABLE_ACUM_MOVCONT, 
										@NROQUIN_ACUM_MOVCONT, 
										@NUM_LOTE_MOVCONT, 
										@FECHA_VENC_MOVCONT 
									) 
 
	--Insercion por cada froma de pago 
INSERT INTO @TEMPDETCONTABLE 
	SELECT	@ID_UNEG, 
			@COD_DOCCONT, 
			@NUM_DOCCONT, 
			@NUM_TPDOCCONT, 
			ISNULL((SELECT		T_FORMAPAGO.CTA_CONTABLE 
					FROM		T_FORMAPAGO  
					WHERE		T_FORMAPAGO.ID_FRMPAGO = DET.ID_FRMPAGO),'N.P. (99999)') AS CTA_CTASFRMPAGO, 
			@TP_IDPCTE, 
			@CDALT_SUC, 
			@IDENT_PCTE, 
			@DESCRIPCION, 
			DET.VLR_DET_CONSIG AS VALOR, 
			'C', 
			@VLBASE, 
			@ID_CC, 
			@ID_BODEGA, 
			@CODALT_INV, 
			@CANT_INV, 
			@CODALT_DEP, 
			@CODALT_BODEGA, 
			@CODALT_UBIC, 
			@CODALT_CC, 
			@ID_AREA, 
			@CODALT_SCC, 
			@TP_ID_TER, 
			@IDENT_TERC, 
			@TP_CON_CAR, 
			@COM_CON_CAR, 
			@NUM_CON_CAR, 
			@VCT_CONCAR, 
			@FECHA_CONT, 
			@NOM_TERC_MOVCONT, 
			@CONCEPTO_NOM_MOVCONT, 
			@VARIABLE_ACUM_MOVCONT, 
			@NROQUIN_ACUM_MOVCONT, 
			@NUM_LOTE_MOVCONT, 
			@FECHA_VENC_MOVCONT 
	FROM	T_DET_CONSIG DET 
			INNER JOIN T_REG_CONSIG REG ON DET.ID_REG_CONSIG = REG.ID_REG_CONSIG 
	WHERE   REG.CONSDOCCONT_CONSIG = @consecdoccon 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontnotcontable]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontnotcontable];
GO
/***************************************************************************************************** 
Procedimiento:	fn_generardetcontnotcontable 
Creado por:		Raul Bobadilla 
Fecha Creacion: 30-06-2009 
Descripcion:	Inserta informacion del detalle del documento contable para nota contable 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontnotcontable] 
( 
	@iduneg				int, 
	@tpdocumcont		nvarchar(3) = null, 
	@numtpdoccont		smallint= null, 
	@consecdoccon		bigint = null 
) 
 
RETURNS @TEMPDETCONTABLE TABLE 
( 
	ID_UNEG					INT NOT NULL,  
	COD_DOCCONT				NVARCHAR(3) NOT NULL,  
	NUM_DOCCONT				BIGINT NOT NULL,  
	NUM_TPDOCCONT			SMALLINT NOT NULL, 
	CUENTA_CONT				NVARCHAR(20) NOT NULL,  
	TP_IDPCTE				NVARCHAR(2) NOT NULL,  
	CDALT_SUC				NVARCHAR(20) NOT NULL,  
	IDENT_PCTE				NVARCHAR(50) NOT NULL, 
	DESCRIPCION				NVARCHAR(255) NOT NULL,  
	VALOR					FLOAT NOT NULL,  
	NATURALEZA				NVARCHAR(1) NOT NULL,  
	VLBASE					INT NOT NULL, 
	ID_CC					NVARCHAR(5) NOT NULL,  
	ID_BODEGA				NVARCHAR(4) NOT NULL,  
	CODALT_INV				NVARCHAR(20) NOT NULL,  
	CANT_INV				INT NOT NULL, 
	CODALT_DEP				NVARCHAR(20) NOT NULL,  
	CODALT_BODEGA			NVARCHAR(20) NOT NULL,  
	CODALT_UBIC				NVARCHAR(3) NOT NULL,  
	CODALT_CC				NVARCHAR(20) NOT NULL,  
	ID_AREA					NVARCHAR(5) NOT NULL,  
	CODALT_SCC				NVARCHAR(20) NOT NULL,  
	TP_ID_TER				NVARCHAR(2) NOT NULL, 
	IDENT_TERC				NVARCHAR(20) NOT NULL,  
	TP_CON_CAR				NVARCHAR(1) NOT NULL,  
	COM_CON_CAR				SMALLINT NOT NULL,  
	NUM_CON_CAR				BIGINT NOT NULL, 
	VCT_CONCAR				SMALLINT NOT NULL,  
	FECHA_CONT				DATETIME NOT NULL,  
	NOM_TERC_MOVCONT		NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT	INT NULL,  
	VARIABLE_ACUM_MOVCONT	DECIMAL (5,2) NULL,  
	NROQUIN_ACUM_MOVCONT	INT NULL, 
	NUM_LOTE_MOVCONT		NVARCHAR(16) NULL, 
	FECHA_VENC_MOVCONT		DATETIME NULL 
) 
 
 
 
AS 
 
BEGIN 
 
 
	DECLARE @ID_UNEG				INT 
	DECLARE @COD_DOCCONT			NVARCHAR(3) 
	DECLARE @NUM_DOCCONT			BIGINT 
	DECLARE @NUM_TPDOCCONT			SMALLINT 
	DECLARE @CUENTA_CONT			NVARCHAR(20) 
	DECLARE @TP_IDPCTE				NVARCHAR(2) 
	DECLARE @CDALT_SUC				NVARCHAR(20) 
	DECLARE @IDENT_PCTE				NVARCHAR(50) 
	DECLARE @DESCRIPCION			NVARCHAR(255) 
	DECLARE @VALOR					FLOAT 
	DECLARE @NATURALEZA				NVARCHAR(1) 
	DECLARE @VLBASE					INT 
	DECLARE @ID_CC					NVARCHAR(5) 
	DECLARE @ID_BODEGA				NVARCHAR(4) 
	DECLARE @CODALT_INV				NVARCHAR(20) 
	DECLARE @CANT_INV				INT 
	DECLARE @CODALT_DEP				NVARCHAR(20) 
	DECLARE @CODALT_BODEGA			NVARCHAR(20) 
	DECLARE @CODALT_UBIC			NVARCHAR(3) 
	DECLARE @CODALT_CC				NVARCHAR(20) 
	DECLARE @ID_AREA				NVARCHAR(5) 
	DECLARE @CODALT_SCC				NVARCHAR(20) 
	DECLARE @TP_ID_TER				NVARCHAR(2) 
	DECLARE @IDENT_TERC				NVARCHAR(20) 
	DECLARE @TP_CON_CAR				NVARCHAR(1) 
	DECLARE @COM_CON_CAR			SMALLINT 
	DECLARE @NUM_CON_CAR			BIGINT 
	DECLARE @VCT_CONCAR				SMALLINT 
	DECLARE @FECHA_CONT				DATETIME 
	DECLARE @NOM_TERC_MOVCONT		NVARCHAR(30) 
	DECLARE @CONCEPTO_NOM_MOVCONT	INT 
	DECLARE @VARIABLE_ACUM_MOVCONT	DECIMAL (5,2)  
	DECLARE @NROQUIN_ACUM_MOVCONT	INT 
	DECLARE @ID_CONV				BIGINT 
	DECLARE @CTA_CXC_CONV			NVARCHAR(20) 
	DECLARE @NUM_LOTE_MOVCONT		NVARCHAR(16) 
	DECLARE @FECHA_VENC_MOVCONT		DATETIME  
 
 
	SET @ID_UNEG = @iduneg 
	SET @COD_DOCCONT = @tpdocumcont  
	SET @NUM_DOCCONT = @consecdoccon 
	SET @NUM_TPDOCCONT = @numtpdoccont 
	SET @CUENTA_CONT = (ISNULL((SELECT CTA_CAJA_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG),'N.P. (99999)') ) 
	SET @TP_IDPCTE = '' 
	SET @CDALT_SUC = '' 
	SET @IDENT_PCTE	= 'N.P. (99999)' 
	SET @DESCRIPCION = 'NOTA CONTABLE ' 
	SET @VALOR = 0 
	SET @NATURALEZA = 'D' 
	SET @VLBASE = 0 
	SET @ID_CC = '' 
	SET @ID_BODEGA = '' 
	SET @CODALT_INV	= '' 
	SET @CANT_INV = '' 
	SET @CODALT_DEP	= '' 
	SET @CODALT_BODEGA = ''  
	SET @CODALT_UBIC = '' 
	SET @CODALT_CC = (SELECT COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg) 
	SET @ID_AREA = '' 
	SET @CODALT_SCC = ''  
	SET @TP_ID_TER = 1 
	SET @IDENT_TERC	= (SELECT IDEN_EMP FROM T_EMP) 
	SET @TP_CON_CAR	= '' 
	SET @COM_CON_CAR = '' 
	SET @NUM_CON_CAR = '' 
	SET @VCT_CONCAR	= 1 
	SET @FECHA_CONT	= (SELECT FECHA_NOTA FROM T_NOTAS_RECAUDO WHERE CONSDOCCONT_NOTA = @consecdoccon and TPDOCCONT_NOTA = @tpdocumcont) 
	SET @NOM_TERC_MOVCONT = (SELECT NOM_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @iduneg ) 
	SET @CONCEPTO_NOM_MOVCONT = 0 
	SET @VARIABLE_ACUM_MOVCONT = 0 
	SET @NROQUIN_ACUM_MOVCONT = 0 
	SET @NUM_LOTE_MOVCONT	= NULL 
	SET @FECHA_VENC_MOVCONT	= NULL 
 
 
	SET @ID_CONV = ( SELECT DISTINCT T_CUENTASXCOBRAR.ID_CONV	 
				  FROM   T_CUENTASXCOBRAR  
				  WHERE  CONS_CONT = ISNULL(@consecdoccon, CONS_CONT ) AND 
							NU_TP_CONT = ISNULL(@numtpdoccont,NU_TP_CONT) AND 
							TP_DOC_CONT = ISNULL(@tpdocumcont,TP_DOC_CONT) AND  
							ID_UNEG=@iduneg	 
	) 
 
	SET @CTA_CXC_CONV = ( SELECT DISTINCT CTA_CXCANTI_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = ISNULL(@ID_CONV,ID_CONV) 
	) 
 
 
 
	INSERT INTO @TEMPDETCONTABLE	(	ID_UNEG, 
										COD_DOCCONT, 
										NUM_DOCCONT, 
										NUM_TPDOCCONT, 
										CUENTA_CONT, 
										TP_IDPCTE, 
										CDALT_SUC, 
										IDENT_PCTE, 
										DESCRIPCION, 
										VALOR, 
										NATURALEZA, 
										VLBASE, 
										ID_CC, 
										ID_BODEGA, 
										CODALT_INV, 
										CANT_INV, 
										CODALT_DEP, 
										CODALT_BODEGA, 
										CODALT_UBIC, 
										CODALT_CC, 
										ID_AREA, 
										CODALT_SCC, 
										TP_ID_TER, 
										IDENT_TERC, 
										TP_CON_CAR, 
										COM_CON_CAR, 
										NUM_CON_CAR, 
										VCT_CONCAR, 
										FECHA_CONT, 
										NOM_TERC_MOVCONT, 
										CONCEPTO_NOM_MOVCONT, 
										VARIABLE_ACUM_MOVCONT, 
										NROQUIN_ACUM_MOVCONT, 
										NUM_LOTE_MOVCONT, 
										FECHA_VENC_MOVCONT 
									) 
						VALUES		(	@ID_UNEG, 
										@COD_DOCCONT, 
										@NUM_DOCCONT, 
										@NUM_TPDOCCONT, 
										@CUENTA_CONT, 
										@TP_IDPCTE, 
										@CDALT_SUC, 
										@IDENT_PCTE, 
										@DESCRIPCION, 
										@VALOR, 
										@NATURALEZA, 
										@VLBASE, 
										@ID_CC, 
										@ID_BODEGA, 
										@CODALT_INV, 
										@CANT_INV, 
										@CODALT_DEP, 
										@CODALT_BODEGA, 
										@CODALT_UBIC, 
										@CODALT_CC, 
										@ID_AREA, 
										@CODALT_SCC, 
										@TP_ID_TER, 
										@IDENT_TERC, 
										@TP_CON_CAR, 
										@COM_CON_CAR, 
										@NUM_CON_CAR, 
										@VCT_CONCAR, 
										@FECHA_CONT, 
										@NOM_TERC_MOVCONT, 
										@CONCEPTO_NOM_MOVCONT, 
										@VARIABLE_ACUM_MOVCONT, 
										@NROQUIN_ACUM_MOVCONT, 
										@NUM_LOTE_MOVCONT, 
										@FECHA_VENC_MOVCONT 
									) 
 
	--Insercion por cada cuenta por cobrar 
INSERT INTO @TEMPDETCONTABLE 
	SELECT	@ID_UNEG, 
			@COD_DOCCONT, 
			@NUM_DOCCONT, 
			@NUM_TPDOCCONT, 
			ISNULL(@CTA_CXC_CONV,'N.P. (99999)') AS CTA_CXC_ANT_CONV, 
			@TP_IDPCTE, 
			@CDALT_SUC, 
			@IDENT_PCTE, 
			@DESCRIPCION, 
			VLR_TOTAL AS VALOR, 
			'C', 
			@VLBASE, 
			@ID_CC, 
			@ID_BODEGA, 
			@CODALT_INV, 
			@CANT_INV, 
			@CODALT_DEP, 
			@CODALT_BODEGA, 
			@CODALT_UBIC, 
			@CODALT_CC, 
			@ID_AREA, 
			@CODALT_SCC, 
			@TP_ID_TER, 
			@IDENT_TERC, 
			@TP_CON_CAR, 
			@COM_CON_CAR, 
			@NUM_CON_CAR, 
			@VCT_CONCAR, 
			@FECHA_CONT, 
			@NOM_TERC_MOVCONT, 
			@CONCEPTO_NOM_MOVCONT, 
			@VARIABLE_ACUM_MOVCONT, 
			@NROQUIN_ACUM_MOVCONT, 
			@NUM_LOTE_MOVCONT, 
			@FECHA_VENC_MOVCONT 
	FROM	T_CUENTASXCOBRAR INNER JOIN 
				T_CXC_RECAUDO ON T_CUENTASXCOBRAR.ID_CXC=T_CXC_RECAUDO.ID_CXC 
	WHERE    
			CONS_CONT = ISNULL(@consecdoccon,CONS_CONT) AND 
			T_CUENTASXCOBRAR.ID_UNEG = ISNULL(@iduneg,T_CUENTASXCOBRAR.ID_UNEG) AND 
			ID_CONV = ISNULL(@ID_CONV,ID_CONV) AND 
			NU_TP_CONT = ISNULL(@numtpdoccont,NU_TP_CONT) AND 
			TP_DOC_CONT = ISNULL(@tpdocumcont,TP_DOC_CONT) 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontnotcred]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontnotcred];
GO
CREATE FUNCTION [dbo].[fn_generardetcontnotcred] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
CONCEPTO_NOM_MOVCONT INT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NULL, NROQUIN_ACUM_MOVCONT INT NULL, 
NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
AS 
BEGIN 
 
/* 
ESTA CONSULTA SE HACE PARA VERIFICAR LAS CUENTAS DE LOS SERVICIOS A ACREDITAR, 
AGRUPADAS POR CONVEPTO DE SERVICIO, DEPENDENCIA, ESPECIALIDAD Y CUENTA CONTABLE 
*/ 
 
DECLARE @TPIDENTPCTE NVARCHAR(2) 
DECLARE @NUMIDPCTE NVARCHAR(20) 
DECLARE @IDSUC NVARCHAR(20) 
DECLARE @CODALTUNEG NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAVCTO DATETIME 
DECLARE @DIASVCTO INTEGER 
DECLARE @VCTO INTEGER 
declare @IDCONV BIGINT 
DECLARE @TPCONV INT 
 
DECLARE @sumaanticipos float 
DECLARE @vlrpagapcte float 
DECLARE @descuentos float 
DECLARE @CTACAJAFALTANTE NVARCHAR(40) 
DECLARE @ENUMTPDOCCRUCE CHAR(1) 
DECLARE @SUMRECAJA FLOAT 
declare @TPDOCCRUCE CHAR(1) 
DECLARE @NUMDOCCRUCE CHAR(3) 
DECLARE @CONSECDOCCRUCE NVARCHAR(13) 
DECLARE @NUMINTDOCSOP BIGINT 
 
 
SET @IDCONV = ISNULL((SELECT T_NOTAS_RECAUDO.ID_CONV_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg),'') 
 
SET @TPCONV = ISNULL((SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_CONVENIOS.ID_CONV = @IDCONV ),1) 
 
SET @VCTO = 1 /*PORQUE SE DIFIERE A UNA SOLA CUOTA*/ 
 
SET @DIASVCTO = ISNULL((SELECT T_CONVENIOS.DIAS_VCTO_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV =@IDCONV 
),0) 
 
SET  @FECHAVCTO =   (SELECT T_NOTAS_RECAUDO.FECHA_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
			)  
 
SET @TPIDENTPCTE= ISNULL((SELECT  T_PACIENTES.TP_ID_PCTE   
			FROM T_PACIENTES  
			INNER JOIN T_NOTAS_RECAUDO ON T_NOTAS_RECAUDO.ID_PCTE_NOTA = T_PACIENTES.ID_PCTE			 
			WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg),'') 
 
SET @NUMIDPCTE= ISNULL((SELECT  T_PACIENTES.NUM_ID_PCTE 
			FROM T_PACIENTES  
			INNER JOIN T_NOTAS_RECAUDO ON T_NOTAS_RECAUDO.ID_PCTE_NOTA = T_PACIENTES.ID_PCTE			 
			WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg),'N.P. (99999)') 
 
SET @IDSUC = 	ISNULL((SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV =@IDCONV),'') 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
SET @TPIDAPB = ISNULL((SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),1) 
 
SET @NITAPB =	ISNULL((SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV), 
			(SELECT T_EMP.IDEN_EMP FROM T_EMP)) 
 
SET @ENUMTPDOCCRUCE = 	ISNULL((SELECT T_NOTREC_DOCSOP.TP_DOCSOP_NOTA   
		 		FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA= @consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA= @tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA= @numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA = @iduneg),0) 
 
 
SET @NUMINTDOCSOP = 	( 
				SELECT T_NOTREC_DOCSOP.NU_DOCSOP_NOTA   
		 		FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA= @consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA= @tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA= @numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA = @iduneg 
			) 
 
 
IF @ENUMTPDOCCRUCE =1  
BEGIN 
	set @descuentos = (	ISNULL((SELECT T_FAC_PAC.VALDES_SUB_FACPAC  
				FROM  T_FAC_PAC  
				INNER JOIN T_NOTREC_DOCSOP ON  T_NOTREC_DOCSOP.NU_DOCSOP_NOTA = T_FAC_PAC.NU_FACPAC 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				AND T_FAC_PAC.ID_UNEG_FACPAC = T_NOTAS_RECAUDO.ID_UNEG_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg AND T_NOTREC_DOCSOP.TP_DOCSOP_NOTA = '1'),0) 
			) 
	SET @TPDOCCRUCE = 	( SELECT T_FACPAC_CONT.TP_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
				 
	SET @NUMDOCCRUCE  = 	( SELECT T_FACPAC_CONT.NU_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
	 
	SET @CONSECDOCCRUCE  = 	( SELECT T_FACPAC_CONT.CONS_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
 
END 
ELSE 
BEGIN 
	IF @ENUMTPDOCCRUCE=2 
	BEGIN 
		SET @SUMRECAJA = ( 
			SELECT SUM(T_RECAJA.VAL_RECAJA)  
			FROM T_RECAJA	 
			WHERE NU_RECAJA IN 
			( 
				SELECT T_NOTREC_DOCSOP.NU_DOCSOP_NOTA 
				FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg AND T_NOTREC_DOCSOP.TP_DOCSOP_NOTA='2' 
			) 
		) 
		SET @TPDOCCRUCE = 	( SELECT T_UNID_NEGOC.TDOC_RC_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg ) 
				 
		SET @NUMDOCCRUCE  = 	( SELECT T_UNID_NEGOC.DOC_RC_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg ) 
	 
		SET @CONSECDOCCRUCE  = 	( @NUMINTDOCSOP) 
	END 
END 
 
 
 
/*OJO: COMO NO SE MANEJAN CUENTAS POR COBRAR, LAS DEVOLUCIONES NO DEBEN LLEVAR DOCUMENTO CRUCE*/ 
 
/* 
El algoritmo de generacion del detalle contable de las  Notas credito se basa en los siguiente 
UIna nota credito debe generar A LO MAS los siguientes movimientos: 
Anticipos 
Formas de Pago 
Descuentos (si la factura que cruza no es particular y posee descuentos) 
Otros Ingresos (en caso que cruce con un recibo de caja y la sumatoria de las formas de pago no coincida con el monto del recibo de caja) 
 
Lo que se va a hacer es  
*validar el tipo de cruce que tiene el documento 
*De acuerdo a uno u otro generar el detalle contable buscando los descuentos realizados 
o buscando la sumatoria de los recibos de caja 
 
*/ 
IF @ENUMTPDOCCRUCE=0 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
	ISNULL((SELECT CTA_CAJA_FALTANTE_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @iduneg),'N.P. (99999)') AS CUENTA_CAJAS, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	( 
	'FALTANTE '  
	)  AS DESCRIPCION, 
	VLR_NOTA AS VALOR, 
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'' ,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	'', 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC,  
	@CODALTUNEG,  
	'', 
	'' AS COD_ALTER_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	ISNULL(@TPDOCCRUCE,'')  AS TP_DOCCRUCE,  
	ISNULL(@NUMDOCCRUCE,'')   AS NUM_DOCCRUCE,  
	ISNULL(@CONSECDOCCRUCE,'') AS CONSEC_DOCCRUCE,  
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_NOTAS_RECAUDO 
	WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
END 
ELSE 
BEGIN 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
	--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
	( 
		SELECT DISTINCT T_UNID_NEGOC.CTA_ANTPCTE_UNEG 
			FROM T_UNID_NEGOC 
			WHERE ID_UNEG = @iduneg) AS CUENTA_ANTICIPOS, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	( 
		'CRUZA ' + ISNULL(@TPDOCCRUCE,'') + ' ' +  ISNULL(@NUMDOCCRUCE,'') + ' ' + ISNULL(@CONSECDOCCRUCE,'') 
	)  AS DESCRIPCION, 
	/*************************************************** 
	PARA CALCULAR EL VALOR A MANDAR EN LA NOTA CREDITO POR ANTICIPOS,  
	SE DEBE VALIDAR EL TIPO DE DOCUMENTO CRUCE 
	SI ES DOCUMENTO PACIENTE 
	ENVIAR EL MONTO DEL ANTICIPO si  es particular  
	O EL MONTO DEL ANTICIPO MENOS LOS DESCUENTOS SI no ES PARTICULAR 
	SI ES UN RECIBO DE CAJA 
	ENVIA LA SUMATORIA DE LOS RECIBOS DE CAJA CRUZADOS 
	***************************************************/ 
	( 
	CASE 	WHEN @ENUMTPDOCCRUCE=1 THEN 
		(CASE 	WHEN @TPCONV = 8 THEN 
			T_NOTAS_RECAUDO.VLR_NOTA  
		ELSE 
			abs(T_NOTAS_RECAUDO.VLR_NOTA - @descuentos) 
		END 
		) 
		WHEN @ENUMTPDOCCRUCE=2 THEN 
		@SUMRECAJA 
	ELSE 
		T_NOTAS_RECAUDO.VLR_NOTA 
	END  
	)  
	AS VALOR, 
	CASE WHEN (T_NOTAS_RECAUDO.VLR_NOTA - @descuentos)>=0 THEN 
	'D'  
	ELSE 
	'C' 
	END AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'' ,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	'', 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC,  
	@CODALTUNEG,  
	'', 
	'' AS COD_ALTER_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	/*POR EL MOMENTO SOLO SE CRUZA CON UNA FACTURA*/ 
	ISNULL(@TPDOCCRUCE,'')  AS TP_DOCCRUCE,  
	ISNULL(@NUMDOCCRUCE,'')   AS NUM_DOCCRUCE,  
	ISNULL(@CONSECDOCCRUCE,'') AS CONSEC_DOCCRUCE,  
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_NOTAS_RECAUDO 
	WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
END 
 
	 
 
 
 
 
/*DETALLE POR FORMA DE PAGO UTILIZADA AL GENERAR LA DEVOLUCION*/ 
 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
ISNULL( 
	(select T_CTASXFORMAPAGO.CTA_CTASFRMPAGO  
		from T_CTASXFORMAPAGO  
		where T_CTASXFORMAPAGO.ID_UNEG_CTASFRMPAGO= @iduneg  
		and T_CTASXFORMAPAGO.ID_FRMPAG_CTASFRMPAGO= T_NOTREC_FRMPAGO.ID_FRMPAGO 
	),'N.P. (99999)')  
AS CTA_CTASFRMPAGO, 
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
( 
	'DEVOLUCION' 
)  AS DESCRIPCION, 
/*************************************************** 
 
***************************************************/ 
 
T_NOTREC_FRMPAGO.VALOR AS VALOR, 
'C' AS NATURALEZA, 
'0' AS VLR_BASE, 
'' ,  
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
'', 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
'', 
'' AS COD_ALTER_AREA, 
@TPIDAPB ,  
@NITAPB,  
/*POR EL MOMENTO SOLO SE CRUZA CON UNA FACTURA*/ 
 
ISNULL(@TPDOCCRUCE,'') AS TP_DOCCRUCE,  
 
ISNULL(@NUMDOCCRUCE, '')   AS NUM_DOCCRUCE,  
 
ISNULL(@CONSECDOCCRUCE, '')  AS CONSEC_DOCCRUCE,  
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
0, 
0, 
0, 
NULL, 
NULL 
FROM T_NOTAS_RECAUDO 
INNER JOIN T_NOTREC_FRMPAGO ON T_NOTREC_FRMPAGO.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
IF @ENUMTPDOCCRUCE = 1 
BEGIN 
/*SI ES UNA FACTURA VALIDO QUE SEA PARTICULAR Y QUE EL DESCUENTO NO SEA CERO PARA GENERAR EL DETALLE 
CORRESPONDIENTE A DESCUENTOS */ 
IF @TPCONV<>8 AND @descuentos <>0 
	BEGIN 
	 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
		--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
		( 
			SELECT DISTINCT T_CONVENIOS.CTA_DESC_CONV 
			FROM T_CONVENIOS 
				WHERE T_CONVENIOS.ID_CONV =  @IDCONV 
		) AS CUENTA_DESCUENTOS, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		( 
			'DESCUENTOS' 
		)  AS DESCRIPCION, 
		( 
			@descuentos	 
		) AS VALOR, 
		'D' AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'' ,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		'', 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG,  
		'', 
		'' AS COD_ALTER_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		/*POR EL MOMENTO SOLO SE CRUZA CON UNA FACTURA*/ 
		 
		ISNULL(@TPDOCCRUCE,'') AS TP_DOCCRUCE,  
		 
		ISNULL(@NUMDOCCRUCE,'')  AS NUM_DOCCRUCE,  
		 
		ISNULL(@CONSECDOCCRUCE,'') AS CONSEC_DOCCRUCE,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
		0, 
		0, 
		0, 
		NULL, 
		NULL 
		FROM T_NOTAS_RECAUDO 
		WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
						AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
						AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
	END 
END 
ELSE 
BEGIN 
IF  @ENUMTPDOCCRUCE=2 
	BEGIN 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
		--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
		( 
			SELECT DISTINCT T_UNID_NEGOC.CTA_COMIS_UNEG 
				FROM T_UNID_NEGOC 
				WHERE ID_UNEG = @iduneg 
		) AS CUENTA_OTRINGRESOS, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		( 
			'OTROS INGRESOS' 
		)  AS DESCRIPCION, 
		( 
		@SUMRECAJA - T_NOTAS_RECAUDO.VLR_NOTA	 
		) AS VALOR, 
		'C' AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'' ,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		'', 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG,  
		'', 
		'' AS COD_ALTER_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		/*POR EL MOMENTO SOLO SE CRUZA CON UNA FACTURA*/	 
		'' AS TP_DOCCRUCE,  
		'' AS NUM_DOCCRUCE, 	 
		'' AS CONSEC_DOCCRUCE,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
		0, 
		0, 
		0, 
		NULL, 
		NULL 
		FROM T_NOTAS_RECAUDO 
		WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
						AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
						AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
	END 
END 
 
/*AHORA VIENE LA LEGALIZACION DEL ANTICIPO CUNDO SE GENERA LA DEVOLUCION. 
LAS CONDICIONES PARA GENERAR LA DEVOLUCION SON: 
	-QUE SU DOCUMENTO CRUCE SEA LA FACTURA PACIENTE 
	-QUE LA SUMA DE LOS ANTICIPOS SEA MAYOR A LA FACTURA A PAGAR 
 
*/ 
 
IF @ENUMTPDOCCRUCE =1  
BEGIN 
	 
	DECLARE @SUMANTIC FLOAT	 
	 
	SET @SUMANTIC = ( 
		SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
		T_RECAJA.TIPO_RECAJA = '2' AND 
		T_RECAJA.NU_FACPAC_RECAJA IN 
		(SELECT T_FAC_PAC.NU_FACPAC	 
			FROM  T_FAC_PAC  
			-- CAMBIO DE MANUEL PARA LAS NOTA CREDITOS DE FACTURAS PACIENTE SIN DOCUMENTO CONTABLE 
			--LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
				--AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		WHERE T_FAC_PAC.NU_FACPAC = @NUMINTDOCSOP --T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccruce 
			--AND TP_DOC_CONT=@tpdoccruce AND NU_DOC_CONT=@NUMDOCCRUCE 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
	IF @SUMANTIC IS NOT NULL	 
	BEGIN	 
		IF  @SUMANTIC <>0  
		BEGIN 
			IF @CONSECDOCCRUCE IS NOT NULL 
			BEGIN 
				INSERT INTO @DETALLECONTABLE 
				SELECT * FROM FN_GENERARDETCONTFACPACANTICIPOS(@iduneg,	@TPDOCCRUCE, @NUMDOCCRUCE , @CONSECDOCCRUCE, @tpdocumcont ,@numtpdoccont ,@consecdoccon ) 
			END 
			ELSE 
			BEGIN 
				INSERT INTO @DETALLECONTABLE 
				SELECT * FROM FN_GENERARDETSINCONTFACPACANTICIPOS(@iduneg,@NUMINTDOCSOP, @tpdocumcont ,@numtpdoccont ,@consecdoccon ) 
			END 
		END 
	END 
	 
END 
	RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontnotdebito]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontnotdebito];
GO
--SELECT * FROM fn_generardetcontnotcred(5,'C',1, 59) 
CREATE FUNCTION [dbo].[fn_generardetcontnotdebito] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
CONCEPTO_NOM_MOVCONT INT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NULL, NROQUIN_ACUM_MOVCONT INT NULL, 
NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
AS 
BEGIN 
 
/* 
ESTA CONSULTA SE HACE PARA VERIFICAR LAS CUENTAS DE LOS SERVICIOS A ACREDITAR, 
AGRUPADAS POR CONVEPTO DE SERVICIO, DEPENDENCIA, ESPECIALIDAD Y CUENTA CONTABLE 
*/ 
 
DECLARE @TPIDENTPCTE NVARCHAR(2) 
DECLARE @NUMIDPCTE NVARCHAR(20) 
DECLARE @IDSUC NVARCHAR(20) 
DECLARE @CODALTUNEG NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAVCTO DATETIME 
DECLARE @DIASVCTO INTEGER 
DECLARE @VCTO INTEGER 
declare @IDCONV BIGINT 
DECLARE @TPCONV INT 
 
DECLARE @sumaanticipos float 
DECLARE @vlrpagapcte float 
DECLARE @descuentos float 
DECLARE @CTACAJAFALTANTE NVARCHAR(40) 
DECLARE @ENUMTPDOCCRUCE CHAR(1) 
DECLARE @SUMRECAJA FLOAT 
declare @TPDOCCRUCE CHAR(1) 
DECLARE @NUMDOCCRUCE CHAR(3) 
DECLARE @CONSECDOCCRUCE NVARCHAR(13) 
DECLARE @NUMINTDOCSOP BIGINT 
 
 
SET @IDCONV = (SELECT T_NOTAS_RECAUDO.ID_CONV_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg) 
 
SET @TPCONV = (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_CONVENIOS.ID_CONV = @IDCONV ) 
 
SET @VCTO = 1 /*PORQUE SE DIFIERE A UNA SOLA CUOTA*/ 
 
SET @DIASVCTO = (SELECT T_CONVENIOS.DIAS_VCTO_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV =@IDCONV 
) 
 
SET  @FECHAVCTO =   (SELECT T_NOTAS_RECAUDO.FECHA_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
			)  
 
SET @TPIDENTPCTE= ISNULL((SELECT  T_PACIENTES.TP_ID_PCTE   
			FROM T_PACIENTES  
			INNER JOIN T_NOTAS_RECAUDO ON T_NOTAS_RECAUDO.ID_PCTE_NOTA = T_PACIENTES.ID_PCTE			 
			WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg),'') 
 
SET @NUMIDPCTE= ISNULL((SELECT  T_PACIENTES.NUM_ID_PCTE 
			FROM T_PACIENTES  
			INNER JOIN T_NOTAS_RECAUDO ON T_NOTAS_RECAUDO.ID_PCTE_NOTA = T_PACIENTES.ID_PCTE			 
			WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg),'N.P. (99999)') 
 
SET @IDSUC = 	ISNULL((SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV =@IDCONV),'') 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
SET @TPIDAPB = ISNULL((SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),1) 
 
SET @NITAPB =	ISNULL((SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV), 
			(SELECT T_EMP.IDEN_EMP FROM T_EMP)) 
 
/*SET @ENUMTPDOCCRUCE = 	ISNULL((SELECT T_NOTREC_DOCSOP.TP_DOCSOP_NOTA   
		 		FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA= @consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA= @tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA= @numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA = @iduneg),0) 
 
 
SET @NUMINTDOCSOP = 	( 
				SELECT T_NOTREC_DOCSOP.NU_DOCSOP_NOTA   
		 		FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA= @consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA= @tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA= @numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA = @iduneg 
			) 
 
 
IF @ENUMTPDOCCRUCE =1  
BEGIN 
	set @descuentos = (	ISNULL((SELECT T_FAC_PAC.VALDES_SUB_FACPAC  
				FROM  T_FAC_PAC  
				INNER JOIN T_NOTREC_DOCSOP ON  T_NOTREC_DOCSOP.NU_DOCSOP_NOTA = T_FAC_PAC.NU_FACPAC 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg AND T_NOTREC_DOCSOP.TP_DOCSOP_NOTA = '1'),0) 
			) 
	SET @TPDOCCRUCE = 	( SELECT T_FACPAC_CONT.TP_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
				 
	SET @NUMDOCCRUCE  = 	( SELECT T_FACPAC_CONT.NU_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
	 
	SET @CONSECDOCCRUCE  = 	( SELECT T_FACPAC_CONT.CONS_DOC_CONT FROM T_FACPAC_CONT WHERE NU_FACPAC_CONT = @NUMINTDOCSOP) 
 
END 
ELSE 
BEGIN 
	IF @ENUMTPDOCCRUCE=2 
	BEGIN 
		SET @SUMRECAJA = ( 
			SELECT SUM(T_RECAJA.VAL_RECAJA)  
			FROM T_RECAJA	 
			WHERE NU_RECAJA IN 
			( 
				SELECT T_NOTREC_DOCSOP.NU_DOCSOP_NOTA 
				FROM T_NOTREC_DOCSOP 
				INNER JOIN T_NOTAS_RECAUDO ON T_NOTREC_DOCSOP.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg AND T_NOTREC_DOCSOP.TP_DOCSOP_NOTA='2' 
			) 
		) 
		SET @TPDOCCRUCE = 	( SELECT T_UNID_NEGOC.TDOC_RC_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg ) 
				 
		SET @NUMDOCCRUCE  = 	( SELECT T_UNID_NEGOC.DOC_RC_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG = @iduneg ) 
	 
		SET @CONSECDOCCRUCE  = 	( @NUMINTDOCSOP) 
	END 
END 
 
*/ 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
	ISNULL((SELECT CTA_CAJA_SOBRANTE_UNEG FROM T_UNID_NEGOC WHERE ID_UNEG = @iduneg),'N.P. (99999)') AS CUENTA_CAJAS, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	( 
	'SOBRANTE '  
	)  AS DESCRIPCION, 
	VLR_NOTA AS VALOR, 
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'' ,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	'', 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC,  
	@CODALTUNEG,  
	'', 
	'' AS COD_ALTER_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	ISNULL(@TPDOCCRUCE,'')  AS TP_DOCCRUCE,  
	ISNULL(@NUMDOCCRUCE,'')   AS NUM_DOCCRUCE,  
	ISNULL(@CONSECDOCCRUCE,'') AS CONSEC_DOCCRUCE,  
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_NOTAS_RECAUDO 
	WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
 
/*DETALLE POR FORMA DE PAGO UTILIZADA AL GENERAR LA DEVOLUCION*/ 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
	ISNULL( 
	(select T_CTASXFORMAPAGO.CTA_CTASFRMPAGO  
		from T_CTASXFORMAPAGO  
		where T_CTASXFORMAPAGO.ID_UNEG_CTASFRMPAGO= @iduneg  
		and T_CTASXFORMAPAGO.ID_FRMPAG_CTASFRMPAGO= T_NOTREC_FRMPAGO.ID_FRMPAGO 
	),'N.P. (99999)')  
	AS CTA_CTASFRMPAGO, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	( 
		'INGRESO' 
	)  AS DESCRIPCION, 
	T_NOTREC_FRMPAGO.VALOR AS VALOR, 
	'D' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'' ,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	'', 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC,  
	@CODALTUNEG,  
	'', 
	'' AS COD_ALTER_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	ISNULL(@TPDOCCRUCE,'') AS TP_DOCCRUCE,  
	ISNULL(@NUMDOCCRUCE, '')   AS NUM_DOCCRUCE,  
	ISNULL(@CONSECDOCCRUCE, '')  AS CONSEC_DOCCRUCE,  
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_NOTAS_RECAUDO 
	INNER JOIN T_NOTREC_FRMPAGO ON T_NOTREC_FRMPAGO.ID_NOTA = T_NOTAS_RECAUDO.ID_NOTA 
	WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
/*IF @ENUMTPDOCCRUCE = 1 
BEGIN 
	IF @TPCONV<>8 AND @descuentos <>0 
	BEGIN 
	 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
		--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
		( 
			SELECT DISTINCT T_CONVENIOS.CTA_DESC_CONV 
			FROM T_CONVENIOS 
				WHERE T_CONVENIOS.ID_CONV =  @IDCONV 
		) AS CUENTA_DESCUENTOS, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		( 
			'DESCUENTOS' 
		)  AS DESCRIPCION, 
		( 
			@descuentos	 
		) AS VALOR, 
		'D' AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'' ,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		'', 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG,  
		'', 
		'' AS COD_ALTER_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		 
		ISNULL(@TPDOCCRUCE,'') AS TP_DOCCRUCE,  
		 
		ISNULL(@NUMDOCCRUCE,'')  AS NUM_DOCCRUCE,  
		 
		ISNULL(@CONSECDOCCRUCE,'') AS CONSEC_DOCCRUCE,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER,  
		0, 
		0, 
		0 
		FROM T_NOTAS_RECAUDO 
		WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
						AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
						AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
	END 
END 
ELSE 
BEGIN 
	IF  @ENUMTPDOCCRUCE=2 
	BEGIN 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
		--CONSULTA DE CUENTAS A MOVER PARA  LOS ANTICIPOS 
		( 
			SELECT DISTINCT T_UNID_NEGOC.CTA_COMIS_UNEG 
				FROM T_UNID_NEGOC 
				WHERE ID_UNEG = @iduneg 
		) AS CUENTA_OTRINGRESOS, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		( 
			'OTROS INGRESOS' 
		)  AS DESCRIPCION, 
		( 
		@SUMRECAJA - T_NOTAS_RECAUDO.VLR_NOTA	 
		) AS VALOR, 
		'C' AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'' ,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		'', 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG,  
		'', 
		'' AS COD_ALTER_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		'' AS TP_DOCCRUCE,  
		'' AS NUM_DOCCRUCE, 	 
		'' AS CONSEC_DOCCRUCE,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER,  
		0, 
		0, 
		0 
		FROM T_NOTAS_RECAUDO 
		WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
						AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
						AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
	END 
END 
*/ 
 
/*IF @ENUMTPDOCCRUCE =1  
BEGIN 
	 
	DECLARE @SUMANTIC FLOAT	 
	 
	SET @SUMANTIC = ( 
		SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
		T_RECAJA.TIPO_RECAJA = '2' AND 
		T_RECAJA.NU_FACPAC_RECAJA IN 
		(SELECT T_FAC_PAC.NU_FACPAC	 
			FROM  T_FAC_PAC  
			-- CAMBIO DE MANUEL PARA LAS NOTA CREDITOS DE FACTURAS PACIENTE SIN DOCUMENTO CONTABLE 
			--LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
				--AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
		WHERE T_FAC_PAC.NU_FACPAC = @NUMINTDOCSOP --T_FACPAC_CONT.CONS_DOC_CONT=@consecdoccruce 
			--AND TP_DOC_CONT=@tpdoccruce AND NU_DOC_CONT=@NUMDOCCRUCE 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
	IF @SUMANTIC IS NOT NULL	 
	BEGIN	 
		IF  @SUMANTIC <>0  
		BEGIN 
			IF @CONSECDOCCRUCE IS NOT NULL 
			BEGIN 
				INSERT INTO @DETALLECONTABLE 
				SELECT * FROM FN_GENERARDETCONTFACPACANTICIPOS(@iduneg,	@TPDOCCRUCE, @NUMDOCCRUCE , @CONSECDOCCRUCE, @tpdocumcont ,@numtpdoccont ,@consecdoccon ) 
			END 
			ELSE 
			BEGIN 
				INSERT INTO @DETALLECONTABLE 
				SELECT * FROM FN_GENERARDETSINCONTFACPACANTICIPOS(@iduneg,@NUMINTDOCSOP, @tpdocumcont ,@numtpdoccont ,@consecdoccon ) 
			END 
		END 
	END 
	 
END*/ 
	RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontnotsalida]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontnotsalida];
GO
/***************************************************************************************************** 
Nombre :		fn_generardetcontnotsalida 
Modificado por:	Jully Montoya 
fecha:			15/02/2011 
Descripcion:    Se agrega el parametro el tipo de nota de salida y se compara con t_nsalidaxmvtos  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardetcontnotsalida] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint, 
	@tpNota char 
) 
 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
as 
BEGIN 
 
DECLARE @CODALTUNEG NVARCHAR(4) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
 
/*GENERA DETALLE CONTABLE PARA LA CUENTA DE SALIDA DE INVENTARIOS*/ 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
/*CONSULTA DE CUENTAS A MOVER*/ 
( 
CASE WHEN view_infodetalledocumentos.TP_SER_MVTO = '2' then 
	isnull(( 
	SELECT DISTINCT CTA_SALINV_CCMED  
	FROM T_CONF_UNEGMED WHERE  
		ID_GRPCMED_CCMED = 
			(SELECT ID_GRPCONT_MED FROM T_MEDICAMENTO WHERE ID_MED=view_infodetalledocumentos.CODSER_MVTO)   
		AND ID_CONFUN_CCMED = @iduneg  
		AND T_CONF_UNEGMED.ID_CC = VIEW_INFODETALLEDOCUMENTOS.CODCC_MVTO 
	),'N.P. (99999)') 
WHEN view_infodetalledocumentos.TP_SER_MVTO = '3' then 
	isnull(( 
	SELECT DISTINCT  CTA_SALINV_CCELE  
	FROM T_CONF_UNEGELE WHERE  
		ID_GRPCELE_CCELE = 
			(SELECT CD_GRPCONT_ELE FROM T_ELEMENTOS WHERE CD_ELE=view_infodetalledocumentos.CODSER_MVTO)   
		AND ID_CONFUN_CCELE = @iduneg  
		AND T_CONF_UNEGELE.ID_CC = VIEW_INFODETALLEDOCUMENTOS.CODCC_MVTO 
	),'N.P. (99999)') 
 
END )AS CTA_SALIDA, 
view_infodetalledocumentos.TP_ID_PCTE, 
view_infodetalledocumentos.CD_ALT_SUC, 
view_infodetalledocumentoS.NUM_ID_PCTE, 
view_infodetalledocumentos.NOM_PROD, 
SUM(view_infodetalledocumentos.COSTO_MVTO) * SUM(view_infodetalledocumentos.CT_SER_MVTO) as valor, 
'C' AS NATURALEZA, 
'0' AS VLR_BASE, 
ISNULL(view_infodetalledocumentos.CODCC_MVTO,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_BOD_MVTO,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALT_PROD,'N.P. (99999)'), 
sum(view_infodetalledocumentos.CT_SER_MVTO), 
ISNULL(view_infodetalledocumentos.COD_ALTER_CC,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALT_BOD,'N.P. (99999)'), 
''AS COD_ALT_UBI, 
ISNULL(@CODALTUNEG,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.ID_AREA,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALTER_AREA,'N.P. (99999)'), 
( 
	SELECT T_APB.TIPO_DOC_APB  
	FROM T_APB  
	INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
	WHERE T_SUCURSAL_APB.ID_SUC = view_infodetalledocumentos.ID_SUC 
),  
( 
	SELECT T_APB.NIT_APB  
	FROM T_APB  
	INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
	WHERE T_SUCURSAL_APB.ID_SUC = view_infodetalledocumentos.ID_SUC 
),  
@tpdocumcont , 
@numtpdoccont , 
@consecdoccon ,  
'', 
T_NSALIDAxMVTOS.FECHA_GEN AS FECHA, 
'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
0, 
0, 
0, 
T_NSALIDAxMVTOS.NUM_LOTE, 
T_NSALIDAxMVTOS.FECHA_VENCIMIENTO   
FROM view_infodetalledocumentos 
INNER JOIN T_NSALIDAxMVTOS ON T_NSALIDAxMVTOS.ID_MVTO = view_infodetalledocumentos.ID_MVTO 
	--INNER JOIN T_MVTOS ON T_NSALIDAxMVTOS.ID_MVTO = T_MVTOS.ID_MVTO 
WHERE T_NSALIDAxMVTOS.CONSEC_DOC = @consecdoccon 
	AND T_NSALIDAxMVTOS.NDOC_CONT = @numtpdoccont 
	AND T_NSALIDAxMVTOS.TPDOC_CONT = @tpdocumcont 
	AND T_NSALIDAXMVTOS.TP_NOTA = @tpnota 
	AND view_infodetalledocumentos.ID_UNEG_ADM =@iduneg 
	AND view_infodetalledocumentos.TP_SER_MVTO <>'1'  
	AND ISNULL((T_NSALIDAXMVTOS.ID_PQTE) , 0 )= isnull(view_infodetalledocumentos.ID_PAQ ,0) 
group by view_infodetalledocumentos.CODCC_MVTO,view_infodetalledocumentos.COD_BOD_MVTO, 
	view_infodetalledocumentos.CODSER_MVTO, view_infodetalledocumentos.VLUNIT_SER_MVTO,  
	view_infodetalledocumentos.COD_CTO_SER_MVTO, view_infodetalledocumentos.TP_ID_PCTE , 
	view_infodetalledocumentos.NUM_ID_PCTE,  
	view_infodetalledocumentos.CD_ALT_SUC, view_infodetalledocumentos.COD_ALT_PROD,  
	view_infodetalledocumentos.COD_ALT_BOD,  
	view_infodetalledocumentos.COD_ALTER_CC,  
	view_infodetalledocumentos.COD_UNEG,  
	view_infodetalledocumentos.COD_ALTER_AREA,  
	view_infodetalledocumentos.ID_AREA,  
	view_infodetalledocumentos.TP_SER_MVTO,  
	view_infodetalledocumentos.NOM_PROD,ID_SUC,T_NSALIDAxMVTOS.FECHA_GEN, 
	T_NSALIDAxMVTOS.NUM_LOTE, 
	T_NSALIDAxMVTOS.FECHA_VENCIMIENTO   
 
 
 
/*GENERA DETALLE CONTABLE PARA LA CUENTA DE ENTRADA DE INVENTARIOS*/ 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, @tpdocumcont ,  @consecdoccon, @numtpdoccont , 
 
/*CONSULTA DE CUENTAS A MOVER*/ 
( 
CASE WHEN view_infodetalledocumentos.TP_SER_MVTO = '2' then 
	isnull(( 
	SELECT CTA_COSINV_CCMED  
	FROM T_CONF_UNEGMED WHERE  
		ID_GRPCMED_CCMED = 
			(SELECT ID_GRPCONT_MED FROM T_MEDICAMENTO WHERE ID_MED=view_infodetalledocumentos.CODSER_MVTO)   
		AND ID_CONFUN_CCMED = @iduneg  
		AND T_CONF_UNEGMED.ID_CC = VIEW_INFODETALLEDOCUMENTOS.CODCC_MVTO 
	),'N.P. (99999)') 
WHEN view_infodetalledocumentos.TP_SER_MVTO = '3' then 
	isnull(( 
	SELECT  CTA_COSINV_CCELE  
	FROM T_CONF_UNEGELE WHERE  
		ID_GRPCELE_CCELE = 
			(SELECT CD_GRPCONT_ELE FROM T_ELEMENTOS WHERE CD_ELE=view_infodetalledocumentos.CODSER_MVTO)   
		AND ID_CONFUN_CCELE = @iduneg  
		AND T_CONF_UNEGELE.ID_CC = VIEW_INFODETALLEDOCUMENTOS.CODCC_MVTO 
	),'N.P. (99999)') 
 
END )AS CTA_ENTRADA, 
view_infodetalledocumentos.TP_ID_PCTE, 
view_infodetalledocumentos.CD_ALT_SUC, 
view_infodetalledocumentoS.NUM_ID_PCTE, 
view_infodetalledocumentos.NOM_PROD, 
SUM(view_infodetalledocumentos.COSTO_MVTO) * SUM(view_infodetalledocumentos.CT_SER_MVTO) as valor, 
'D' AS NATURALEZA, 
'0' AS VLR_BASE, 
ISNULL(view_infodetalledocumentos.CODCC_MVTO,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_BOD_MVTO,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALT_PROD,'N.P. (99999)'), 
sum(view_infodetalledocumentos.CT_SER_MVTO), 
ISNULL(view_infodetalledocumentos.COD_ALTER_CC,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALT_BOD,'N.P. (99999)'), 
''AS COD_ALT_UBI, 
ISNULL(@CODALTUNEG,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.ID_AREA,'N.P. (99999)'), 
ISNULL(view_infodetalledocumentos.COD_ALTER_AREA,'N.P. (99999)'), 
( 
	SELECT T_APB.TIPO_DOC_APB  
	FROM T_APB  
	INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
	WHERE T_SUCURSAL_APB.ID_SUC = view_infodetalledocumentos.ID_SUC 
),  
( 
	SELECT T_APB.NIT_APB  
	FROM T_APB  
	INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
	WHERE T_SUCURSAL_APB.ID_SUC = view_infodetalledocumentos.ID_SUC 
),  
@tpdocumcont , 
@numtpdoccont , 
@consecdoccon ,  
'',  
T_NSALIDAxMVTOS.FECHA_GEN AS FECHA, 
/*(SELECT MAX(HORA_MVTO)  
	FROM T_MVTOS  
	INNER JOIN T_NSALIDAxMVTOS ON T_NSALIDAxMVTOS.ID_MVTO = T_MVTOS.ID_MVTO 
WHERE T_NSALIDAxMVTOS.CONSEC_DOC = @consecdoccon 
AND T_NSALIDAxMVTOS.NDOC_CONT = @numtpdoccont 
AND T_NSALIDAxMVTOS.TPDOC_CONT = @tpdocumcont 
) AS FECHA,  */ 
'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
0, 
0, 
0, 
T_NSALIDAxMVTOS.NUM_LOTE, 
T_NSALIDAxMVTOS.FECHA_VENCIMIENTO   
FROM view_infodetalledocumentos 
INNER JOIN T_NSALIDAxMVTOS ON T_NSALIDAxMVTOS.ID_MVTO = view_infodetalledocumentos.ID_MVTO 
WHERE T_NSALIDAxMVTOS.CONSEC_DOC = @consecdoccon 
AND T_NSALIDAxMVTOS.NDOC_CONT = @numtpdoccont 
AND T_NSALIDAxMVTOS.TPDOC_CONT = @tpdocumcont 
AND T_NSALIDaXMVTOS.TP_NOTA = @tpNota 
AND view_infodetalledocumentos.ID_UNEG_ADM =@iduneg 
AND view_infodetalledocumentos.TP_SER_MVTO <>'1'  
AND ISNULL((T_NSALIDAXMVTOS.ID_PQTE) , 0 )= isnull(view_infodetalledocumentos.ID_PAQ ,0) 
group by CODCC_MVTO,COD_BOD_MVTO, CODSER_MVTO, 	VLUNIT_SER_MVTO, COD_CTO_SER_MVTO, TP_ID_PCTE ,NUM_ID_PCTE, 
			NUM_ID_PCTE, CD_ALT_SUC, COD_ALT_PROD, COD_ALT_BOD, COD_ALTER_CC, COD_UNEG, COD_ALTER_AREA, ID_AREA, TP_SER_MVTO, NOM_PROD, ID_SUC, 
			T_NSALIDAxMVTOS.FECHA_GEN,T_NSALIDAxMVTOS.NUM_LOTE,T_NSALIDAxMVTOS.FECHA_VENCIMIENTO  
RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetsincontfacpacanticipos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetsincontfacpacanticipos];
GO
CREATE FUNCTION [dbo].[fn_generardetsincontfacpacanticipos] 
( 
	@iduneg int, 
	@consecdoccon bigint, 
	@tpdocumcontlegaliz nvarchar(3) = null, 
	@numtpdoccontlegaliz smallint = null, 
	@consecdocconlegaliz bigint = null 
) 
 
RETURNS @DETALLECONTABLE TABLE 
( 
	ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT BIGINT NOT NULL, NUM_TPDOCCONT SMALLINT NOT NULL, 
	CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL, 
	DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL, 
	ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL, 
	CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,  
	CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL, 
	IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR SMALLINT NOT NULL, NUM_CON_CAR BIGINT NOT NULL, 
	VCT_CONCAR SMALLINT NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(30) NOT NULL, 
	CONCEPTO_NOM_MOVCONT INT NOT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NOT NULL, NROQUIN_ACUM_MOVCONT INT NOT NULL, 
	NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL 
) 
 
 
as 
BEGIN 
 
declare @sumaanticipos float 
declare @vlrpagapcte float 
declare @descuentos float 
declare @tpconv int 
DECLARE @vlrctaanticipos float 
declare @recaudos float 
 
DECLARE @TPIDENTPCTE NVARCHAR(2) 
DECLARE @NUMIDPCTE NVARCHAR(20) 
DECLARE @IDSUC NVARCHAR(20) 
DECLARE @CODALTUNEG NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(50) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @FECHAVCTO DATETIME 
DECLARE @DIASVCTO INTEGER 
DECLARE @VCTO INTEGER 
 
 
/*se agregan estos parametros 
	@@tpdocumcontlegaliz nvarchar(3) = null, 
	@numtpdoccontlegaliz smallint = null, 
	@consecdocconlegaliz bigint = null, 
 
porque no siempre se legaliza sobre una factura paciente, sino tambien sobre una devolucion o sobre un 
recibo de caja, entonces el documento que debe quedar como de legalizacion es la 
devolucion o el recaja 
 
*/ 
if @tpdocumcontlegaliz is  null 
begin 
	set @tpdocumcontlegaliz = '' 
end	 
 
if @numtpdoccontlegaliz is  null 
begin 
	set @numtpdoccontlegaliz = '' 
end 
 
if @consecdocconlegaliz is  null 
begin 
	set @consecdocconlegaliz = '' 
end 
 
 
 
 
SET @VCTO = 1 /*PORQUE SE DIFIERE A UNA SOLA CUOTA*/ 
 
SET @DIASVCTO = (SELECT T_CONVENIOS.DIAS_VCTO_CONV  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV IN  
				(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
					FROM  T_FAC_PAC  
				WHERE T_FAC_PAC.NU_FACPAC =@consecdoccon 
					AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
) 
 
SET  @FECHAVCTO =   (SELECT DATEADD(day,@DIASVCTO,T_FAC_PAC.FECH_FACPAC) 
				FROM  T_FAC_PAC  
				WHERE NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			)  
 
SET @TPIDENTPCTE= (SELECT  T_PACIENTES.TP_ID_PCTE   
			FROM T_PACIENTES  
				INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
				INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
				INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
						AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		   ) 
SET @NUMIDPCTE= (SELECT  T_PACIENTES.NUM_ID_PCTE 
			FROM T_PACIENTES  
				INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_PCTE_ADM = T_PACIENTES.ID_PCTE 
				INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC = T_ADMISIONES.ID_AMSION 
				INNER JOIN T_FAC_PAC ON T_ADXFAC.NU_FACTPAC_ADXFAC = T_FAC_PAC.NU_FACPAC 
					AND T_ADXFAC.ID_UNEG_ADXFAC = T_FAC_PAC.ID_UNEG_FACPAC 
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
 
SET @IDSUC = (SELECT T_SUCURSAL_APB.CD_ALT_SUC 
			FROM T_CONVENIOS 
			INNER JOIN T_SUCURSAL_APB ON T_CONVENIOS.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		WHERE T_CONVENIOS.ID_CONV IN  
			(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC 				 
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = (SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
						FROM  T_FAC_PAC  
					WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
						AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
						 ) 
SET @NITAPB =(SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
						FROM  T_FAC_PAC  
					WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
						AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
 
SET @sumaanticipos =  
	( 
	SELECT SUM(T_RECAJA.VAL_RECAJA)FROM T_RECAJA WHERE  
	T_RECAJA.TIPO_RECAJA = '2' AND 
	T_RECAJA.NU_FACPAC_RECAJA IN 
	(SELECT T_FAC_PAC.NU_FACPAC	 
				FROM  T_FAC_PAC  
				WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
					AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
	) 
 
 
set @tpconv = (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS  
			INNER JOIN T_FAC_PAC ON T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
		 WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		)  
 
set @vlrpagapcte = 	( 
			SELECT (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC)  
				FROM  T_FAC_PAC  
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			) 
 
set @descuentos = (	SELECT T_FAC_PAC.VALDES_SUB_FACPAC  
				FROM  T_FAC_PAC  
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
		) 
 
 
/*ESTA VALIDACION SE REALIZA CON EL FIN DE IDENTIFICAR CUANDO MUEVO DESCUENTOS Y CUANDO NO*/ 
 
if (@sumaanticipos = (@vlrpagapcte-@descuentos)) 
	begin 
/*SE DEBEN DESCONTAR LOS DESCUENTOS PORQUE SE VAN A CONTABILIZAR 
MAS ADELANTE AQUI MISMO 
*/ 
		set @vlrctaanticipos = (@vlrpagapcte-@descuentos) 
		set @recaudos = @vlrpagapcte 
	end 
else 
/* 
NO SE DEBEN DESCONTAR LOS DESCUENTOS YA QUE SE CONTABILIZAN EN LA NOTA CREDITO 
*/ 
	IF (@sumaanticipos > (@vlrpagapcte-@descuentos)) 
	BEGIN 
		set @vlrctaanticipos = @vlrpagapcte 
		set @recaudos = @vlrpagapcte	 
 
	END 
	ELSE 
 
	begin 
		set @vlrctaanticipos = @sumaanticipos 
		set @recaudos = @sumaanticipos 
	end 
 
 
/* 
NO SE DEBEN DESCONTAR LOS DESCUENTOS YA QUE SE CONTABILIZAN EN EL RECIBO DE CAJA 
*/ 
 
 
--MOVER CUENTA ANTICIPOS CON EL VLRCTAANTI 
INSERT INTO @DETALLECONTABLE 
SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
( 
	SELECT T_UNID_NEGOC.CTA_ANTPCTE_UNEG FROM T_UNID_NEGOC  
	WHERE T_UNID_NEGOC.ID_UNEG = T_FAC_PAC.ID_UNEG_FACPAC 
) AS CUENTA_ANTICIPOS,  
@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
'ANTICIPOS' AS DESC_CTA_DESCUENTOS,  
@vlrctaanticipos AS VALOR,  
'D' AS NATURALEZA, 
'0' AS VLR_BASE,  
'0' AS CODCC_MVTO,   
'' AS ID_BOD,  
'' AS CODALT_INV,  
'' AS CANT_INV, 
('N.P. (99999)') AS CODALT_CC, 
'' AS CODALT_BOD,  
'' AS CODALT_UBIC,  
@CODALTUNEG,  
('0') AS ID_AREA, 
('N.P. (99999)') AS CODALT_AREA, 
@TPIDAPB ,  
@NITAPB,  
'', 
'', 
@consecdoccon,   
@VCTO,  
@FECHAVCTO,  
'' AS NOMTER,/*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
0, 
0, 
0, 
NULL, 
NULL			 
FROM T_FAC_PAC  
INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
	AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
GROUP BY T_FAC_PAC.ID_UNEG_FACPAC 
 
IF @tpconv= 8 
	BEGIN 
	--MOVER CXC CON VLR PAGAR PCTE 
		INSERT INTO @DETALLECONTABLE 
		SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
		( 
			SELECT  CASE WHEN CTA_PUENCXC_CONV='' OR CTA_PUENCXC_CONV IS NULL THEN  
					'N.P. (99999)'  
				ELSE  
					CTA_PUENCXC_CONV  
				END  
			FROM T_CONVENIOS  
			WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
		) AS CUENTA_PUENTE, 
		@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
		'LEGALIZACION ANTICIPO' AS DESC_CTA_PUENTE,  
		/*SI LOS ANTICIPOS SON MAYORES O IGUALES AL VALOR A PAGAR POR EL PACIENTE, SE DEBE ENVIAR EL VALOR DEL 
		VALOR A PAGAR POR EL PACIENTE . SI NO, SE ENVIA EL VALOR DEL ANTICIPO*/ 
		CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
				ABS(@recaudos) 
			ELSE 
				0 --ABS((T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC))) 
			END  
		AS VALOR, 
		 
		CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
				CASE WHEN (@recaudos)>0 THEN 
					'C' 
				ELSE 
					'D' 
				END 
			ELSE 
				--CASE WHEN (T_FAC_PAC.VALBRUT_FACPAC +  T_FAC_PAC.IVA_FACPAC  - (T_FAC_PAC.VAL_CMOD_FACPAC +  T_FAC_PAC.VAL_COP_FACPAC + T_FAC_PAC.VAL_COM_FACPAC)) > 0 THEN 
					--'D' 
				--ELSE 
					'C' 
				--END 
			END  
		AS NATURALEZA, 
		'0' AS VLR_BASE, 
		'0' AS CODCC_MVTO,  
		'' AS ID_BOD,  
		'' AS CODALT_INV,  
		'' AS CANT_INV, 
		('N.P. (99999)') AS CODALT_CC, 
		'' AS CODALT_BOD,  
		'' AS CODALT_UBIC,  
		@CODALTUNEG, 		('0') AS ID_AREA, 
		('N.P. (99999)') AS CODALT_AREA, 
		@TPIDAPB ,  
		@NITAPB,  
		'' ,  
		'' , 
		@consecdoccon,  
		@VCTO,  
		@FECHAVCTO,  
		'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
		0, 
		0, 
		0, 
		NULL, 
		NULL 
		FROM T_FAC_PAC  
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
		WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
	 
 
	END 
ELSE 
	BEGIN 
	--MOVER RECAUDO A FAVOR DE TERCEROS CON VLR PAGAR PCTE 
 
	INSERT INTO @DETALLECONTABLE 
	SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
	( 
		SELECT  CASE WHEN CTA_RECAU_CONV='' OR CTA_RECAU_CONV IS NULL THEN  
				'N.P. (99999)'  
			ELSE  
				CTA_RECAU_CONV  
			END  
		FROM T_CONVENIOS  
		WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
	) AS CTA_CUOTA_RECUP, 
	@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
	'LEGALIZACION ANTICIPO' AS DESC_CTA_CUOTA_RECUP, 
	CASE WHEN (SELECT T_CONVENIOS.ID_TP_CONV FROM T_CONVENIOS WHERE T_FAC_PAC.ID_CONV_FACPAC = T_CONVENIOS.ID_CONV) = 8 THEN 
		0 
	ELSE 
		(@recaudos)  
	END AS VALOR, 
	'C' AS NATURALEZA, 
	'0' AS VLR_BASE, 
	'0' AS CODCC_MVTO,  
	'' AS ID_BOD,  
	'' AS CODALT_INV,  
	'' AS CANT_INV, 
	('N.P. (99999)') AS CODALT_CC, 
	'' AS CODALT_BOD,  
	'' AS CODALT_UBIC, 
	@CODALTUNEG AS CODALT_UNEG,  
	('0') AS ID_AREA, 
	('N.P. (99999)') AS CODALT_AREA, 
	@TPIDAPB ,  
	@NITAPB,  
	'' ,  
	'' , 
	@consecdoccon,   
	@VCTO,  
	@FECHAVCTO,  
	'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
	0, 
	0, 
	0, 
	NULL, 
	NULL 
	FROM T_FAC_PAC  
		INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
		WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
			AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
 
 
	if (@sumaanticipos = (@vlrpagapcte - @descuentos)) 
		begin 
			INSERT INTO @DETALLECONTABLE 
			SELECT @iduneg, @tpdocumcontlegaliz ,  @consecdocconlegaliz, @numtpdoccontlegaliz , 
			( 
				SELECT CASE WHEN CTA_DESC_CONV='' OR CTA_DESC_CONV IS NULL THEN  
						'N.P. (99999)'  
					ELSE  
						CTA_DESC_CONV  
					END  
				FROM T_CONVENIOS  
				WHERE T_CONVENIOS.ID_CONV = T_FAC_PAC.ID_CONV_FACPAC 
			) AS CUENTA_DESCUENTOS,  
			@TPIDENTPCTE, @IDSUC,  @NUMIDPCTE, 
			'DESCUENTOS' AS DESC_CTA_DESCUENTOS,  
			SUM(T_FAC_PAC.VALDES_SUB_FACPAC) AS VALOR,  
			'D' AS NATURALEZA, 
			'0' AS VLR_BASE,  
			'0' AS CODCC_MVTO,   
			'' AS ID_BOD,  
			'' AS CODALT_INV,  
			'' AS CANT_INV, 
			('N.P. (99999)') AS CODALT_CC, 
			'' AS CODALT_BOD,  
			'' AS CODALT_UBIC,  
			@CODALTUNEG,  
			('0') AS ID_AREA, 
			('N.P. (99999)') AS CODALT_AREA, 
			@TPIDAPB ,  
			@NITAPB,  
			'', 
			'', 
			@consecdoccon,   
			@VCTO,  
			@FECHAVCTO,  
			'' AS NOMTER, /*DE ESTE CAMPO SE ENCARGA EL TRIGGER*/ 
			0, 
			0, 
			0, 
			NULL, 
			NULL			 
			FROM T_FAC_PAC  
			INNER JOIN T_UNID_NEGOC ON T_FAC_PAC.ID_UNEG_FACPAC = T_UNID_NEGOC.ID_UNEG 
			WHERE T_FAC_PAC.NU_FACPAC=@consecdoccon 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
			GROUP BY T_FAC_PAC.ID_CONV_FACPAC 
 
 
 
			 
		 
		end 
	END 
 
 
 
		 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontfacpac]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontfacpac];
GO
/***************************************************************************************************** 
Nombre :		sp_reconstruirrecaja 
Modificado por:	Jully Montoya 
fecha:			07/03/2011 
Descripcion:    Se inserta el Id_usuario para la tabla t_docum_contable 
******************************************************************************************************/ 
 
/*encabezado contable*/ 
CREATE FUNCTION [dbo].[fn_generardoccontfacpac] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3) = null, 
	@numtpdoccont smallint= null, 
	@consecdoccon bigint = null, 
	@consecint bigint = null 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT, 
NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME, 
TPID_APB NVARCHAR(1), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1), 
ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1), 
CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50), 
IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255), ID_USUARIO NVARCHAR(20) 
) 
 
AS 
BEGIN 
DECLARE @IDSUC INT 
DECLARE @CODALTUNEG NVARCHAR(20) 
DECLARE @CODALTEMP NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(1) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @DVAPB NVARCHAR(1) 
 
IF @tpdocumcont IS NOT NULL 
BEGIN 
SET @consecint = (	SELECT DISTINCT NU_FACPAC  
					FROM  T_FAC_PAC  
					INNER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FACPAC_CONT.CONS_DOC_CONT= @consecdoccon 
						AND TP_DOC_CONT = @tpdocumcont 
						AND NU_DOC_CONT = @numtpdoccont 
						AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
					) 
END 
 
SET @IDSUC = (SELECT T_CONVENIOS.ID_SUCAPB_CONV 
			FROM T_CONVENIOS 
		WHERE T_CONVENIOS.ID_CONV IN  
			(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = (SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
						 ) 
SET @NITAPB =(SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC  
						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
SET @DVAPB =(SELECT T_APB.DV_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV IN  
					(SELECT T_FAC_PAC.ID_CONV_FACPAC	 
				FROM  T_FAC_PAC  
				LEFT OUTER JOIN  T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC 						AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
					where T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
				AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg) 
		) 
 
INSERT INTO  @TEMPTABLE 
SELECT @iduneg, 'FPA', isnull(@consecdoccon,''), isnull(@numtpdoccont,''), isnull(@tpdocumcont,''), t_fac_pac.FECH_CONT_FACPAC, 
@TPIDAPB, @NITAPB, @DVAPB, @IDSUC, '0', '0', '2', @CODALTUNEG, @CODALTEMP, '000', 'N', '', '','', T_FAC_PAC.USUARIO_FACPAC 
FROM T_FAC_PAC 
LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.ID_UNEG_FPA_CONT = T_FAC_PAC.ID_UNEG_FACPAC AND T_FACPAC_CONT.NU_FACPAC_CONT = T_FAC_PAC.NU_FACPAC 
where isnull(T_FACPAC_CONT.CONS_DOC_CONT, '1') = ISNULL(@consecdoccon,isnull(T_FACPAC_CONT.CONS_DOC_CONT, '1')) 
	AND isnull(TP_DOC_CONT,'1')= ISNULL(@tpdocumcont, isnull(TP_DOC_CONT,'1'))   
	AND isnull(NU_DOC_CONT,'1') = ISNULL(@numtpdoccont,isnull(NU_DOC_CONT,'1') )				 
	AND T_FAC_PAC.NU_FACPAC = ISNULL(@consecint, T_FAC_PAC.NU_FACPAC ) 
	AND T_FAC_PAC.ID_UNEG_FACPAC=@iduneg 
 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontnotconsig]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontnotconsig];
GO
/***************************************************************************************************** 
Procedimiento:	fn_generardoccontnotconsig 
Creado por:		Raul Bobadilla 
Fecha:			30-01-2009 
Descripcion:	Inserta informacion en el encabezado del documento contable para consignaciones 
******************************************************************************************************/ 
/***************************************************************************************************** 
Modificado por:	Jully Montoya 
Fecha:			18/05/2011 
Descripcion:	Se agrega columna para el identificador del usuario. 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardoccontnotconsig] 
( 
	@iduneg				int, 
	@tpdocumcont		nvarchar(3) = null, 
	@numtpdoccont		smallint= null, 
	@consecdoccon		bigint = null 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
	ID_UNEG			INT,  
	CD_DOC_CONT		NVARCHAR(3),  
	NU_CONT			BIGINT, 
	NU_DOC_SOP		SMALLINT,  
	TP_DOC_SOP		NVARCHAR(1),  
	FECHA_CONT		DATETIME, 
	TPID_APB		NVARCHAR(1),  
	NIT_APB			NVARCHAR(20),  
	DVAPB			NVARCHAR(1), 
	ID_SUC_CONT		INT,  
	DEBITOS			FLOAT,  
	CREDITOS		FLOAT,  
	IND_INCORP		NVARCHAR(1), 
	CODALTUNEG		NVARCHAR(20),  
	CODALTEMP		NVARCHAR(4),  
	CDERR			NVARCHAR(50), 
	IND_ANUL		CHAR(1),  
	ARCHIVO			CHAR(10),  
	ERROR_ARCH		CHAR(10), 
	DES_ERROR		NVARCHAR(255), 
	ID_USUARIO		NVARCHAR(20) 
) 
 
AS 
BEGIN 
 
	DECLARE @ID_UNEG			INT  
	DECLARE @CD_DOC_CONT		NVARCHAR(3)  
	DECLARE @NU_CONT			BIGINT 
	DECLARE @NU_DOC_SOP			SMALLINT 
	DECLARE @TP_DOC_SOP			NVARCHAR(1) 
	DECLARE @FECHA_CONT			DATETIME 
	DECLARE @TPID_APB			NVARCHAR(1) 
	DECLARE @NIT_APB			NVARCHAR(20)  
	DECLARE @DVAPB				NVARCHAR(1) 
	DECLARE @ID_SUC_CONT		INT  
	DECLARE @DEBITOS			FLOAT  
	DECLARE @CREDITOS			FLOAT  
	DECLARE @IND_INCORP			NVARCHAR(1) 
	DECLARE @CODALTUNEG			NVARCHAR(20)  
	DECLARE @CODALTEMP			NVARCHAR(4) 
	DECLARE @CDERR				NVARCHAR(50) 
	DECLARE @IND_ANUL			CHAR(1) 
	DECLARE @ARCHIVO			CHAR(10)  
	DECLARE @ERROR_ARCH			CHAR(10) 
	DECLARE @DES_ERROR			NVARCHAR(255) 
	DECLARE @ID_USR			NVARCHAR(20) 
 
	SET @ID_UNEG = @iduneg 
	SET @CD_DOC_CONT = 'NCO' 
	SET @NU_CONT = @consecdoccon 
	SET @NU_DOC_SOP = @numtpdoccont 
	SET @TP_DOC_SOP = @tpdocumcont 
	SET @FECHA_CONT = (SELECT FECH_REG_REG_CONSIG FROM T_REG_CONSIG WHERE CONSDOCCONT_CONSIG = @consecdoccon AND ID_UNEG = @IDUNEG) 
	SET @TPID_APB = 1 
	SET @NIT_APB = (SELECT IDEN_EMP FROM T_EMP) 
	SET @DVAPB = '' 
	SET @ID_SUC_CONT = 0 
	SET @DEBITOS = '0' 
	SET @CREDITOS = '0' 
	SET @IND_INCORP = '2'  
	SET @CODALTUNEG	= (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
	SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
	SET @CDERR = '000' 
	SET @IND_ANUL = 'N' 
	SET @ARCHIVO =  '' 
	SET @ERROR_ARCH = '' 
	SET @DES_ERROR = '' 
	SET @ID_USR  = (SELECT ID_USR FROM T_REG_CONSIG WHERE CONSDOCCONT_CONSIG = @consecdoccon AND ID_UNEG = @IDUNEG) 
 
	INSERT INTO	@TEMPTABLE 
					(	 ID_UNEG,			 
						 CD_DOC_CONT,		 
						 NU_CONT,			 
						 NU_DOC_SOP,			 
						 TP_DOC_SOP,			 
						 FECHA_CONT,			 
						 TPID_APB,			 
						 NIT_APB,			 
						 DVAPB,				 
						 ID_SUC_CONT,		 
						 DEBITOS,			 
						 CREDITOS,			 
						 IND_INCORP,			 
						 CODALTUNEG,			 
						 CODALTEMP,			 
						 CDERR,				 
						 IND_ANUL,			 
						 ARCHIVO,			 
						 ERROR_ARCH, 
						 DES_ERROR, 
						 ID_USUARIO	 
					) 
			VALUES	(	 @ID_UNEG,			 
						 @CD_DOC_CONT,		 
						 @NU_CONT,			 
						 @NU_DOC_SOP,			 
						 @TP_DOC_SOP,			 
						 @FECHA_CONT,			 
						 @TPID_APB,			 
						 @NIT_APB,			 
						 @DVAPB,				 
						 @ID_SUC_CONT,		 
						 @DEBITOS,			 
						 @CREDITOS,			 
						 @IND_INCORP,			 
						 @CODALTUNEG,			 
						 @CODALTEMP,			 
						 @CDERR,				 
						 @IND_ANUL,			 
						 @ARCHIVO,			 
						 @ERROR_ARCH,	 
						 @DES_ERROR, 
						 @ID_USR 
						  
					) 
			 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_consDetalleHistoMedicamAdmin]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_consDetalleHistoMedicamAdmin];
GO

/*******************************************************************************************************************  
CREADO [ydaza] 10/08/2011 mantis(4717), trae el histórico de todo los medicamentos programados y no programados 
 
MODIFICADO:	JUAN CARLOS REYES 
FECHA:		18/11/2011 - MANTIS(4780) 
***********************************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_consDetalleHistoMedicamAdmin] 
( 
	@idAdmision BIGINT, 
	@estado nvarchar(6) 
	 
)  
 
--- TIPO 0: PROGRAMADO 
----TIPO 1:NO PROGRAMADO 
 
RETURNS @HISTOMEDICAMENTO TABLE 
( 
	ORDEN			int, 
	FECHA			datetime,  
	CANTIDAD		float,  
	CANTDOSIS		float, 
	CANTADMIN		NVARCHAR(100), 
	ESTADO			NVARCHAR(100), 
	USUARIO			NVARCHAR(100), 
	IDADMISION		bigint, 
	CODESTADO		NVARCHAR(6), 
	COD_MED			BIGINT, 
	ID_LINEA		BIGINT, 
	NOM_MED			NVARCHAR(200), 
	OBSERVACION		NVARCHAR(1000),
	TP_ID_USUARIO	CHAR(3),		--12.061.670	YSIERRA
	NUM_ID_USUARIO	NVARCHAR(50),	--12.061.670	YSIERRA
	VIA_ADMON		NVARCHAR(100)	--12.061.670	YSIERRA
) 
AS 
BEGIN 
	IF (@estado='-1') ---PROGRAMADO 
	BEGIN 
		INSERT	INTO @HISTOMEDICAMENTO 
		SELECT	VHM.ORDEN,VHM.FECHA, VHM.CANTIDAD,VHM.CANTDOSIS, VHM.CANTADMIN,VHM.ESTADO,VHM.USUARIO,VHM.IDADMISION,VHM.CODESTADO,
				VHM.COD_MED, VHM.ID_LINEA,VHM.NOM_MED, OBSERVACION, TIPO_ID_USUARIO, NUM_ID_USUARIO, VIA_ADMON		--12.061.670	YSIERRA
		FROM	view_histo_med_prog AS VHM 
		WHERE	 VHM.IDADMISION= @idAdmision  

		INSERT	INTO @HISTOMEDICAMENTO ----no programado 
		SELECT	VHMN.ORDEN,VHMN.FECHA, VHMN.CANTIDAD,VHMN.CANTDOSIS, VHMN.CANTADMIN,VHMN.ESTADO,VHMN.USUARIO,VHMN.IDADMISION,VHMN.CODESTADO,
				VHMN.COD_MED, VHMN.ID_LINEA,VHMN.NOM_MED, OBSERVACION, TIPO_ID_USUARIO, NUM_ID_USUARIO, VIA_ADMON		--12.061.670	YSIERRA
		FROM	view_histo_med_noprog AS VHMN 
		WHERE	VHMN.IDADMISION= @idAdmision  
	END 
	ELSE 
	IF (@estado<>'-1') 
	BEGIN 
		INSERT	INTO @HISTOMEDICAMENTO 
		SELECT	VHM.ORDEN, VHM.FECHA, VHM.CANTIDAD, VHM.CANTDOSIS, VHM.CANTADMIN,VHM.ESTADO,VHM.USUARIO,VHM.IDADMISION,VHM.CODESTADO,
				VHM.COD_MED, VHM.ID_LINEA,VHM.NOM_MED, OBSERVACION, TIPO_ID_USUARIO, NUM_ID_USUARIO, VIA_ADMON		--12.061.670	YSIERRA
		FROM	view_histo_med_prog AS VHM 
		WHERE	VHM.IDADMISION= @idAdmision AND VHM.CODESTADO=@estado 

		INSERT	INTO @HISTOMEDICAMENTO--- no programado 
		SELECT	VHMN.ORDEN, VHMN.FECHA, VHMN.CANTIDAD, VHMN.CANTDOSIS, VHMN.CANTADMIN,VHMN.ESTADO,VHMN.USUARIO,VHMN.IDADMISION,VHMN.CODESTADO,
				VHMN.COD_MED, VHMN.ID_LINEA,VHMN.NOM_MED, OBSERVACION, TIPO_ID_USUARIO, NUM_ID_USUARIO, VIA_ADMON		--12.061.670	YSIERRA
		FROM	view_histo_med_noprog AS VHMN 
		WHERE	VHMN.IDADMISION= @idAdmision AND VHMN.CODESTADO=@estado 
	END 

	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontnotcontable]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontnotcontable];
GO
/***************************************************************************************************** 
Procedimiento:	fn_generardoccontnotcontable 
Creado por:		Raul Bobadilla 
Fecha:			30-06-2009 
Descripcion:	Inserta informacion en el encabezado del documento contable para notas contables 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardoccontnotcontable] 
( 
	@iduneg				int, 
	@tpdocumcont		nvarchar(3) = null, 
	@numtpdoccont		smallint= null, 
	@consecdoccon		bigint = null 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
	ID_UNEG			INT,  
	CD_DOC_CONT		NVARCHAR(3),  
	NU_CONT			BIGINT, 
	NU_DOC_SOP		SMALLINT,  
	TP_DOC_SOP		NVARCHAR(1),  
	FECHA_CONT		DATETIME, 
	TPID_APB		NVARCHAR(1),  
	NIT_APB			NVARCHAR(20),  
	DVAPB			NVARCHAR(1), 
	ID_SUC_CONT		INT,  
	DEBITOS			FLOAT,  
	CREDITOS		FLOAT,  
	IND_INCORP		NVARCHAR(1), 
	CODALTUNEG		NVARCHAR(20),  
	CODALTEMP		NVARCHAR(4),  
	CDERR			NVARCHAR(50), 
	IND_ANUL		CHAR(1),  
	ARCHIVO			CHAR(10),  
	ERROR_ARCH		CHAR(10), 
	DES_ERROR		NVARCHAR(255) 
) 
 
AS 
BEGIN 
 
	DECLARE @ID_UNEG			INT  
	DECLARE @CD_DOC_CONT		NVARCHAR(3)  
	DECLARE @NU_CONT			BIGINT 
	DECLARE @NU_DOC_SOP			SMALLINT 
	DECLARE @TP_DOC_SOP			NVARCHAR(1) 
	DECLARE @FECHA_CONT			DATETIME 
	DECLARE @TPID_APB			NVARCHAR(1) 
	DECLARE @NIT_APB			NVARCHAR(20)  
	DECLARE @DVAPB				NVARCHAR(1) 
	DECLARE @ID_SUC_CONT		INT  
	DECLARE @DEBITOS			FLOAT  
	DECLARE @CREDITOS			FLOAT  
	DECLARE @IND_INCORP			NVARCHAR(1) 
	DECLARE @CODALTUNEG			NVARCHAR(20)  
	DECLARE @CODALTEMP			NVARCHAR(4) 
	DECLARE @CDERR				NVARCHAR(50) 
	DECLARE @IND_ANUL			CHAR(1) 
	DECLARE @ARCHIVO			CHAR(10)  
	DECLARE @ERROR_ARCH			CHAR(10) 
	DECLARE @DES_ERROR			NVARCHAR(255) 
 
 
	SET @ID_UNEG = @iduneg 
	SET @CD_DOC_CONT = 'NCT' 
	SET @NU_CONT = @consecdoccon 
	SET @NU_DOC_SOP = @numtpdoccont 
	SET @TP_DOC_SOP = @tpdocumcont 
	SET @FECHA_CONT = (SELECT FECHA_NOTA FROM T_NOTAS_RECAUDO WHERE CONSDOCCONT_NOTA = @consecdoccon and TPDOCCONT_NOTA = @tpdocumcont) 
	SET @TPID_APB = 1 
	SET @NIT_APB = (SELECT IDEN_EMP FROM T_EMP) 
	SET @DVAPB = '' 
	SET @ID_SUC_CONT = 0 
	SET @DEBITOS = '0' 
	SET @CREDITOS = '0' 
	SET @IND_INCORP = '2'  
	SET @CODALTUNEG	= (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
	SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
	SET @CDERR = '000' 
	SET @IND_ANUL = 'N' 
	SET @ARCHIVO =  '' 
	SET @ERROR_ARCH = '' 
	SET @DES_ERROR = '' 
 
	INSERT INTO	@TEMPTABLE 
					(	 ID_UNEG,			 
						 CD_DOC_CONT,		 
						 NU_CONT,			 
						 NU_DOC_SOP,			 
						 TP_DOC_SOP,			 
						 FECHA_CONT,			 
						 TPID_APB,			 
						 NIT_APB,			 
						 DVAPB,				 
						 ID_SUC_CONT,		 
						 DEBITOS,			 
						 CREDITOS,			 
						 IND_INCORP,			 
						 CODALTUNEG,			 
						 CODALTEMP,			 
						 CDERR,				 
						 IND_ANUL,			 
						 ARCHIVO,			 
						 ERROR_ARCH,		 
						 DES_ERROR 
					) 
			VALUES	(	 @ID_UNEG,			 
						 @CD_DOC_CONT,		 
						 @NU_CONT,			 
						 @NU_DOC_SOP,			 
						 @TP_DOC_SOP,			 
						 @FECHA_CONT,			 
						 @TPID_APB,			 
						 @NIT_APB,			 
						 @DVAPB,				 
						 @ID_SUC_CONT,		 
						 @DEBITOS,			 
						 @CREDITOS,			 
						 @IND_INCORP,			 
						 @CODALTUNEG,			 
						 @CODALTEMP,			 
						 @CDERR,				 
						 @IND_ANUL,			 
						 @ARCHIVO,			 
						 @ERROR_ARCH, 
						 @DES_ERROR			 
					) 
			 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontnotcred]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontnotcred];
GO
/*encabezado contable*/ 
CREATE FUNCTION [dbo].[fn_generardoccontnotcred] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT, 
NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME, 
TPID_APB NVARCHAR(1), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1), 
ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1), 
CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50), 
IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255) 
) 
 
AS 
BEGIN 
DECLARE @IDSUC INT 
DECLARE @CODALTUNEG NVARCHAR(20) 
DECLARE @CODALTEMP NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(1) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @DVAPB NVARCHAR(1) 
DECLARE @IDCONV BIGINT 
 
SET @IDCONV = (SELECT T_NOTAS_RECAUDO.ID_CONV_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg) 
 
SET @IDSUC = ISNULL((SELECT T_CONVENIOS.ID_SUCAPB_CONV 
			FROM T_CONVENIOS 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),0) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = ISNULL((SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),1) 
 
SET @NITAPB = ISNULL((SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV), 
			(SELECT T_EMP.IDEN_EMP FROM T_EMP)) 
 
SET @DVAPB = ISNULL((SELECT T_APB.DV_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV = @IDCONV),'') 
 
 
INSERT INTO  @TEMPTABLE 
SELECT @iduneg, 'NCR', @consecdoccon, @numtpdoccont,  @tpdocumcont, T_NOTAS_RECAUDO.FECHA_NOTA, 
@TPIDAPB, @NITAPB, @DVAPB, @IDSUC, '0', '0', '2', @CODALTUNEG, @CODALTEMP, '000', 'N', '', '','' 
FROM  T_NOTAS_RECAUDO 
WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontnotdebito]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontnotdebito];
GO
/*encabezado contable*/ 
CREATE FUNCTION [dbo].[fn_generardoccontnotdebito] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT, 
NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME, 
TPID_APB NVARCHAR(1), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1), 
ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1), 
CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50), 
IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255) 
) 
 
AS 
BEGIN 
DECLARE @IDSUC INT 
DECLARE @CODALTUNEG NVARCHAR(20) 
DECLARE @CODALTEMP NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(1) 
DECLARE @NITAPB NVARCHAR(13) 
DECLARE @DVAPB NVARCHAR(1) 
DECLARE @IDCONV BIGINT 
 
SET @IDCONV = (SELECT T_NOTAS_RECAUDO.ID_CONV_NOTA 
				FROM  T_NOTAS_RECAUDO 
				WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
				AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
				AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg) 
 
SET @IDSUC = ISNULL((SELECT T_CONVENIOS.ID_SUCAPB_CONV 
			FROM T_CONVENIOS 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),0) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @TPIDAPB = ISNULL((SELECT T_APB.TIPO_DOC_APB  
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV),1) 
 
SET @NITAPB = ISNULL((SELECT T_APB.NIT_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
			WHERE T_CONVENIOS.ID_CONV =@IDCONV), 
			(SELECT T_EMP.IDEN_EMP FROM T_EMP)) 
 
SET @DVAPB = ISNULL((SELECT T_APB.DV_APB 
			FROM T_APB  
			INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC 
			INNER JOIN T_CONVENIOS ON  T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
		WHERE T_CONVENIOS.ID_CONV = @IDCONV),'') 
 
 
INSERT INTO  @TEMPTABLE 
SELECT @iduneg, 'NDB', @consecdoccon, @numtpdoccont,  @tpdocumcont, T_NOTAS_RECAUDO.FECHA_NOTA, 
@TPIDAPB, @NITAPB, @DVAPB, @IDSUC, '0', '0', '2', @CODALTUNEG, @CODALTEMP, '000', 'N', '', '','' 
FROM  T_NOTAS_RECAUDO 
WHERE T_NOTAS_RECAUDO.CONSDOCCONT_NOTA=@consecdoccon 
AND T_NOTAS_RECAUDO.TPDOCCONT_NOTA=@tpdocumcont AND T_NOTAS_RECAUDO.NUMDOCCONT_NOTA=@numtpdoccont 
AND T_NOTAS_RECAUDO.ID_UNEG_NOTA =@iduneg 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontnotsal]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontnotsal];
GO
/***************************************************************************************************** 
Nombre :		fn_generardoccontnotsal 
Modificado por:	Jully Montoya 
fecha:			08/03/2011 
Descripcion:    Se inserta el Id_usuario para la tabla t_docum_contable 
******************************************************************************************************/ 
 
/*encabezado contable*/ 
CREATE FUNCTION [dbo].[fn_generardoccontnotsal] 
( 
	@iduneg int, 
	@tpdocumcont nvarchar(3), 
	@numtpdoccont smallint, 
	@consecdoccon bigint 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT, 
NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME, 
TPID_APB NVARCHAR(1), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1), 
ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1), 
CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50), 
IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255),ID_USUARIO NVARCHAR(20) 
) 
 
AS 
BEGIN 
 
INSERT INTO  @TEMPTABLE 
SELECT DISTINCT TOP 1 @iduneg, 'NOT', @consecdoccon, @numtpdoccont,  @tpdocumcont, view_cont_reconstruirnotsal.FECHA_GEN, 
view_cont_reconstruirnotsal.TIPO_DOC_APB, view_cont_reconstruirnotsal.NIT_APB, view_cont_reconstruirnotsal.DV_APB,  
view_cont_reconstruirnotsal.ID_SUC,'0', '0', '2',  
view_cont_reconstruirnotsal.COD_UNEG, view_cont_reconstruirnotsal.COD_ALT_EMP, '000', 'N', '', '','',view_cont_reconstruirnotsal.ID_USUARIO 
FROM view_cont_reconstruirnotsal 
where view_cont_reconstruirnotsal.CONSEC_DOC=@consecdoccon 
AND view_cont_reconstruirnotsal.TPDOC_CONT =@tpdocumcont AND view_cont_reconstruirnotsal.NDOC_CONT =@numtpdoccont 
AND view_cont_reconstruirnotsal.ID_UNEG=@iduneg 
 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontrecaja]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontrecaja];
GO
/***************************************************************************************************** 
Nombre :		fn_generardoccontrecaja 
Modificado por:	Jully Montoya 
fecha:			07/03/2011 
Descripcion:    Se inserta el Id_usuario para la tabla t_docum_contable 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_generardoccontrecaja] 
( 
	@iduneg int, 
	@consecdoccon bigint, 
	@tpdocumcont nvarchar(1), 
	@numtpdoccont smallint 
 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT, 
NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME, 
TPID_APB NVARCHAR(1), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1), 
ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1), 
CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50), 
IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255), ID_USUARIO NVARCHAR(20) 
) 
 
AS 
BEGIN 
/*************************************************************************** 
LA DINAMICA DE RECONSTRUCCION ES LA SIGUIENTE 
1. SE COMPLETAN LOS RECIBOS DE CAJA QUE NO TENGAN FORMA DE PAGO (SE LLENAN CON CERO) 
 
2. LOS RECIBOS DE CAJA QUE TENGAN DETALLE CONTABLE SE ELIMINAN 
3. SE CREA EL ENCABEZDO CONTABLE 
4. SE CREA EL DETALLE CONTABLE POR FORMA DE PAGO 
5. SE HACE EL CARGUE DE LOS RECAUDOS Y LOS DESCUENTO 
 
LOS CARGUES DE LOS RECAUDOS Y LOS DESCUENTOS, SE HACE TENIENDO EN CUENTA LOS SIGUIENTES CUIDADOS 
5.1. sI ES PARTICULAR EL DESCUENTO ES CERO 
5.2. SI NO ES PARTICULAR DEBE TENER UNA FACTURA ASOCIADA. SI NO LA TIENE EL VALOR DEL DESCUENTO ES CERO 
(PORQUE ES UN ANTICIPO O UNA MULTA) 
5.3. SI NO ES PARTICULAR Y TIENE UNA FACTURA ASOCIADA, NO DEBEN HABER MAS RECIUBOS DE CAJA PARA ESA FACTURA, UA QUE EL  
PRIMERO FUE EL QUE MOVIO EL DESCUENTO 
 
DADAS ESTAS VALIDACIONES QUE DEPENDEN DE OTROS RECIBOS DE CAJA, NO SE PUEDE HACER UNA 
ACTUALIZACION EN BATCH DE LOS DOCUMENTOS. SE DEBE HACER UNO A UNO 
 
**************************************************************************/ 
 
/*BUSCO LA INFORMACION GENERAL*/ 
 
DECLARE @DVAPB NVARCHAR(1) 
DECLARE @IDSUC INT 
DECLARE @CODALTUNEG NVARCHAR(20) 
DECLARE @CODALTEMP NVARCHAR(4) 
DECLARE @TPIDAPB NVARCHAR(1) 
DECLARE @NITAPB NVARCHAR(13) 
--DECLARE @tpdocumcont nvarchar(3) 
--DECLARE @numtpdoccont smallint 
DECLARE @IDTERCERO BIGINT 
 
SET @IDTERCERO = 0 
 
SET @IDTERCERO = ISNULL( (SELECT ID_TERCERO FROM T_RECAJA WHERE NU_RECAJA = @consecdoccon AND  ID_UNEG = @iduneg),0) 
 
 
--SET @tpdocumcont = (SELECT TDOC_RC_UNEG  
--		FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG=@iduneg) 
 
 
--SET @numtpdoccont = (SELECT DOC_RC_UNEG 
--		FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG=@iduneg) 
 
SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG) 
 
 
IF @IDTERCERO = 0 
	BEGIN 
	SET @IDSUC = (select  t_sucursal_apb.ID_SUC  
			from t_sucursal_apb  
			inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
				where t_convenios.id_conv IN  
				(SELECT t_recaja.ID_CONV_RECAJA  
						FROM T_RECAJA  
					WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
					NUDOC_RECAJA= @numtpdoccont) 
			) 
 
 
	SET @TPIDAPB = (select  TIPO_DOC_APB   
				from t_apb 
				inner join t_sucursal_apb on t_apb.ID_APB = t_sucursal_apb.ID_APB_SUC 
				inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
				where t_convenios.id_conv IN  
				(SELECT t_recaja.ID_CONV_RECAJA  
						FROM T_RECAJA  
					WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
					NUDOC_RECAJA= @numtpdoccont) 
				) 
 
	SET @NITAPB =(select  nit_apb   
				from t_apb 
				inner join t_sucursal_apb on t_apb.ID_APB = t_sucursal_apb.ID_APB_SUC 
				inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
				where t_convenios.id_conv IN 
				 (SELECT t_recaja.ID_CONV_RECAJA  
						FROM T_RECAJA  
					WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
						NUDOC_RECAJA= @numtpdoccont) 
			) 
 
	SET @DVAPB =(select  DV_APB   
			from t_apb 
				inner join t_sucursal_apb on t_apb.ID_APB = t_sucursal_apb.ID_APB_SUC 
				inner join t_convenios on t_sucursal_apb.ID_SUC = t_convenios.ID_SUCAPB_CONV 
			where t_convenios.id_conv IN 
				 (SELECT t_recaja.ID_CONV_RECAJA  
						FROM T_RECAJA  
					WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
					NUDOC_RECAJA= @numtpdoccont) 
				)	 
 
END  
ELSE 
BEGIN 
 
	SET @IDSUC = 0 
 
 
	SET @TPIDAPB = ISNULL((	SELECT	T_APB.TIPO_DOC_APB   
							FROM	T_RECAJA  
									INNER JOIN T_TERCERO ON T_RECAJA.ID_TERCERO = T_TERCERO.ID_TERCERO 
									INNER JOIN T_APB ON T_TERCERO.ID_TERCERO = T_APB.ID_TERCERO 
							WHERE	T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
									NUDOC_RECAJA= @numtpdoccont),1) 
 
	SET @NITAPB =ISNULL((		SELECT  T_APB.nit_apb   
						FROM	T_RECAJA  
								INNER JOIN T_TERCERO ON T_RECAJA.ID_TERCERO = T_TERCERO.ID_TERCERO 
								INNER JOIN T_APB ON T_TERCERO.ID_TERCERO = T_APB.ID_TERCERO 
						WHERE	T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
								NUDOC_RECAJA= @numtpdoccont),(SELECT IDEN_EMP FROM T_EMP)) 
 
	SET @DVAPB =ISNULL((		SELECT  T_APB.DV_APB   
						FROM	T_RECAJA  
								INNER JOIN T_TERCERO ON T_RECAJA.ID_TERCERO = T_TERCERO.ID_TERCERO 
								INNER JOIN T_APB ON T_TERCERO.ID_TERCERO = T_APB.ID_TERCERO 
						WHERE	T_RECAJA.NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg and TPDOC_RECAJA = @tpdocumcont AND  
								NUDOC_RECAJA= @numtpdoccont),''	) 
END 
 
 
/*valido que el recibo de caja contanga formas de pago parametrizadas*/ 
/* 
if exists (select T_RECAJA_FRMPAGO.NU_RECA_PAGO FROM T_RECAJA_FRMPAGO WHERE T_RECAJA_FRMPAGO.ID_UNEG =@iduneg			AND T_RECAJA_FRMPAGO.NU_RECA_PAGO = @consecdoccon ) 
*/ 
 
	 
	/*INSERT INTO T_DOCUM_CONTABLE */ 
	INSERT INTO @TEMPTABLE 
	SELECT @iduneg,  
	'REC',  
	@consecdoccon,  
	@numtpdoccont, 
	@tpdocumcont, 
	T_RECAJA.FECH_RECAJA, 
	@TPIDAPB, 
	@NITAPB, 
	@DVAPB, 
	@IDSUC, 
	0, 0, '2', 
	@CODALTUNEG, 
	@CODALTEMP, 
	'0', 
	'N', 
	'', 
	'', 
	'', 
	T_RECAJA.USUARIO_RECAJA 
	FROM T_RECAJA WHERE NU_RECAJA = @consecdoccon AND T_RECAJA.ID_UNEG=@iduneg 
	and TPDOC_RECAJA = @tpdocumcont AND  
	NUDOC_RECAJA= @numtpdoccont 
 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_generarTablaFacpac]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generarTablaFacpac];
GO
CREATE FUNCTION [dbo].[fn_generarTablaFacpac] 
( 
	@facturas nvarchar(500)  
) 
 
RETURNS @TABLAFACPAC TABLE 
( 
	NumFact varchar(7) NOT NULL 
) 
 
AS 
BEGIN 
 
	DECLARE @lstNumero varchar(7) 
	DECLARE @lstTipo varchar(1) 
	DECLARE @lnuPosComa int 
	DECLARE @tablaTemp TABLE (Tipo varchar(1),Dato varchar(7)) 
 
	WHILE len(@facturas)>0 
	BEGIN 
		SET @lnuPosComa = CHARINDEX(',', @facturas) 
		IF(@lnuPosComa=0) 
		BEGIN 
			SET @lstNumero =  substring(@facturas,CHARINDEX('@', @facturas)+1,len(@facturas))  
			SET @lstTipo =    substring(@facturas,1,CHARINDEX('@', @facturas)-1) 	 
			SET @facturas = '' 
		end 
		ELSE 
		begin 
			SET @lstNumero = substring(substring(@facturas,1,@lnuPosComa-1),CHARINDEX('@', @facturas)+1,len(substring(@facturas,1,@lnuPosComa-1)))  
			SET @lstTipo =   substring(substring(@facturas,1,@lnuPosComa-1),1,CHARINDEX('@', substring(@facturas,1,@lnuPosComa-1))-1)  
			SET @facturas = substring(@facturas,@lnuPosComa+1,len(@facturas))			 
		END 
		if(@lstTipo='P') 
		BEGIN 
			INSERT INTO @TABLAFACPAC VALUES(@lstNumero) 
		END 
	END 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fn_rptg_CensoIngEgrAct]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_CensoIngEgrAct];
GO
--Creamos nuevamente la funcion 
CREATE FUNCTION [dbo].[fn_rptg_CensoIngEgrAct] 
/***************************************************************************************************** 
Procedimiento:	fn_rptg_CensoIngEgrAct 
Creado por:		Andres Ramirez 
Fecha:			Mayo 24 de 2007 
Modificado por:	 
Fecha Modific:	 
descripcion:	Esta funcion devuelve el valor total solicitado segun parametro. 
******************************************************************************************************/ 
(	 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null, 
	@hoy			datetime = null 
) 
	returns int 
as 
begin 
	--Seccion de declaraciones 
	declare	@dias	int 
	--Iniciamos funcion 
	if isnull(@fechafinal, '') = '' 
		begin 
			set @dias = datediff(dd, @fechainicial, @hoy) 
		end 
	else 
		begin 
			set @dias = datediff(dd, @fechainicial, @fechafinal) 
		end 
	--Devolvemos el valor 
	return @dias 
end 

GO
IF OBJECT_ID('[dbo].[CantidadConLetra]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[CantidadConLetra];
GO
CREATE FUNCTION [dbo].[CantidadConLetra] 
( 
    @Numero             Decimal(18,2) 
) 
RETURNS Varchar(180) 
AS 
BEGIN 
    DECLARE @ImpLetra Varchar(180) 
        DECLARE @lnEntero INT, 
                        @lcRetorno VARCHAR(512), 
                        @lnTerna INT, 
                        @lcMiles VARCHAR(512), 
                        @lcCadena VARCHAR(512), 
                        @lnUnidades INT, 
                        @lnDecenas INT, 
                        @lnCentenas INT, 
                        @lnFraccion INT 
        SELECT  @lnEntero = CAST(@Numero AS INT), 
                        @lnFraccion = (@Numero - @lnEntero) * 100, 
                        @lcRetorno = '', 
                        @lnTerna = 1 
  WHILE @lnEntero > 0 
  BEGIN /* WHILE */ 
            -- Recorro terna por terna 
            SELECT @lcCadena = '' 
            SELECT @lnUnidades = @lnEntero % 10 
            SELECT @lnEntero = CAST(@lnEntero/10 AS INT) 
            SELECT @lnDecenas = @lnEntero % 10 
            SELECT @lnEntero = CAST(@lnEntero/10 AS INT) 
            SELECT @lnCentenas = @lnEntero % 10 
            SELECT @lnEntero = CAST(@lnEntero/10 AS INT) 
            -- Analizo las unidades 
            SELECT @lcCadena = 
            CASE /* UNIDADES */ 
              WHEN @lnUnidades = 1 THEN 'UN ' + @lcCadena 
              WHEN @lnUnidades = 2 THEN 'DOS ' + @lcCadena 
              WHEN @lnUnidades = 3 THEN 'TRES ' + @lcCadena 
              WHEN @lnUnidades = 4 THEN 'CUATRO ' + @lcCadena 
              WHEN @lnUnidades = 5 THEN 'CINCO ' + @lcCadena 
              WHEN @lnUnidades = 6 THEN 'SEIS ' + @lcCadena 
              WHEN @lnUnidades = 7 THEN 'SIETE ' + @lcCadena 
              WHEN @lnUnidades = 8 THEN 'OCHO ' + @lcCadena 
              WHEN @lnUnidades = 9 THEN 'NUEVE ' + @lcCadena 
              ELSE @lcCadena 
            END /* UNIDADES */ 
            -- Analizo las decenas 
            SELECT @lcCadena = 
            CASE /* DECENAS */ 
              WHEN @lnDecenas = 1 THEN 
                CASE @lnUnidades 
                  WHEN 0 THEN 'DIEZ ' 
                  WHEN 1 THEN 'ONCE ' 
                  WHEN 2 THEN 'DOCE ' 
                  WHEN 3 THEN 'TRECE ' 
                  WHEN 4 THEN 'CATORCE ' 
                  WHEN 5 THEN 'QUINCE ' 
                  WHEN 6 THEN 'DIEZ Y SEIS ' 
                  WHEN 7 THEN 'DIEZ Y SIETE ' 
                  WHEN 8 THEN 'DIEZ Y OCHO ' 
                  WHEN 9 THEN 'DIEZ Y NUEVE ' 
                END 
              WHEN @lnDecenas = 2 THEN 
              CASE @lnUnidades 
                WHEN 0 THEN 'VEINTE ' 
                ELSE 'VEINTI' + @lcCadena 
              END 
              WHEN @lnDecenas = 3 THEN 
              CASE @lnUnidades 
                WHEN 0 THEN 'TREINTA ' 
                ELSE 'TREINTA Y ' + @lcCadena 
              END 
              WHEN @lnDecenas = 4 THEN 
                CASE @lnUnidades 
                    WHEN 0 THEN 'CUARENTA' 
                    ELSE 'CUARENTA Y ' + @lcCadena 
                END 
              WHEN @lnDecenas = 5 THEN 
                CASE @lnUnidades 
                    WHEN 0 THEN 'CINCUENTA ' 
                    ELSE 'CINCUENTA Y ' + @lcCadena 
                END 
              WHEN @lnDecenas = 6 THEN 
                CASE @lnUnidades 
                    WHEN 0 THEN 'SESENTA ' 
                    ELSE 'SESENTA Y ' + @lcCadena 
                END 
              WHEN @lnDecenas = 7 THEN 
                 CASE @lnUnidades 
                    WHEN 0 THEN 'SETENTA ' 
                    ELSE 'SETENTA Y ' + @lcCadena 
                 END 
              WHEN @lnDecenas = 8 THEN 
                CASE @lnUnidades 
                    WHEN 0 THEN 'OCHENTA ' 
                    ELSE  'OCHENTA Y ' + @lcCadena 
                END 
              WHEN @lnDecenas = 9 THEN 
                CASE @lnUnidades 
                    WHEN 0 THEN 'NOVENTA ' 
                    ELSE 'NOVENTA Y ' + @lcCadena 
                END 
              ELSE @lcCadena 
            END /* DECENAS */ 
            -- Analizo las centenas 
            SELECT @lcCadena = 
            CASE /* CENTENAS */ 
              WHEN @lnCentenas = 1 THEN 'CIENTO ' + @lcCadena 
              WHEN @lnCentenas = 2 THEN 'DOSCIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 3 THEN 'TRESCIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 4 THEN 'CUATROCIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 5 THEN 'QUINIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 6 THEN 'SEISCIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 7 THEN 'SETECIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 8 THEN 'OCHOCIENTOS ' + @lcCadena 
              WHEN @lnCentenas = 9 THEN 'NOVECIENTOS ' + @lcCadena 
              ELSE @lcCadena 
            END /* CENTENAS */ 
            -- Analizo la terna 
            SELECT @lcCadena = 
            CASE /* TERNA */ 
              WHEN @lnTerna = 1 THEN @lcCadena 
              WHEN @lnTerna = 2 THEN @lcCadena + 'MIL ' 
              WHEN @lnTerna = 3 THEN @lcCadena + 'MILLONES ' 
              WHEN @lnTerna = 4 THEN @lcCadena + 'MIL ' 
              ELSE '' 
            END /* TERNA */ 
            -- Armo el retorno terna a terna 
            SELECT @lcRetorno = @lcCadena  + @lcRetorno 
            SELECT @lnTerna = @lnTerna + 1 
   END /* WHILE */ 
   IF @lnTerna = 1 
       SELECT @lcRetorno = 'CERO' 
   DECLARE @sFraccion VARCHAR(15) 
   SET @sFraccion = '00' + LTRIM(CAST(@lnFraccion AS varchar)) 
   SELECT @ImpLetra = RTRIM(@lcRetorno) + ' PESOS '-- + SUBSTRING(@sFraccion,LEN(@sFraccion)-1,2) + '/100 PESOS' 
 
   RETURN @ImpLetra 
END 

GO
IF OBJECT_ID('[dbo].[fn_rptg_morbilidadgral]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_morbilidadgral];
GO
CREATE FUNCTION [dbo].[fn_rptg_morbilidadgral] 
( 
@fechainicial datetime, 
@fechafinal datetime, 
@edadinicial smallint, 
@edadfinal smallint, 
@idmedidaedad nvarchar(1), 
@CONTEO int=null, 
@dxpmvto		nvarchar(10) = null, 
@tpdxmvto		nvarchar(11) = null, 
@totdia			int = null, 
@tottipdia		int = null, 
@partdia		int = null, 
@parttipdia		int = null 
) 
returns @TEMPTABLE  TABLE 
( 
CODMED_MVTO NVARCHAR(4), ID_PCTE_ADM BIGINT, IDENT_PCTE NVARCHAR(30), NOMBRE_PCTE NVARCHAR(500), 
DIR_PCTE NVARCHAR(100), TEL_PCTE NVARCHAR(15), EDAD_PACTE SMALLINT, MEDEDAD_MVTO NVARCHAR(1), 
ID_BARRIO_PCTE BIGINT, COD_BARRIO NVARCHAR(4), NOM_BARRIO NVARCHAR(50), CONSEC_MPIO INT, ID_MPIO NVARCHAR(4),  
NOM_MPIO NVARCHAR(50), DXP_MVTO NVARCHAR(4), NOM_DX NVARCHAR(255), CODCIE_DX NVARCHAR(2), ID_CONV_ADM BIGINT,  
NUM_CONV NVARCHAR(15), NOM_CONV NVARCHAR(255) , ID_SUCAPB_CONV BIGINT,  IDENT_USR NVARCHAR(100), NOM_MD_MEDS NVARCHAR(200), GENERO_GNR  NVARCHAR(10), 
SEXO NVARCHAR(1), TIPO_ATENCION NVARCHAR(100), TP_ATEN_ADM NVARCHAR(10) ,TP_DX_MVTO  NVARCHAR(1),  NOM_TPDX NVARCHAR(30), ID_UNEG_AREA int ,TOTAL_DX INT,TODOS_DX_FECHA INT 
) 
AS 
BEGIN 
 
DECLARE @CODDX NVARCHAR(4),@REGISTROS INT, @contador int,@TOTALGRAL INT 
DECLARE @DXTABLE TABLE(COD_DX NVARCHAR(4),CONTEO INT) 
 
set @contador=1 
SET @TOTALGRAL=(SELECT COUNT( DISTINCT ID_PCTE_ADM) FROM view_rptg_morbilidad  WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  ) 
 
 
/*CREO UNA TABLA  QUE  DEVUELVE LOS REGISTROS DE ACUERDO AL NUM,ERO DE REGISTROS QUE EL USUARIO SELECCIONO*/ 
INSERT INTO @DXTABLE  
SELECT  DISTINCT  DXP_MVTO ,COUNT(DISTINCT ID_PCTE_ADM) AS CONTEO 
FROM   view_rptg_morbilidad  
WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (view_rptg_morbilidad.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (view_rptg_morbilidad.MEDEDAD_MVTO = @idmedidaedad)  
group by DXP_MVTO 
order by CONTEO desc 
--ASIGNO AL CURSOR ESTA  TABLA 
DECLARE TEMPCURS CURSOR FOR SELECT  COD_DX,CONTEO FROM @DXTABLE 
 
/*ABRO EL CURSOR*/ 
OPEN TEMPCURS  
/*POR CADA DIAGNOSTICO DEVUELTO, HAGO LA  CONSULTA DE LOS DEMAS DATOS QUE DEBE TRAER LA  CONSULTA*/ 
FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
		INSERT INTO @TEMPTABLE 
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM,		 
			@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		WHERE VM.DXP_MVTO=@CODDX AND (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad)  
						and (vm.dxp_mvto = isnull (@dxpmvto,vm.dxp_mvto))  
						and (vm.tp_dx_mvto = isnull (@tpdxmvto,vm.tp_dx_mvto)) 
if @conteo is not null  
begin  
WHILE  (@contador<@conteo AND @@fetch_status=0) 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM,		 
			@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		WHERE VM.DXP_MVTO=@CODDX AND (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad)  
						and (vm.dxp_mvto = isnull (@dxpmvto,vm.dxp_mvto))  
						and (vm.tp_dx_mvto = isnull (@tpdxmvto,vm.tp_dx_mvto)) 
 
		set @contador=@contador+1  
	END 
end  
else 
begin 
WHILE  @@fetch_status=0 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM,		 
			@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		WHERE VM.DXP_MVTO=@CODDX 
		AND (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad)  
						and (vm.dxp_mvto = isnull (@dxpmvto,vm.dxp_mvto))  
						and (vm.tp_dx_mvto = isnull (@tpdxmvto,vm.tp_dx_mvto)) 
	END 
	 
end 
 
CLOSE TEMPCURS  
DEALLOCATE TEMPCURS  
return 
END 

GO
IF OBJECT_ID('[dbo].[Currency_ToWords]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Currency_ToWords];
GO
CREATE FUNCTION [dbo].[Currency_ToWords] ( 
    @Input Numeric (38, 3) -- Input number with as many as 18 digits 
 
) RETURNS VARCHAR(8000) 
 
/* 
* Converts a integer number as large as 34 digits into the 
* equivalent words.  The first letter is capitalized. 
* 
* Attribution: Based on NumberToWords by Srinivas Sampath 
*        as revised by Nick Barclay 
* 
* Example: 
select dbo.udf_Num_ToWords (1234567890) + CHAR(10) 
      +  dbo.udf_Num_ToWords (0) + CHAR(10) 
      +  dbo.udf_Num_ToWords (123) + CHAR(10) 
select dbo.udf_Num_ToWords(76543210987654321098765432109876543210) 
  
DECLARE @i numeric (38,0) 
SET @i = 0 
WHILE @I <= 1000 BEGIN 
    PRINT convert (char(5), @i)  
            + convert(varchar(255), dbo.udf_Num_ToWords(@i)) 
    SET @I  = @i + 1 
END 
* 
* Published as the T-SQL UDF of the Week Vol 2 #9 2/17/03 
****************************************************************/ 
AS BEGIN 
Declare @Number Numeric(38,0) 
set @Number = @Input 
Declare @Cents as int 
set @Cents = 100*Convert(money,(@Input - convert(Numeric(38,3),@Number))) 
DECLARE @inputNumber VARCHAR(38) 
DECLARE @NumbersTable TABLE (number CHAR(2), word VARCHAR(10)) 
DECLARE @outputString VARCHAR(8000) 
DECLARE @length INT 
DECLARE @counter INT 
DECLARE @loops INT 
DECLARE @position INT 
DECLARE @chunk CHAR(3) -- for chunks of 3 numbers 
DECLARE @tensones CHAR(2) 
DECLARE @hundreds CHAR(1) 
DECLARE @tens CHAR(1) 
DECLARE @ones CHAR(1) 
 
IF @Number = 0 Return 'Zero' 
 
-- initialize the variables 
SELECT @inputNumber = CONVERT(varchar(38), @Number) 
     , @outputString = '' 
     , @counter = 1 
SELECT @length   = LEN(@inputNumber) 
     , @position = LEN(@inputNumber) - 2 
     , @loops    = LEN(@inputNumber)/3 
 
-- make sure there is an extra loop added for the remaining numbers 
IF LEN(@inputNumber) % 3 <> 0 SET @loops = @loops + 1 
 
-- insert data for the numbers and words 
INSERT INTO @NumbersTable   SELECT '00', '' 
    UNION ALL SELECT '01', 'one'      UNION ALL SELECT '02', 'two' 
    UNION ALL SELECT '03', 'three'    UNION ALL SELECT '04', 'four' 
    UNION ALL SELECT '05', 'five'     UNION ALL SELECT '06', 'six' 
    UNION ALL SELECT '07', 'seven'    UNION ALL SELECT '08', 'eight' 
    UNION ALL SELECT '09', 'nine'     UNION ALL SELECT '10', 'ten' 
    UNION ALL SELECT '11', 'eleven'   UNION ALL SELECT '12', 'twelve' 
    UNION ALL SELECT '13', 'thirteen' UNION ALL SELECT '14', 'fourteen' 
    UNION ALL SELECT '15', 'fifteen'  UNION ALL SELECT '16', 'sixteen' 
    UNION ALL SELECT '17', 'seventeen' UNION ALL SELECT '18', 'eighteen' 
    UNION ALL SELECT '19', 'nineteen' UNION ALL SELECT '20', 'twenty' 
    UNION ALL SELECT '30', 'thirty'   UNION ALL SELECT '40', 'forty' 
    UNION ALL SELECT '50', 'fifty'    UNION ALL SELECT '60', 'sixty' 
    UNION ALL SELECT '70', 'seventy'  UNION ALL SELECT '80', 'eighty' 
    UNION ALL SELECT '90', 'ninety'   
 
WHILE @counter <= @loops BEGIN 
 
    -- get chunks of 3 numbers at a time, padded with leading zeros 
    SET @chunk = RIGHT('000' + SUBSTRING(@inputNumber, @position, 3), 3) 
 
    IF @chunk <> '000' BEGIN 
        SELECT @tensones = SUBSTRING(@chunk, 2, 2) 
             , @hundreds = SUBSTRING(@chunk, 1, 1) 
             , @tens = SUBSTRING(@chunk, 2, 1) 
             , @ones = SUBSTRING(@chunk, 3, 1) 
 
        -- If twenty or less, use the word directly from @NumbersTable 
        IF CONVERT(INT, @tensones) <= 20 OR @Ones='0' BEGIN 
            SET @outputString = (SELECT word 
                                      FROM @NumbersTable 
                                      WHERE @tensones = number) 
                   + CASE @counter WHEN 1 THEN '' -- No name 
                       WHEN 2 THEN ' thousand ' WHEN 3 THEN ' million ' 
                       WHEN 4 THEN ' billion '  WHEN 5 THEN ' trillion ' 
                       WHEN 6 THEN ' quadrillion ' WHEN 7 THEN ' quintillion ' 
                       WHEN 8 THEN ' sextillion '  WHEN 9 THEN ' septillion ' 
                       WHEN 10 THEN ' octillion '  WHEN 11 THEN ' nonillion ' 
                       WHEN 12 THEN ' decillion '  WHEN 13 THEN ' undecillion ' 
                       ELSE '' END 
                               + @outputString 
            END 
         ELSE BEGIN -- break down the ones and the tens separately 
 
             SET @outputString = ' ' 
                            + (SELECT word 
                                    FROM @NumbersTable 
                                    WHERE @tens + '0' = number) 
                             + '-' 
                             + (SELECT word 
                                    FROM @NumbersTable 
                                    WHERE '0'+ @ones = number) 
                   + CASE @counter WHEN 1 THEN '' -- No name 
                       WHEN 2 THEN ' thousand ' WHEN 3 THEN ' million ' 
                       WHEN 4 THEN ' billion '  WHEN 5 THEN ' trillion ' 
                       WHEN 6 THEN ' quadrillion ' WHEN 7 THEN ' quintillion ' 
                       WHEN 8 THEN ' sextillion '  WHEN 9 THEN ' septillion ' 
                       WHEN 10 THEN ' octillion '  WHEN 11 THEN ' nonillion ' 
                       WHEN 12 THEN ' decillion '   WHEN 13 THEN ' undecillion ' 
                       ELSE '' END 
                            + @outputString 
        END 
 
        -- now get the hundreds 
        IF @hundreds <> '0' BEGIN 
            SET @outputString  = (SELECT word 
                                      FROM @NumbersTable 
                                      WHERE '0' + @hundreds = number) 
                                + ' hundred ' 
                                + @outputString 
        END 
    END 
 
    SELECT @counter = @counter + 1 
         , @position = @position - 3 
 
END 
 
-- Remove any double spaces 
SET @outputString = LTRIM(RTRIM(REPLACE(@outputString, '  ', ' '))) 
SET @outputstring = UPPER(LEFT(@outputstring, 1)) + SUBSTRING(@outputstring, 2, 8000) 
 
 
RETURN UPPER(@outputString) + ' DOLLARS & ' +convert(Varchar(20),@Cents) + '/100 CENTS'-- return the result 
END 
 
--SELECT dbo.[Currency_ToWords] ('4444.44') 

GO
IF OBJECT_ID('[dbo].[fn_rptg_morbilidadxapb]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_morbilidadxapb];
GO
CREATE FUNCTION [dbo].[fn_rptg_morbilidadxapb] 
( 
@fechainicial datetime, 
@fechafinal datetime, 
@edadinicial smallint, 
@edadfinal smallint, 
@idmedidaedad nvarchar(1), 
@idapb bigint=NULL, 
@CONTEO int=null 
) 
returns @TEMPTABLE  TABLE 
( 
CODMED_MVTO NVARCHAR(4), ID_PCTE_ADM BIGINT, IDENT_PCTE NVARCHAR(30), NOMBRE_PCTE NVARCHAR(500), 
DIR_PCTE NVARCHAR(100), TEL_PCTE NVARCHAR(15), EDAD_PACTE SMALLINT, MEDEDAD_MVTO NVARCHAR(1), 
ID_BARRIO_PCTE BIGINT, COD_BARRIO NVARCHAR(4), NOM_BARRIO NVARCHAR(50), CONSEC_MPIO INT, ID_MPIO NVARCHAR(4),  
NOM_MPIO NVARCHAR(50), DXP_MVTO NVARCHAR(4), NOM_DX NVARCHAR(255), CODCIE_DX NVARCHAR(2), ID_CONV_ADM BIGINT,  
NUM_CONV NVARCHAR(15), NOM_CONV NVARCHAR(255) , ID_SUCAPB_CONV BIGINT,  IDENT_USR NVARCHAR(100), NOM_MD_MEDS NVARCHAR(200), GENERO_GNR  NVARCHAR(10), 
SEXO NVARCHAR(1), TIPO_ATENCION NVARCHAR(100), TP_ATEN_ADM NVARCHAR(10),  TP_DX_MVTO  NVARCHAR(1),  NOM_TPDX NVARCHAR(30),  ID_UNEG_ADM INT, NOM_SUC NVARCHAR(50),  ID_APB_SUC BIGINT,  
NOM_APB NVARCHAR(200),  TOTAL_DX INT,TODOS_DX_FECHA INT 
) 
 
AS 
 
BEGIN 
 
DECLARE @CODDX NVARCHAR(4),@REGISTROS INT, @contador int,@TOTALGRAL INT 
DECLARE @DXTABLE TABLE(COD_DX NVARCHAR(4),CONTEO INT) 
 
set @contador=1 
SET @TOTALGRAL=(SELECT COUNT( DISTINCT ID_PCTE_ADM) FROM view_rptg_morbilidad  WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  ) 
 
 
/*CREO UNA TABLA  QUE  DEVUELVE LOS REGISTROS DE ACUERDO AL NUM,ERO DE REGISTROS QUE EL USUARIO SELECCIONO*/ 
INSERT INTO @DXTABLE  
SELECT  DISTINCT  DXP_MVTO ,COUNT(DISTINCT ID_PCTE_ADM) AS CONTEO 
FROM   view_rptg_morbilidad --ON T_DIAGNOSTICOS.COD_DX=view_rptg_morbilidad.DXP_MVTO 
		INNER JOIN T_SUCURSAL_APB ON view_rptg_morbilidad.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		--INNER  JOIN T_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (view_rptg_morbilidad.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (view_rptg_morbilidad.MEDEDAD_MVTO = @idmedidaedad) AND (T_SUCURSAL_APB.ID_APB_SUC = ISNULL(@idapb,T_SUCURSAL_APB.ID_APB_SUC)) 
group by DXP_MVTO 
order by CONTEO desc 
--ASIGNO AL CURSOR ESTA  TABLA 
DECLARE TEMPCURS CURSOR FOR SELECT  COD_DX,CONTEO FROM @DXTABLE 
 
/*ABRO EL CURSOR*/ 
OPEN TEMPCURS  
/*POR CADA DIAGNOSTICO DEVUELTO, HAGO LA  CONSULTA DE LOS DEMAS DATOS QUE DEBE TRAER LA  CONSULTA*/ 
FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
		T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC, T_APB.NOM_APB,@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		INNER JOIN T_SUCURSAL_APB ON VM.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		INNER  JOIN T_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (T_SUCURSAL_APB.ID_APB_SUC = ISNULL(@idapb,T_SUCURSAL_APB.ID_APB_SUC)) 
 
if @conteo is not null  
begin  
WHILE  (@contador<@conteo and @@fetch_status=0) 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
			T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC, T_APB.NOM_APB,@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		INNER JOIN T_SUCURSAL_APB ON VM.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		INNER  JOIN T_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (T_SUCURSAL_APB.ID_APB_SUC = ISNULL(@idapb,T_SUCURSAL_APB.ID_APB_SUC)) 
 
 
		set @contador=@contador+1  
	END 
end  
else 
begin 
WHILE  @@fetch_status=0 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
			T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC, T_APB.NOM_APB,@REGISTROS,@TOTALGRAL 
		FROM  view_rptg_morbilidad VM 
		INNER JOIN T_SUCURSAL_APB ON VM.ID_SUCAPB_CONV = T_SUCURSAL_APB.ID_SUC 
		INNER  JOIN T_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (T_SUCURSAL_APB.ID_APB_SUC = ISNULL(@idapb,T_SUCURSAL_APB.ID_APB_SUC)) 
 
	END 
	 
end 
 
CLOSE TEMPCURS  
DEALLOCATE TEMPCURS  
return 
END 

GO
IF OBJECT_ID('[dbo].[fnCalcEdadPyP]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCalcEdadPyP];
GO
/***************************************************************************************************** 
Procedimiento:	fnCalcEdadPyP 
Creado por:		Raul Bobadilla 
Fecha:			12-04-2011 
Descripcion:	Calcula la edad dependiendo de la fecha de nacimiento y la fecha actual y su fraccion 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCalcEdadPyP] 
 
( 
	@fechncto	datetime, 
	@today		datetime, 
	@fraccion	smallint	--1 =años, 2=meses, 3=dias 
) 
 
returns int 
 
as 
 
begin 
 
declare @edad	int 
Declare @anos	int 
Declare @meses	int 
Declare @dias	int 
 
If @fechncto<=@today  
Begin 
	Set @anos = DatePart(yyyy,@fechncto)  
	Set @meses = DatePart(mm,@fechncto)  
	Set @dias = DatePart(dd,@fechncto) 
	Set @anos = DatePart(yyyy,@today) - @anos  
	Set @meses = DatePart(mm,@today) - @meses  
	Set @dias = DatePart(dd,@today) - @dias  
 
	If @dias < 0 
	Begin 
		Set @dias = 30 - abs(@dias)  
		Set @meses = @meses - 1 
	End 
 
	If @meses < 0 
	Begin 
		Set @meses = 12 - abs(@meses)  
		Set @anos = @anos - 1  
	End 
 
End 
if @fraccion = 1   
begin 
	Set @edad = @anos 
end 
 
if @fraccion = 2  
begin 
	Set @edad = @anos*12 + @meses 
end 
 
if @fraccion = 3   
begin 
	Set @edad = datediff(dd,@fechncto,@today) 
end 
 
return @edad 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_morbilidadxuneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_morbilidadxuneg];
GO
CREATE FUNCTION [dbo].[fn_rptg_morbilidadxuneg] 
( 
@fechainicial datetime, 
@fechafinal datetime, 
@edadinicial smallint, 
@edadfinal smallint, 
@idmedidaedad nvarchar(1), 
@iduneg int=NULL, 
@CONTEO int=null 
) 
returns @TEMPTABLE  TABLE 
( 
CODMED_MVTO NVARCHAR(4), ID_PCTE_ADM BIGINT, IDENT_PCTE NVARCHAR(30), NOMBRE_PCTE NVARCHAR(500), 
DIR_PCTE NVARCHAR(100), TEL_PCTE NVARCHAR(15), EDAD_PACTE SMALLINT, MEDEDAD_MVTO NVARCHAR(1), 
ID_BARRIO_PCTE BIGINT, COD_BARRIO NVARCHAR(4), NOM_BARRIO NVARCHAR(50), CONSEC_MPIO INT, ID_MPIO NVARCHAR(4),  
NOM_MPIO NVARCHAR(50), DXP_MVTO NVARCHAR(4), NOM_DX NVARCHAR(255), CODCIE_DX NVARCHAR(2), ID_CONV_ADM BIGINT,  
NUM_CONV NVARCHAR(15), NOM_CONV NVARCHAR(255) , ID_SUCAPB_CONV BIGINT,  IDENT_USR NVARCHAR(100), NOM_MD_MEDS NVARCHAR(200), GENERO_GNR  NVARCHAR(10), 
SEXO NVARCHAR(1), TIPO_ATENCION NVARCHAR(100), TP_ATEN_ADM NVARCHAR(10),  TP_DX_MVTO  NVARCHAR(1),  NOM_TPDX NVARCHAR(30),  
                      ID_UNEG_AREA int, NOM_UNEG nvarchar(50), TOTAL_DX INT,TODOS_DX_FECHA INT 
) 
 
AS 
 
BEGIN 
 
DECLARE @CODDX NVARCHAR(4),@REGISTROS INT, @contador int,@TOTALGRAL INT 
DECLARE @DXTABLE TABLE(COD_DX NVARCHAR(4),CONTEO INT) 
 
set @contador=1 
 
SET @TOTALGRAL=(SELECT COUNT( DISTINCT ID_PCTE_ADM) FROM view_rptg_morbilidad  WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  ) 
 
/*CREO UNA TABLA  QUE  DEVUELVE LOS REGISTROS DE ACUERDO AL NUM,ERO DE REGISTROS QUE EL USUARIO SELECCIONO*/ 
INSERT INTO @DXTABLE  
SELECT  DISTINCT  DXP_MVTO ,COUNT(DISTINCT ID_PCTE_ADM) AS CONTEO 
FROM          view_rptg_morbilidad  --ON view_rptg_morbilidad.CODCC_MVTO=T_CC.ID_CC 
WHERE (view_rptg_morbilidad.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (view_rptg_morbilidad.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (view_rptg_morbilidad.MEDEDAD_MVTO = @idmedidaedad) AND (view_rptg_morbilidad.id_uneg_ADM= ISNULL(@iduneg , view_rptg_morbilidad.id_uneg_ADM)) 
group by DXP_MVTO 
order by CONTEO desc 
--ASIGNO AL CURSOR ESTA  TABLA 
DECLARE TEMPCURS CURSOR FOR SELECT  COD_DX,CONTEO FROM @DXTABLE 
 
/*ABRO EL CURSOR*/ 
OPEN TEMPCURS  
/*POR CADA DIAGNOSTICO DEVUELTO, HAGO LA  CONSULTA DE LOS DEMAS DATOS QUE DEBE TRAER LA  CONSULTA*/ 
FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
			T_UNID_NEGOC.NOM_UNEG,@REGISTROS,@TOTALGRAL 
		FROM         T_UNID_NEGOC  
	INNER JOIN view_rptg_morbilidad VM ON VM.ID_UNEG_ADM = T_UNID_NEGOC.ID_UNEG 
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (t_unid_negoc.id_uneg= ISNULL(@iduneg,t_unid_negoc.id_uneg)) 
 
if @conteo is not null  
begin  
WHILE  (@contador<@conteo and @@fetch_status=0) 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
			T_UNID_NEGOC.NOM_UNEG,@REGISTROS,@TOTALGRAL 
		FROM         T_UNID_NEGOC  
	INNER JOIN view_rptg_morbilidad VM  ON VM.ID_UNEG_ADM = T_UNID_NEGOC.ID_UNEG 
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (t_unid_negoc.id_uneg= ISNULL(@iduneg,t_unid_negoc.id_uneg)) 
 
		set @contador=@contador+1  
	END 
end  
else 
begin 
WHILE  @@fetch_status=0 
	BEGIN 
		FETCH NEXT FROM TEMPCURS INTO @CODDX,@REGISTROS 
 
		INSERT INTO @TEMPTABLE  
		select DISTINCT VM.CODMED_MVTO, VM.ID_PCTE_ADM, VM.IDENT_PCTE, 
			VM.NOMBRE_PCTE, VM.DIR_PCTE, VM.TEL_PCTE, VM.EDAD_PACTE, VM.MEDEDAD_MVTO, VM.ID_BARRIO_PCTE, VM.COD_BARRIO, VM.NOM_BARRIO, 
			VM.CONSEC_MPIO, VM.ID_MPIO, VM.NOM_MPIO, VM.DXP_MVTO, VM.NOM_DX, VM.CODCIE_DX, VM.ID_CONV_ADM, VM.NUM_CONV, VM.NOM_CONV, VM.ID_SUCAPB_CONV, 
			VM.IDENT_USR, VM.NOM_MD_MEDS, VM.GENERO_GNR, VM.SEXO, VM.TIPO_ATENCION, VM.TP_ATEN_ADM, VM.TP_DX_MVTO, VM.NOM_TPDX, VM.ID_UNEG_ADM, 
			T_UNID_NEGOC.NOM_UNEG,@REGISTROS,@TOTALGRAL 
		FROM         T_UNID_NEGOC   
	INNER JOIN view_rptg_morbilidad VM ON VM.ID_UNEG_ADM = T_UNID_NEGOC.ID_UNEG 
		WHERE VM.DXP_MVTO=@CODDX 
and (VM.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) AND (VM.EDAD_PACTE BETWEEN @edadinicial AND @edadfinal) AND  
                    (VM.MEDEDAD_MVTO = @idmedidaedad) AND (t_unid_negoc.id_uneg= ISNULL(@iduneg,t_unid_negoc.id_uneg)) 
	END 
	 
end 
 
CLOSE TEMPCURS  
DEALLOCATE TEMPCURS  
return 
END 

GO
IF OBJECT_ID('[dbo].[fnCantControLiqxGrupo]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantControLiqxGrupo];
GO
/***************************************************************************************************** 
Procedimiento:	fnCantControLiqxGrupo 
Creado por:		Raul Bobadilla 
Fecha:			24-10-2010 
Descripcion:	Trae la cantidad de control de liquidos por grupo 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCantControLiqxGrupo] 
 
( 
	@iduneg			int, 
	@idarea			nvarchar(4) = null, 
	@idcc			nvarchar(4)	= null, 
	@ambito			nvarchar(1) = null, 
	@estadoliq		bigint = null, 
	@idpcte			bigint = null, 
	@idgrupo		bigint, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @cantidad	bigint 
 
if @idcc is null 
begin 
 
set	@cantidad = (	select 
							sum(lxc.cantidad) 
					from	t_admisiones ad 
							inner join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte  
							inner join t_unid_negoc un on ad.id_uneg_adm = un.id_uneg  
							inner join t_area ar on un.id_uneg = ar.id_uneg_area  
							inner join t_liq_control lxc on ad.id_amsion = lxc.id_admision  
								and pc.id_pcte = lxc.id_pcte  
							inner join t_liquidos liq on lxc.id_liquido = liq.id_liq  
							inner join t_liq_estado lxe on lxc.id_estado = lxe.id_estado  
							inner join t_liq_tipo lxt on liq.id_tipo = lxt.id_tipo  
							inner join t_liq_grupo lxg on lxc.id_grupo = lxg.id_grupo  
							inner join t_liq_via lxv on lxc.id_via = lxv.id_via  
							inner join t_liq_umed lxu on lxc.id_umed = lxu.id_umed  
					where	un.id_uneg = @iduneg  
							and ar.id_area = @idarea 
							and isnull(lxc.id_cc, 0) = isnull(lxc.id_cc, 0) 
							and ad.tp_aten_adm = isnull(@ambito, ad.tp_aten_adm) 
							and lxe.id_estado = isnull(@estadoliq, lxe.id_estado) 
							and pc.id_pcte = isnull(@idpcte, pc.id_pcte) 
							and lxc.fecha_real between @fechainicial and @fechafinal  
							and lxc.fue_modificado = 0  
							and lxg.id_grupo = @idgrupo 
					) 
 
end 
else 
begin 
set	@cantidad = (	select 
					sum(lxc.cantidad) 
			from	t_admisiones ad 
					inner join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte  
					inner join t_unid_negoc un on ad.id_uneg_adm = un.id_uneg  
					inner join t_area ar on un.id_uneg = ar.id_uneg_area  
					inner join t_liq_control lxc on ad.id_amsion = lxc.id_admision  
						and pc.id_pcte = lxc.id_pcte  
					inner join t_liquidos liq on lxc.id_liquido = liq.id_liq  
					inner join t_liq_estado lxe on lxc.id_estado = lxe.id_estado  
					inner join t_liq_tipo lxt on liq.id_tipo = lxt.id_tipo  
					inner join t_liq_grupo lxg on lxc.id_grupo = lxg.id_grupo  
					inner join t_liq_via lxv on lxc.id_via = lxv.id_via  
					inner join t_liq_umed lxu on lxc.id_umed = lxu.id_umed  
					inner join t_cc cc on ar.id_area = cc.id_area_cc  
						and cc.id_cc = lxc.id_cc 	 
			where	un.id_uneg = @iduneg  
					and ar.id_area = @idarea 
					and cc.id_cc = @idcc 
					and ad.tp_aten_adm = isnull(@ambito, ad.tp_aten_adm) 
					and lxe.id_estado = isnull(@estadoliq, lxe.id_estado) 
					and pc.id_pcte = isnull(@idpcte, pc.id_pcte) 
					and lxc.fecha_real between @fechainicial and @fechafinal  
					and lxc.fue_modificado = 0  
					and lxg.id_grupo = @idgrupo 
		)	 
end 
 
 
 
return @cantidad 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_rentabxapb]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_rentabxapb];
GO
CREATE FUNCTION [dbo].[fn_rptg_rentabxapb] 
( 
	@idapb int= NULL, 
	@idsuc bigint= NULL, 
	@idconv bigint= NULL, 
	@fechainicial datetime, --- =CONVERT(DATETIME,'01/01/2000',103), 
	@fechafinal datetime, --= CONVERT(DATETIME,'01/01/2007',103), 
	@Ambito nvarchar(2) =NULL,  
	@tpservicio nvarchar(1) = NULL, 
	@ENVIADOS BIT=1 
) 
 
 
 
RETURNS @TBLRPT TABLE 
( 
VLUNIT_SER_MVTO REAL NOT NULL, 
VL_TOT_MVTO REAL NOT NULL, 
VL_CM_MVTO REAL NOT NULL, 
VL_COP_MVTO REAL NOT NULL, 
IVA_MVTO REAL NOT NULL, 
COSTO_MVTO REAL NOT NULL, 
VL_COMSER_MVTO INT NOT NULL, 
VL_COMELE_MVTO INT NOT NULL, 
VL_COMMED_MVTO INT NOT NULL, 
CXP_MED_MVTO FLOAT NULL, 
ID_MVTO BIGINT NOT NULL, 
COD_RIPS_MVTO NVARCHAR(20) NOT NULL, 
CT_SER_MVTO FLOAT NOT NULL, 
HORA_MVTO DATETIME NOT NULL, 
NU_FACPAC_MVTO NVARCHAR(20) NULL, 
ID_ADM_MVTO BIGINT NOT NULL, 
CODCC_MVTO NVARCHAR(4) NULL, 
CODSER_MVTO BIGINT NOT NULL, 
COD_CTO_SER_MVTO NVARCHAR(2) NOT NULL, 
ID_PCTE BIGINT NOT NULL, 
IDENT_PCTE NVARCHAR(100) NOT NULL, 
NOMBRE_PCTE NVARCHAR(100) NOT NULL, 
NOM_CTOSER NVARCHAR(60) NOT NULL, 
ID_CONV_ADM BIGINT NOT NULL, 
NOM_CONV NVARCHAR(60) NOT NULL, 
ID_TP_CONV INT NOT NULL, 
ID_SUCAPB_CONV BIGINT NOT NULL, 
NOM_SUC NVARCHAR(60)  NOT NULL, 
ID_APB_SUC BIGINT NOT NULL, 
NOM_APB NVARCHAR(30) NOT NULL, 
TP_ATEN_ADM NVARCHAR(1) NOT NULL, 
CONS_CONT_FACPAC BIGINT NULL, 
CONS_CONT_FACAPB BIGINT NULL, 
TIPO_ATENCION NVARCHAR(20) NOT NULL, 
NOMBRE_SERVICIO NVARCHAR(300) NOT NULL, 
TIPO_SERVICIO NVARCHAR(12) NOT NULL, 
NU_FAC_APB  NVARCHAR(20) NULL, 
ESTADO_RIPS NVARCHAR(12) NOT NULL, 
ID_NV_AFIL_ADM INT NOT NULL, 
NOM_NVAFIL NVARCHAR(60) NOT NULL, 
NOM_CC NVARCHAR(30) 
 ) 
AS 
 
BEGIN 
 
IF @ENVIADOS = 1 
BEGIN 
INSERT INTO @TBLRPT 
 
SELECT 	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO,  
                      	T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO,  
                      	T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO,  
                      	T_MVTOS.CT_SER_MVTO, T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO, T_MVTOS.ID_ADM_MVTO,  
                      	T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, T_PACIENTES.ID_PCTE,  
                      	T_PACIENTES.TP_ID_PCTE + ' ' + T_PACIENTES.NUM_ID_PCTE AS IDENT_PCTE,  
                      	T_PACIENTES.PRI_APELL_PCTE + ' ' + T_PACIENTES.SEG_APELL_PCTE + ' ' + T_PACIENTES.PRI_NOM_PCTE + ' ' + T_PACIENTES.SEG_NOM_PCTE 
                       	AS NOMBRE_PCTE,  
		T_CTO_SER.NOM_CTOSER, T_ADMISIONES.ID_CONV_ADM, T_CONVENIOS.NOM_CONV,  
                      	T_CONVENIOS.ID_TP_CONV, T_CONVENIOS.ID_SUCAPB_CONV, T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC,  
                      	T_APB.NOM_APB, T_ADMISIONES.TP_ATEN_ADM, T_FAC_PAC.CONS_CONT_FACPAC, T_FAC_APB.CONS_CONT_FACAPB, 
 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO,  
 
		(T_FACPACXFACAPB.PRE_FACAPB_FACPACXFACAPB + ' ' + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB)) AS NU_FAC_APB, 
 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
		 	'COMPLETOS' 
		END  AS ESTADO_RIPS, 
 
		T_ADMISIONES.ID_NV_AFIL_ADM, T_NIVELAFILIACION.NOM_NVAFIL,T_CC.NOM_CC 
FROM	T_APB  
	INNER JOIN     T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
	INNER JOIN     T_CONVENIOS ON T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV  
	INNER JOIN     T_ADMISIONES ON T_CONVENIOS.ID_CONV = T_ADMISIONES.ID_CONV_ADM  
	INNER JOIN     T_MVTOS ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
	INNER JOIN     T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
	INNER JOIN     T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO = T_CTO_SER.ID_CTOSER  
	LEFT OUTER JOIN    T_FACPACXFACAPB ON  
	T_MVTOS.NU_FACPAC_MVTO = T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),  T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)  
	INNER JOIN     T_NIVELAFILIACION ON T_ADMISIONES.ID_NV_AFIL_ADM = T_NIVELAFILIACION.ID_NVAFIL  
	INNER JOIN     T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC  
	INNER JOIN     T_FAC_PAC ON T_FACPACXFACAPB.ID_UNEG = T_FAC_PAC.ID_UNEG_FACPAC AND  T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB = T_FAC_PAC.NU_FACPAC  
	INNER JOIN     T_FAC_APB ON T_FACPACXFACAPB.ID_UNEG = T_FAC_APB.ID_UNEG AND  T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB = T_FAC_APB.NU_FACAPB 
 
WHERE	 T_CONVENIOS.ID_CONV=ISNULL(@idconv,T_CONVENIOS.ID_CONV) 
		AND 	T_SUCURSAL_APB.ID_SUC=ISNULL(@idsuc,T_SUCURSAL_APB.ID_SUC) 
		AND 	T_APB.ID_APB=ISNULL(@idapb,T_APB.ID_APB)  
		AND 	(T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
		AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
		AND 	T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
		AND 	T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
		AND  T_ADMISIONES.ANUL_ADM=0 
 
ORDER BY T_MVTOS.HORA_MVTO ASC 
 
END --TERMINA LA SENTENCIA IF 
ELSE  
BEGIN 
 
INSERT INTO @TBLRPT 
SELECT 	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO,  
                      	T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO,  
                      	T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO,  
                      	T_MVTOS.CT_SER_MVTO, T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO, T_MVTOS.ID_ADM_MVTO,  
                      	T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, T_PACIENTES.ID_PCTE,  
                      	T_PACIENTES.TP_ID_PCTE + ' ' + T_PACIENTES.NUM_ID_PCTE AS IDENT_PCTE,  
                      	T_PACIENTES.PRI_APELL_PCTE + ' ' + T_PACIENTES.SEG_APELL_PCTE + ' ' + T_PACIENTES.PRI_NOM_PCTE + ' ' + T_PACIENTES.SEG_NOM_PCTE 
                       	AS NOMBRE_PCTE,  
		T_CTO_SER.NOM_CTOSER, T_ADMISIONES.ID_CONV_ADM, T_CONVENIOS.NOM_CONV,  
                      	T_CONVENIOS.ID_TP_CONV, T_CONVENIOS.ID_SUCAPB_CONV, T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC,  
                      	T_APB.NOM_APB, T_ADMISIONES.TP_ATEN_ADM, T_FAC_PAC.CONS_CONT_FACPAC, 0 AS CONS_CONT_FACAPB, 
 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO,  
 
		'' AS NU_FAC_APB, 
 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
		 	'COMPLETOS' 
		END  AS ESTADO_RIPS, 
 
		T_ADMISIONES.ID_NV_AFIL_ADM, T_NIVELAFILIACION.NOM_NVAFIL,T_CC.NOM_CC 
FROM	T_APB  
	INNER JOIN     T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
	INNER JOIN     T_CONVENIOS ON T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV  
	INNER JOIN     T_ADMISIONES ON T_CONVENIOS.ID_CONV = T_ADMISIONES.ID_CONV_ADM  
	INNER JOIN     T_MVTOS ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
	INNER JOIN     T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
	INNER JOIN     T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO = T_CTO_SER.ID_CTOSER  
	INNER JOIN     T_NIVELAFILIACION ON T_ADMISIONES.ID_NV_AFIL_ADM = T_NIVELAFILIACION.ID_NVAFIL  
	INNER JOIN     T_CC ON T_MVTOS.CODCC_MVTO = T_CC.ID_CC  
	INNER JOIN     T_FAC_PAC ON T_MVTOS.NU_FACPAC_MVTO = T_FAC_PAC.PRE_FACPAC + CAST(T_FAC_PAC.NU_FACPAC AS NVARCHAR(20)) 
	 
WHERE	 T_CONVENIOS.ID_CONV=ISNULL(@idconv,T_CONVENIOS.ID_CONV) 
		AND 	T_SUCURSAL_APB.ID_SUC=ISNULL(@idsuc,T_SUCURSAL_APB.ID_SUC) 
		AND 	T_APB.ID_APB=ISNULL(@idapb,T_APB.ID_APB)  
		AND 	(T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
		AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
		AND 	T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
		AND 	T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
		AND  T_ADMISIONES.ANUL_ADM=0 
 
ORDER BY T_MVTOS.HORA_MVTO ASC 
 
END 
 
RETURN  
END -- TERMINA LA INSERCION 

GO
IF OBJECT_ID('[dbo].[fnCantCxCxIdGlosaRecepcionxEstado]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantCxCxIdGlosaRecepcionxEstado];
GO
/***************************************************************************************************** 
Procedimiento:	fnCantCxCxIdGlosaRecepcionxEstado 
Creado por:		Raul Bobadilla 
Fecha:			10-03-2010 
Descripcion:	Trae la cantidad de cxc relacionadas a un consecutivo de recepcion de glosa 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCantCxCxIdGlosaRecepcionxEstado] 
 
( 
	@idglosarecepcion		bigint, 
	@estadorec				nvarchar(2), 
	@estadocxc				nvarchar(2) 
) 
 
returns int 
 
AS 
begin 
 
declare @cantcxc	int 
 
set @cantcxc	=(	select	distinct 
							count(gc.id_glosa_cxc) as cant_cxc 
					from	t_glosa_cxc gc 
							inner join t_glosa_recepcion rec on gc.id_glosa_recepcion = rec.id_glosa_recepcion  
							inner join t_histo_glosa_recepcion hrec on rec.id_glosa_recepcion = hrec.id_glosa_recepcion  
							inner join t_histo_glosa_cxc hcxc on gc.id_glosa_cxc = hcxc.id_glosa_cxc  
					where	gc.id_histo_glosa_cxc = hcxc.id_histo_glosa_cxc  
							and rec.id_histo_glosa_recepcion = hrec.id_histo_glosa_recepcion  
							and rec.id_glosa_recepcion = @idglosarecepcion		 
							and hcxc.estado = @estadocxc     
				) 
 
 
return  @cantcxc 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_rentabxapb_tot]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_rentabxapb_tot];
GO
CREATE FUNCTION [dbo].[fn_rptg_rentabxapb_tot] 
( 
	@idapb int= NULL, 
	@idsuc bigint= NULL, 
	@idconv bigint= NULL, 
	@fechainicial datetime, --- =CONVERT(DATETIME,'01/01/2000',103), 
	@fechafinal datetime, --= CONVERT(DATETIME,'01/01/2007',103), 
	@Ambito nvarchar(2) =NULL,  
	@tpservicio nvarchar(1) = NULL, 
	@ENVIADOS BIT=1 
) 
 
 
 
RETURNS @TBLRPT TABLE 
( 
VLUNIT_SER_MVTO REAL NOT NULL, 
VL_TOT_MVTO REAL NOT NULL, 
VL_CM_MVTO REAL NOT NULL, 
VL_COP_MVTO REAL NOT NULL, 
IVA_MVTO REAL NOT NULL, 
COSTO_MVTO REAL NOT NULL, 
VL_COMSER_MVTO INT NOT NULL, 
VL_COMELE_MVTO INT NOT NULL, 
VL_COMMED_MVTO INT NOT NULL, 
CXP_MED_MVTO FLOAT NULL, 
ID_MVTO BIGINT NOT NULL, 
COD_RIPS_MVTO NVARCHAR(20) NOT NULL, 
CT_SER_MVTO FLOAT NOT NULL, 
HORA_MVTO DATETIME NOT NULL, 
NU_FACPAC_MVTO NVARCHAR(20) NULL, 
ID_ADM_MVTO BIGINT NOT NULL, 
CODCC_MVTO NVARCHAR(4) NULL, 
CODSER_MVTO BIGINT NOT NULL, 
COD_CTO_SER_MVTO NVARCHAR(2) NOT NULL, 
ID_PCTE BIGINT NOT NULL, 
IDENT_PCTE NVARCHAR(100) NOT NULL, 
NOMBRE_PCTE NVARCHAR(200) NOT NULL, 
NOM_CTOSER NVARCHAR(60) NOT NULL, 
ID_CONV_ADM BIGINT NOT NULL, 
NOM_CONV NVARCHAR(60) NOT NULL, 
ID_TP_CONV INT NOT NULL, 
ID_SUCAPB_CONV BIGINT NOT NULL, 
NOM_SUC NVARCHAR(60)  NOT NULL, 
ID_APB_SUC BIGINT NOT NULL, 
NOM_APB NVARCHAR(30) NOT NULL, 
TP_ATEN_ADM NVARCHAR(1) NOT NULL, 
TIPO_ATENCION NVARCHAR(20) NOT NULL, 
NOMBRE_SERVICIO NVARCHAR(300) NOT NULL, 
TIPO_SERVICIO NVARCHAR(12) NOT NULL, 
NU_FAC_APB  NVARCHAR(20) NULL, 
ESTADO_RIPS NVARCHAR(12) NOT NULL, 
ID_NV_AFIL_ADM INT NOT NULL, 
NOM_NVAFIL NVARCHAR(60) NOT NULL, 
NOM_CC NVARCHAR(60) 
 ) 
AS 
BEGIN 
	IF @ENVIADOS = 1 
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT     	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
				T_MVTOS.IVA_MVTO, isnull(T_MVTOS.COSTO_MVTO,0), T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
				T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO,T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, 
				 T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,   
				(T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE) AS NOMBRE_PCTE,  
				T_CTO_SER.NOM_CTOSER,  T_ADMISIONES.ID_CONV_ADM,  T_CONVENIOS.NOM_CONV,  T_CONVENIOS.ID_TP_CONV,  
				T_CONVENIOS.ID_SUCAPB_CONV, T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC, T_APB.NOM_APB, T_ADMISIONES.TP_ATEN_ADM, 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO, (T_FACPACXFACAPB.PRE_FACAPB_FACPACXFACAPB + ' ' + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB)) AS NU_FAC_APB, 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 			'COMPLETOS' 
		END  AS ESTADO_RIPS, 
		T_ADMISIONES.ID_NV_AFIL_ADM, T_NIVELAFILIACION.NOM_NVAFIL,T_CC.NOM_CC 
		FROM         T_APB   
				INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
				INNER JOIN T_CONVENIOS ON T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
				INNER JOIN T_ADMISIONES  ON  T_CONVENIOS.ID_CONV = T_ADMISIONES.ID_CONV_ADM  
				INNER JOIN T_MVTOS ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
				INNER JOIN T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
				INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
				LEFT OUTER JOIN T_FACPACXFACAPB ON T_MVTOS.NU_FACPAC_MVTO= (T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)) 
				INNER JOIN T_NIVELAFILIACION ON T_ADMISIONES.ID_NV_AFIL_ADM= T_NIVELAFILIACION.ID_NVAFIL 
				INNER JOIN T_CC ON T_MVTOS.CODCC_MVTO= T_CC.ID_CC 
		WHERE     	T_CONVENIOS.ID_CONV=ISNULL(@idconv,T_CONVENIOS.ID_CONV) 
			AND 	T_SUCURSAL_APB.ID_SUC=ISNULL(@idsuc,T_SUCURSAL_APB.ID_SUC) 
			AND 	T_APB.ID_APB=ISNULL(@idapb,T_APB.ID_APB)  
			AND 	(T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
			AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
			AND 	T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
			AND 	T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
			AND  T_ADMISIONES.ANUL_ADM=0 
		ORDER BY T_MVTOS.HORA_MVTO ASC 
	END --TERMINA LA SENTENCIA IF 
	ELSE  
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT     	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
				T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
				T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO,T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, 
				 T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,   
				(T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE) AS NOMBRE_PCTE,  
				T_CTO_SER.NOM_CTOSER,  T_ADMISIONES.ID_CONV_ADM,  T_CONVENIOS.NOM_CONV,  T_CONVENIOS.ID_TP_CONV,  
				T_CONVENIOS.ID_SUCAPB_CONV, T_SUCURSAL_APB.NOM_SUC, T_SUCURSAL_APB.ID_APB_SUC, T_APB.NOM_APB, T_ADMISIONES.TP_ATEN_ADM, 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO,  
		'' AS NU_FAC_APB, 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 			'COMPLETOS' 
		END  AS ESTADO_RIPS, 
		T_ADMISIONES.ID_NV_AFIL_ADM, T_NIVELAFILIACION.NOM_NVAFIL,T_CC.NOM_CC 
		FROM         T_APB   
				INNER JOIN T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC  
				INNER JOIN T_CONVENIOS ON T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV 
				INNER JOIN T_ADMISIONES  ON  T_CONVENIOS.ID_CONV = T_ADMISIONES.ID_CONV_ADM  
				INNER JOIN T_MVTOS ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
				INNER JOIN T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
				INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
				--LEFT OUTER JOIN T_FACPACXFACAPB ON T_MVTOS.NU_FACPAC_MVTO= (T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)) 
				INNER JOIN T_NIVELAFILIACION ON T_ADMISIONES.ID_NV_AFIL_ADM= T_NIVELAFILIACION.ID_NVAFIL 
				INNER JOIN T_CC ON T_MVTOS.CODCC_MVTO= T_CC.ID_CC 
		WHERE     	T_CONVENIOS.ID_CONV=ISNULL(@idconv,T_CONVENIOS.ID_CONV) 
			AND 	T_SUCURSAL_APB.ID_SUC=ISNULL(@idsuc,T_SUCURSAL_APB.ID_SUC) 
			AND 	T_APB.ID_APB=ISNULL(@idapb,T_APB.ID_APB)  
			AND 	(T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
			AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
			AND 	T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
			AND 	T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
			AND  T_ADMISIONES.ANUL_ADM=0 
		ORDER BY T_MVTOS.HORA_MVTO ASC 
	END 
RETURN  
END -- TERMINA LA INSERCION 

GO
IF OBJECT_ID('[dbo].[fnCantidadLetras]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadLetras];
GO
/***************************************************************************************************** 
Creado por:		Raul Bobadilla 
Fecha:			09-12-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna el valor en letras de un numero 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCantidadLetras] 
( 
	@Numero NUMERIC(20,2)   
) 
 returns varchar(500) 
 
AS 
 
begin 
    DECLARE  @lnEntero INT, 
    @lcRetorno VARCHAR(512), 
    @lnTerna INT, 
    @lcMiles VARCHAR(512), 
    @lcCadena VARCHAR(512), 
    @lnUnidades INT, 
    @lnDecenas INT, 
    @lnCentenas INT, 
    @lnFraccion INT 
 
    set @lnEntero = CAST(@Numero AS INT) 
    set @lnFraccion = (@Numero - @lnEntero) * 100 
    set @lcRetorno = '' 
    set @lnTerna = 1 
 
    WHILE @lnEntero > 0 
         BEGIN /* WHILE */ 
        -- Recorro terna por terna 
		   set @lcCadena = '' 
		   set @lnUnidades = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
		   set @lnDecenas = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
		   set @lnCentenas = @lnEntero % 10 
		   set @lnEntero = CAST(@lnEntero/10 AS INT) 
 
		   -- Analizo las unidades 
		   set @lcCadena = 
		   CASE /* UNIDADES */ 
			WHEN @lnUnidades = 1 AND @lnTerna = 1 THEN 'UNO ' + @lcCadena 
			WHEN @lnUnidades = 1 AND @lnTerna <> 1 THEN 'UN ' + @lcCadena 
			WHEN @lnUnidades = 2 THEN 'DOS ' + @lcCadena 
			WHEN @lnUnidades = 3 THEN 'TRES ' + @lcCadena 
			WHEN @lnUnidades = 4 THEN 'CUATRO ' + @lcCadena 
			WHEN @lnUnidades = 5 THEN 'CINCO ' + @lcCadena 
			WHEN @lnUnidades = 6 THEN 'SEIS ' + @lcCadena 
			WHEN @lnUnidades = 7 THEN 'SIETE ' + @lcCadena 
			WHEN @lnUnidades = 8 THEN 'OCHO ' + @lcCadena 
			WHEN @lnUnidades = 9 THEN 'NUEVE ' + @lcCadena 
		   ELSE  
			@lcCadena 
		   END /* UNIDADES */ 
     
    -- Analizo las decenas 
    set @lcCadena = 
		CASE /* DECENAS */ 
			WHEN @lnDecenas = 1 THEN 
				CASE @lnUnidades 
					WHEN 0 THEN 'DIEZ ' 
					WHEN 1 THEN 'ONCE ' 
					WHEN 2 THEN 'DOCE ' 
					WHEN 3 THEN 'TRECE ' 
					WHEN 4 THEN 'CATORCE ' 
					WHEN 5 THEN 'QUINCE ' 
				ELSE 'DIECI' + @lcCadena 
				END 
			WHEN @lnDecenas = 2 AND @lnUnidades = 0 THEN 'VEINTE ' + @lcCadena 
			WHEN @lnDecenas = 2 AND @lnUnidades <> 0 THEN 'VEINTI' + @lcCadena 
			WHEN @lnDecenas = 3 AND @lnUnidades = 0 THEN 'TREINTA ' + @lcCadena 
			WHEN @lnDecenas = 3 AND @lnUnidades <> 0 THEN 'TREINTA Y ' + @lcCadena 
			WHEN @lnDecenas = 4 AND @lnUnidades = 0 THEN 'CUARENTA ' + @lcCadena 
			WHEN @lnDecenas = 4 AND @lnUnidades <> 0 THEN 'CUARENTA Y ' + @lcCadena 
			WHEN @lnDecenas = 5 AND @lnUnidades = 0 THEN 'CINCUENTA ' + @lcCadena 
			WHEN @lnDecenas = 5 AND @lnUnidades <> 0 THEN 'CINCUENTA Y ' + @lcCadena 
			WHEN @lnDecenas = 6 AND @lnUnidades = 0 THEN 'SESENTA ' + @lcCadena 
			WHEN @lnDecenas = 6 AND @lnUnidades <> 0 THEN 'SESENTA Y ' + @lcCadena 
			WHEN @lnDecenas = 7 AND @lnUnidades = 0 THEN 'SETENTA ' + @lcCadena 
			WHEN @lnDecenas = 7 AND @lnUnidades <> 0 THEN 'SETENTA Y ' + @lcCadena 
			WHEN @lnDecenas = 8 AND @lnUnidades = 0 THEN 'OCHENTA ' + @lcCadena 
			WHEN @lnDecenas = 8 AND @lnUnidades <> 0 THEN 'OCHENTA Y ' + @lcCadena 
			WHEN @lnDecenas = 9 AND @lnUnidades = 0 THEN 'NOVENTA ' + @lcCadena 
			WHEN @lnDecenas = 9 AND @lnUnidades <> 0 THEN 'NOVENTA Y ' + @lcCadena 
		ELSE  
			@lcCadena 
		END /* DECENAS */ 
      
    -- Analizo las centenas 
    set @lcCadena = 
		CASE /* CENTENAS */ 
		  WHEN @lnCentenas = 1 AND @lnUnidades = 0 AND @lnDecenas = 0 THEN 'CIEN ' + @lcCadena 
		  WHEN @lnCentenas = 1 AND NOT(@lnUnidades = 0 AND @lnDecenas = 0) THEN 'CIENTO ' + @lcCadena 
		  WHEN @lnCentenas = 2 THEN 'DOSCIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 3 THEN 'TRESCIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 4 THEN 'CUATROCIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 5 THEN 'QUINIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 6 THEN 'SEISCIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 7 THEN 'SETECIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 8 THEN 'OCHOCIENTOS ' + @lcCadena 
		  WHEN @lnCentenas = 9 THEN 'NOVECIENTOS ' + @lcCadena 
		ELSE  
			@lcCadena 
		END /* CENTENAS */ 
 
		-- Analizo la terna 
		set @lcCadena = 
		 CASE /* TERNA */ 
		  WHEN @lnTerna = 1 THEN @lcCadena 
		  WHEN @lnTerna = 2 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) THEN @lcCadena + ' MIL ' 
		  WHEN @lnTerna = 3 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) AND 
		  @lnUnidades = 1 AND @lnDecenas = 0 AND @lnCentenas = 0 THEN @lcCadena + ' MILLON ' 
		  WHEN @lnTerna = 3 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) AND 
		  NOT (@lnUnidades = 1 AND @lnDecenas = 0 AND @lnCentenas = 0) THEN @lcCadena + ' MILLONES ' 
		  WHEN @lnTerna = 4 AND (@lnUnidades + @lnDecenas + @lnCentenas <> 0) THEN @lcCadena + ' MIL MILLONES ' 
		 ELSE '' 
		 END /* TERNA */ 
 
		-- Armo el retorno terna a terna 
		set @lcRetorno = @lcCadena + @lcRetorno 
		set @lnTerna = @lnTerna + 1 
		END /* WHILE */ 
 
if (@lnFraccion)>0 
set @lcretorno = RTRIM(@lcRetorno) + ',' + CONVERT(NVARCHAR(2),(@lnFraccion)) 
else 
set @lcretorno = RTRIM(@lcRetorno) 
 
 
return @lcretorno 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_rentabxestrucfisica]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_rentabxestrucfisica];
GO
CREATE FUNCTION [dbo].[fn_rptg_rentabxestrucfisica] 
( 
	@uneg int=NULL, 
	@codtorre int=NULL, 
	@codpiso int=NULL, 
	@codpablon int =NULL, 
	@fechainicial datetime, 
	@fechafinal datetime, 
	@enviado bit=1 
) 
 
RETURNS  @TBLRPT TABLE 
( 
COD_PBLLON_PABEL INT NOT NULL, 
NOM_PABEL NVARCHAR(100) NOT NULL, 
COD_PISO INT NOT NULL, 
NOM_PISO NVARCHAR(100) NOT NULL, 
NOM_TORRE NVARCHAR(100) NOT NULL, 
COD_TORRE INT NOT NULL, 
ID_UNEG INT NOT NULL, 
NOM_UNEG NVARCHAR(100) NOT NULL, 
VLUNIT_SER_MVTO REAL NOT NULL, 
VL_TOT_MVTO REAL NOT NULL, 
VL_CM_MVTO REAL NOT NULL, 
VL_COP_MVTO REAL NOT NULL, 
IVA_MVTO REAL NOT NULL, 
COSTO_MVTO REAL NULL, 
VL_COMSER_MVTO INT NOT NULL,  
VL_COMELE_MVTO INT NOT NULL, 
VL_COMMED_MVTO INT NOT NULL, 
CXP_MED_MVTO FLOAT NOT NULL, 
ID_MVTO BIGINT NOT NULL, 
COD_RIPS_MVTO NVARCHAR(100) NOT NULL, 
CT_SER_MVTO FLOAT NOT NULL, 
HORA_MVTO DATETIME NOT NULL, 
NU_FACPAC_MVTO NVARCHAR(100) NULL, 
ID_ADM_MVTO BIGINT NOT NULL, 
CODCC_MVTO NVARCHAR(10) NULL, 
CODSER_MVTO BIGINT NOT NULL, 
COD_CTO_SER_MVTO NVARCHAR(10) NOT NULL, 
TP_SER_MVTO nvarchar(10) NOT NULL, 
ID_PCTE BIGINT NOT NULL, 
IDENT_PCTE NVARCHAR(100) NOT NULL, 
NOMBRE_PCTE NVARCHAR(100) NOT NULL, 
NOM_CTOSER NVARCHAR(100) NOT NULL, 
TIPO_ATENCION NVARCHAR(100) NOT NULL, 
NOMBRE_SERVICIO NVARCHAR(300), 
TIPO_SERVICIO NVARCHAR(100) NOT NULL, 
NU_FACAPB NVARCHAR(100) NULL, 
ESTADO_RIPS NVARCHAR(100) NOT NULL, 
NOM_CC NVARCHAR(100) NULL 
) 
 
AS 
BEGIN 
 
IF @ENVIADO = 1 
BEGIN 
 
INSERT INTO @TBLRPT 
SELECT 		T_PABELLONES.COD_PBLLON_PABEL,NOM_PABEL,T_PISOS.COD_PISO,T_PISOS.NOM_PISO,T_TORRES.NOM_TORRE, T_TORRES.COD_TORRE,T_UNID_NEGOC.ID_UNEG, T_UNID_NEGOC.NOM_UNEG, T_MVTOS.VLUNIT_SER_MVTO,  
		T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
		T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO, 0 as VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
		T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO, 
		T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, T_MVTOS.TP_SER_MVTO,  
		 T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,  (T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE) AS NOMBRE_PCTE,  
		T_CTO_SER.NOM_CTOSER, 
CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
		'AMBULATORIO' 
	WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
		'HOSPITALIZACION' 
	WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
		'URGENCIAS' 
END  AS TIPO_ATENCION, 
CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
		(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
	WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
		(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
	WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
		(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
END  AS NOMBRE_SERVICIO, 
CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
		'SERVICIO' 
	WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
		'MEDICAMENTO' 
	WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
		'ELEMENTO' 
END  AS TIPO_SERVICIO, (T_FACPACXFACAPB.PRE_FACAPB_FACPACXFACAPB + ' ' + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB)) AS NU_FAC_APB, 
CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
	'INCOMPLETOS' 
	WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 	'COMPLETOS' 
END  AS ESTADO_RIPS,T_CC.NOM_CC 
FROM   T_MVTOS  
INNER JOIN T_CC ON T_CC.ID_CC = T_MVTOS.CODCC_MVTO 
INNER JOIN T_PABELLON_CC ON T_CC.ID_CC = T_PABELLON_CC.ID_CC 
INNER JOIN T_PABELLONES ON T_PABELLON_CC.COD_PBLLON_PABEL=T_PABELLONES.COD_PBLLON_PABEL 
INNER JOIN T_HABITACIONES ON T_HABITACIONES.COD_PABEL_HABIT=T_PABELLONES.COD_PBLLON_PABEL 
INNER JOIN T_PISOS ON T_PABELLONES.COD_PISO=T_PISOS.COD_PISO 
INNER JOIN T_TORRES ON T_PISOS.COD_TORRE=T_TORRES.COD_TORRE 
INNER JOIN T_UNID_NEGOC ON T_TORRES.ID_UNEG=T_UNID_NEGOC.ID_UNEG 
INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO   
INNER JOIN T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
LEFT OUTER JOIN T_FACPACXFACAPB ON T_MVTOS.NU_FACPAC_MVTO= (T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)) 
WHERE T_UNID_NEGOC.ID_UNEG=ISNULL(@uneg,T_UNID_NEGOC.ID_UNEG) 
	AND T_TORRES.COD_TORRE=ISNULL(@codtorre,T_TORRES.COD_TORRE) 
	AND T_PISOS.COD_PISO=ISNULL(@codpiso,T_PISOS.COD_PISO) 
	AND T_PABELLONES.COD_PBLLON_PABEL=ISNULL(@codpablon,T_PABELLONES.COD_PBLLON_PABEL) 
	AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
 
 
END  
ELSE 
BEGIN 
 
INSERT INTO @TBLRPT 
SELECT 		T_PABELLONES.COD_PBLLON_PABEL,NOM_PABEL,T_PISOS.COD_PISO,T_PISOS.NOM_PISO,T_TORRES.NOM_TORRE, T_TORRES.COD_TORRE,T_UNID_NEGOC.ID_UNEG, T_UNID_NEGOC.NOM_UNEG, T_MVTOS.VLUNIT_SER_MVTO,  
		T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
		T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO, 0 as VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
		T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO, T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO, 
		T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, T_MVTOS.TP_SER_MVTO,  
		 T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,  (T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE) AS NOMBRE_PCTE,  
		T_CTO_SER.NOM_CTOSER, 
CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
		'AMBULATORIO' 
	WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
		'HOSPITALIZACION' 
	WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
		'URGENCIAS' 
END  AS TIPO_ATENCION, 
CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
		(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
	WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
		(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
	WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
		(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
END  AS NOMBRE_SERVICIO, 
CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
		'SERVICIO' 
	WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
		'MEDICAMENTO' 
	WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
		'ELEMENTO' 
END  AS TIPO_SERVICIO, '' AS NU_FAC_APB, 
CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
	'INCOMPLETOS' 
	WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 	'COMPLETOS' 
END  AS ESTADO_RIPS,T_CC.NOM_CC 
FROM   T_MVTOS  
INNER JOIN T_CC ON T_CC.ID_CC = T_MVTOS.CODCC_MVTO 
INNER JOIN T_PABELLON_CC ON T_CC.ID_CC = T_PABELLON_CC.ID_CC 
INNER JOIN T_PABELLONES ON T_PABELLON_CC.COD_PBLLON_PABEL=T_PABELLONES.COD_PBLLON_PABEL 
INNER JOIN T_HABITACIONES ON T_HABITACIONES.COD_PABEL_HABIT=T_PABELLONES.COD_PBLLON_PABEL 
INNER JOIN T_PISOS ON T_PABELLONES.COD_PISO=T_PISOS.COD_PISO 
INNER JOIN T_TORRES ON T_PISOS.COD_TORRE=T_TORRES.COD_TORRE 
INNER JOIN T_UNID_NEGOC ON T_TORRES.ID_UNEG=T_UNID_NEGOC.ID_UNEG 
INNER JOIN T_ADMISIONES ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO   
INNER JOIN T_PACIENTES ON T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
WHERE T_UNID_NEGOC.ID_UNEG=ISNULL(@uneg,T_UNID_NEGOC.ID_UNEG) 
	AND T_TORRES.COD_TORRE=ISNULL(@codtorre,T_TORRES.COD_TORRE) 
	AND T_PISOS.COD_PISO=ISNULL(@codpiso,T_PISOS.COD_PISO) 
	AND T_PABELLONES.COD_PBLLON_PABEL=ISNULL(@codpablon,T_PABELLONES.COD_PBLLON_PABEL) 
	AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
 
END 
RETURN  
 
END 

GO
IF OBJECT_ID('[dbo].[fnCantidadPctesxConvxActPyP]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadPctesxConvxActPyP];
GO
/***************************************************************************************************** 
Procedimiento:	fnCantidadPctesxConvxActPyP 
Creado por:		Raul Bobadilla 
Fecha:			18-11-2009 
Descripcion:	Trae los pacientes definitivos y temporales los cuales puedan pertenecer a una actividad y convenio y  
				el intervalo de edad sea sin refuerzo 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCantidadPctesxConvxActPyP] 
 
( 
	@idact			bigint, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null 
 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctetemp	bigint 
declare @pctedef	bigint 
declare @pctesfinal	bigint 
 
					--Pacientes temporales 
set @pctetemp =(	select distinct 
						count(db.id_conv_dbpcte) 
					from	t_cto_ser cto 
							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
							inner join t_port_ser ps 
							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
								on txs.cod_ser_tarser = dps.cod_ser_detpor  
								and txs.id_tar_tarser = dps.id_trf_detpor  
							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
							inner join t_actividad_pyp act on axs.id_act = act.id_act 
							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
							inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
							inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
							inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
				where		act.id_act = @idact 
							and ap.id_apb = isnull(@idapb, ap.id_apb) 
							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
							and cn.id_conv = isnull(@idconv, cn.id_conv) 
							and db.estado_afiliado = 'AC' 
							and ser.aplica_pyp = 1 
							and prog.estado = '1'					 
							and axs.estado = '1' 
							and grp.estado = '1' 
							and cn.pcte_conv = '1' 
							and cn.pyp_conv = '1' 
							and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
							and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
							and (	datediff(yy, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
									datediff(mm, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
									datediff(dd, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
							 
				) 
 
set	@pctedef = 0 
--					--Pacientes definitivos 
--set	@pctedef = (	select	distinct 
--						count(pc.id_pcte)	 
--					from	t_cto_ser cto 
--							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
--							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
--							inner join t_port_ser ps 
--							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
--							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
--							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
--								on txs.cod_ser_tarser = dps.cod_ser_detpor  
--								and txs.id_tar_tarser = dps.id_trf_detpor  
--							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
--							inner join t_actividad_pyp act on axs.id_act = act.id_act 
--							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
--							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
--							inner join t_pctexapb pxa on cn.id_conv = pxa.id_conv_pcteapb 
--							inner join t_pacientes pc on pxa.id_pcte_pcteapb = pc.id_pcte	 
--							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
--							inner join t_apb ap on sc.id_apb_suc = ap.id_apb				 
--				where		act.id_act = @idact 
--							and ap.id_apb = isnull(@idapb, ap.id_apb) 
--							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--							and cn.id_conv = isnull(@idconv, cn.id_conv) 
--							and ser.id_ctoser_ser = '05' 
--							and prog.estado = '1'					 
--							and axs.estado = '1' 
--							and grp.estado = '1' 
--							and cn.pcte_conv = '1' 
--							and cn.pyp_conv = '1' 
--							and (act.genero_act = pc.sexo or act.genero_act = 'T') 
--							and (	datediff(yy, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '1' or 
--									datediff(mm, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '2' or 
--									datediff(dd, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '3' ) 
--					) 
 
set @pctesfinal = @pctetemp + @pctedef 
 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_rentabxpersasis]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_rentabxpersasis];
GO
CREATE FUNCTION [dbo].[fn_rptg_rentabxpersasis] 
( 
	@iduneg int=NULL, 
	@tpynumident nvarchar(50)=NULL, 
	@Ambito nvarchar(2) =NULL,  
	@tpservicio nvarchar(1) = NULL, 
	@fechainicial datetime, 
	@fechafinal datetime, 
	@enviados bit = 1 
) 
 
RETURNS @TBLRPT TABLE 
( 
VLUNIT_SER_MVTO REAL NOT NULL, 
VL_TOT_MVTO REAL NOT NULL, 
VL_CM_MVTO REAL NOT NULL, 
VL_COP_MVTO REAL NOT NULL, 
IVA_MVTO REAL NOT NULL, 
COSTO_MVTO REAL NOT NULL, 
VL_COMSER_MVTO INT NOT NULL, 
VL_COMELE_MVTO INT NOT NULL, 
VL_COMMED_MVTO INT NOT NULL, 
CXP_MED_MVTO FLOAT NULL, 
ID_MVTO BIGINT NOT NULL, 
COD_RIPS_MVTO NVARCHAR(20) NOT NULL, 
CT_SER_MVTO FLOAT NOT NULL, 
HORA_MVTO DATETIME NOT NULL, 
NU_FACPAC_MVTO NVARCHAR(20) NULL, 
ID_ADM_MVTO BIGINT NOT NULL, 
CODCC_MVTO NVARCHAR(4) NULL, 
CODSER_MVTO BIGINT NOT NULL, 
COD_CTO_SER_MVTO NVARCHAR(2) NOT NULL, 
TP_SER_MVTO nvarchar(2) not null, 
ID_PCTE BIGINT NOT NULL, 
IDENT_PCTE NVARCHAR(100) NOT NULL, 
NOMBRE_PCTE NVARCHAR(200) NOT NULL, 
NOM_CTOSER NVARCHAR(60) NOT NULL, 
IDENT_MED nvarchar(30) not null, 
NOM_MEDICO nvarchar(100) not null, 
CONS_CONT_FACPAC BIGINT not null,--bigint  
CONS_CONT_FACAPB BIGINT null, --bigint 
TIPO_ATENCION NVARCHAR(20) NOT NULL, 
NOMBRE_SERVICIO NVARCHAR(300) NOT NULL, 
TIPO_SERVICIO NVARCHAR(12) NOT NULL, 
NU_FAC_APB  NVARCHAR(20) NULL, 
ESTADO_RIPS NVARCHAR(12) NOT NULL, 
NOM_CC NVARCHAR(60) not null, 
DOC_CONT_FACPAC nvarchar(1100) not null, 
DOC_CONT_APB nvarchar(1100) not null 
) 
AS 
BEGIN 
	IF @ENVIADOS = 1 
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT     dbo.T_MVTOS.VLUNIT_SER_MVTO, dbo.T_MVTOS.VL_TOT_MVTO, dbo.T_MVTOS.VL_CM_MVTO, dbo.T_MVTOS.VL_COP_MVTO,  
							  dbo.T_MVTOS.IVA_MVTO, dbo.T_MVTOS.COSTO_MVTO, dbo.T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO,  
							  dbo.T_MVTOS.VL_COMMED_MVTO, dbo.T_MVTOS.CXP_MED_MVTO, dbo.T_MVTOS.ID_MVTO, dbo.T_MVTOS.COD_RIPS_MVTO,  
							  dbo.T_MVTOS.CT_SER_MVTO, dbo.T_MVTOS.HORA_MVTO, dbo.T_MVTOS.NU_FACPAC_MVTO, dbo.T_MVTOS.ID_ADM_MVTO,  
							  dbo.T_MVTOS.CODCC_MVTO, dbo.T_MVTOS.CODSER_MVTO, dbo.T_MVTOS.COD_CTO_SER_MVTO, dbo.T_MVTOS.TP_SER_MVTO,  
							  dbo.T_PACIENTES.ID_PCTE, dbo.T_PACIENTES.TP_ID_PCTE + ' ' + dbo.T_PACIENTES.NUM_ID_PCTE AS IDENT_PCTE,  
							  dbo.T_PACIENTES.PRI_APELL_PCTE + ' ' + dbo.T_PACIENTES.SEG_APELL_PCTE + ' ' + dbo.T_PACIENTES.PRI_NOM_PCTE + ' ' + dbo.T_PACIENTES.SEG_NOM_PCTE 
							   AS NOMBRE_PCTE, dbo.T_CTO_SER.NOM_CTOSER, dbo.T_PERSONAL.TP_ID_PERS + ' ' + dbo.T_PERSONAL.IDENTIF_PERS AS IDENT_MED,  
							  dbo.T_PERSONAL.PRIAPE_PERS + ' ' + dbo.T_PERSONAL.SEGAPE_PERS + ' ' + dbo.T_PERSONAL.PRINOM_PERS + ' ' + dbo.T_PERSONAL.SEGNOM_PERS 
							   AS NOM_MEDICO, ISNULL(dbo.T_FAC_PAC.CONS_CONT_FACPAC, 0), dbo.T_FAC_APB.CONS_CONT_FACAPB, 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO, (T_FACPACXFACAPB.PRE_FACAPB_FACPACXFACAPB + ' ' + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB)) AS NU_FAC_APB, 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 			'COMPLETOS' 
		END  AS ESTADO_RIPS,T_CC.NOM_CC, 
		(T_FACPAC_CONT.TP_DOC_CONT + ' ' + cast(T_FACPAC_CONT.NU_DOC_CONT as nvarchar(50)) + cast(T_FACPAC_CONT.CONS_DOC_CONT as nvarchar(1000)) ) as DOC_CONT_FACPAC, 
		ISNULL((T_FACAPB_CONT.TP_DOC_CONT + ' ' + CAST(T_FACAPB_CONT.NU_DOC_CONT AS NVARCHAR(50)) + CAST(T_FACAPB_CONT.CONS_DOC_CONT AS NVARCHAR(1000))),'') AS DOC_CONT_APB 
 
		FROM         dbo.T_ADMISIONES INNER JOIN 
							  dbo.T_MVTOS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_MVTOS.ID_ADM_MVTO INNER JOIN 
							  dbo.T_CTO_SER ON dbo.T_MVTOS.COD_CTO_SER_MVTO = dbo.T_CTO_SER.ID_CTOSER INNER JOIN 
							  dbo.T_MEDICOS ON dbo.T_MVTOS.CODMED_MVTO = dbo.T_MEDICOS.COD_MD_MEDS LEFT OUTER JOIN 
							  dbo.T_PERSONAL ON dbo.T_MEDICOS.TP_IDMD_MEDS = dbo.T_PERSONAL.TP_ID_PERS AND  
							  dbo.T_MEDICOS.IDENT_MD_MEDS = dbo.T_PERSONAL.IDENTIF_PERS INNER JOIN 
							  dbo.T_PACIENTES ON dbo.T_PACIENTES.ID_PCTE = dbo.T_ADMISIONES.ID_PCTE_ADM LEFT OUTER JOIN 
							  dbo.T_FACPACXFACAPB ON dbo.T_MVTOS.NU_FACPAC_MVTO = dbo.T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),  
							  dbo.T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB) INNER JOIN 
							  dbo.T_CC ON dbo.T_MVTOS.CODCC_MVTO = dbo.T_CC.ID_CC INNER JOIN 
							  dbo.T_FAC_PAC ON dbo.T_FACPACXFACAPB.ID_UNEG = dbo.T_FAC_PAC.ID_UNEG_FACPAC AND  
							  dbo.T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB = dbo.T_FAC_PAC.NU_FACPAC INNER JOIN 
							  dbo.T_FAC_APB ON dbo.T_FACPACXFACAPB.ID_UNEG = dbo.T_FAC_APB.ID_UNEG AND  
							  dbo.T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB = dbo.T_FAC_APB.NU_FACAPB 
					LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.NU_FACPAC_CONT = dbo.T_FAC_PAC.NU_FACPAC  
								AND T_FACPAC_CONT.ID_UNEG_FPA_CONT = dbo.T_FAC_PAC.ID_UNEG_FACPAC  
					LEFT OUTER JOIN T_FACAPB_CONT ON T_FACAPB_CONT.NU_FACAPB_CONT = dbo.T_FAC_APB.NU_FACAPB  
								AND T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = dbo.T_FAC_APB.ID_UNEG 
		WHERE (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  
			AND  t_medicos.COD_MD_MEDS=ISNULL(@tpynumident,t_medicos.COD_MD_MEDS) 
			AND T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM)  
			AND T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
			AND T_ADMISIONES.ANUL_ADM=0 
			and T_PERSONAL.ID_UNEG_PERS=ISNULL(@iduneg,T_PERSONAL.ID_UNEG_PERS) 
			AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' AND CODMED_MVTO IS NOT NULL 
		ORDER BY T_MVTOS.HORA_MVTO 
 	END --TERMINA LA SENTENCIA IF 
	ELSE  
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT     dbo.T_MVTOS.VLUNIT_SER_MVTO, dbo.T_MVTOS.VL_TOT_MVTO, dbo.T_MVTOS.VL_CM_MVTO, dbo.T_MVTOS.VL_COP_MVTO,  
							  dbo.T_MVTOS.IVA_MVTO, dbo.T_MVTOS.COSTO_MVTO, dbo.T_MVTOS.VL_COMSER_MVTO, 0 AS VL_COMELE_MVTO,  
							  dbo.T_MVTOS.VL_COMMED_MVTO, dbo.T_MVTOS.CXP_MED_MVTO, dbo.T_MVTOS.ID_MVTO, dbo.T_MVTOS.COD_RIPS_MVTO,  
							  dbo.T_MVTOS.CT_SER_MVTO, dbo.T_MVTOS.HORA_MVTO, dbo.T_MVTOS.NU_FACPAC_MVTO, dbo.T_MVTOS.ID_ADM_MVTO,  
							  dbo.T_MVTOS.CODCC_MVTO, dbo.T_MVTOS.CODSER_MVTO, dbo.T_MVTOS.COD_CTO_SER_MVTO, dbo.T_MVTOS.TP_SER_MVTO,  
							  dbo.T_PACIENTES.ID_PCTE, dbo.T_PACIENTES.TP_ID_PCTE + ' ' + dbo.T_PACIENTES.NUM_ID_PCTE AS IDENT_PCTE,  
							  dbo.T_PACIENTES.PRI_APELL_PCTE + ' ' + dbo.T_PACIENTES.SEG_APELL_PCTE + ' ' + dbo.T_PACIENTES.PRI_NOM_PCTE + ' ' + dbo.T_PACIENTES.SEG_NOM_PCTE 
							   AS NOMBRE_PCTE, dbo.T_CTO_SER.NOM_CTOSER, dbo.T_PERSONAL.TP_ID_PERS + ' ' + dbo.T_PERSONAL.IDENTIF_PERS AS IDENT_MED,  
							  dbo.T_PERSONAL.PRIAPE_PERS + ' ' + dbo.T_PERSONAL.SEGAPE_PERS + ' ' + dbo.T_PERSONAL.PRINOM_PERS + ' ' + dbo.T_PERSONAL.SEGNOM_PERS 
							   AS NOM_MEDICO, ISNULL(dbo.T_FAC_PAC.CONS_CONT_FACPAC, 0), '', 
		CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
				'AMBULATORIO' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
				'HOSPITALIZACION' 
			WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
				'URGENCIAS' 
		END  AS TIPO_ATENCION, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
				(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
				(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
		END  AS NOMBRE_SERVICIO, 
		CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
				'SERVICIO' 
			WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
				'MEDICAMENTO' 
			WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
				'ELEMENTO' 
		END  AS TIPO_SERVICIO,  
		'' AS NU_FAC_APB, 
		CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
			'INCOMPLETOS' 
			WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
 			'COMPLETOS' 
		END  AS ESTADO_RIPS,T_CC.NOM_CC, 
		(T_FACPAC_CONT.TP_DOC_CONT + ' ' + cast(T_FACPAC_CONT.NU_DOC_CONT as nvarchar(50)) + cast(T_FACPAC_CONT.CONS_DOC_CONT as nvarchar(4000)) ) as DOC_CONT_FACPAC, 
		'' AS DOC_CONT_APB 
 
		FROM         dbo.T_ADMISIONES INNER JOIN 
							  dbo.T_MVTOS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_MVTOS.ID_ADM_MVTO INNER JOIN 
							  dbo.T_CTO_SER ON dbo.T_MVTOS.COD_CTO_SER_MVTO = dbo.T_CTO_SER.ID_CTOSER INNER JOIN 
							  dbo.T_MEDICOS ON dbo.T_MVTOS.CODMED_MVTO = dbo.T_MEDICOS.COD_MD_MEDS LEFT OUTER JOIN 
							  dbo.T_PERSONAL ON dbo.T_MEDICOS.TP_IDMD_MEDS = dbo.T_PERSONAL.TP_ID_PERS AND  
							  dbo.T_MEDICOS.IDENT_MD_MEDS = dbo.T_PERSONAL.IDENTIF_PERS INNER JOIN 
							  dbo.T_PACIENTES ON dbo.T_PACIENTES.ID_PCTE = dbo.T_ADMISIONES.ID_PCTE_ADM /*LEFT OUTER JOIN 
							  dbo.T_FACPACXFACAPB ON dbo.T_MVTOS.NU_FACPAC_MVTO = dbo.T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),  
							  dbo.T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)*/ INNER JOIN 
							  dbo.T_CC ON dbo.T_MVTOS.CODCC_MVTO = dbo.T_CC.ID_CC 
							INNER JOIN T_ADXFAC ON T_ADXFAC.ID_ADMIS_ADXFAC=T_ADMISIONES.ID_AMSION 
							INNER JOIN T_FAC_PAC ON T_FAC_PAC.NU_FACPAC=T_ADXFAC.NU_FACTPAC_ADXFAC AND T_FAC_PAC.ID_UNEG_FACPAC = T_ADXFAC.ID_UNEG_ADXFAC 
							/*INNER JOIN dbo.T_FAC_APB ON dbo.T_FACPACXFACAPB.ID_UNEG = dbo.T_FAC_APB.ID_UNEG AND  
							  dbo.T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB = dbo.T_FAC_APB.NU_FACAPB*/ 
					LEFT OUTER JOIN T_FACPAC_CONT ON T_FACPAC_CONT.NU_FACPAC_CONT = dbo.T_FAC_PAC.NU_FACPAC  
								AND T_FACPAC_CONT.ID_UNEG_FPA_CONT = dbo.T_FAC_PAC.ID_UNEG_FACPAC  
					/*LEFT OUTER JOIN T_FACAPB_CONT ON T_FACAPB_CONT.NU_FACAPB_CONT = dbo.T_FAC_APB.NU_FACAPB  
								AND T_FACAPB_CONT.ID_UNEG_FACAPB_CONT = dbo.T_FAC_APB.ID_UNEG*/ 
		WHERE (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal) 
			AND  t_medicos.COD_MD_MEDS=ISNULL(@tpynumident,t_medicos.COD_MD_MEDS) 
			AND T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM)  
			AND T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
			AND T_ADMISIONES.ANUL_ADM=0 
			and T_PERSONAL.ID_UNEG_PERS=ISNULL(@iduneg,T_PERSONAL.ID_UNEG_PERS) 
			AND 	T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' AND CODMED_MVTO IS NOT NULL 
		ORDER BY T_MVTOS.HORA_MVTO 
	END 
RETURN  
END -- TERMINA LA INSERCION 

GO
IF OBJECT_ID('[dbo].[fnCantidadPctesxConvxActPyPEle]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadPctesxConvxActPyPEle];
GO
CREATE FUNCTION [dbo].[fnCantidadPctesxConvxActPyPEle] 
 
( 
	@idact			bigint, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null 
 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctetempele	bigint 
declare @pctedef		bigint 
declare @pctesfinal		bigint 
 
					--Pacientes temporales 
set @pctetempele=(	select count(t.id_conv_dbpcte) 
					from 
					(select distinct 
							db.id_conv_dbpcte 
					from	t_elementos ele   
							inner join t_tarxelem txe on ele.cd_ele = txe.id_elem_tarxele   
							inner join t_detporele det on ele.cd_ele = det.id_ele_dtporele  
								and txe.id_elem_tarxele  = det.id_ele_dtporele   
							inner join t_port_ele por on por.id_port_ele  = det.id_port_dtporele   
							inner join t_portaf_gral gral on por.id_port_ele  = gral.id_porele_portgral  
							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
								and txe.id_tarele_tarxele = det.id_tarele_dtporele  
							inner join t_actpypxser  axs on ele.cd_ele = axs.cod_ser 
							inner join t_actividad_pyp act on axs.id_act=act.id_act 
							inner join t_programa_pyp prog on act.id_programa_pyp=prog.id_programa_pyp 
							inner join t_grupo_pyp grp on prog.id_grp=grp.id_grp 
							inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
							inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
							inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
				where		act.id_act = @idact 
							and ap.id_apb = isnull(@idapb, ap.id_apb) 
							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
							and cn.id_conv = isnull(@idconv, cn.id_conv) 
							and db.estado_afiliado = 'AC' 
							and ele.aplica_pyp = 1 
							and prog.estado = '1'					 
							and axs.estado = '1' 
							and grp.estado = '1' 
							and cn.pcte_conv = '1' 
							and cn.pyp_conv = '1' 
							and axs.tp_servicio = '2' 
							--and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
							and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
							and (	(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),1)) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),2)) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),3)) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
							 
					)as t 
				) 
 
set	@pctedef = 0 
--					--Pacientes definitivos 
--set	@pctedef = (	select	distinct 
--						count(pc.id_pcte)	 
--					from	t_cto_ser cto 
--							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
--							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
--							inner join t_port_ser ps 
--							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
--							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
--							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
--								on txs.cod_ser_tarser = dps.cod_ser_detpor  
--								and txs.id_tar_tarser = dps.id_trf_detpor  
--							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
--							inner join t_actividad_pyp act on axs.id_act = act.id_act 
--							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
--							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
--							inner join t_pctexapb pxa on cn.id_conv = pxa.id_conv_pcteapb 
--							inner join t_pacientes pc on pxa.id_pcte_pcteapb = pc.id_pcte	 
--							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
--							inner join t_apb ap on sc.id_apb_suc = ap.id_apb				 
--				where		act.id_act = @idact 
--							and ap.id_apb = isnull(@idapb, ap.id_apb) 
--							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--							and cn.id_conv = isnull(@idconv, cn.id_conv) 
--							and ser.id_ctoser_ser = '05' 
--							and prog.estado = '1'					 
--							and axs.estado = '1' 
--							and grp.estado = '1' 
--							and cn.pcte_conv = '1' 
--							and cn.pyp_conv = '1' 
--							and (act.genero_act = pc.sexo or act.genero_act = 'T') 
--							and (	datediff(yy, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '1' or 
--									datediff(mm, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '2' or 
--									datediff(dd, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '3' ) 
--					) 
 
set @pctesfinal = @pctetempele 
 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_rptg_rentabxuneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_rptg_rentabxuneg];
GO
CREATE FUNCTION [dbo].[fn_rptg_rentabxuneg] 
( 
	@iduneg int=null, 
	@idarea nvarchar(8)=NULL, 
	@idcc nvarchar(8)=NULL, 
	@Ambito nvarchar(2) =NULL,  
	@tpservicio nvarchar(1) = NULL, 
	@enviados bit=1, 
	@fechainicial datetime, 
	@fechafinal datetime 
) 
 
RETURNS @TBLRPT TABLE 
( 
VLUNIT_SER_MVTO REAL NOT NULL, 
VL_TOT_MVTO REAL NOT NULL, 
VL_CM_MVTO REAL NOT NULL, 
VL_COP_MVTO REAL NOT NULL, 
IVA_MVTO REAL NOT NULL, 
COSTO_MVTO REAL NOT NULL, 
VL_COMSER_MVTO INT NOT NULL, 
VL_COMELE_MVTO INT NOT NULL, 
VL_COMMED_MVTO INT NOT NULL, 
CXP_MED_MVTO FLOAT NULL, 
ID_MVTO BIGINT NOT NULL, 
COD_RIPS_MVTO NVARCHAR(20) NOT NULL, 
CT_SER_MVTO FLOAT NOT NULL, 
HORA_MVTO DATETIME NOT NULL, 
NU_FACPAC_MVTO NVARCHAR(20) NULL, 
ID_ADM_MVTO BIGINT NOT NULL, 
CODCC_MVTO NVARCHAR(4) NULL, 
CODSER_MVTO BIGINT NOT NULL, 
COD_CTO_SER_MVTO NVARCHAR(2) NOT NULL, 
ID_PCTE BIGINT NOT NULL, 
IDENT_PCTE NVARCHAR(100) NOT NULL, 
NOMBRE_PCTE NVARCHAR(200) NOT NULL, 
NOM_CTOSER NVARCHAR(60) NOT NULL, 
NOM_CC NVARCHAR(60) not null, 
ID_AREA_CC nvarchar(4) not null, 
NOM_AREA nvarchar(50) not null, 
ID_UNEG_AREA int not null, 
NOM_UNEG nvarchar(50) not null, 
TIPO_ATENCION NVARCHAR(20) NOT NULL, 
NOMBRE_SERVICIO NVARCHAR(300) NOT NULL, 
TIPO_SERVICIO NVARCHAR(12) NOT NULL, 
NU_FAC_APB  NVARCHAR(20) NULL, 
ESTADO_RIPS NVARCHAR(12) NOT NULL 
 ) 
AS 
BEGIN 
	IF @ENVIADOS = 1 
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
				T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO,  
				0  as VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
				T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO,  
				T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO,T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, 
				T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,   
				(T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE)  
				AS NOMBRE_PCTE,  
				T_CTO_SER.NOM_CTOSER, T_CC.NOM_CC, T_CC.ID_AREA_CC, T_AREA.NOM_AREA,  
                      			T_AREA.ID_UNEG_AREA, T_UNID_NEGOC.NOM_UNEG,  
				CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
						'AMBULATORIO' 
					WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
						'HOSPITALIZACION' 
					WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
						'URGENCIAS' 
				END  AS TIPO_ATENCION, 
 
				CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
						(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
					WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
						(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
					WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
						(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
				END  AS NOMBRE_SERVICIO, 
 
				CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
						'SERVICIO' 
					WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
						'MEDICAMENTO' 
					WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
						'ELEMENTO' 
				END  AS TIPO_SERVICIO, 
		  
				(T_FACPACXFACAPB.PRE_FACAPB_FACPACXFACAPB + ' ' + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACAPB_FACPACXFACAPB)) AS NU_FAC_APB, 
 
				CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
					'INCOMPLETOS' 
					WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
		 			'COMPLETOS' 
				END  AS ESTADO_RIPS 
 
		FROM         	T_UNID_NEGOC  
				INNER JOIN 	T_AREA ON T_UNID_NEGOC.ID_UNEG = T_AREA.ID_UNEG_AREA 
				INNER JOIN 	T_CC ON T_AREA.ID_AREA = T_CC.ID_AREA_CC  
				INNER JOIN 	T_MVTOS ON T_CC.ID_CC = T_MVTOS.CODCC_MVTO  
				INNER JOIN 	T_ADMISIONES ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
				INNER JOIN 	T_PACIENTES ON  T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
				INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
				LEFT OUTER JOIN T_FACPACXFACAPB ON  
				T_MVTOS.NU_FACPAC_MVTO=  
				(T_FACPACXFACAPB.PRE_FACPAC_FACPACXFACAPB + CONVERT(NVARCHAR(500),T_FACPACXFACAPB.NU_FACPAC_FACPACXFACAPB)) 
 
		WHERE	T_UNID_NEGOC.ID_UNEG=ISNULL(@iduneg,T_UNID_NEGOC.ID_UNEG) 
				AND T_AREA.ID_AREA=ISNULL(@idarea,T_AREA.ID_AREA) 
				AND T_CC.ID_CC=ISNULL(@idcc,T_CC.ID_CC) 
				AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  
				AND T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
				AND T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
				AND  T_ADMISIONES.ANUL_ADM=0 
             				AND T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
 
		ORDER BY T_MVTOS.HORA_MVTO 
 	END --TERMINA LA SENTENCIA IF 
	ELSE  
	BEGIN 
		INSERT INTO @TBLRPT 
		SELECT	T_MVTOS.VLUNIT_SER_MVTO, T_MVTOS.VL_TOT_MVTO, T_MVTOS.VL_CM_MVTO, T_MVTOS.VL_COP_MVTO, 
				T_MVTOS.IVA_MVTO, T_MVTOS.COSTO_MVTO, T_MVTOS.VL_COMSER_MVTO,  
				0  as VL_COMELE_MVTO, T_MVTOS.VL_COMMED_MVTO, T_MVTOS.CXP_MED_MVTO, 
				T_MVTOS.ID_MVTO, T_MVTOS.COD_RIPS_MVTO , T_MVTOS.CT_SER_MVTO , T_MVTOS.HORA_MVTO,  
				T_MVTOS.NU_FACPAC_MVTO,  T_MVTOS.ID_ADM_MVTO,T_MVTOS.CODCC_MVTO, T_MVTOS.CODSER_MVTO, T_MVTOS.COD_CTO_SER_MVTO, 
				T_PACIENTES.ID_PCTE , (T_PACIENTES.TP_ID_PCTE +  ' ' +  T_PACIENTES.NUM_ID_PCTE) AS IDENT_PCTE,   
				(T_PACIENTES.PRI_APELL_PCTE +  ' ' +   T_PACIENTES.SEG_APELL_PCTE +  ' ' +   T_PACIENTES.PRI_NOM_PCTE +  ' ' +  T_PACIENTES.SEG_NOM_PCTE)  
				AS NOMBRE_PCTE,  
				T_CTO_SER.NOM_CTOSER, T_CC.NOM_CC, T_CC.ID_AREA_CC, T_AREA.NOM_AREA,  
                      			T_AREA.ID_UNEG_AREA, T_UNID_NEGOC.NOM_UNEG,  
				CASE 	WHEN T_ADMISIONES.TP_ATEN_ADM='1'THEN  
						'AMBULATORIO' 
					WHEN T_ADMISIONES.TP_ATEN_ADM='2'THEN  
						'HOSPITALIZACION' 
					WHEN T_ADMISIONES.TP_ATEN_ADM='3'THEN  
						'URGENCIAS' 
				END  AS TIPO_ATENCION, 
 
				CASE 	WHEN T_MVTOS.TP_SER_MVTO='1' THEN  
						(SELECT NOM_SER FROM T_SER T1 WHERE T1.COD_SER=T_MVTOS.CODSER_MVTO) 
					WHEN T_MVTOS.TP_SER_MVTO='2' THEN  
						(SELECT DES_GNR_MED  FROM T_MEDICAMENTO T1 WHERE T1.ID_MED=T_MVTOS.CODSER_MVTO) 
					WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
						(SELECT NOM_ELEMENTO  FROM T_ELEMENTOS T1 WHERE T1.CD_ELE=T_MVTOS.CODSER_MVTO) 
				END  AS NOMBRE_SERVICIO, 
 
				CASE 	WHEN T_MVTOS.TP_SER_MVTO='1'THEN  
						'SERVICIO' 
					WHEN T_MVTOS.TP_SER_MVTO='2'THEN  
						'MEDICAMENTO' 
					WHEN T_MVTOS.TP_SER_MVTO='3'THEN  
						'ELEMENTO' 
				END  AS TIPO_SERVICIO, 
		  
				'' AS NU_FAC_APB, 
 
				CASE  	WHEN T_MVTOS.EST_RIPS_MVTO=0 THEN 
					'INCOMPLETOS' 
					WHEN T_MVTOS.EST_RIPS_MVTO=1 THEN  
		 			'COMPLETOS' 
				END  AS ESTADO_RIPS 
 
		FROM         	T_UNID_NEGOC  
				INNER JOIN 	T_AREA ON T_UNID_NEGOC.ID_UNEG = T_AREA.ID_UNEG_AREA 
				INNER JOIN 	T_CC ON T_AREA.ID_AREA = T_CC.ID_AREA_CC  
				INNER JOIN 	T_MVTOS ON T_CC.ID_CC = T_MVTOS.CODCC_MVTO  
				INNER JOIN 	T_ADMISIONES ON T_ADMISIONES.ID_AMSION = T_MVTOS.ID_ADM_MVTO  
				INNER JOIN 	T_PACIENTES ON  T_PACIENTES.ID_PCTE = T_ADMISIONES.ID_PCTE_ADM  
				INNER JOIN T_CTO_SER ON T_MVTOS.COD_CTO_SER_MVTO= T_CTO_SER.ID_CTOSER 
				 
		WHERE	T_UNID_NEGOC.ID_UNEG=ISNULL(@iduneg,T_UNID_NEGOC.ID_UNEG) 
				AND T_AREA.ID_AREA=ISNULL(@idarea,T_AREA.ID_AREA) 
				AND T_CC.ID_CC=ISNULL(@idcc,T_CC.ID_CC) 
				AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)  
				AND T_ADMISIONES.TP_ATEN_ADM = ISNULL(@Ambito,T_ADMISIONES.TP_ATEN_ADM) 
				AND T_MVTOS.TP_SER_MVTO = ISNULL(@tpservicio,T_MVTOS.TP_SER_MVTO)  
				AND  T_ADMISIONES.ANUL_ADM=0 
             				AND T_MVTOS.NOFAC_MVTO='4'  AND T_MVTOS.NU_FACPAC_MVTO  IS NOT NULL AND T_MVTOS.NU_FACPAC_MVTO <>'' 
 
		ORDER BY T_MVTOS.HORA_MVTO 
	END 
RETURN  
END -- TERMINA LA INSERCION 

GO
IF OBJECT_ID('[dbo].[fnCantidadPctesxConvxActPyPMed]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadPctesxConvxActPyPMed];
GO
CREATE FUNCTION [dbo].[fnCantidadPctesxConvxActPyPMed] 
 
( 
	@idact			bigint, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null 
 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctetempmed	bigint 
declare @pctedef		bigint 
declare @pctesfinal		bigint 
 
					--Pacientes temporales 
set @pctetempmed =(	select count(t.id_conv_dbpcte) 
					from 
					(select distinct 
							db.id_conv_dbpcte 
					from	t_medicamento med  
							inner join t_tarxmed txm on med.id_med  = txm.id_med_txmed  
							inner join t_detpormed det on med.id_med = det.id_med_dtpormed  
								and txm.id_med_txmed  = det.id_med_dtpormed  
							inner join t_port_med por on por.id_port_med  = det.id_port_dtpormed    
							inner join t_portaf_gral gral on por.id_port_med  = gral.id_porme_portgral   
							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
								and txm.id_tarmed_txmed  = det.id_txmed_dtpormed  
							inner join t_actpypxser  axs on med.id_med = axs.cod_ser 
							inner join t_actividad_pyp act on axs.id_act=act.id_act 
							inner join t_programa_pyp prog on act.id_programa_pyp=prog.id_programa_pyp 
							inner join t_grupo_pyp grp on prog.id_grp=grp.id_grp 
								inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
							inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
							inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
				where		act.id_act = @idact 
							and ap.id_apb = isnull(@idapb, ap.id_apb) 
							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
							and cn.id_conv = isnull(@idconv, cn.id_conv) 
							and db.estado_afiliado = 'AC' 
							and med.aplica_pyp = 1 
							and prog.estado = '1'					 
							and axs.estado = '1' 
							and grp.estado = '1' 
							and cn.pcte_conv = '1' 
							and cn.pyp_conv = '1' 
							and axs.tp_servicio = '2' 
							--and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
							and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
							and (	(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),1)) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),2)) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),3)) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
							 
					)as t 
				) 
 
set	@pctedef = 0 
--					--Pacientes definitivos 
--set	@pctedef = (	select	distinct 
--						count(pc.id_pcte)	 
--					from	t_cto_ser cto 
--							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
--							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
--							inner join t_port_ser ps 
--							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
--							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
--							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
--								on txs.cod_ser_tarser = dps.cod_ser_detpor  
--								and txs.id_tar_tarser = dps.id_trf_detpor  
--							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
--							inner join t_actividad_pyp act on axs.id_act = act.id_act 
--							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
--							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
--							inner join t_pctexapb pxa on cn.id_conv = pxa.id_conv_pcteapb 
--							inner join t_pacientes pc on pxa.id_pcte_pcteapb = pc.id_pcte	 
--							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
--							inner join t_apb ap on sc.id_apb_suc = ap.id_apb				 
--				where		act.id_act = @idact 
--							and ap.id_apb = isnull(@idapb, ap.id_apb) 
--							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--							and cn.id_conv = isnull(@idconv, cn.id_conv) 
--							and ser.id_ctoser_ser = '05' 
--							and prog.estado = '1'					 
--							and axs.estado = '1' 
--							and grp.estado = '1' 
--							and cn.pcte_conv = '1' 
--							and cn.pyp_conv = '1' 
--							and (act.genero_act = pc.sexo or act.genero_act = 'T') 
--							and (	datediff(yy, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '1' or 
--									datediff(mm, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '2' or 
--									datediff(dd, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '3' ) 
--					) 
 
set @pctesfinal = @pctetempmed  
 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Total_Pcte_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Total_Pcte_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Total_Pcte_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor total pcte de la factura paciente de una uneg y una apb 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Total_Pcte_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.total_pcte_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCantidadPctesxConvxActPyPSer]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadPctesxConvxActPyPSer];
GO
CREATE FUNCTION [dbo].[fnCantidadPctesxConvxActPyPSer] 
 
( 
	@idact			bigint, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null 
 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctetempser	bigint 
declare @pctedef		bigint 
declare @pctesfinal		bigint 
 
					--Pacientes temporales 
set @pctetempser =(	select count(t.id_conv_dbpcte) 
					from 
					(select distinct 
							db.id_conv_dbpcte 
					from	t_cto_ser cto 
							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
							inner join t_detporser det on ser.cod_ser = det.cod_ser_detpor 
								and txs.cod_ser_tarser = det.cod_ser_detpor  
							inner join t_port_ser por on por.id_port_ser = det.id_por_detpor  
							inner join t_portaf_gral gral on por.id_port_ser = gral.id_porser_portgral  
							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
								and txs.id_tar_tarser = det.id_trf_detpor  
							inner join t_actpypxser  axs on ser.cod_ser = axs.cod_ser 
							inner join t_actividad_pyp act on axs.id_act=act.id_act 
							inner join t_programa_pyp prog on act.id_programa_pyp=prog.id_programa_pyp 
							inner join t_grupo_pyp grp on prog.id_grp=grp.id_grp 
							inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
							inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
							inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
				where		act.id_act = @idact 
							and ap.id_apb = isnull(@idapb, ap.id_apb) 
							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
							and cn.id_conv = isnull(@idconv, cn.id_conv) 
							and db.estado_afiliado = 'AC' 
							and ser.aplica_pyp = 1 
							and prog.estado = '1'					 
							and axs.estado = '1' 
							and grp.estado = '1' 
							and cn.pcte_conv = '1' 
							and cn.pyp_conv = '1' 
							and axs.tp_servicio = '1' 
							--and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
							and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
							and (	(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),1)) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),2)) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
									(select dbo.fnCalcEdadPyP(db.fech_nac_afiliado, GETDATE (),3)) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
							 
					)as t 
				) 
 
set	@pctedef = 0 
--					--Pacientes definitivos 
--set	@pctedef = (	select	distinct 
--						count(pc.id_pcte)	 
--					from	t_cto_ser cto 
--							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
--							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
--							inner join t_port_ser ps 
--							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
--							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
--							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
--								on txs.cod_ser_tarser = dps.cod_ser_detpor  
--								and txs.id_tar_tarser = dps.id_trf_detpor  
--							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
--							inner join t_actividad_pyp act on axs.id_act = act.id_act 
--							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
--							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
--							inner join t_pctexapb pxa on cn.id_conv = pxa.id_conv_pcteapb 
--							inner join t_pacientes pc on pxa.id_pcte_pcteapb = pc.id_pcte	 
--							inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
--							inner join t_apb ap on sc.id_apb_suc = ap.id_apb				 
--				where		act.id_act = @idact 
--							and ap.id_apb = isnull(@idapb, ap.id_apb) 
--							and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--							and cn.id_conv = isnull(@idconv, cn.id_conv) 
--							and ser.id_ctoser_ser = '05' 
--							and prog.estado = '1'					 
--							and axs.estado = '1' 
--							and grp.estado = '1' 
--							and cn.pcte_conv = '1' 
--							and cn.pyp_conv = '1' 
--							and (act.genero_act = pc.sexo or act.genero_act = 'T') 
--							and (	datediff(yy, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '1' or 
--									datediff(mm, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '2' or 
--									datediff(dd, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '3' ) 
--					) 
 
set @pctesfinal = @pctetempser  
 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Total_Pcte_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Total_Pcte_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Total_Pcte_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del total pcte de la factura paciente de una uneg 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Total_Pcte_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.total_pcte_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCantidadPctesxEjecxActPyP]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCantidadPctesxEjecxActPyP];
GO
/***************************************************************************************************** 
Procedimiento:	fnCantidadPctesxEjecxActPyP 
Creado por:		Raul Bobadilla 
Fecha:			18-11-2009 
Descripcion:	Trae los pacientes a los cuales se les ha ejecutado una actividad pyp, tambien retorna  
				la cantidad de actividades aplicadas a un pcte 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCantidadPctesxEjecxActPyP] 
 
( 
	@idact			bigint, 
	@idconv			bigint = null,	 
	@idpcte			bigint = null, 
	@estado			nvarchar(2)   -- NO_FACTURABLE = 0, SIN_FACTURAR = 1, REVISADO = 2, ANULADO = 3, FACTURADO = 4 
 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctesfinal	bigint  
 
set	@pctesfinal = (		select	 
								sum(acum.cant_acum)	 
						from	t_acum_actpypxpcte acum								 
						where	acum.id_act = @idact 
								and acum.id_conv = isnull(@idconv, acum.id_conv) 
								and acum.id_pcte = isnull(@idpcte, acum.id_pcte) 
								and acum.estado = @estado 
					) 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_ValBrut_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_ValBrut_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_ValBrut_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor bruto de la factura paciente de una uneg y una  apb 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_ValBrut_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.valbrut_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil] 
 
( 
	@iduneg			int, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@idperfil		int, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc table	(	id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(100) not null, 
							id_suc				bigint not null, 
							nom_suc				nvarchar(50) not null, 
							id_conv				bigint not null, 
							nom_conv			nvarchar(512) not null,   
							id_tp_conv			int not null, 
							nom_tp_conv			nvarchar(50) not null,  
							id_intervalo		int not null, 
							nom_intervalo		nvarchar(20) not null, 
							saldo				float	not null, 
							id_cxc				bigint not null							 
						) 
as 
begin 
 
if @idperfil= 1 
begin 
insert into @tblcxc 
	select * from dbo.fnCarteraMatrizxApbPerfil1(@iduneg,@idapb,@idsuc,@idconv,@fechainicial,@fechafinal) 
end 	 
	 
if @idperfil= 2 
begin 
insert into @tblcxc 
	select * from dbo.fnCarteraMatrizxApbPerfil2(@iduneg,@idapb,@idsuc,@idconv,@fechainicial,@fechafinal) 
end  
 
if @idperfil= 3 
begin 
insert into @tblcxc 
	select * from dbo.fnCarteraMatrizxApbPerfil3(@iduneg,@idapb,@idsuc,@idconv,@fechainicial,@fechafinal) 
end  
 
if @idperfil= 4 
begin 
insert into @tblcxc 
	select * from dbo.fnCarteraMatrizxApbPerfil4(@iduneg,@idapb,@idsuc,@idconv,@fechainicial,@fechafinal) 
end  
 
if @idperfil= 5 
begin 
insert into @tblcxc 
	select * from dbo.fnCarteraMatrizxApbPerfil5(@iduneg,@idapb,@idsuc,@idconv,@fechainicial,@fechafinal) 
end  
						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_ValBrut_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_ValBrut_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_ValBrut_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor bruto de la factura paciente de una uneg  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_ValBrut_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.valbrut_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil1]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil1];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil1 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
Modificado Por: Diana Carolina Figueredo Medina 
Fecha:			13-07-2012 
Descripcion:	Se cambia la subconsulta de calculo de los valores recaudados dentro del calculo del 
				saldo, esto con el fin de realizarlo de la misma forma empleada dentro del reporte 335 
				impidiendo que se presentes descuadres dentro del valor de los saldos al emplear la 
				tabla t_docs_cxc. 
				Adicionalmente se elimina el calculo de dia adicional, de forma que el reporte tome en 
				cuenta hasta el dia anterior. 
 
MOdificado por:	Yamir Sierra 
Fecha:			18/03/2016 
Descripcion:	Se comentarizó la segunda sección para que traiga unicamente las facturas radicadas, 
				se cruza las edades de cartera con la tabla T_EDAD_CXC 
 
MOdificado por:	Yamir Sierra 
Fecha:			15/04/2016 
Descripcion:	Se rectificaron los saldos del sp, se descarto tomar la informaci{on desde T_EDAD_CXC 
				porque no se hacia una parametrizacíon definida, era sugerida por el cliente 
				 
Modificado por : Dehibyb Rojas 
Fecha : 31/08/2017 
Descripción: La variable local @iduneg se modifica por NULL con el fin de que el reporte no 
lo solicite como obligatorio 
 
*****************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil1] 
 
( 
	--@iduneg			int, 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc1 table	( 
		id_uneg				int not null, 
		nom_uneg			nvarchar(50) not null, 
		id_apb				int not null, 
		nom_apb				nvarchar(100) not null, 
		id_suc				bigint not null, 
		nom_suc				nvarchar(50) not null, 
		id_conv				bigint not null, 
		nom_conv			nvarchar(512) not null,   
		id_tp_conv			int not null, 
		nom_tp_conv			nvarchar(50) not null,  
		id_intervalo		int not null, 
		nom_intervalo		nvarchar(20) not null, 
		saldo				float	not null, 
		id_cxc				bigint not null							 
) 
as 
begin 
 
--DECLARE	@EDADES		BIT 
--DECLARE	@TOT_EDADES INT 
--SET @TOT_EDADES = (SELECT COUNT(*) FROM T_EDAD_CXC) 
--IF @TOT_EDADES > 0 
--	SET		@EDADES = 1 
--ELSE 
--	SET		@EDADES = 0 
 
---- Temporal que almacena las edades configuradas para cartera 
--DECLARE @EDAD_CXC TABLE ( 
--	ID_EDAD_CXC		SMALLINT, 
--	EDAD_INICIAL	INT, 
--	EDAD_FINAL		INT 
--) 
--INSERT INTO @EDAD_CXC 
--SELECT ROW_NUMBER() OVER (ORDER BY EDAD_INICIAL) AS ID_EDAD_CXC, 
--		EDAD_INICIAL, EDAD_FINAL 
--FROM	T_EDAD_CXC 
----------------------------------- 
 
 
INSERT INTO @tblcxc1 
SELECT ID_UNEG, NOM_UNEG, ID_APB, NOM_APB, ID_SUC, NOM_SUC, ID_CONV, nom_conv, ID_TP_CONV, NOM_TP_CONV, id_intervalo, nom_intervalo, saldo, ID_CXC FROM  
	(SELECT	DISTINCT 
			un.id_uneg, 
			un.nom_uneg, 
			ap.id_apb, 
			ap.nom_apb, 
			sc.id_suc,  
			sc.nom_suc, 
			cn.id_conv, 
			(cn.nom_conv + ' ' +	isnull((SELECT	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
											FROM	t_tercero ter 
											WHERE	cxc.id_tercero = ter.id_tercero),'')				 
			)as nom_conv,   
			tp.id_tp_conv, 
			tp.nom_tp_conv,  
			-- YSierra			18/03/2016 
			-- Si la tabla T_EDAD_CXC tiene o no registros, realiza el correspondiente proceso. 
			(CASE	WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD) ,@fechafinal) <= 0  THEN 1 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  THEN 2 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  THEN 3 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  THEN 4 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  THEN 5 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  THEN 6 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  THEN 7 
			END 
			) AS id_intervalo,  
			 
			--(CASE	WHEN	@TOT_EDADES = 0 THEN 
			(CASE	WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) <= 0  THEN '1. (Por Vencer)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  THEN '2. (1-30)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  THEN '3. (31-60)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  THEN '4. (61-90)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  THEN '5. (91-180)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  THEN '6. (181-360)' 
					WHEN datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  THEN '7. (> 360)' 
			END 
			) AS nom_intervalo, 
				--(CXC.VAL_BRUTO - (ISNULL(DCXC.RC, 0) - ISNULL(DCXC.ND, 0) + ISNULL(DCXC.NC, 0)) - (CXC.VAL_COP + CXC.VAL_COM)) AS SALDO, 
				(CXC.VLR_TOTAL -  ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0))  AS SALDO,   
				cxc.id_cxc, 
				-- Realiza la verificación del estado de anulado de la fatura 
				(CASE CXC.TP_DOC	WHEN '1' THEN (CASE	WHEN (SELECT	FP.NU_ANUL_FACPAC 
															  FROM		T_FAC_PAC FP 
															  WHERE		FP.NU_FACPAC = CXC.COD_INT_CONT 
																		AND FP.cons_cont_facpac = CXC.CONS_CONT 
																		AND FP.FECH_ANUL_FACPAC < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '2' THEN (CASE	WHEN (SELECT	FA.NU_ANUL_FACAPB 
															  FROM		T_FAC_APB FA 
															  WHERE		FA.NU_FACAPB = CXC.COD_INT_CONT 
																		AND FA.cons_cont_facAPB = CXC.CONS_CONT 
																		AND FA.FECH_ANUL_FACAPB < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '3' THEN (CASE	WHEN (SELECT	FN.NUM_ANUL_NOPER 
															  FROM		T_FAC_NOPER FN 
																		LEFT JOIN T_FACNOPER_CONT FNC ON FN.NU_NOPER = FNC.NU_FACNO_CONT 
															  WHERE		FN.APB_NOPER = CXC.COD_INT_CONT 
																		AND FNC.CONS_DOC_CONT = CXC.CONS_CONT 
																		AND FN.FECHA_ANUL_NOPER < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
				END) AS ANULADO 
		from	t_cuentasxcobrar cxc 
				--LEFT JOIN (SELECT	SUM((CASE	WHEN TIPO_DOCCXC = 10 THEN VLR_DOCCXC 
				--								ELSE 0 
				--					END)) AS NC,  
				--					SUM((CASE	WHEN TIPO_DOCCXC = 11 THEN VLR_DOCCXC 
				--								ELSE 0 
				--					END)) AS ND, 
				--					SUM((CASE	WHEN TIPO_DOCCXC = 12 THEN VLR_DOCCXC 
				--								ELSE 0 
				--					END)) AS RC,  
				--					ID_CXC 
				--			FROM	T_DOCS_CXC DCXC 
				--			WHERE	TIPO_DOCCXC IN (10,11,12)  
				--					AND FEC_DOCSCXC between @fechainicial and @fechafinal 
				--			GROUP BY ID_CXC) AS DCXC ON CXC.ID_CXC = DCXC.ID_CXC 
				LEFT JOIN  (SELECT SUM (DCXC.NC) NC, SUM(DCXC.ND) ND, SUM(DCXC.RC) RC, DCXC.ID_CXC FROM ( 
				(SELECT	SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 10 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS NC,  
									SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 11 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS ND, 
									--SUM((CASE	WHEN DCXC1.TIPO_DOCCXC = 12 THEN DCXC1.VLR_DOCCXC 
									--			ELSE 0 
									--END))  
									0 AS RC,  
									dcxcA.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCA 
							WHERE	DCXCA.TIPO_DOCCXC IN (10,11)  
									AND DCXCA.FEC_DOCSCXC between  @fechainicial and @fechafinal 
							GROUP BY DCXCA.ID_CXC 
							union  
							SELECT	0 as ND, 
									0 as NC, 
									SUM((CASE	WHEN DCXCB.TIPO_DOCCXC = 12 THEN DCXCB.VLR_DOCCXC 
												ELSE 0 
									END)) AS RC,  
									DCXCB.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCB  
							WHERE	DCXCB.TIPO_DOCCXC IN (12) 
									and not exists (select 'c' from  T_RECAJA rc, T_RECAJA_DOCPCTE prc 
																	where rc.NU_RECAJA = prc.NU_RECAJA 
																	and rc.TIPO_RECAJA = 2 
																	and dcxcB.NU_CONS_DOCSCXC = rc.NU_RECAJA 
																	and rc.ID_UNEG = prc.ID_UNEG_RECAJA)	 
									AND DCXCB.FEC_DOCSCXC  between @fechainicial and @fechafinal 
							GROUP BY DCXCB.ID_CXC) )  AS DCXC GROUP BY DCXC.ID_CXC) AS DCXC  ON CXC.ID_CXC = DCXC.ID_CXC 
				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv  
				-- YSierra			21/05/214			Mantis 6005 
				INNER join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
				--INNER join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				--			and hrc.ID_ESTADO_RAD = 3 
				--cgonzalez se agrega validacion que el estado de radicacion maximo para evitar que salgan facturas radicadas devueltas 
				inner JOIN	(SELECT	ID_RADICACION, MAX(fecha_entrega_rad)fecha_entrega_rad , MAX(ID_ESTADO_RAD) AS ID_ESTADO_RAD 
						 FROM	T_HISTO_RADICACION_CXC 
						 where ID_ESTADO_RAD = 3 
						 and FECHA_ENTREGA_RAD <= @fechafinal 
						 GROUP BY ID_RADICACION ) hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				-- 
		where	(CXC.vlr_total - ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0)) > 0 
				AND cxc.id_uneg = isnull(@iduneg ,cxc.id_uneg) 
				and hrc.ID_ESTADO_RAD = 3 
				and ap.id_apb = isnull(@idapb, ap.id_apb) 
				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
				and cn.id_conv = isnull(@idconv, cn.id_conv) 
				and cxc.fecha_gen BETWEEN @fechainicial AND @fechafinal) AS TEMP1 
WHERE ANULADO = 'N' 
				--AND CXC.COD_INT_CONT NOT IN (SELECT	nu_doc_anular 
				--							FROM	t_docs_anulados 
				--							WHERE	tp_doc_anul in ('1','3','8') 
				--									and id_uneg = cxc.id_uneg 
				--									AND cxc.cod_int_cont = NU_DOC_ANULAR) 
 
				 
				--and cxc.id_histocuenta = histo.id_histo_cta  
				--and histo.id_est_cta = '2'	 
				--and isnull(cxc.id_uneg_lote,0) <> 0 
		 
 
--insert into @tblcxc1 
--	select	distinct				 
--				un.id_uneg, 
--				un.nom_uneg, 
--				ap.id_apb, 
--				ap.nom_apb, 
--				sc.id_suc,  
--				sc.nom_suc, 
--				cn.id_conv, 
--				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
--												from	t_tercero ter 
--												where	cxc.id_tercero = ter.id_tercero),'')				 
--				)as nom_conv,   
--				tp.id_tp_conv, 
--				tp.nom_tp_conv,  
--				-- YSierra			21/05/2014			Mantis 6005 
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) <= 0  then 1 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  then 2 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then 3 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then 4 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  then 5 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 6 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 7 
--					end 
--				) as id_intervalo,  
--				(	case  
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) <= 0  then '1. (Por Vencer)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) between 1 and 30  then '2. (1-30)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) between 31 and 60  then '3. (31-60)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) between 61 and 90  then '4. (61-90)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) between 91 and 180  then '5. (91-180)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) between 181 and 360  then '6. (181-360)' 
--						when datediff(day, cxc.fecha_venc_gen,@fechafinal) > 360  then '7. (> 360)' 
--					end 
--				) as nom_intervalo, 
--				-- YSierra			21/05/2014			mantis 6005 
--				( cxc.vlr_total -(isnull((select	sum(DCXC.VLR_DOCCXC) 
--											from	T_DOCS_CXC DCXC 
--											where	DCXC.id_cxc = cxc.id_cxc 
--													AND DCXC.TIPO_DOCCXC = 12 
--													and DCXC.FEC_DOCSCXC < @fechafinal), 0)) 
--								-(isnull((select	sum(dcxc.vlr_doccxc) 
--											from	t_docs_cxc dcxc 
--											where	dcxc.id_cxc = cxc.id_cxc 
--													and dcxc.tipo_doccxc = 10 
--													and dcxc.fec_docscxc < @fechafinal), 0)) 
--								-ISNULL((SELECT  CXC.VLR_TOTAL 
--												 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
--																								  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
--								+(isnull((select	sum(dcxc.vlr_doccxc) 
--											from	t_docs_cxc dcxc 
--											where	dcxc.id_cxc = cxc.id_cxc 
--													and dcxc.tipo_doccxc = 11 
--													and dcxc.fec_docscxc < @fechafinal), 0)) 
--				)*-1 as saldo, 
--				-- 
--				cxc.id_cxc		 
--		from	t_cuentasxcobrar cxc 
--				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
--				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
--				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
--				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
--				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
--				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv 
--				-- YSierra			21/05/214			Mantis 6005 
--				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
--				inner join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
--							and hrc.ID_ESTADO_RAD = 3 
--				-- 
--		where	--cxc.fecha_gen_cxc is not null 
--				cxc.id_uneg = @iduneg  
--				and ap.id_apb = isnull(@idapb, ap.id_apb) 
--				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--				and cn.id_conv = isnull(@idconv, cn.id_conv) 
--				--and cxc.id_histocuenta = histo.id_histo_cta  
--				--and histo.id_est_cta = '2'	 
--				--and isnull(cxc.id_uneg_lote,0) <> 0	 
--				--and cxc.cod_int_cont  in (	select  nu_doc_anular from t_docs_anulados 
--				--							where	tp_doc_anul in ('1','3','8') 
--				--									and id_uneg = @iduneg 
--				--									and fech_anul < @fechafinal)		 						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_ValDes_Sub_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_ValDes_Sub_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_ValDes_Sub_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del desxuento de la factura paciente 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_ValDes_Sub_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.valdes_sub_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil2]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil2];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil2 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
Modificado Por: Diana Carolina Figueredo Medina 
Fecha:			13-07-2012 
Descripcion:	Se cambia la subconsulta de calculo de los valores recaudados dentro del calculo del 
				saldo, esto con el fin de realizarlo de la misma forma empleada dentro del reporte 335 
				impidiendo que se presentes descuadres dentro del valor de los saldos al emplear la 
				tabla t_docs_cxc. 
				Adicionalmente se elimina el calculo de dia adicional, de forma que el reporte tome en 
				cuenta hasta el dia anterior. 
				 
Modificado por:	Yamir Sierra 
Fecha:			18/03/2016 
Descripcion:	Se comentarizó la segunda sección para que traiga unicamente las facturas radicadas 
 
MOdificado por:	Yamir Sierra 
Fecha:			15/04/2016 
Descripcion:	Se rectificaron los saldos del sp 
 
 
Modificado por : Dehibyb Rojas 
Fecha : 31/08/2017 
Descripción: La variable local @iduneg se modifica por NULL con el fin de que el reporte no 
lo solicite como obligatorio 
 
 
IF OBJECT_ID('fnCarteraMatrizxApbPerfil2') IS NOT NULL 
DROP PROCEDURE fnCarteraMatrizxApbPerfil2 
GO 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil2] 
 
( 
	@iduneg			int = null, 
	--@iduneg	    int , 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc table	( 
		id_uneg				int not null, 
		nom_uneg			nvarchar(50) not null, 
		id_apb				int not null, 
		nom_apb				nvarchar(100) not null, 
		id_suc				bigint not null, 
		nom_suc				nvarchar(50) not null, 
		id_conv				bigint not null, 
		nom_conv			nvarchar(512) not null,   
		id_tp_conv			int not null, 
		nom_tp_conv			nvarchar(50) not null,  
		id_intervalo		int not null, 
		nom_intervalo		nvarchar(20) not null, 
		saldo				float	not null, 
		id_cxc				bigint not null							 
) 
as 
begin 
 
insert into @tblcxc 
SELECT ID_UNEG, NOM_UNEG, ID_APB, NOM_APB, ID_SUC, NOM_SUC, ID_CONV, nom_conv, ID_TP_CONV, NOM_TP_CONV, id_intervalo, nom_intervalo, saldo, ID_CXC FROM  
	(SELECT	DISTINCT 
				un.id_uneg, 
				un.nom_uneg, 
				ap.id_apb, 
				ap.nom_apb, 
				sc.id_suc,  
				sc.nom_suc, 
				cn.id_conv, 
				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
												from	t_tercero ter 
												where	cxc.id_tercero = ter.id_tercero),'')				 
				)as nom_conv,   
				tp.id_tp_conv, 
				tp.nom_tp_conv,  
				-- YSierra			21/05/2014			Mantis 6005 
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 120  then 2 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then 3 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then 4 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 5 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 6 
					end 
				) as id_intervalo,  
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 120  then '2. (0-120)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then '3. (121-150)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then '4. (151-180)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '5. (181-360)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '6. (> 360)' 
					end 
				) as nom_intervalo, 
 
				  (CXC.VLR_TOTAL -  ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0))  AS SALDO, 
				--(CXC.VAL_BRUTO - (ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) + ISNULL(DCXC.NC, 0)) - (CXC.VAL_COP + CXC.VAL_COM)) AS SALDO, 
				--( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
				--								 FROM	T_DOCS_CXC DCXC 
				--								 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
				--										AND DCXC.TIPO_DOCCXC = 12 
				--										AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
				--				-(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 10 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--				-ISNULL((SELECT  CXC.VLR_TOTAL 
				--								 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
				--																				  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
				--				+(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 11 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--) as saldo, 
				cxc.id_cxc,	 
			-- Realiza la verificación del estado de anulado de la fatura 
			(CASE CXC.TP_DOC	WHEN '1' THEN (CASE	WHEN (SELECT	FP.NU_ANUL_FACPAC 
															  FROM		T_FAC_PAC FP 
															  WHERE		FP.NU_FACPAC = CXC.COD_INT_CONT 
																		AND FP.cons_cont_facpac = CXC.CONS_CONT 
																		AND FP.FECH_ANUL_FACPAC < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '2' THEN (CASE	WHEN (SELECT	FA.NU_ANUL_FACAPB 
															  FROM		T_FAC_APB FA 
															  WHERE		FA.NU_FACAPB = CXC.COD_INT_CONT 
																		AND FA.cons_cont_facAPB = CXC.CONS_CONT 
																		AND FA.FECH_ANUL_FACAPB < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '3' THEN (CASE	WHEN (SELECT	FN.NUM_ANUL_NOPER 
															  FROM		T_FAC_NOPER FN 
																		LEFT JOIN T_FACNOPER_CONT FNC ON FN.NU_NOPER = FNC.NU_FACNO_CONT 
															  WHERE		FN.APB_NOPER = CXC.COD_INT_CONT 
																		AND FNC.CONS_DOC_CONT = CXC.CONS_CONT 
																		AND FN.FECHA_ANUL_NOPER < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
				END) AS ANULADO 
		from	t_cuentasxcobrar cxc 
				LEFT JOIN  (SELECT SUM (DCXC.NC) NC, SUM(DCXC.ND) ND, SUM(DCXC.RC) RC, DCXC.ID_CXC FROM ( 
				(SELECT	SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 10 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS NC,  
									SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 11 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS ND, 
									--SUM((CASE	WHEN DCXC1.TIPO_DOCCXC = 12 THEN DCXC1.VLR_DOCCXC 
									--			ELSE 0 
									--END))  
									0 AS RC,  
									dcxcA.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCA 
							WHERE	DCXCA.TIPO_DOCCXC IN (10,11)  
									AND DCXCA.FEC_DOCSCXC between  @fechainicial and @fechafinal 
							GROUP BY DCXCA.ID_CXC 
							union  
							SELECT	0 as ND, 
									0 as NC, 
									SUM((CASE	WHEN DCXCB.TIPO_DOCCXC = 12 THEN DCXCB.VLR_DOCCXC 
												ELSE 0 
									END)) AS RC,  
									DCXCB.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCB  
							WHERE	DCXCB.TIPO_DOCCXC IN (12) 
									and not exists (select 'c' from  T_RECAJA rc, T_RECAJA_DOCPCTE prc 
																	where rc.NU_RECAJA = prc.NU_RECAJA 
																	and rc.TIPO_RECAJA = 2 
																	and dcxcB.NU_CONS_DOCSCXC = rc.NU_RECAJA 
																	and rc.ID_UNEG = prc.ID_UNEG_RECAJA)	 
									AND DCXCB.FEC_DOCSCXC  between @fechainicial and @fechafinal 
							GROUP BY DCXCB.ID_CXC) )  AS DCXC GROUP BY DCXC.ID_CXC) AS DCXC  ON CXC.ID_CXC = DCXC.ID_CXC 
				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv  
				-- YSierra			21/05/214			Mantis 6005 
				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
				--INNER join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				--			and hrc.ID_ESTADO_RAD = 3 
				--cgonzalez se agrega validacion que el estado de radicacion maximo para evitar que salgan facturas radicadas devueltas 
				inner JOIN	(SELECT	ID_RADICACION, MAX(fecha_entrega_rad)fecha_entrega_rad , MAX(ID_ESTADO_RAD) AS ID_ESTADO_RAD 
						 FROM	T_HISTO_RADICACION_CXC 
						 where ID_ESTADO_RAD = 3 
						 and FECHA_ENTREGA_RAD <= @fechafinal 
						 GROUP BY ID_RADICACION ) hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
							 
		where	(CXC.vlr_total - ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0)) > 0 
				AND cxc.id_uneg = isnull(@iduneg ,cxc.id_uneg) 
				and hrc.ID_ESTADO_RAD = 3 
				and ap.id_apb = isnull(@idapb, ap.id_apb) 
				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
				and cn.id_conv = isnull(@idconv, cn.id_conv) 
				and cxc.fecha_gen BETWEEN @fechainicial AND @fechafinal) AS TEMP1 
WHERE ANULADO = 'N' 
 
				--AND CXC.COD_INT_CONT NOT IN (SELECT	nu_doc_anular 
				--							FROM	t_docs_anulados 
				--							WHERE	tp_doc_anul in ('1','3','8') 
				--									and id_uneg = cxc.id_uneg 
				--									AND cxc.cod_int_cont = NU_DOC_ANULAR) 
				--and cxc.id_histocuenta = histo.id_histo_cta  
				--and histo.id_est_cta = '2'	 
				--and isnull(cxc.id_uneg_lote,0) <> 0 
		 
 
--insert into @tblcxc 
--	select	distinct				 
--				un.id_uneg, 
--				un.nom_uneg, 
--				ap.id_apb, 
--				ap.nom_apb, 
--				sc.id_suc,  
--				sc.nom_suc, 
--				cn.id_conv, 
--				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
--												from	t_tercero ter 
--												where	cxc.id_tercero = ter.id_tercero),'')				 
--				)as nom_conv,   
--				tp.id_tp_conv, 
--				tp.nom_tp_conv,  
--				-- YSierra			21/05/2014			Mantis 6005 
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 120  then 2 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then 3 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then 4 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 5 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 6 
--					end 
--				) as id_intervalo,  
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 120  then '2. (0-120)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then '3. (121-150)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then '4. (151-180)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '5. (181-360)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '6. (> 360)' 
--					end 
--				) as nom_intervalo, 
--				( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
--												 FROM	T_DOCS_CXC DCXC 
--												 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
--														AND DCXC.TIPO_DOCCXC = 12 
--														AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
--								-(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 10 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--								-ISNULL((SELECT  CXC.VLR_TOTAL 
--												 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
--																								  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
--								+(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 11 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--				)*-1 as saldo, 
--				cxc.id_cxc	 
--		from	t_cuentasxcobrar cxc 
--				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
--				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
--				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
--				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
--				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
--				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv 
--				-- YSierra			21/05/214			Mantis 6005 
--				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
--				inner join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
--							and hrc.ID_ESTADO_RAD = 3 
--				-- 
--		where	--cxc.fecha_gen_cxc is not null 
--				cxc.id_uneg = @iduneg  
--				and ap.id_apb = isnull(@idapb, ap.id_apb) 
--				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--				and cn.id_conv = isnull(@idconv, cn.id_conv) 
--				--and cxc.id_histocuenta = histo.id_histo_cta  
--				--and histo.id_est_cta = '2'	 
--				--and isnull(cxc.id_uneg_lote,0) <> 0	 
--				and cxc.cod_int_cont  in (	select  nu_doc_anular from t_docs_anulados 
--											where	tp_doc_anul in ('1','3','8') 
--													and id_uneg = @iduneg 
--													and fech_anul < @fechafinal)		 						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_ValDes_Sub_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_ValDes_Sub_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_ValDes_Sub_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del descuento de la factura paciente de una uneg 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_ValDes_Sub_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.valdes_sub_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil3]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil3];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil3 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
Modificado Por: Diana Carolina Figueredo Medina 
Fecha:			13-07-2012 
Descripcion:	Se cambia la subconsulta de calculo de los valores recaudados dentro del calculo del 
				saldo, esto con el fin de realizarlo de la misma forma empleada dentro del reporte 335 
				impidiendo que se presentes descuadres dentro del valor de los saldos al emplear la 
				tabla t_docs_cxc. 
				Adicionalmente se elimina el calculo de dia adicional, de forma que el reporte tome en 
				cuenta hasta el dia anterior. 
 
Modificado por:	Yamir Sierra 
Fecha:			22/03/2016 
Descripcion:	Se comentarizó la segunda sección para que traiga unicamente las facturas radicadas, 
				se cruza las edades de cartera con la tabla T_EDAD_CXC 
 
MOdificado por:	Yamir Sierra 
Fecha:			15/04/2016 
Descripcion:	Se rectificaron los saldos del sp 
 
Modificado por : Dehibyb Rojas 
Fecha : 31/08/2017 
Descripción: La variable local @iduneg se modifica por NULL con el fin de que el reporte no 
lo solicite como obligatorio 
 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil3] 
 
( 
	@iduneg			int = null, 
	--@iduneg			int, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc table	( 
		id_uneg				int not null, 
		nom_uneg			nvarchar(50) not null, 
		id_apb				int not null, 
		nom_apb				nvarchar(100) not null, 
		id_suc				bigint not null, 
		nom_suc				nvarchar(50) not null, 
		id_conv				bigint not null, 
		nom_conv			nvarchar(512) not null,   
		id_tp_conv			int not null, 
		nom_tp_conv			nvarchar(50) not null,  
		id_intervalo		int not null, 
		nom_intervalo		nvarchar(20) not null, 
		saldo				float	not null, 
		id_cxc				bigint not null							 
) 
as 
begin 
 
insert into @tblcxc 
SELECT ID_UNEG, NOM_UNEG, ID_APB, NOM_APB, ID_SUC, NOM_SUC, ID_CONV, nom_conv, ID_TP_CONV, NOM_TP_CONV, id_intervalo, nom_intervalo, saldo, ID_CXC FROM  
	(SELECT	DISTINCT 
				un.id_uneg, 
				un.nom_uneg, 
				ap.id_apb, 
				ap.nom_apb, 
				sc.id_suc,  
				sc.nom_suc, 
				cn.id_conv, 
				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
												from	t_tercero ter 
												where	cxc.id_tercero = ter.id_tercero),'')				 
				)as nom_conv,   
				tp.id_tp_conv, 
				tp.nom_tp_conv,  
				-- YSierra			21/05/2014			Mantis 6005 
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 90  then 2 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  then 3 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 4 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 5 
					end 
				) as id_intervalo,  
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 90  then '2. (0-90)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  then '3. (91-180)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '4. (181-360)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '5. (> 360)' 
					end 
				) as nom_intervalo, 
				--(CXC.VAL_BRUTO - (ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) + ISNULL(DCXC.NC, 0)) - (CXC.VAL_COP + CXC.VAL_COM)) AS SALDO, 
				  (CXC.VLR_TOTAL -  ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0))  AS SALDO, 
				--( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
				--								 FROM	T_DOCS_CXC DCXC 
				--								 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
				--										AND DCXC.TIPO_DOCCXC = 12 
				--										AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
				--				-(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 10 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--				-ISNULL((SELECT  CXC.VLR_TOTAL 
				--								 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
				--																				  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
				--				+(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 11 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--) as saldo, 
				-- 
				cxc.id_cxc, 
							-- Realiza la verificación del estado de anulado de la fatura 
			(CASE CXC.TP_DOC	WHEN '1' THEN (CASE	WHEN (SELECT	FP.NU_ANUL_FACPAC 
															  FROM		T_FAC_PAC FP 
															  WHERE		FP.NU_FACPAC = CXC.COD_INT_CONT 
																		AND FP.cons_cont_facpac = CXC.CONS_CONT 
																		AND FP.FECH_ANUL_FACPAC < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '2' THEN (CASE	WHEN (SELECT	FA.NU_ANUL_FACAPB 
															  FROM		T_FAC_APB FA 
															  WHERE		FA.NU_FACAPB = CXC.COD_INT_CONT 
																		AND FA.cons_cont_facAPB = CXC.CONS_CONT 
																		AND FA.FECH_ANUL_FACAPB < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '3' THEN (CASE	WHEN (SELECT	FN.NUM_ANUL_NOPER 
															  FROM		T_FAC_NOPER FN 
																		LEFT JOIN T_FACNOPER_CONT FNC ON FN.NU_NOPER = FNC.NU_FACNO_CONT 
															  WHERE		FN.APB_NOPER = CXC.COD_INT_CONT 
																		AND FNC.CONS_DOC_CONT = CXC.CONS_CONT 
																		AND FN.FECHA_ANUL_NOPER < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
				END) AS ANULADO 
		from	t_cuentasxcobrar cxc 
				LEFT JOIN  (SELECT SUM (DCXC.NC) NC, SUM(DCXC.ND) ND, SUM(DCXC.RC) RC, DCXC.ID_CXC FROM ( 
				(SELECT	SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 10 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS NC,  
									SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 11 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS ND, 
									--SUM((CASE	WHEN DCXC1.TIPO_DOCCXC = 12 THEN DCXC1.VLR_DOCCXC 
									--			ELSE 0 
									--END))  
									0 AS RC,  
									dcxcA.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCA 
							WHERE	DCXCA.TIPO_DOCCXC IN (10,11)  
									AND DCXCA.FEC_DOCSCXC between  @fechainicial and @fechafinal 
							GROUP BY DCXCA.ID_CXC 
							union  
							SELECT	0 as ND, 
									0 as NC, 
									SUM((CASE	WHEN DCXCB.TIPO_DOCCXC = 12 THEN DCXCB.VLR_DOCCXC 
												ELSE 0 
									END)) AS RC,  
									DCXCB.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCB  
							WHERE	DCXCB.TIPO_DOCCXC IN (12) 
									and not exists (select 'c' from  T_RECAJA rc, T_RECAJA_DOCPCTE prc 
																	where rc.NU_RECAJA = prc.NU_RECAJA 
																	and rc.TIPO_RECAJA = 2 
																	and dcxcB.NU_CONS_DOCSCXC = rc.NU_RECAJA 
																	and rc.ID_UNEG = prc.ID_UNEG_RECAJA)	 
									AND DCXCB.FEC_DOCSCXC  between @fechainicial and @fechafinal 
							GROUP BY DCXCB.ID_CXC) )  AS DCXC GROUP BY DCXC.ID_CXC) AS DCXC  ON CXC.ID_CXC = DCXC.ID_CXC 
				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv  
				-- YSierra			21/05/214			Mantis 6005 
				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
				--INNER join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				--			and hrc.ID_ESTADO_RAD = 3 
				--cgonzalez se agrega validacion que el estado de radicacion maximo para evitar que salgan facturas radicadas devueltas 
				inner JOIN	(SELECT	ID_RADICACION, MAX(fecha_entrega_rad)fecha_entrega_rad , MAX(ID_ESTADO_RAD) AS ID_ESTADO_RAD 
						 FROM	T_HISTO_RADICACION_CXC 
						 where ID_ESTADO_RAD = 3 
						 and FECHA_ENTREGA_RAD <= @fechafinal 
						 GROUP BY ID_RADICACION ) hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
		where	(CXC.vlr_total - ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0)) > 0 
				AND cxc.id_uneg = isnull(@iduneg ,cxc.id_uneg) 
				and ap.id_apb = isnull(@idapb, ap.id_apb) 
				and hrc.ID_ESTADO_RAD = 3 
				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
				and cn.id_conv = isnull(@idconv, cn.id_conv) 
				and cxc.fecha_gen BETWEEN @fechainicial AND @fechafinal) AS TEMP1 
WHERE ANULADO = 'N' 
 
				--AND CXC.COD_INT_CONT NOT IN (SELECT	nu_doc_anular 
				--							FROM	t_docs_anulados 
				--							WHERE	tp_doc_anul in ('1','3','8') 
				--									and id_uneg = cxc.id_uneg 
				--									AND cxc.cod_int_cont = NU_DOC_ANULAR) 
				--and cxc.fecha_gen < @fechafinal 
				--and cxc.id_histocuenta = histo.id_histo_cta  
				--and histo.id_est_cta = '2'	 
				--and isnull(cxc.id_uneg_lote,0) <> 0 
		 
 
--insert into @tblcxc 
--	select	distinct				 
--				un.id_uneg, 
--				un.nom_uneg, 
--				ap.id_apb, 
--				ap.nom_apb, 
--				sc.id_suc,  
--				sc.nom_suc, 
--				cn.id_conv, 
--				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
--												from	t_tercero ter 
--												where	cxc.id_tercero = ter.id_tercero),'')				 
--				)as nom_conv,     
--				tp.id_tp_conv, 
--				tp.nom_tp_conv,  
--				-- YSierra			21/05/2014			Mantis 6005 
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 90  then 2 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  then 3 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 4 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 5 
--					end 
--				) as id_intervalo,  
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 90  then '2. (0-90)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 180  then '3. (91-180)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '4. (181-360)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '5. (> 360)' 
--					end 
--				) as nom_intervalo, 
--				( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
--												 FROM	T_DOCS_CXC DCXC 
--												 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
--														AND DCXC.TIPO_DOCCXC = 12 
--														AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
--								-(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 10 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--								-ISNULL((SELECT  CXC.VLR_TOTAL 
--												 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
--																								  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
--								+(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 11 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--				)*-1 as saldo, 
--				-- 
--				cxc.id_cxc		 
--		from	t_cuentasxcobrar cxc 
--				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
--				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
--				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
--				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
--				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
--				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv 
--				-- YSierra			21/05/214			Mantis 6005 
--				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
--				inner join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
--							and hrc.ID_ESTADO_RAD = 3 
--				-- 
--		where	--cxc.fecha_gen_cxc is not null 
--				cxc.id_uneg = @iduneg  
--				and ap.id_apb = isnull(@idapb, ap.id_apb) 
--				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--				and cn.id_conv = isnull(@idconv, cn.id_conv) 
--				--and cxc.id_histocuenta = histo.id_histo_cta  
--				--and histo.id_est_cta = '2'	 
--				--and isnull(cxc.id_uneg_lote,0) <> 0	 
--				and cxc.cod_int_cont  in (	select  nu_doc_anular from t_docs_anulados 
--											where	tp_doc_anul in ('1','3','8') 
--													and id_uneg = @iduneg 
--													and fech_anul < @fechafinal)		 						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Cmod_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Cmod_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Cmod_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del cuota moderadora de la factura paciente de una uneg y una apb 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Cmod_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.val_cmod_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil4]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil4];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil4 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
Modificado Por: Diana Carolina Figueredo Medina 
Fecha:			13-07-2012 
Descripcion:	Se cambia la subconsulta de calculo de los valores recaudados dentro del calculo del 
				saldo, esto con el fin de realizarlo de la misma forma empleada dentro del reporte 335 
				impidiendo que se presentes descuadres dentro del valor de los saldos al emplear la 
				tabla t_docs_cxc. 
				Adicionalmente se elimina el calculo de dia adicional, de forma que el reporte tome en 
				cuenta hasta el dia anterior. 
 
Modificado por:	Yamir Sierra 
Fecha:			22/03/2016 
Descripcion:	Se comentarizó la segunda sección para que traiga unicamente las facturas radicadas, 
				se cruza las edades de cartera con la tabla T_EDAD_CXC 
 
MOdificado por:	Yamir Sierra 
Fecha:			15/04/2016 
Descripcion:	Se rectificaron los saldos del sp 
 
 
Modificado por : Dehibyb Rojas 
Fecha : 31/08/2017 
Descripción: La variable local @iduneg se modifica por NULL con el fin de que el reporte no 
lo solicite como obligatorio 
 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil4] 
 
( 
	--@iduneg			int, 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc table	( 
		id_uneg				int not null, 
		nom_uneg			nvarchar(50) not null, 
		id_apb				int not null, 
		nom_apb				nvarchar(100) not null, 
		id_suc				bigint not null, 
		nom_suc				nvarchar(50) not null, 
		id_conv				bigint not null, 
		nom_conv			nvarchar(512) not null,   
		id_tp_conv			int not null, 
		nom_tp_conv			nvarchar(50) not null,  
		id_intervalo		int not null, 
		nom_intervalo		nvarchar(20) not null, 
		saldo				float	not null, 
		id_cxc				bigint not null							 
) 
as 
begin 
 
insert into @tblcxc 
SELECT ID_UNEG, NOM_UNEG, ID_APB, NOM_APB, ID_SUC, NOM_SUC, ID_CONV, nom_conv, ID_TP_CONV, NOM_TP_CONV, id_intervalo, nom_intervalo, saldo, ID_CXC FROM  
	(SELECT	DISTINCT 
				un.id_uneg, 
				un.nom_uneg, 
				ap.id_apb, 
				ap.nom_apb, 
				sc.id_suc,  
				sc.nom_suc, 
				cn.id_conv, 
				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
												from	t_tercero ter 
												where	cxc.id_tercero = ter.id_tercero),'')				 
				)as nom_conv,   
				tp.id_tp_conv, 
				tp.nom_tp_conv,  
				-- YSierra			21/05/2014			Mantis 6005 
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 30  then 2 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then 3 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then 4 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then 5 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 120  then 6 
					end 
				) as id_intervalo,  
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 30  then '2. (0-30)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then '3. (31-60)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then '4. (61-90)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then '5. (91-120)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 120  then '6. (> 120)' 
					end 
				) as nom_intervalo, 
				--(CXC.VAL_BRUTO - (ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) + ISNULL(DCXC.NC, 0)) - (CXC.VAL_COP + CXC.VAL_COM)) AS SALDO, 
				  (CXC.VLR_TOTAL -  ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0))  AS SALDO, 
				--( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
				--								 FROM	T_DOCS_CXC DCXC 
				--								 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
				--										AND DCXC.TIPO_DOCCXC = 12 
				--										AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
				--				-(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 10 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--				-ISNULL((SELECT  CXC.VLR_TOTAL 
				--								 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
				--																				  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
				--				+(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 11 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--) as saldo, 
				-- 
				cxc.id_cxc, 
				-- Realiza la verificación del estado de anulado de la fatura 
				(CASE CXC.TP_DOC	WHEN '1' THEN (CASE	WHEN (SELECT	FP.NU_ANUL_FACPAC 
															  FROM		T_FAC_PAC FP 
															  WHERE		FP.NU_FACPAC = CXC.COD_INT_CONT 
																		AND FP.cons_cont_facpac = CXC.CONS_CONT 
																		AND FP.FECH_ANUL_FACPAC < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '2' THEN (CASE	WHEN (SELECT	FA.NU_ANUL_FACAPB 
															  FROM		T_FAC_APB FA 
															  WHERE		FA.NU_FACAPB = CXC.COD_INT_CONT 
																		AND FA.cons_cont_facAPB = CXC.CONS_CONT 
																		AND FA.FECH_ANUL_FACAPB < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '3' THEN (CASE	WHEN (SELECT	FN.NUM_ANUL_NOPER 
															  FROM		T_FAC_NOPER FN 
																		LEFT JOIN T_FACNOPER_CONT FNC ON FN.NU_NOPER = FNC.NU_FACNO_CONT 
															  WHERE		FN.APB_NOPER = CXC.COD_INT_CONT 
																		AND FNC.CONS_DOC_CONT = CXC.CONS_CONT 
																		AND FN.FECHA_ANUL_NOPER < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
				END) AS ANULADO 
		from	t_cuentasxcobrar cxc 
				LEFT JOIN  (SELECT SUM (DCXC.NC) NC, SUM(DCXC.ND) ND, SUM(DCXC.RC) RC, DCXC.ID_CXC FROM ( 
				(SELECT	SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 10 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS NC,  
									SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 11 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS ND, 
									--SUM((CASE	WHEN DCXC1.TIPO_DOCCXC = 12 THEN DCXC1.VLR_DOCCXC 
									--			ELSE 0 
									--END))  
									0 AS RC,  
									dcxcA.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCA 
							WHERE	DCXCA.TIPO_DOCCXC IN (10,11)  
									AND DCXCA.FEC_DOCSCXC between  @fechainicial and @fechafinal 
							GROUP BY DCXCA.ID_CXC 
							union  
							SELECT	0 as ND, 
									0 as NC, 
									SUM((CASE	WHEN DCXCB.TIPO_DOCCXC = 12 THEN DCXCB.VLR_DOCCXC 
												ELSE 0 
									END)) AS RC,  
									DCXCB.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCB  
							WHERE	DCXCB.TIPO_DOCCXC IN (12) 
									and not exists (select 'c' from  T_RECAJA rc, T_RECAJA_DOCPCTE prc 
																	where rc.NU_RECAJA = prc.NU_RECAJA 
																	and rc.TIPO_RECAJA = 2 
																	and dcxcB.NU_CONS_DOCSCXC = rc.NU_RECAJA 
																	and rc.ID_UNEG = prc.ID_UNEG_RECAJA)	 
									AND DCXCB.FEC_DOCSCXC  between @fechainicial and @fechafinal 
							GROUP BY DCXCB.ID_CXC) )  AS DCXC GROUP BY DCXC.ID_CXC) AS DCXC  ON CXC.ID_CXC = DCXC.ID_CXC 
				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv  
				-- YSierra			21/05/214			Mantis 6005 
				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
				--INNER join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				--			and hrc.ID_ESTADO_RAD = 3 
				--cgonzalez se agrega validacion que el estado de radicacion maximo para evitar que salgan facturas radicadas devueltas 
				inner JOIN	(SELECT	ID_RADICACION, MAX(fecha_entrega_rad)fecha_entrega_rad , MAX(ID_ESTADO_RAD) AS ID_ESTADO_RAD 
						 FROM	T_HISTO_RADICACION_CXC 
						 where  ID_ESTADO_RAD = 3 
						 and FECHA_ENTREGA_RAD <= @fechafinal 
						 GROUP BY ID_RADICACION ) hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
							 
		where	(CXC.vlr_total - ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0)) > 0 
				AND cxc.id_uneg = isnull(@iduneg ,cxc.id_uneg) 
				and hrc.ID_ESTADO_RAD = 3 
				and ap.id_apb = isnull(@idapb, ap.id_apb) 
				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
				and cn.id_conv = isnull(@idconv, cn.id_conv) 
				and cxc.fecha_gen BETWEEN @fechainicial AND @fechafinal) AS TEMP1 
WHERE ANULADO = 'N' 
 
 
				--AND CXC.COD_INT_CONT NOT IN (SELECT	nu_doc_anular 
				--							FROM	t_docs_anulados 
				--							WHERE	tp_doc_anul in ('1','3','8') 
				--									and id_uneg = cxc.id_uneg 
				--									AND cxc.cod_int_cont = NU_DOC_ANULAR) 
				--and cxc.fecha_gen < @fechafinal 
				--and	cxc.id_histocuenta = histo.id_histo_cta  
				--and histo.id_est_cta = '2'	 
				--and isnull(cxc.id_uneg_lote,0) <> 0 
		 
 
--insert into @tblcxc 
--	select	distinct				 
--				un.id_uneg, 
--				un.nom_uneg, 
--				ap.id_apb, 
--				ap.nom_apb, 
--				sc.id_suc,  
--				sc.nom_suc, 
--				cn.id_conv, 
--				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
--												from	t_tercero ter 
--												where	cxc.id_tercero = ter.id_tercero),'')				 
--				)as nom_conv,   
--				tp.id_tp_conv, 
--				tp.nom_tp_conv,  
--				-- YSierra			21/05/2014			Mantis 6005 
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then 1 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 30  then 2 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then 3 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then 4 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then 5 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 120  then 6 
--					end 
--				) as id_intervalo,  
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 0  then '1. (Por Vencer)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 0 and 30  then '2. (0-30)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then '3. (31-60)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then '4. (61-90)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then '5. (91-120)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 120  then '6. (> 120)' 
--					end 
--				) as nom_intervalo, 
--				( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
--												 FROM	T_DOCS_CXC DCXC 
--												 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
--														AND DCXC.TIPO_DOCCXC = 12 
--														AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
--								-(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 10 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--								-ISNULL((SELECT  CXC.VLR_TOTAL 
--												 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
--																								  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
--								+(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 11 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--				)*-1 as saldo, 
--				-- 
--				cxc.id_cxc		 
--		from	t_cuentasxcobrar cxc 
--				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
--				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
--				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
--				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
--				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
--				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv 
--				-- YSierra			21/05/214			Mantis 6005 
--				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
--				inner join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
--							and hrc.ID_ESTADO_RAD = 3 
--				-- 
--		where	--cxc.fecha_gen_cxc is not null 
--				cxc.id_uneg = @iduneg  
--				and ap.id_apb = isnull(@idapb, ap.id_apb) 
--				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--				and cn.id_conv = isnull(@idconv, cn.id_conv) 
--				--and	cxc.id_histocuenta = histo.id_histo_cta  
--				--and histo.id_est_cta = '2'	 
--				--and isnull(cxc.id_uneg_lote,0) <> 0	 
--				and cxc.cod_int_cont  in (	select  nu_doc_anular from t_docs_anulados 
--											where	tp_doc_anul in ('1','3','8') 
--													and id_uneg = @iduneg 
--													and fech_anul < @fechafinal)		 						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Cmod_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Cmod_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Cmod_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del cuota moderadora de la factura paciente de una uneg  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Cmod_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.val_cmod_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnCarteraMatrizxApbPerfil5]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnCarteraMatrizxApbPerfil5];
GO
/***************************************************************************************************** 
Procedimiento:	fnCarteraMatrizxApbPerfil5 
Creado por:		Raul Bobadilla 
Fecha:			01-07-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera dependiendo del perfil 
Modificado Por: Diana Carolina Figueredo Medina 
Fecha:			13-07-2012 
Descripcion:	Se cambia la subconsulta de calculo de los valores recaudados dentro del calculo del 
				saldo, esto con el fin de realizarlo de la misma forma empleada dentro del reporte 335 
				impidiendo que se presentes descuadres dentro del valor de los saldos al emplear la 
				tabla t_docs_cxc. 
				Adicionalmente se elimina el calculo de dia adicional, de forma que el reporte tome en 
				cuenta hasta el dia anterior. 
				 
Modificado por:	Yamir Sierra 
Fecha:			22/03/2016 
Descripcion:	Se comentarizÃ³ la segunda secciÃ³n para que traiga unicamente las facturas radicadas, 
				se cruza las edades de cartera con la tabla T_EDAD_CXC 
 
MOdificado por:	Yamir Sierra 
Fecha:			15/04/2016 
Descripcion:	Se rectificaron los saldos del sp 
 
 
Modificado por : Dehibyb Rojas 
Fecha : 31/08/2017 
DescripciÃ³n: La variable local @iduneg se modifica por NULL con el fin de que el reporte no 
lo solicite como obligatorio 
 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnCarteraMatrizxApbPerfil5] 
 
( 
	--@iduneg			int, 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idsuc			bigint = null, 
	@idconv			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime  
 
) 
 
returns @tblcxc table	( 
		id_uneg				int not null, 
		nom_uneg			nvarchar(50) not null, 
		id_apb				int not null, 
		nom_apb				nvarchar(100) not null, 
		id_suc				bigint not null, 
		nom_suc				nvarchar(50) not null, 
		id_conv				bigint not null, 
		nom_conv			nvarchar(512) not null,   
		id_tp_conv			int not null, 
		nom_tp_conv			nvarchar(50) not null,  
		id_intervalo		int not null, 
		nom_intervalo		nvarchar(20) not null, 
		saldo				float	not null, 
		id_cxc				bigint not null							 
) 
as 
begin 
 
insert into @tblcxc 
SELECT ID_UNEG, NOM_UNEG, ID_APB, NOM_APB, ID_SUC, NOM_SUC, ID_CONV, nom_conv, ID_TP_CONV, NOM_TP_CONV, id_intervalo, nom_intervalo, saldo, ID_CXC FROM  
	(SELECT	DISTINCT 
				un.id_uneg, 
				un.nom_uneg, 
				ap.id_apb, 
				ap.nom_apb, 
				sc.id_suc,  
				sc.nom_suc, 
				cn.id_conv, 
				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
												from	t_tercero ter 
												where	cxc.id_tercero = ter.id_tercero),'')				 
				)as nom_conv,   
				tp.id_tp_conv, 
				tp.nom_tp_conv,  
				-- YSierra			21/05/2014			Mantis 6005 
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 1  then 1 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  then 2 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then 3 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then 4 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then 5 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then 6 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then 7 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 8 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 9 
					end 
				) as id_intervalo,  
				(	case  
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 1  then '1. (Por Vencer)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  then '2. (1-30)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then '3. (31-60)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then '4. (61-90)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then '5. (91-120)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then '6. (121-150)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then '7. (151-180)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '8. (181-360)' 
						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '9. (> 360)' 
					end 
				) as nom_intervalo, 
				--(CXC.VAL_BRUTO - (ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) + ISNULL(DCXC.NC, 0)) - (CXC.VAL_COP + CXC.VAL_COM)) AS SALDO, 
				  (CXC.VLR_TOTAL -  ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0))  AS SALDO, 
				--( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
				--								 FROM	T_DOCS_CXC DCXC 
				--								 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
				--										AND DCXC.TIPO_DOCCXC = 12 
				--										AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
				--				-(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 10 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--				-ISNULL((SELECT  CXC.VLR_TOTAL 
				--								 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
				--																				  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
				--				+(isnull((select sum(dcxc.vlr_doccxc) 
				--								 from	t_docs_cxc dcxc 
				--								 where	dcxc.id_cxc = cxc.id_cxc 
				--										and dcxc.tipo_doccxc = 11 
				--										and dcxc.fec_docscxc < @fechafinal), 0)) 
				--) as saldo, 
				-- 
				cxc.id_cxc, 
				-- Realiza la verificaciÃ³n del estado de anulado de la fatura 
				(CASE CXC.TP_DOC	WHEN '1' THEN (CASE	WHEN (SELECT	FP.NU_ANUL_FACPAC 
															  FROM		T_FAC_PAC FP 
															  WHERE		FP.NU_FACPAC = CXC.COD_INT_CONT 
																		AND FP.cons_cont_facpac = CXC.CONS_CONT 
																		AND FP.FECH_ANUL_FACPAC < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '2' THEN (CASE	WHEN (SELECT	FA.NU_ANUL_FACAPB 
															  FROM		T_FAC_APB FA 
															  WHERE		FA.NU_FACAPB = CXC.COD_INT_CONT 
																		AND FA.cons_cont_facAPB = CXC.CONS_CONT 
																		AND FA.FECH_ANUL_FACAPB < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
									WHEN '3' THEN (CASE	WHEN (SELECT	FN.NUM_ANUL_NOPER 
															  FROM		T_FAC_NOPER FN 
																		LEFT JOIN T_FACNOPER_CONT FNC ON FN.NU_NOPER = FNC.NU_FACNO_CONT 
															  WHERE		FN.APB_NOPER = CXC.COD_INT_CONT 
																		AND FNC.CONS_DOC_CONT = CXC.CONS_CONT 
																		AND FN.FECHA_ANUL_NOPER < @fechafinal) <> 0 THEN 'S' 
														ELSE 'N' 
													END) 
				END) AS ANULADO 
		from	t_cuentasxcobrar cxc 
				LEFT JOIN  (SELECT SUM (DCXC.NC) NC, SUM(DCXC.ND) ND, SUM(DCXC.RC) RC, DCXC.ID_CXC FROM ( 
				(SELECT	SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 10 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS NC,  
									SUM((CASE	WHEN DCXCA.TIPO_DOCCXC = 11 THEN DCXCA.VLR_DOCCXC 
												ELSE 0 
									END)) AS ND, 
									--SUM((CASE	WHEN DCXC1.TIPO_DOCCXC = 12 THEN DCXC1.VLR_DOCCXC 
									--			ELSE 0 
									--END))  
									0 AS RC,  
									dcxcA.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCA 
							WHERE	DCXCA.TIPO_DOCCXC IN (10,11)  
									AND DCXCA.FEC_DOCSCXC between  @fechainicial and @fechafinal 
							GROUP BY DCXCA.ID_CXC 
							union  
							SELECT	0 as ND, 
									0 as NC, 
									SUM((CASE	WHEN DCXCB.TIPO_DOCCXC = 12 THEN DCXCB.VLR_DOCCXC 
												ELSE 0 
									END)) AS RC,  
									DCXCB.ID_CXC AS ID_CXC 
							FROM	T_DOCS_CXC DCXCB  
							WHERE	DCXCB.TIPO_DOCCXC IN (12) 
									and not exists (select 'c' from  T_RECAJA rc, T_RECAJA_DOCPCTE prc 
																	where rc.NU_RECAJA = prc.NU_RECAJA 
																	and rc.TIPO_RECAJA = 2 
																	and dcxcB.NU_CONS_DOCSCXC = rc.NU_RECAJA 
																	and rc.ID_UNEG = prc.ID_UNEG_RECAJA)	 
									AND DCXCB.FEC_DOCSCXC  between @fechainicial and @fechafinal 
							GROUP BY DCXCB.ID_CXC) )  AS DCXC GROUP BY DCXC.ID_CXC) AS DCXC  ON CXC.ID_CXC = DCXC.ID_CXC 
				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv  
				-- YSierra			21/05/214			Mantis 6005 
				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
				--INNER join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
				--			and hrc.ID_ESTADO_RAD = 3 
				--cgonzalez se agrega validacion que el estado de radicacion maximo para evitar que salgan facturas radicadas devueltas 
				inner JOIN	(SELECT	ID_RADICACION, MAX(fecha_entrega_rad)fecha_entrega_rad , MAX(ID_ESTADO_RAD) AS ID_ESTADO_RAD 
						 FROM	T_HISTO_RADICACION_CXC 
						 where ID_ESTADO_RAD = 3 
						 and FECHA_ENTREGA_RAD <= @fechafinal 
						 GROUP BY ID_RADICACION ) hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
							 
		where	(CXC.vlr_total - ISNULL(DCXC.RC, 0) + ISNULL(DCXC.ND, 0) - ISNULL(DCXC.NC, 0)) > 0 
				AND cxc.id_uneg = isnull(@iduneg ,cxc.id_uneg) 
				and hrc.ID_ESTADO_RAD = 3 
				and ap.id_apb = isnull(@idapb, ap.id_apb) 
				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
				and cn.id_conv = isnull(@idconv, cn.id_conv) 
				and cxc.fecha_gen BETWEEN @fechainicial AND @fechafinal) AS TEMP1 
WHERE ANULADO = 'N' 
 
				--AND CXC.COD_INT_CONT NOT IN (SELECT	nu_doc_anular 
				--							FROM	t_docs_anulados 
				--							WHERE	tp_doc_anul in ('1','3','8') 
				--									and id_uneg = cxc.id_uneg 
				--									AND cxc.cod_int_cont = NU_DOC_ANULAR) 
				--and cxc.fecha_gen < @fechafinal 
				--and cxc.id_histocuenta = histo.id_histo_cta  
				--and histo.id_est_cta = '2'	 
				--and isnull(cxc.id_uneg_lote,0) <> 0 
		 
 
--insert into @tblcxc 
--	select	distinct				 
--				un.id_uneg, 
--				un.nom_uneg, 
--				ap.id_apb, 
--				ap.nom_apb, 
--				sc.id_suc,  
--				sc.nom_suc, 
--				cn.id_conv, 
--				( cn.nom_conv + ' ' +	isnull((select	ter.tp_id_tercero + ' ' + ter.num_id_tercero 
--												from	t_tercero ter 
--												where	cxc.id_tercero = ter.id_tercero),'')				 
--				)as nom_conv,   
--				tp.id_tp_conv, 
--				tp.nom_tp_conv,  
--				-- YSierra			21/05/2014			Mantis 6005 
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 1  then 1 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  then 2 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then 3 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then 4 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then 5 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then 6 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then 7 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then 8 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then 9 
--					end 
--				) as id_intervalo,  
--				(	case  
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) < 1  then '1. (Por Vencer)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 1 and 30  then '2. (1-30)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 31 and 60  then '3. (31-60)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 61 and 90  then '4. (61-90)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 91 and 120  then '5. (91-120)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 121 and 150  then '6. (121-150)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 151 and 180  then '7. (151-180)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) between 181 and 360  then '8. (181-360)' 
--						when datediff(day, DATEADD([DAY], cn.dias_vcto_conv, hrc.FECHA_ENTREGA_RAD),@fechafinal) > 360  then '9. (> 360)' 
--					end 
--				) as nom_intervalo, 
--				( cxc.vlr_total -(isnull((SELECT SUM(DCXC.VLR_DOCCXC) 
--												 FROM	T_DOCS_CXC DCXC 
--												 WHERE	DCXC.ID_CXC = CXC.ID_CXC 
--														AND DCXC.TIPO_DOCCXC = 12 
--														AND DCXC.FEC_DOCSCXC < @fechafinal ), 0)) 
--								-(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 10 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--								-ISNULL((SELECT  CXC.VLR_TOTAL 
--												 WHERE	CXC.COD_INT_CONT in (select NU_DOC_ANULAR from  t_docs_anulados 
--																								  where TP_DOC_ANUL in ('1','3','8')AND FECH_ANUL < @fechafinal)),0) 
--								+(isnull((select sum(dcxc.vlr_doccxc) 
--												 from	t_docs_cxc dcxc 
--												 where	dcxc.id_cxc = cxc.id_cxc 
--														and dcxc.tipo_doccxc = 11 
--														and dcxc.fec_docscxc < @fechafinal), 0)) 
--				)*-1 as saldo, 
--				-- 
--				cxc.id_cxc		 
--		from	t_cuentasxcobrar cxc 
--				--inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
--				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
--				inner join t_convenios cn on cxc.id_conv = cn.id_conv  
--				inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc  
--				inner join t_apb ap on sc.id_apb_suc = ap.id_apb  
--				inner join t_tp_convenio tp on cn.id_tp_conv = tp.id_tp_conv 
--				-- YSierra			21/05/214			Mantis 6005 
--				inner join T_RADICACION_CXC rc on cxc.ID_CXC = rc.ID_CXC 
--				inner join T_HISTO_RADICACION_CXC hrc on rc.ID_RADICACION = hrc.ID_RADICACION 
--							and hrc.ID_ESTADO_RAD = 3 
--				-- 
--		where	--cxc.fecha_gen_cxc is not null 
--				cxc.id_uneg = @iduneg  
--				and ap.id_apb = isnull(@idapb, ap.id_apb) 
--				and sc.id_suc = isnull(@idsuc, sc.id_suc) 
--				and cn.id_conv = isnull(@idconv, cn.id_conv) 
--				--and cxc.id_histocuenta = histo.id_histo_cta  
--				--and histo.id_est_cta = '2'	 
--				--and isnull(cxc.id_uneg_lote,0) <> 0	 
--				and cxc.cod_int_cont  in (	select  nu_doc_anular from t_docs_anulados 
--											where	tp_doc_anul in ('1','3','8') 
--													and id_uneg = @iduneg 
--													and fech_anul < @fechafinal)		 						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Com_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Com_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Com_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor de la comision de la factura paciente de una uneg y una apb 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Com_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.val_com_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnContableInfoTerceroNotaCredito]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnContableInfoTerceroNotaCredito];
GO
/***************************************************************************************************** 
Funcion:		fnContableInfoTerceroNotaCredito 
Creado por:		Raul Bobadilla 
Fecha:			21-08-2012 
Descripcion:	Trae la informacion del tercero para todo documento contable diferente a formas de pago relacionadas con bancos 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnContableInfoTerceroNotaCredito] 
( 
	@iduneg				int, 
	@tpdoccont			nvarchar(2), 
	@numdoccont			smallint, 
	@consecont			bigint 
) 
RETURNS @TEMPTABLE TABLE  
( 
	NOM_TERC_MOVCONT		nvarchar(30), 
	TP_IDTER_MOVCONT		nvarchar(2), 
	IDENT_TER_MOVCONT		nvarchar(20), 
	SUC_MOVCONT				nvarchar(20) 
) 
 
AS 
BEGIN  
 
declare @idconv				bigint 
declare @tpconv				bigint  
declare @idapb				bigint  
 
declare @nomtercero			nvarchar(30) 
declare @tpidenttercero		nvarchar(2) 
declare @numidenttercero	nvarchar(20) 
declare @sucmovcont			nvarchar(20) 
 
declare @tpidentpcte		nvarchar(2) 
declare	@numidentpcte		nvarchar(20) 
declare @nompcte			nvarchar(200) 
 
declare @tpidentapb			nvarchar(2) 
declare @numidentapb		nvarchar(20) 
declare @nomapb				nvarchar(100) 
declare @nomsucmovcont		nvarchar(20) 
 
declare @nomuneg			nvarchar(50) 
declare @tpidentemp			nvarchar(3) 
declare	@numidentemp		nvarchar(20) 
 
declare @pctextercero		bit 
 
 
set @idconv = isnull(( select	id_conv_nota  
						from	t_notas_recaudo  
						where	num_nota = @consecont  
								and id_uneg_nota  = @iduneg  
								and tp_nota ='1') ,0) 
						 
set @tpidentpcte = isnull((select distinct 
									pc.tp_id_pcte  
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='1'), '') 
								 
set @numidentpcte = isnull((select	distinct  
									pc.num_id_pcte   
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='1'), '') 
 
set @nompcte = isnull( (select	pc.pri_apell_pcte + ' '  +  
						isnull(pc.seg_apell_pcte,'') + ' ' +  
						pc.pri_nom_pcte + ' ' +  
						isnull(pc.seg_nom_pcte,'')   
				from	t_pacientes pc 
				where	pc.tp_id_pcte = @tpidentpcte  
						and pc.num_id_pcte = @numidentpcte ),'' )	 
												 
set @idapb = isnull((select	distinct  
								ap.id_apb   
						from	t_convenios cn 
								inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
								inner join t_apb ap on sc.id_apb_suc= ap.id_apb 
						where	cn.id_conv=@idconv),0)							 
 
 
set @nomuneg =(select nom_uneg from t_unid_negoc where id_uneg = @iduneg) 
set @tpidentemp =(select id_tpiden_emp from t_emp) 
set @numidentemp =(select iden_emp from t_emp) 
				 
	 
set @pctextercero =(select pctepar_ter_uneg from t_unid_negoc where id_uneg=@iduneg) 
			 
if @idconv = 0  
begin 
	set @tpconv=0  
	set @idapb=0 
	set @tpidentapb = '' 
	set @numidentapb = '' 
	set @nomapb	= '' 
	set @nomsucmovcont = '' 
end 
else 
	begin 
	set @tpconv=(select id_tp_conv from t_convenios where id_conv=@idconv) 
	set @idapb = (select	t_apb.id_apb   
					from	t_convenios 
							inner join t_sucursal_apb on t_convenios.id_sucapb_conv = t_sucursal_apb.id_suc 
							inner join t_apb on t_sucursal_apb.id_apb_suc= t_apb.id_apb 
					where	t_convenios.id_conv=@idconv ) 
	set @tpidentapb =(select tipo_doc_apb from t_apb where  id_apb=@idapb) 
	set @numidentapb =(select nit_apb from t_apb where  id_apb=@idapb) 
	set @nomapb =(select nom_apb from t_apb where  id_apb=@idapb) 
	set @nomsucmovcont = (select	sc.cd_alt_suc  
							from	t_sucursal_apb sc 
									inner join t_convenios cn on sc.id_suc = cn.id_sucapb_conv 
							where  cn.id_conv = @idconv) 
end 
 
 
 
	if @tpconv = 8 
	begin  
		if  @pctextercero = 1 
		begin  
		 
			set @nomtercero = @nompcte	 
			set @tpidenttercero = '2' 
			set @numidenttercero = @numidentpcte				 
			set @sucmovcont = @nomsucmovcont 
							 
			insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
										[TP_IDTER_MOVCONT], 
										[IDENT_TER_MOVCONT], 
										[SUC_MOVCONT]) 
							 Values (	substring(@nomtercero,1,30), 
										substring(@tpidenttercero,1,2), 
										substring(@numidenttercero,1,20), 
										substring(@sucmovcont,1,20)) 
		end  
		else 
		begin  
			if @idapb <> 0 
			begin  
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			end  
			else 
			begin  
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
				 
			end 
		end 
	end 
	else 
	begin 
		if @idapb <> 0 
		begin 
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20))		 
		end 
		else 
		begin 
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			 
		end 
	end 
	 
return  
 
END 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Com_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Com_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Com_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor de la comision de la factura paciente de una uneg  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Com_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.val_com_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnContableInfoTerceroNotaDebito]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnContableInfoTerceroNotaDebito];
GO
/***************************************************************************************************** 
Funcion:		fnContableInfoTerceroNotaDebito 
Creado por:		Raul Bobadilla 
Fecha:			21-08-2012 
Descripcion:	Trae la informacion del tercero para todo documento contable diferente a formas de pago relacionadas con bancos 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnContableInfoTerceroNotaDebito] 
( 
	@iduneg				int, 
	@tpdoccont			nvarchar(2), 
	@numdoccont			smallint, 
	@consecont			bigint 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
	NOM_TERC_MOVCONT		nvarchar(30), 
	TP_IDTER_MOVCONT		nvarchar(2), 
	IDENT_TER_MOVCONT		nvarchar(20), 
	SUC_MOVCONT				nvarchar(20) 
) 
 
AS 
BEGIN  
 
declare @idconv				bigint 
declare @tpconv				bigint  
declare @idapb				bigint  
 
declare @nomtercero			nvarchar(30) 
declare @tpidenttercero		nvarchar(2) 
declare @numidenttercero	nvarchar(20) 
declare @sucmovcont			nvarchar(20) 
 
declare @tpidentpcte		nvarchar(2) 
declare	@numidentpcte		nvarchar(20) 
declare @nompcte			nvarchar(200) 
 
declare @tpidentapb			nvarchar(2) 
declare @numidentapb		nvarchar(20) 
declare @nomapb				nvarchar(100) 
declare @nomsucmovcont		nvarchar(20) 
 
declare @nomuneg			nvarchar(50) 
declare @tpidentemp			nvarchar(3) 
declare	@numidentemp		nvarchar(20) 
 
declare @pctextercero		bit 
 
 
set @idconv = isnull(( select	id_conv_nota  
						from	t_notas_recaudo  
						where	num_nota = @consecont  
								and id_uneg_nota  = @iduneg  
								and tp_nota ='2') ,0) 
						 
set @tpidentpcte = isnull((select distinct 
									pc.tp_id_pcte  
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='2'), '') 
								 
set @numidentpcte = isnull((select	distinct  
									pc.num_id_pcte   
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='2'), '') 
 
set @nompcte = isnull( (select	pc.pri_apell_pcte + ' '  +  
						isnull(pc.seg_apell_pcte,'') + ' ' +  
						pc.pri_nom_pcte + ' ' +  
						isnull(pc.seg_nom_pcte,'')   
				from	t_pacientes pc 
				where	pc.tp_id_pcte = @tpidentpcte  
						and pc.num_id_pcte = @numidentpcte ),'' )	 
												 
set @idapb = isnull((select	distinct  
								ap.id_apb   
						from	t_convenios cn 
								inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
								inner join t_apb ap on sc.id_apb_suc= ap.id_apb 
						where	cn.id_conv=@idconv),0)							 
 
 
set @nomuneg =(select nom_uneg from t_unid_negoc where id_uneg = @iduneg) 
set @tpidentemp =(select id_tpiden_emp from t_emp) 
set @numidentemp =(select iden_emp from t_emp) 
				 
	 
set @pctextercero =(select pctepar_ter_uneg from t_unid_negoc where id_uneg=@iduneg) 
			 
if @idconv = 0  
begin 
	set @tpconv=0  
	set @idapb=0 
	set @tpidentapb = '' 
	set @numidentapb = '' 
	set @nomapb	= '' 
	set @nomsucmovcont = '' 
end 
else 
	begin 
	set @tpconv=(select id_tp_conv from t_convenios where id_conv=@idconv) 
	set @idapb = (select	t_apb.id_apb   
					from	t_convenios 
							inner join t_sucursal_apb on t_convenios.id_sucapb_conv = t_sucursal_apb.id_suc 
							inner join t_apb on t_sucursal_apb.id_apb_suc= t_apb.id_apb 
					where	t_convenios.id_conv=@idconv ) 
	set @tpidentapb =(select tipo_doc_apb from t_apb where  id_apb=@idapb) 
	set @numidentapb =(select nit_apb from t_apb where  id_apb=@idapb) 
	set @nomapb =(select nom_apb from t_apb where  id_apb=@idapb) 
	set @nomsucmovcont = (select	sc.cd_alt_suc  
							from	t_sucursal_apb sc 
									inner join t_convenios cn on sc.id_suc = cn.id_sucapb_conv 
							where  cn.id_conv = @idconv) 
end 
 
 
 
	if @tpconv = 8 
	begin  
		if  @pctextercero = 1 
		begin  
			set @nomtercero = @nompcte	 
			set @tpidenttercero = '2' 
			set @numidenttercero = @numidentpcte				 
			set @sucmovcont = @nomsucmovcont 
							 
			insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
										[TP_IDTER_MOVCONT], 
										[IDENT_TER_MOVCONT], 
										[SUC_MOVCONT]) 
							 Values (	substring(@nomtercero,1,30), 
										substring(@tpidenttercero,1,2), 
										substring(@numidenttercero,1,20), 
										substring(@sucmovcont,1,20)) 
		end  
		else 
		begin  
			if @idapb <> 0 
			begin  
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			end  
			else 
			begin  
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
				 
			end 
		end 
	end 
	else 
	begin 
		if @idapb <> 0 
		begin 
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20))		 
		end 
		else 
		begin 
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			 
		end 
	end 
	 
return  
 
END 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Cop_FacPac_APB]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Cop_FacPac_APB];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Cop_FacPac_APB 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del copago de la factura paciente de una uneg y una apb 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Cop_FacPac_APB] 
( 
		@id_uneg		int, 
		@idapb			int,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(	fp.val_cop_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						inner join t_convenios cn on fp.id_conv_facpac = cn.id_conv 
						inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
						inner join t_apb ap on sc.id_apb_suc = ap.id_apb 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and ap.id_apb = @idapb 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnContableInfoTerceroNotaTraslado]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnContableInfoTerceroNotaTraslado];
GO
/***************************************************************************************************** 
Funcion:		fnContableInfoTerceroNotaTraslado 
Creado por:		Libardo Morales 
Fecha:			2016-01-04 
Descripcion:	Trae la informacion del tercero para todo documento contable diferente a formas de pago relacionadas con bancos 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnContableInfoTerceroNotaTraslado] 
( 
	@iduneg				int, 
	@tpdoccont			nvarchar(2), 
	@numdoccont			smallint, 
	@consecont			bigint 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
	NOM_TERC_MOVCONT		nvarchar(30), 
	TP_IDTER_MOVCONT		nvarchar(2), 
	IDENT_TER_MOVCONT		nvarchar(20), 
	SUC_MOVCONT				nvarchar(20) 
) 
 
AS 
BEGIN  
 
declare @idconv				bigint 
declare @tpconv				bigint  
declare @idapb				bigint  
 
declare @nomtercero			nvarchar(30) 
declare @tpidenttercero		nvarchar(2) 
declare @numidenttercero	nvarchar(20) 
declare @sucmovcont			nvarchar(20) 
 
declare @tpidentpcte		nvarchar(2) 
declare	@numidentpcte		nvarchar(20) 
declare @nompcte			nvarchar(200) 
 
declare @tpidentapb			nvarchar(2) 
declare @numidentapb		nvarchar(20) 
declare @nomapb				nvarchar(100) 
declare @nomsucmovcont		nvarchar(20) 
 
declare @nomuneg			nvarchar(50) 
declare @tpidentemp			nvarchar(3) 
declare	@numidentemp		nvarchar(20) 
 
declare @pctextercero		bit 
 
 
set @idconv = isnull(( select	id_conv_nota  
						from	t_notas_recaudo  
						where	num_nota = @consecont  
								and id_uneg_nota  = @iduneg  
								and tp_nota ='4') ,0) 
						 
set @tpidentpcte = isnull((select distinct 
									pc.tp_id_pcte  
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='4'), '') 
								 
set @numidentpcte = isnull((select	distinct  
									pc.num_id_pcte   
							from	t_pacientes pc	 
									inner join t_notas_recaudo nr on pc.id_pcte = nr.id_pcte_nota     
							where	nr.id_uneg_nota = @iduneg  
									and nr.num_nota = @consecont 
									and tp_nota ='4'), '') 
 
set @nompcte = isnull( (select	pc.pri_apell_pcte + ' '  +  
						isnull(pc.seg_apell_pcte,'') + ' ' +  
						pc.pri_nom_pcte + ' ' +  
						isnull(pc.seg_nom_pcte,'')   
				from	t_pacientes pc 
				where	pc.tp_id_pcte = @tpidentpcte  
						and pc.num_id_pcte = @numidentpcte ),'' )	 
												 
set @idapb = isnull((select	distinct  
								ap.id_apb   
						from	t_convenios cn 
								inner join t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc 
								inner join t_apb ap on sc.id_apb_suc= ap.id_apb 
						where	cn.id_conv=@idconv),0)							 
 
 
set @nomuneg =(select nom_uneg from t_unid_negoc where id_uneg = @iduneg) 
set @tpidentemp =(select id_tpiden_emp from t_emp) 
set @numidentemp =(select iden_emp from t_emp) 
				 
	 
set @pctextercero =(select pctepar_ter_uneg from t_unid_negoc where id_uneg=@iduneg) 
			 
if @idconv = 0  
begin 
	set @tpconv=0  
	set @idapb=0 
	set @tpidentapb = '' 
	set @numidentapb = '' 
	set @nomapb	= '' 
	set @nomsucmovcont = '' 
end 
else 
	begin 
	set @tpconv=(select id_tp_conv from t_convenios where id_conv=@idconv) 
	set @idapb = (select	t_apb.id_apb   
					from	t_convenios 
							inner join t_sucursal_apb on t_convenios.id_sucapb_conv = t_sucursal_apb.id_suc 
							inner join t_apb on t_sucursal_apb.id_apb_suc= t_apb.id_apb 
					where	t_convenios.id_conv=@idconv ) 
	set @tpidentapb =(select tipo_doc_apb from t_apb where  id_apb=@idapb) 
	set @numidentapb =(select nit_apb from t_apb where  id_apb=@idapb) 
	set @nomapb =(select nom_apb from t_apb where  id_apb=@idapb) 
	set @nomsucmovcont = (select	sc.cd_alt_suc  
							from	t_sucursal_apb sc 
									inner join t_convenios cn on sc.id_suc = cn.id_sucapb_conv 
							where  cn.id_conv = @idconv) 
end 
 
 
 
	if @tpconv = 8 
	begin  
		if  @pctextercero = 1 
		begin  
			set @nomtercero = @nompcte	 
			set @tpidenttercero = '2' 
			set @numidenttercero = @numidentpcte				 
			set @sucmovcont = @nomsucmovcont 
							 
			insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
										[TP_IDTER_MOVCONT], 
										[IDENT_TER_MOVCONT], 
										[SUC_MOVCONT]) 
							 Values (	substring(@nomtercero,1,30), 
										substring(@tpidenttercero,1,2), 
										substring(@numidenttercero,1,20), 
										substring(@sucmovcont,1,20)) 
		end  
		else 
		begin  
			if @idapb <> 0 
			begin  
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			end  
			else 
			begin  
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
				 
			end 
		end 
	end 
	else 
	begin 
		if @idapb <> 0 
		begin 
				set @nomtercero = @nomapb 
				set @tpidenttercero = @tpidentapb 
				set @numidenttercero = @numidentapb 
				set @sucmovcont = @nomsucmovcont 
 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20))		 
		end 
		else 
		begin 
				 
				set @nomtercero = @nomuneg 
				set @tpidenttercero = @tpidentemp 
				set @numidenttercero = @numidentemp 
				set @sucmovcont = '' 
				insert into @TEMPTABLE	(	[NOM_TERC_MOVCONT], 
											[TP_IDTER_MOVCONT], 
											[IDENT_TER_MOVCONT], 
											[SUC_MOVCONT]) 
								 Values (	substring(@nomtercero,1,30), 
											substring(@tpidenttercero,1,2), 
											substring(@numidenttercero,1,20), 
											substring(@sucmovcont,1,20)) 
			 
		end 
	end 
	 
return  
 
END 

GO
IF OBJECT_ID('[dbo].[fn_Sum_Val_Cop_FacPac_UNEG]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_Sum_Val_Cop_FacPac_UNEG];
GO
/***************************************************************************************************** 
Procedimiento:	fn_Sum_Val_Cop_FacPac_UNEG 
Creado por:		Raul Bobadilla 
Fecha:			26-07-2008 
Modificado por:	 
Fecha Modific:	 
Descripcion:	Devuelve la suma del valor del copago de la factura paciente de una uneg 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fn_Sum_Val_Cop_FacPac_UNEG] 
( 
		@id_uneg		int, 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(fp.val_cop_facpac) 
						from t_fac_pac fp  
						inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
						left outer join t_facpac_cont fpc on fp.nu_facpac = fpc.nu_facpac_cont 
							and fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
				where	un.id_uneg = @id_uneg 
						and fp.fech_facpac between @fechainicial and @fechafinal 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[Function2]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Function2];
GO
CREATE FUNCTION [dbo].[Function2] 
	( 
	/* 
	@parameter1 datatype = default value, 
	@parameter2 datatype 
	*/ 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
		set @valor=(select count (*) from t_pacientes) 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fun_calc]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fun_calc];
GO
/***************************************************************************************************** 
Procedimiento:	fun_calc 
Creado por:		Raul Bobadilla 
Fecha:			17-09-2009 
Descripcion:	Calcula la edad dependiendo de la fecha de nacimiento y la fecha actual 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fun_calc] 
 
( 
	@fechncto	datetime, 
	@today		datetime 
) 
	returns nvarchar(50) 
as 
 
begin 
 
declare @edad	nvarchar(50) 
Declare @anos	int 
Declare @meses	int 
Declare @dias	int 
 
If @fechncto<=@today  
Begin 
	Set @anos = DatePart(yyyy,@fechncto)  
	Set @meses = DatePart(mm,@fechncto)  
	Set @dias = DatePart(dd,@fechncto) 
	Set @anos = DatePart(yyyy,@today) - @anos  
	Set @meses = DatePart(mm,@today) - @meses  
	Set @dias = DatePart(dd,@today) - @dias  
 
	If @dias < 0 
	Begin 
		Set @dias = 30 - abs(@dias)  
		Set @meses = @meses - 1 
	End 
 
	If @meses < 0 
	Begin 
		Set @meses = 12 - abs(@meses)  
		Set @anos = @anos - 1  
	End 
 
	Set @edad = Cast(@anos as nvarchar(4))+ ' a ' + Cast(@meses as nvarchar(4)) + ' m '+ Cast(@dias as nvarchar(4)) + ' d '  
 
End 
 
return @edad 
 
end 

GO
IF OBJECT_ID('[dbo].[fnDatosPramPlta]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnDatosPramPlta];
GO
/***************************************************************************************************** 
Procedimiento:	fnDatosPramPlta 
Modificado por:	Raul Bobadilla 
Fecha:			22-05-2012 
Descripcion:	Se agrega el campo de clausura con huella 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnDatosPramPlta] 
( 
	@idPlta int, 
	@idpcte bigint, 
	@fechaActual datetime 
) 
RETURNS @temptable TABLE (NOMBRE_CTRL nvarchar(50), TABLA_DATO nvarchar(50), ID_PLTA int, ID_DATO	int,  
APLICA_PARA nvarchar(2), EDAD_MINIMA smallint, EDAD_MAXIMA smallint, LIMITE_INFERIOR nvarchar(50),  
LIMITE_SUPERIOR nvarchar(50), REQUERIDO bit, EPICRISIS char(10), NICKNAME_DATO nvarchar(50),  
VALOR_DEFECTO nvarchar(1000),GENERA_ALARMA BIT NOT NULL DEFAULT(0),ID_TP_ALARMA BIGINT,ALCANCE_ALARMA TINYINT,CRITERIO_ALARMA VARCHAR(250), VDF_VDEFXDATO nvarchar(100), IMAGEN image, POSICION_DATO smallint,  
CTRL_SUBGRUPO nvarchar(255), CTRL_GRUPO nvarchar(50), NOMBRE_DATO nvarchar(255), AYUDA_DATO text, ID_TIPO_DATO int,  
NOMBRE_SUBGRUPO nvarchar(255), NOMBRE_GRUPO nvarchar(50),  POSICION_GRUPO smallint, POSICION_SUBGRUPO tinyint,  
EDAD int, COLUMNA_CLAVE nvarchar(50), COLUMNA_DATO nvarchar(50), COLUMNAS_SUBGRUPO int, ID_GRUPO bigint,  
ID_SUBGRUPO bigint, VALIDA_HUELLA bit, VALIDA_FIRMA BIT) 
AS 
BEGIN 
DECLARE @genero char 
DECLARE @edad int 
 
SET @genero = (SELECT SEXO FROM T_PACIENTES WHERE ID_PCTE = @idpcte) 
SET @edad = CONVERT(int, (DATEDIFF(mm,(SELECT FECH_NCTO_PCTE FROM T_PACIENTES WHERE ID_PCTE = @idpcte), CONVERT(DATETIME, @fechaActual, 103))/12)) 
 
INSERT INTO @TEMPTABLE 
	SELECT  
		T_DATOS_PLTA.NOMBRE_CTRL,  
		T_DATOS_PLTA.TABLA_DATO,  
		T_PLTAS_VS_DATOS.ID_PLTA, 
		T_PLTAS_VS_DATOS.ID_DATO,  
		T_PLTAS_VS_DATOS.APLICA_PARA,  
		T_PLTAS_VS_DATOS.EDAD_MINIMA,  
		T_PLTAS_VS_DATOS.EDAD_MAXIMA, 
		T_PLTAS_VS_DATOS.LIMITE_INFERIOR,  
		T_PLTAS_VS_DATOS.LIMITE_SUPERIOR,  
		T_PLTAS_VS_DATOS.REQUERIDO, 
		T_PLTAS_VS_DATOS.EPICRISIS,  
		T_PLTAS_VS_DATOS.NICKNAME_DATO,  
		T_PLTAS_VS_DATOS.VALOR_DEFECTO, 
		T_PLTAS_VS_DATOS.GENERA_ALARMA, 
		T_PLTAS_VS_DATOS.ID_TP_ALARMA, 
		T_PLTAS_VS_DATOS.ALCANCE_ALARMA, 
		T_PLTAS_VS_DATOS.CRITERIO_ALARMA, 
		T_VLRDEFXDATO.VDF_VDEFXDATO, 
		NULL AS IMAGEN, 
		T_PLTAS_VS_DATOS.POSICION AS POSICION_DATO,	 
		T_SUBGRUPO_PLTA.NOMBRE_CTRL AS CTRL_SUBGRUPO,  
	    T_GRUPO_PLTA.NOMBRE_CTRL AS CTRL_GRUPO,  
		T_DATOS_PLTA.NOMBRE_DATO,  
		T_DATOS_PLTA.AYUDA_DATO,  
		T_DATOS_PLTA.ID_TIPO_DATO,  
	    T_SUBGRUPO_PLTA.NOMBRE_SUBGRUPO,  
		T_GRUPO_PLTA.NOMBRE_GRUPO,  
		T_GRUPO_PLTA.POSICION AS POSICION_GRUPO,  
	    T_SUBGRUPO_PLTA.POSICION AS POSICION_SUBGRUPO, 
		@EDAD,  
		T_DATOS_PLTA.COLUMNA_CLAVE, 	 
		T_DATOS_PLTA.COLUMNA_DATO, 
		T_SUBGRUPO_PLTA.NUMERO_COLUMNAS AS COLUMNAS_SUBGRUPO, 
		T_GRUPO_PLTA.ID_GRUPO,  
		T_SUBGRUPO_PLTA.ID_SUBGRUPO, 
		T_PLTA.VALIDA_HUELLA, 
		ISNULL(T_PLTA.VALIDA_FIRMA,'0') VALIDA_FIRMA 
	FROM          
		T_PLTAS_VS_DATOS  
	INNER JOIN  
		T_DATOS_PLTA ON T_PLTAS_VS_DATOS.ID_DATO = T_DATOS_PLTA.ID_DATO  
	INNER JOIN  
		T_SUBGRUPO_PLTA ON T_SUBGRUPO_PLTA.ID_SUBGRUPO = T_DATOS_PLTA.ID_SUBGRUPO  
	INNER JOIN 
		T_GRUPO_PLTA  ON T_GRUPO_PLTA.ID_GRUPO = T_SUBGRUPO_PLTA.ID_GRUPO 
	INNER JOIN  
		T_PLTA ON  T_PLTAS_VS_DATOS.ID_PLTA = T_PLTA.ID_PLTA     
	LEFT OUTER JOIN 
		T_VLRDEFXDATO ON T_VLRDEFXDATO.ID_DATO_VDEFXDATO = T_DATOS_PLTA.ID_DATO AND T_PLTAS_VS_DATOS.VALOR_DEFECTO = CAST(T_VLRDEFXDATO.ID_VDEF_VDEFXDATO AS NVARCHAR(255)) 
	WHERE     	 
		(T_PLTAS_VS_DATOS.ID_PLTA = @idPlta) AND (T_PLTAS_VS_DATOS.APLICA_PARA = @genero  
		OR T_PLTAS_VS_DATOS.APLICA_PARA = 'T') AND ((T_PLTAS_VS_DATOS.EDAD_MINIMA <= @edad  
		AND T_PLTAS_VS_DATOS.EDAD_MAXIMA >= @edad) OR (T_PLTAS_VS_DATOS.EDAD_MINIMA = 0  
		AND T_PLTAS_VS_DATOS.EDAD_MAXIMA = 0)) AND ID_TIPO_DATO <> 7 
	UNION ALL 
	SELECT  
		T_DATOS_PLTA.NOMBRE_CTRL,  
		T_DATOS_PLTA.TABLA_DATO,  
		T_PLTAS_VS_DATOS.ID_PLTA, 
		T_PLTAS_VS_DATOS.ID_DATO,  
		T_PLTAS_VS_DATOS.APLICA_PARA,  
		T_PLTAS_VS_DATOS.EDAD_MINIMA,  
		T_PLTAS_VS_DATOS.EDAD_MAXIMA, 
		T_PLTAS_VS_DATOS.LIMITE_INFERIOR,  
		T_PLTAS_VS_DATOS.LIMITE_SUPERIOR,  
		T_PLTAS_VS_DATOS.REQUERIDO, 
		T_PLTAS_VS_DATOS.EPICRISIS,  
		T_PLTAS_VS_DATOS.NICKNAME_DATO,  
		T_PLTAS_VS_DATOS.VALOR_DEFECTO, 
		T_PLTAS_VS_DATOS.GENERA_ALARMA, 
		T_PLTAS_VS_DATOS.ID_TP_ALARMA, 
		T_PLTAS_VS_DATOS.ALCANCE_ALARMA, 
		T_PLTAS_VS_DATOS.CRITERIO_ALARMA, 
		T_VLRDEFXDATO.VDF_VDEFXDATO, 
		IMAGEN, 
		T_PLTAS_VS_DATOS.POSICION AS POSICION_DATO,	 
		T_SUBGRUPO_PLTA.NOMBRE_CTRL AS CTRL_SUBGRUPO,  
	    T_GRUPO_PLTA.NOMBRE_CTRL AS CTRL_GRUPO,  
		T_DATOS_PLTA.NOMBRE_DATO,  
		T_DATOS_PLTA.AYUDA_DATO,  
		T_DATOS_PLTA.ID_TIPO_DATO,  
	    T_SUBGRUPO_PLTA.NOMBRE_SUBGRUPO,  
		T_GRUPO_PLTA.NOMBRE_GRUPO,  
		T_GRUPO_PLTA.POSICION AS POSICION_GRUPO,  
	    T_SUBGRUPO_PLTA.POSICION AS POSICION_SUBGRUPO, 
		@EDAD,  
		T_DATOS_PLTA.COLUMNA_CLAVE, 	 
		T_DATOS_PLTA.COLUMNA_DATO, 
		T_SUBGRUPO_PLTA.NUMERO_COLUMNAS AS COLUMNAS_SUBGRUPO, 
		T_GRUPO_PLTA.ID_GRUPO,  
		T_SUBGRUPO_PLTA.ID_SUBGRUPO, 
		T_PLTA.VALIDA_HUELLA, 
		ISNULL(T_PLTA.VALIDA_FIRMA,'0') VALIDA_FIRMA 
	FROM          
		T_PLTAS_VS_DATOS  
	INNER JOIN  
		T_DATOS_PLTA ON T_PLTAS_VS_DATOS.ID_DATO = T_DATOS_PLTA.ID_DATO  
	INNER JOIN  
		T_SUBGRUPO_PLTA ON T_SUBGRUPO_PLTA.ID_SUBGRUPO = T_DATOS_PLTA.ID_SUBGRUPO  
	INNER JOIN 
		T_GRUPO_PLTA  ON T_GRUPO_PLTA.ID_GRUPO = T_SUBGRUPO_PLTA.ID_GRUPO  
	INNER JOIN 
		T_DATOSXIMAGEN ON T_DATOSXIMAGEN.ID_DATO = T_PLTAS_VS_DATOS.ID_DATO 
	INNER JOIN  
		T_PLTA ON  T_PLTAS_VS_DATOS.ID_PLTA = T_PLTA.ID_PLTA     
	LEFT OUTER JOIN 
		T_VLRDEFXDATO ON T_VLRDEFXDATO.ID_DATO_VDEFXDATO = T_DATOS_PLTA.ID_DATO AND T_PLTAS_VS_DATOS.VALOR_DEFECTO = CAST(T_VLRDEFXDATO.ID_VDEF_VDEFXDATO AS NVARCHAR(255)) 
	WHERE     	 
		(T_PLTAS_VS_DATOS.ID_PLTA = @idPlta) AND (T_PLTAS_VS_DATOS.APLICA_PARA = @genero OR  
		T_PLTAS_VS_DATOS.APLICA_PARA = 'T') AND ((T_PLTAS_VS_DATOS.EDAD_MINIMA <= @edad AND  
		T_PLTAS_VS_DATOS.EDAD_MAXIMA >= @edad) OR (T_PLTAS_VS_DATOS.EDAD_MINIMA = 0 AND  
		T_PLTAS_VS_DATOS.EDAD_MAXIMA = 0)) 
	ORDER BY  
		T_GRUPO_PLTA.POSICION, T_SUBGRUPO_PLTA.POSICION, T_PLTAS_VS_DATOS.POSICION 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fun_calc_anos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fun_calc_anos];
GO
/***************************************************************************************************** 
Procedimiento:	fun_calc_anos 
Creado por:		Raul Bobadilla 
Fecha:			09-02-2010 
Descripcion:	Calcula la edad dependiendo de la fecha de nacimiento y la fecha actual 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fun_calc_anos] 
 
( 
	@fechncto	datetime, 
	@today		datetime 
) 
	returns nvarchar(50) 
as 
 
begin 
 
declare @edad	nvarchar(50) 
Declare @anos	int 
Declare @meses	int 
Declare @dias	int 
 
If @fechncto<=@today  
Begin 
	Set @anos = DatePart(yyyy,@fechncto)  
	Set @meses = DatePart(mm,@fechncto)  
	Set @dias = DatePart(dd,@fechncto) 
	Set @anos = DatePart(yyyy,@today) - @anos  
	Set @meses = DatePart(mm,@today) - @meses  
	Set @dias = DatePart(dd,@today) - @dias  
 
	If @dias < 0 
	Begin 
		Set @dias = 30 - abs(@dias)  
		Set @meses = @meses - 1 
	End 
 
	If @meses < 0 
	Begin 
		Set @meses = 12 - abs(@meses)  
		Set @anos = @anos - 1  
	End 
 
	Set @edad = @anos 
 
End 
 
return @edad 
 
end 

GO
IF OBJECT_ID('[dbo].[fnEgresosxCtaBancariaxFecha]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnEgresosxCtaBancariaxFecha];
GO
/***************************************************************************************************** 
Procedimiento:	fnEgresosxCtaBancariaxFecha 
Creado por:		Raul Bobadilla 
Fecha:			02-03-2009 
Descripcion:	Devuelve la sumatoria de los egresos por cuenta bancaria y sucursal en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnEgresosxCtaBancariaxFecha] 
( 
		@idctabancaria	int, 
		@idsucursal		int = null,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(doc.vlr_docxcta_bancaria) 
						from		t_docxcta_bancaria doc 
									inner join t_cta_bancaria cta on doc.id_cta_bancaria = cta.id_cta_bancaria 
									inner join t_sucursal_bancos suc on cta.id_sucursal_bancos = suc.id_sucursal_bancos 
							where	cta.id_cta_bancaria = @idctabancaria 
									and suc.id_sucursal_bancos = isnull(@idsucursal, suc.id_sucursal_bancos) 
									and doc.fecha_docxcta_bancaria between @fechainicial and @fechafinal 
									and doc.clase_docxcta_bancaria in ('1','6','7', '11')	 
					) 
					 
		if @valor is null  
			begin 
				set @valor = 0 
			end 
		 
		return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fun_calc_edad_base]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fun_calc_edad_base];
GO
/***************************************************************************************************** 
Procedimiento:	fun_calc_edad_base 
Creado por:		Juan Carlos Reyes 
Fecha:			22-03-2011 
Descripcion:	Calcula la edad dependiendo de la fecha de nacimiento y la fecha actual 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fun_calc_edad_base] 
 
( 
	@fechncto	datetime, 
	@today		datetime 
) 
	 
 
	RETURNS @table TABLE(ANIO int,MES int,DIA int) 
as 
 
begin 
 
declare @edad	nvarchar(50) 
Declare @anos	int 
Declare @meses	int 
Declare @dias	int 
 
If @fechncto<=@today  
Begin 
	Set @anos = DatePart(yyyy,@fechncto)  
	Set @meses = DatePart(mm,@fechncto)  
	Set @dias = DatePart(dd,@fechncto) 
	Set @anos = DatePart(yyyy,@today) - @anos  
	Set @meses = DatePart(mm,@today) - @meses  
	Set @dias = DatePart(dd,@today) - @dias  
 
	If @dias < 0 
	Begin 
		Set @dias = 30 - abs(@dias)  
		Set @meses = @meses - 1 
	End 
 
	If @meses < 0 
	Begin 
		Set @meses = 12 - abs(@meses)  
		Set @anos = @anos - 1  
	End 
 
	Set @edad = Cast(@anos as nvarchar(4))+ ' a ' + Cast(@meses as nvarchar(4)) + ' m '+ Cast(@dias as nvarchar(4)) + ' d '  
	 
	insert into @table (anio,mes,dia) values (@anos,@meses,@dias) 
 
End 
 
 
return 
 
end 

GO
IF OBJECT_ID('[dbo].[fnEstadosCxC]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnEstadosCxC];
GO
CREATE FUNCTION [dbo].[fnEstadosCxC] 
( 
 
	 
	 
) 
 
	RETURNS @T_ESTADOS_CXC TABLE 
	( 
		ID_CXC BIGINT NOT NULL,  
		ID_UNEG INT NOT NULL, 
		ETAPA_CUENTA NVARCHAR (2) NOT NULL 
	) 
 
	AS 
	BEGIN 
 
	/* 
	Funcion realizada para extraer la información que llenara la tabla de hechos correspondiente al Cubo de Cartera 
	*/ 
	 
		INSERT INTO @T_ESTADOS_CXC 
		SELECT DISTINCT	ISNULL(T_CUENTASXCOBRAR.ID_CXC, -1) AS ID_CXC, 
		ISNULL(T_CUENTASXCOBRAR.ID_UNEG, -1) AS ID_UNEG, 
		ISNULL((SELECT TOP 1 T_HISTO_CUENTA.ID_EST_CTA  
				FROM	T_HISTO_CUENTA  						 
				WHERE	T_CUENTASXCOBRAR.ID_CXC = T_HISTO_CUENTA.ID_CXC 
						AND T_HISTO_CUENTA.ID_HISTO_CTA = T_CUENTASXCOBRAR.ID_HISTOCUENTA 
				ORDER BY	T_HISTO_CUENTA.FECHA_HISTO_CTA DESC ), '-1') AS ETAPA_CUENTA 
FROM	T_CUENTASXCOBRAR 
		LEFT OUTER JOIN T_CXC_RECAUDO ON T_CUENTASXCOBRAR.ID_CXC = T_CXC_RECAUDO.ID_CXC 
		LEFT OUTER JOIN T_RECAJA ON T_CXC_RECAUDO.NU_RECAJA = T_RECAJA.NU_RECAJA 
		LEFT OUTER JOIN T_PACIENTES ON T_CUENTASXCOBRAR.ID_PCTE = T_PACIENTES.ID_PCTE 
		LEFT OUTER JOIN T_TERCERO ON T_CUENTASXCOBRAR.ID_TERCERO = T_TERCERO.ID_TERCERO 
		LEFT OUTER JOIN T_FAC_NOPER ON T_TERCERO.ID_TERCERO = T_FAC_NOPER.ID_TERCERO 
		 
		--LEFT OUTER JOIN T_HISTO_CUENTA ON T_CUENTASXCOBRAR.ID_CXC = T_HISTO_CUENTA.ID_CXC --AND  
		--				T_CUENTASXCOBRAR.ID_HISTOCUENTA = T_HISTO_CUENTA.ID_HISTO_CTA 
ORDER BY 
		ID_UNEG, 
		ID_CXC, 
		ETAPA_CUENTA 
		 
RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fun_diasincapacum]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fun_diasincapacum];
GO
/******************************************************************************************************************* 
FUNCION CREADA POR :		JULIO BONILLA 
DESCRIPCION MODIFICACION:	CALCULA LOS DIAS ACUMULADOS EN UNA INCAPACIDAD 
 
Modificado:		Juan Carlos Reyes G.  
Fecha:			05/09/2012 
Descripcion:	mantis(4707) 
*******************************************************************************************************************/ 
CREATE FUNCTION [dbo].[fun_diasincapacum] 
 
( 
	@numincap	bigint, 
	@idpcte		bigint 
) 
	returns bigint 
as 
 
BEGIN 
 
declare @diasacum	bigint 
declare @numincapini	bigint 
 
set @numincapini =	( 
						SELECT	TOP 1 NUM_INCAPFOR  
						FROM	T_INCAP_FORMS  
								INNER JOIN T_ADMISIONES  ON T_ADMISIONES.ID_AMSION = T_INCAP_FORMS.ID_AMSION 
						WHERE	T_ADMISIONES.ID_PCTE_ADM = @idPcte 
								AND ANUL_INC = 0  
								--AND PRORR_INCAPFOR = 0 
								AND TP_INCAPACIDAD IN (0,2) 
								AND NUM_INCAPFOR <= @numincap 
						--ORDER BY NUM_INCAPFOR DESC 
						ORDER BY NUM_INCAPFOR ASC 
					) 
	 
	IF (@numincapini IS NOT NULL) 
	BEGIN 
	    SET @diasacum =	( 
							SELECT	SUM(T_INCAP_FORMS.DIAS_INCAPFOR) + SUM(T_INCAP_FORMS.DIAS_INCAP_ACU) 
							FROM	T_INCAP_FORMS 
									INNER JOIN T_ADMISIONES  ON T_ADMISIONES.ID_AMSION = T_INCAP_FORMS.ID_AMSION 
							WHERE	T_ADMISIONES.ID_PCTE_ADM = @idPcte 
									AND ANUL_INC = 0  
									AND NUM_INCAPFOR >= @numincapini  
									AND NUM_INCAPFOR <= @numincap 
						) 
	END 
 
return @diasacum 
 
END 
 
 
 
/* 
declare @diasacum	bigint 
declare @numincapini	bigint 
 
set @numincapini =	( 
						SELECT	TOP 1 NUM_INCAPFOR  
						FROM	T_INCAP_FORMS  
								INNER JOIN T_ADMISIONES  ON T_ADMISIONES.ID_AMSION = T_INCAP_FORMS.ID_AMSION 
						WHERE	T_ADMISIONES.ID_PCTE_ADM = @idPcte 
								AND ANUL_INC = 0  
								AND PRORR_INCAPFOR = 0 
								AND NUM_INCAPFOR <= @numincap 
						ORDER BY NUM_INCAPFOR DESC 
					) 
	 
	IF (@numincapini IS NOT NULL) 
	BEGIN 
	    SET @diasacum =	( 
							SELECT	SUM(T_INCAP_FORMS.DIAS_INCAPFOR) 
							FROM	T_INCAP_FORMS 
									INNER JOIN T_ADMISIONES  ON T_ADMISIONES.ID_AMSION = T_INCAP_FORMS.ID_AMSION 
							WHERE	T_ADMISIONES.ID_PCTE_ADM = @idPcte 
									AND ANUL_INC = 0  
									AND NUM_INCAPFOR >= @numincapini  
									AND NUM_INCAPFOR <= @numincap 
						) 
	END 
 
return @diasacum 
end 
 
*/ 

GO
IF OBJECT_ID('[dbo].[fnIngresarPctexDemandaPyP]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnIngresarPctexDemandaPyP];
GO
/***************************************************************************************************** 
Procedimiento:	fnIngresarPctexDemandaPyP 
Creado por:		Raul Bobadilla 
Fecha:			28-09-2009 
Descripcion:	Trae los pacientes definitivos y temporales  
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnIngresarPctexDemandaPyP] 
 
( 
	@iddemandapyp	bigint, 
	@idact			bigint, 
	@idconv			bigint, 
	@idbarrio		bigint 
 
) 
 
returns @tmp table 
( 
	id_demanda_pyp		bigint, 
	id_act				bigint, 
	id_pcte				bigint, 
	id_conv_dbpcte		bigint, 
	tp_pcte				nvarchar(2), 
	sexo				nvarchar(1)			 
) 
AS 
begin 
	insert into @tmp 
 
		--Pacientes temporales 
		select distinct 
					@iddemandapyp, 
					@idact, 
					null as id_pcte, 
					db.id_conv_dbpcte as id_conv_dbpcte,  
					'0' as tp_pcte, 
					db.sexo_afiliado as sexo 
			from	t_actividad_pyp act  
					inner join t_actpypxconv axc on axc.id_act = act.id_act  
						and axc.id_conv=@idconv 
					inner join t_convenios cn on axc.id_conv = cn.id_conv 
					inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
					inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
		where		act.id_act = @idact 
					and db.id_conv = @idconv  
					and db.id_barrio = @idbarrio	 
					and cn.pcte_conv = '1' 
					and cn.pyp_conv = '1' 
					and db.estado_afiliado = 'AC' 
					and it.refuerzo = '0' 
					and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
					and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
					and (	datediff(yy, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
							datediff(mm, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
							datediff(dd, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
					and db.id_conv_dbpcte  not in ( select distinct	pxd.id_conv_dbpcte  
															from	t_pctexdemanda_pyp pxd 
																	inner join t_contacto_demanda_pyp con on pxd.id_pctexdemanda_pyp = con.id_pctexdemanda_pyp 
															where	pxd.id_act = act.id_act 
																	and pxd.tp_pcte = '0' 
																	and con.id_contacto_demanda_pyp = pxd.id_contacto_demanda_pyp 
																	and con.estado = '1' 
													) 
													 
 
---FALTA PACIENTES DEFINITIVOS 
return  
end 

GO
IF OBJECT_ID('[dbo].[Modificacion_cadena]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Modificacion_cadena];
GO
--exec sptraeracompatodosEscritorio @id_adm_acomp=2111247,@acompanante=0,@tipodoc=N'TI',@numdoc=N'1031425349' 
 
/* 
Funcion calcular redondeo 
Recibe como parametros la fecha de nacimiento y la fecha actual y retorna un cadena con la edad 
Creado por: Carolina Diaz 
Fecha creacion: 25/07/2007 
Fecha modificacion: 
*/ 
CREATE FUNCTION [dbo].[Modificacion_cadena] 
( 
 
@str2 NVARCHAR(50)='' 
) 
 
	returns nvarchar(50) 
AS 
begin 
declare @conteo int 
declare @para int 
declare @str nvarchar(50)= '' 
declare @str1 nvarchar(50)='' 
 
set @conteo = 50 
set @para = 1 
while (@para<@conteo) 
begin 
set @str = (select (substring(@str2,@para,1))) 
set @str1 = @str1 + '  ' + @str 
set  @para+=1 
end 
 
return rtrim(ltrim(@str1)) 
end 

GO
IF OBJECT_ID('[dbo].[fnIngresosxCtaBancariaxFecha]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnIngresosxCtaBancariaxFecha];
GO
/***************************************************************************************************** 
Procedimiento:	fnIngresosxCtaBancariaxFecha 
Creado por:		Raul Bobadilla 
Fecha:			02-03-2009 
Descripcion:	Devuelve la sumatoria de los ingresos por cuenta bancaria y sucursal en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnIngresosxCtaBancariaxFecha] 
( 
		@idctabancaria	int, 
		@idsucursal		int = null,	 
		@fechainicial	datetime, 
		@fechafinal		datetime 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(doc.vlr_docxcta_bancaria) 
						from		t_docxcta_bancaria doc 
									inner join t_cta_bancaria cta on doc.id_cta_bancaria = cta.id_cta_bancaria 
									inner join t_sucursal_bancos suc on cta.id_sucursal_bancos = suc.id_sucursal_bancos 
							where	cta.id_cta_bancaria = @idctabancaria 
									and suc.id_sucursal_bancos = isnull(@idsucursal, suc.id_sucursal_bancos) 
									and doc.fecha_docxcta_bancaria between @fechainicial and @fechafinal 
									and doc.clase_docxcta_bancaria in ('2','3','5','10')	 
					) 
		if @valor is null  
			begin 
				set @valor = 0 
			end				 
		return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[Moneda_apalabras]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Moneda_apalabras];
GO
CREATE FUNCTION [dbo].[Moneda_apalabras] ( 
    @Input Numeric (38, 3) -- Input number with as many as 18 digits 
 
) RETURNS VARCHAR(8000) 
 
/* 
* Converts a integer number as large as 34 digits into the 
* equivalent words.  The first letter is capitalized. 
* 
* Attribution: Based on NumberToWords by Srinivas Sampath 
*        as revised by Nick Barclay 
* 
* Example: 
select dbo.udf_Num_ToWords (1234567890) + CHAR(10) 
      +  dbo.udf_Num_ToWords (0) + CHAR(10) 
      +  dbo.udf_Num_ToWords (123) + CHAR(10) 
select dbo.udf_Num_ToWords(76543210987654321098765432109876543210) 
  
DECLARE @i numeric (38,0) 
SET @i = 0 
WHILE @I <= 1000 BEGIN 
    PRINT convert (char(5), @i)  
            + convert(varchar(255), dbo.udf_Num_ToWords(@i)) 
    SET @I  = @i + 1 
END 
* 
* Published as the T-SQL UDF of the Week Vol 2 #9 2/17/03 
****************************************************************/ 
AS BEGIN 
Declare @Number Numeric(38,0) 
set @Number = @Input 
Declare @Cents as int 
set @Cents = 100*Convert(money,(@Input - convert(Numeric(38,3),@Number))) 
DECLARE @inputNumber VARCHAR(38) 
DECLARE @NumbersTable TABLE (number CHAR(2), word VARCHAR(10)) 
DECLARE @outputString VARCHAR(8000) 
DECLARE @length INT 
DECLARE @counter INT 
DECLARE @loops INT 
DECLARE @position INT 
DECLARE @chunk CHAR(3) -- for chunks of 3 numbers 
DECLARE @tensones CHAR(2) 
DECLARE @hundreds CHAR(1) 
DECLARE @tens CHAR(1) 
DECLARE @ones CHAR(1) 
 
IF @Number = 0 Return 'CERO' 
 
-- initialize the variables 
SELECT @inputNumber = CONVERT(varchar(38), @Number) 
     , @outputString = '' 
     , @counter = 1 
SELECT @length   = LEN(@inputNumber) 
     , @position = LEN(@inputNumber) - 2 
     , @loops    = LEN(@inputNumber)/3 
 
-- make sure there is an extra loop added for the remaining numbers 
IF LEN(@inputNumber) % 3 <> 0 SET @loops = @loops + 1 
 
-- insert data for the numbers and words 
INSERT INTO @NumbersTable   SELECT '00', '' 
    UNION ALL SELECT '01', 'uno'      UNION ALL SELECT '02', 'dos' 
    UNION ALL SELECT '03', 'tres'    UNION ALL SELECT '04', 'cuatro' 
    UNION ALL SELECT '05', 'cinco'     UNION ALL SELECT '06', 'seis' 
    UNION ALL SELECT '07', 'siete'    UNION ALL SELECT '08', 'ocho' 
    UNION ALL SELECT '09', 'nueve'     UNION ALL SELECT '10', 'diez' 
    UNION ALL SELECT '11', 'once'   UNION ALL SELECT '12', 'doce' 
    UNION ALL SELECT '13', 'trece' UNION ALL SELECT '14', 'catorce' 
    UNION ALL SELECT '15', 'quince'  UNION ALL SELECT '16', 'dieciséis' 
    UNION ALL SELECT '17', 'diecisiete' UNION ALL SELECT '18', 'dieciocho' 
    UNION ALL SELECT '19', 'diecinueve' UNION ALL SELECT '20', 'veinte' 
    UNION ALL SELECT '30', 'treinta'   UNION ALL SELECT '40', 'cuarenta' 
    UNION ALL SELECT '50', 'cincuenta'    UNION ALL SELECT '60', 'sesenta' 
    UNION ALL SELECT '70', 'setenta'  UNION ALL SELECT '80', 'ochenta' 
    UNION ALL SELECT '90', 'noventa'   
 
WHILE @counter <= @loops BEGIN 
 
    -- get chunks of 3 numbers at a time, padded with leading zeros 
    SET @chunk = RIGHT('000' + SUBSTRING(@inputNumber, @position, 3), 3) 
 
    IF @chunk <> '000' BEGIN 
        SELECT @tensones = SUBSTRING(@chunk, 2, 2) 
             , @hundreds = SUBSTRING(@chunk, 1, 1) 
             , @tens = SUBSTRING(@chunk, 2, 1) 
             , @ones = SUBSTRING(@chunk, 3, 1) 
 
        -- If twenty or less, use the word directly from @NumbersTable 
        IF CONVERT(INT, @tensones) <= 20 OR @Ones='0' BEGIN 
            SET @outputString = (SELECT word 
                                      FROM @NumbersTable 
                                      WHERE @tensones = number) 
                   + CASE @counter WHEN 1 THEN '' -- No name 
                       WHEN 2 THEN ' mil ' WHEN 3 THEN ' millon ' 
                       WHEN 4 THEN ' mil millones '  WHEN 5 THEN ' billones ' 
                       WHEN 6 THEN ' cuatrillón ' WHEN 7 THEN ' trillón ' 
                       WHEN 8 THEN ' sextillón '  WHEN 9 THEN ' septillón ' 
                       WHEN 10 THEN ' octillón '  WHEN 11 THEN ' nonillion ' 
                       WHEN 12 THEN ' decillón '   WHEN 13 THEN ' undecillón ' 
                       ELSE '' END 
                               + @outputString 
            END 
         ELSE BEGIN -- break down the ones and the tens separately 
 
             SET @outputString = ' ' 
                            + (SELECT word 
                                    FROM @NumbersTable 
                                    WHERE @tens + '0' = number) 
                             + '-' 
                             + (SELECT word 
                                    FROM @NumbersTable 
                                    WHERE '0'+ @ones = number) 
                   + CASE @counter WHEN 1 THEN '' -- No name 
                       WHEN 2 THEN ' mil ' WHEN 3 THEN ' millon ' 
                       WHEN 4 THEN ' mil millones '  WHEN 5 THEN ' billones ' 
                       WHEN 6 THEN ' cuatrillón ' WHEN 7 THEN ' trillón ' 
                       WHEN 8 THEN ' sextillón '  WHEN 9 THEN ' septillón ' 
                       WHEN 10 THEN ' octillón '  WHEN 11 THEN ' nonillion ' 
                       WHEN 12 THEN ' decillón '   WHEN 13 THEN ' undecillón ' 
                       ELSE '' END 
                            + @outputString 
        END 
 
        -- now get the hundreds 
        IF @hundreds <> '0' BEGIN 
            SET @outputString  = (SELECT word 
                                      FROM @NumbersTable 
                                      WHERE '0' + @hundreds = number) 
                                + ' mil ' 
                                + @outputString 
        END 
    END 
 
    SELECT @counter = @counter + 1 
         , @position = @position - 3 
 
END 
 
-- Remove any double spaces 
SET @outputString = LTRIM(RTRIM(REPLACE(@outputString, '  ', ' '))) 
SET @outputstring = UPPER(LEFT(@outputstring, 1)) + SUBSTRING(@outputstring, 2, 8000) 
 
 
RETURN UPPER(@outputString) + ' PESOS MONEDA CORRIENTE c/00Cvs'-- return the result 
END 

GO
IF OBJECT_ID('[dbo].[fnPctexDemandaPyPxEstado]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnPctexDemandaPyPxEstado];
GO
/***************************************************************************************************** 
Procedimiento:	fnPctexDemandaPyPxEstado 
Creado por:		Raul Bobadilla 
Fecha:			08-10-2009 
Descripcion:	Trae la cantidad de pacientes dependiendo del estado 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnPctexDemandaPyPxEstado] 
 
( 
	@iddemandapyp		bigint, 
	@idactividadpyp		bigint, 
	@estadodem			nvarchar(2) 
) 
 
returns bigint 
 
AS 
begin 
 
declare @pctesfinal	bigint 
 
set @pctesfinal	=(	select	distinct 
							count(pxd.id_pctexdemanda_pyp)  
					from	t_demanda_pyp dem 
							inner join t_pctexdemanda_pyp pxd on dem.id_demanda_pyp = pxd.id_demanda_pyp 
							inner join t_contacto_demanda_pyp con on pxd.id_pctexdemanda_pyp = con.id_pctexdemanda_pyp 
					where	pxd.id_contacto_demanda_pyp = con.id_contacto_demanda_pyp 
							and dem.id_demanda_pyp = @iddemandapyp 
							and pxd.id_act = @idactividadpyp 
							and con.estado = @estadodem 
				) 
 
 
return  @pctesfinal	 
 
end 

GO
IF OBJECT_ID('[dbo].[Qty_Dctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_Dctos];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Qty_Dctos] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_CTOSER	NVARCHAR(4), 
	@COD_SERV   BIGINT=NULL 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS NOT  NULL)   OR (TM.NU_FACPAC_MVTO <>  '0'))  AND 
							(TM.COD_CTO_SER_MVTO = @ID_CTOSER)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND (S.COD_SER = ISNULL(@COD_SERV,S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnPctexDemandaPyPxSexo]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnPctexDemandaPyPxSexo];
GO
/***************************************************************************************************** 
Procedimiento:	fnPctexDemandaPyPxSexo 
Creado por:		Raul Bobadilla 
Fecha:			28-09-2009 
Descripcion:	Trae los pacientes definitivos y temporales de sexo femenino 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnPctexDemandaPyPxSexo] 
 
( 
	@idact			bigint, 
	@idconv			bigint, 
	@idbarrio		bigint, 
	@genero			nvarchar(1)=null, 
	@estado			nvarchar(2) 
) 
 
returns bigint 
 
AS 
begin 
	 
declare @pctetemp	bigint 
declare @pctedef	bigint 
declare @pctesfinal	bigint 
 
					--Pacientes temporales 
set @pctetemp =(	select distinct 
						count(db.id_conv_dbpcte) 
					from	t_actividad_pyp act  
							inner join t_actpypxser axs on act.id_act = axs.id_act 
							inner join t_ser ser on axs.cod_ser = ser.cod_ser 
							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
							inner join t_actpypxconv axc on axc.id_act = act.id_act  
							inner join t_convenios cn on axc.id_conv = cn.id_conv 
							inner join t_bd_pctexconv db on  cn.id_conv = db.id_conv 
							inner join t_barrio ba on db.id_barrio = ba.id_barrio   
							inner join t_intervalo_edad_actxpyp it on act.id_act = it.id_act 
				where		act.id_act = @idact 
							and cn.id_conv = @idconv  
							and ba.id_barrio = @idbarrio 
							and ser.aplica_pyp = 1 
							and prog.estado = '1'					 
							and axs.estado = '1' 
							and grp.estado = '1' 
							and cn.pcte_conv = '1' 
							and cn.pyp_conv = '1' 
							and it.refuerzo = '0' 
							and db.estado_afiliado = 'AC' 
							and (db.tp_id_afiliado + db.num_id_afiliado) not in ( select  pc.tp_id_pcte+pc.num_id_pcte from t_pacientes pc) 
							and (act.genero_act = db.sexo_afiliado or act.genero_act = 'T') 
							and (	datediff(yy, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '1' or 
									datediff(mm, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '2' or 
									datediff(dd, db.fech_nac_afiliado,getdate()) between it.edad_inicial and it.edad_final	and it.medida_edad = '3') 
							and db.sexo_afiliado = isnull(@genero, db.sexo_afiliado ) 
							and db.id_conv_dbpcte  not in ( select distinct	pxd.id_conv_dbpcte  
																	from	t_pctexdemanda_pyp pxd 
																			inner join t_contacto_demanda_pyp con on pxd.id_pctexdemanda_pyp = con.id_pctexdemanda_pyp 
																	where	pxd.id_act = act.id_act 
																			and pxd.tp_pcte = '0' 
																			and con.id_contacto_demanda_pyp = pxd.id_contacto_demanda_pyp 
																			and con.estado = @estado 
															) 
				) 
 
set	@pctedef = 0 
-- 
--					--Pacientes definitivos 
--set	@pctedef = (	select	distinct 
--						count(pc.id_pcte)	 
--					from	t_cto_ser cto 
--							inner join t_ser ser on cto.id_ctoser = ser.id_ctoser_ser  
--							inner join t_tarxser txs on ser.cod_ser = txs.cod_ser_tarser  
--							inner join t_port_ser ps 
--							inner join t_detporser dps on ps.id_port_ser = dps.id_por_detpor  
--							inner join t_portaf_gral gral on ps.id_port_ser = gral.id_porser_portgral  
--							inner join t_convenios cn on gral.id_portgral = cn.id_porgral_conv  
--								on txs.cod_ser_tarser = dps.cod_ser_detpor  
--								and txs.id_tar_tarser = dps.id_trf_detpor  
--							inner join t_actpypxser axs on ser.cod_ser = axs.cod_ser 
--							inner join t_actividad_pyp act on axs.id_act = act.id_act 
--							inner join t_programa_pyp prog on act.id_programa_pyp = prog.id_programa_pyp 
--							inner join t_grupo_pyp grp on prog.id_grp = grp.id_grp 
--							inner join t_actpypxconv axc on axc.id_act = act.id_act  
--								and axc.id_conv=@idconv 
--							inner join t_pctexapb pxa on cn.id_conv = pxa.id_conv_pcteapb 
--							inner join t_pacientes pc on pxa.id_pcte_pcteapb = pc.id_pcte 
--							inner join t_bd_pctexconv db on pc.tp_id_pcte = db.tp_id_afiliado 
--							 	and  pc.num_id_pcte = db.num_id_afiliado  
--							inner join t_barrio ba on pc.id_barrio_pcte = ba.id_barrio   
--				where		act.id_act = @idact 
--							and cn.id_conv = @idconv  
--							and ba.id_barrio = @idbarrio 
--							and ser.id_ctoser_ser = '05' 
--							and prog.estado = '1'					 
--							and axs.estado = '1' 
--							and grp.estado = '1' 
--							and cn.pcte_conv = '1' 
--							and cn.pyp_conv = '1' 
--							and (act.genero_act = pc.sexo or act.genero_act = 'T') 
--							and (	datediff(yy, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '1' or 
--									datediff(mm, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '2' or 
--									datediff(dd, pc.fech_ncto_pcte,getdate()) between act.edad_min and act.edad_max	and act.med_edad = '3' ) 
--							and pc.sexo = isnull(@genero, pc.sexo) 
--							and pc.id_pcte not in ( select distinct	pxd.id_pcte 
--															from	t_pctexdemanda_pyp pxd 
--																	inner join t_contacto_demanda_pyp con on pxd.id_pctexdemanda_pyp = con.id_pctexdemanda_pyp 
--															where	pxd.id_act = act.id_act 
--																	and pxd.tp_pcte = '1' 
--																	and con.id_contacto_demanda_pyp = pxd.id_contacto_demanda_pyp 
--																	and con.estado = @estado 
--													) 
--					) 
 
set @pctesfinal = @pctetemp + @pctedef 
 
return @pctesfinal 
 
end 

GO
IF OBJECT_ID('[dbo].[Qty_DctosPct]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_DctosPct];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Qty_DctosPct] 
	( 
		@fechainicial		DATETIME, 
		@fechafinal			DATETIME, 
		@ID_PCTE			BIGINT, 
		@ambito				nvarchar(2), 
		@iduneg				int = null  
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT 		COUNT(*) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS NOT NULL) OR (TM.NU_FACPAC_MVTO <> '0')) 
						AND (P.ID_PCTE = @ID_PCTE) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal ) and (a.tp_aten_adm = @ambito) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))			 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnPendientesDespacho]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnPendientesDespacho];
GO
CREATE FUNCTION [dbo].[fnPendientesDespacho] (@idlinea bigint) 
returns float 
as 
begin 
declare @temp float 
set @temp  = (select  
				sum(el.CANTIDAD_ESTADO) 
				from  t_linea_orden lo 
					inner join t_estados_linea el ON lo.id_linea = el.id_linea 
				where lo.FINALIZADA=0  
					and el.id_estado = '05' 
					and lo.id_linea = @idlinea 
			) 
 
return isnull(@temp,0) 
end 

GO
IF OBJECT_ID('[dbo].[Qty_DctosUneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_DctosUneg];
GO
/*Funcion  para contar los movimientos que tienen un numero de docuemento asignado po unidad de negocio*/ 
CREATE FUNCTION [dbo].[Qty_DctosUneg] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT, 
	@COD_SER	BIGINT=NULL 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS NOT  NULL)   OR (TM.NU_FACPAC_MVTO <>  '0'))  AND 
							(TU.ID_UNEG = @ID_UNEG)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND  
							(S.COD_SER = ISNULL(@COD_SER, S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRedondeo]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRedondeo];
GO
/* 
Funcion calcular redondeo 
Recibe como parametros la fecha de nacimiento y la fecha actual y retorna un cadena con la edad 
Creado por: Carolina Diaz 
Fecha creacion: 25/07/2007 
Fecha modificacion: 
*/ 
CREATE FUNCTION [dbo].[fnRedondeo] 
( 
@vlr	float, 
@codred	inT 
) 
	returns float 
AS 
begin 
	declare @temp		int 
	declare @valor		int 
	declare @vlrFinal 	float 
	 
 
	set @valor = @vlr 
		 
        IF @codred <> 0 
		BEGIN  
        	set @temp = @valor / POWER(10,(@codred - 1)) 
        	set @vlrFinal = @temp * POWER(10,(@codred - 1)) 
		END 
        Else 
		BEGIN 
        		set @vlrFinal = @vlr 
	        END 
	return @vlrFinal 
		 
end 

GO
IF OBJECT_ID('[dbo].[Qty_Dctos_Adm]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_Dctos_Adm];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Qty_Dctos_Adm] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@COD_AMB_PROC		NVARCHAR(2) , 
	@iduneg				int = null 
) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT 		COUNT(*) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS NOT NULL) OR (TM.NU_FACPAC_MVTO <> '0')) 
						AND (AP.COD_AMB_PROC = @COD_AMB_PROC) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal ) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRequiereCIE]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRequiereCIE];
GO
-- ============================================= 
-- Author:		Juan Gabriel Muñoz LIVE IT 
-- Create date: 20 Julio de 2013 
-- Description:	Valida si una Hiistoria clinica requiere CIE, se llama desde el procedimiento spBorrarDatosTemp 
-- ============================================= 
CREATE FUNCTION [dbo].[fnRequiereCIE]  
( 
	-- Add the parameters for the function here 
	@idhistoria bigint 
) 
RETURNS BIT 
AS 
BEGIN 
	DECLARE @Requiere AS BIT 
	SET @Requiere = 1 
	IF EXISTS 
	( 
		SELECT *  
		FROM	T_HISTORIAS  
				INNER JOIN T_PLTA ON T_HISTORIAS.ID_PLTA_HTA = T_PLTA.ID_PLTA  
		WHERE	T_HISTORIAS.ID_HISTORIA = @idhistoria  
				AND ISNULL(T_PLTA.CIE_OBLIGATORIO,0)=1 
	) 
	BEGIN 
		SET @Requiere = 0 
	END 
	RETURN @Requiere 
END 

GO
IF OBJECT_ID('[dbo].[Qty_MedFacturados]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_MedFacturados];
GO
/*Funcion  para contar  los medicamentos  facturados*/ 
CREATE FUNCTION [dbo].[Qty_MedFacturados] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT = NULL, 
	@ID_MED	BIGINT 
	) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT COUNT(*) 
 
		FROM		T_UNID_NEGOC INNER JOIN 
                      			T_MVTOS INNER JOIN 
                      			T_ADMISIONES ON T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION AND T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION ON  
                      			T_UNID_NEGOC.ID_UNEG = T_ADMISIONES.ID_UNEG_ADM INNER JOIN 
                      			T_MEDICAMENTO ON T_MEDICAMENTO.ID_MED = T_MVTOS.CODSER_MVTO 
 
		WHERE    	 (T_MVTOS.TP_SER_MVTO = '2') AND (T_MEDICAMENTO.ID_MED = @ID_MED) 
				AND (T_MVTOS.NOFAC_MVTO = '4') 
 		 		AND (T_UNID_NEGOC.ID_UNEG=ISNULL(@ID_UNEG,T_UNID_NEGOC.ID_UNEG)) 
 		 		AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnReservaSalaApruebaAnestesia]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnReservaSalaApruebaAnestesia];
GO
/***************************************************************************************************** 
Nombre :		fnReservaSalaApruebaAnestesia 
Creado por:		LIVE IT - Juan G. Muñoz 
fecha:			06/05/2014 
Descripcion:	Funcion que si una reserva de sala tiene aprobacion de anestesia 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnReservaSalaApruebaAnestesia] ( 
	@ID_PRG_CX bigint 
) 
RETURNS BIT 
AS 
 
BEGIN 
	DECLARE @APRUEBA AS BIT 
	IF (SELECT COUNT(*) FROM T_LINEA_ORDEN LO INNER JOIN T_DETALLE_CX DC ON LO.ID_LINEA = DC.ID_LINEA WHERE ISNULL(APRO_ANES,0) = 1 AND DC.ID_PRG_CX = @ID_PRG_CX) > 0 
	BEGIN 
		IF (SELECT COUNT(*) FROM T_LINEA_ORDEN LO INNER JOIN T_DETALLE_CX DC ON LO.ID_LINEA = DC.ID_LINEA INNER JOIN T_APRO_ANESTE AP ON AP.ID_LINEA_ORDEN = LO.ID_LINEA WHERE ISNULL(APRO_ANES,0) = 1 AND DC.ID_PRG_CX = @ID_PRG_CX AND AP.ESTADO = '1') > 0 
		BEGIN 
			SET @APRUEBA = 1 
		END 
		ELSE 
		BEGIN 
			SET @APRUEBA = 0 
		END 
	END 
	ELSE 
	BEGIN 
		SET @APRUEBA = 1 
	END	 
	RETURN @APRUEBA 
END 

GO
IF OBJECT_ID('[dbo].[Qty_MedNoFacturados]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_MedNoFacturados];
GO
/*Funcion  para contar  los medicamentos no facturados*/ 
CREATE FUNCTION [dbo].[Qty_MedNoFacturados] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT = NULL, 
	@ID_MED	BIGINT 
	) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT COUNT(*) 
 
		FROM		T_UNID_NEGOC INNER JOIN 
                      			T_MVTOS INNER JOIN 
                      			T_ADMISIONES ON T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION AND T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION ON  
                      			T_UNID_NEGOC.ID_UNEG = T_ADMISIONES.ID_UNEG_ADM INNER JOIN 
                      			T_MEDICAMENTO ON T_MEDICAMENTO.ID_MED = T_MVTOS.CODSER_MVTO 
 
		WHERE    	 (T_MVTOS.TP_SER_MVTO = '2') AND (T_MEDICAMENTO.ID_MED = @ID_MED) 
				AND (T_MVTOS.NOFAC_MVTO <> '4') 
 		 		AND (T_UNID_NEGOC.ID_UNEG=ISNULL(@ID_UNEG,T_UNID_NEGOC.ID_UNEG)) 
 		 		AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesAllSAgrup_1er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesAllSAgrup_1er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesAllSAgrup_1er_nivel] 
/***************************************************************************************************** 
Funcion:	fnRptgIndAsistencialesAll_1er_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Agosto 30 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	--@id_dato 		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
COD_MD_MEDS int, 
FECHA_HISTORIA datetime, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int, 
VDF_VDEFXDATO int,  
VDF_VDEFXDATO_VLR NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_VDEF_VDEFXDATO INT, 
ID_HISTORIA INT, 
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
 
INSERT INTO @INDASISTENCIAL 	 
	SELECT DISTINCT  
                      dbo.T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS,T_HISTORIAS.FECHA_HISTORIA, 
			dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO, 
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		'1' 
		end) as VDF_VDEFXDATO,  
                      dbo.T_VLRDEFXDATO.VDF_VDEFXDATO as VDF_VDEFXDATO_VLR,  
			ID_VDEF_VDEFXDATO, 
			dbo.T_HISTORIAS.ID_HISTORIA, dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM         dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_BOOL ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_BOOL.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_BOOL.ID_DATO INNER JOIN 
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV INNER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO AND  
                      dbo.T_VLR_BOOL.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO AND  
                      dbo.T_VLR_BOOL.VLR_DATO = dbo.T_VLRDEFXDATO.ID_VDEF_VDEFXDATO 
	WHERE   
	(T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
	ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
	ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
	ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
	 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT  
				T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS,T_HISTORIAS.FECHA_HISTORIA, 
	                      dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO,  
				dbo.T_DATOS_PLTA.ID_TIPO_DATO,'0' as VDF_VDEFXDATO,T_VLR_NUM.VLR_DATO AS VDF_VDEFXDATO_VLR, 
				0 AS ID_VDEF_VDEFXDATO, 
				T_HISTORIAS.ID_HISTORIA, 
				dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_NUM ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_NUM.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_NUM.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV 
 
	WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
		(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
		(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
	 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
		(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
		T_DATOS_PLTA.EST_IND_DATO= 1 AND 
		T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
		--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
		T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
 
 
 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT    T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS, 
			T_HISTORIAS.FECHA_HISTORIA, 
		dbo.T_DATOS_PLTA.ID_DATO,NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,   
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		'1' 
		end) as VDF_VDEFXDATO, 
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		T_VLRDEFXDATO.VDF_VDEFXDATO 
		    end) as VDF_VDEFXDATO_VLR, 
		ID_VDEF_VDEFXDATO, 
		T_HISTORIAS.ID_HISTORIA, 
	  	dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM         dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_TEXTO ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_TEXTO.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_TEXTO.ID_DATO INNER JOIN 
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV LEFT OUTER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_VLR_TEXTO.VLR_DATO = cast(dbo.T_VLRDEFXDATO.ID_VDEF_VDEFXDATO as nvarchar(255)) AND  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO 
 
	WHERE   (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[Qty_Ser_Dctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_Ser_Dctos];
GO
/*Funcion  para contar los servicios que tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Qty_Ser_Dctos] 
	( 
	@fechainicial		DATETIME, 
	@fechafinal		DATETIME, 
	@CODSER_MVTO	BIGINT, 
	@COD_SER		BIGINT 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS NOT  NULL)   OR (TM.NU_FACPAC_MVTO <>  '0'))  AND 
							(TM.CODSER_MVTO = @CODSER_MVTO)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND  
							(S.COD_SER = ISNULL(@COD_SER, S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesAll_1er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesAll_1er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesAll_1er_nivel] 
/***************************************************************************************************** 
Funcion:	fnRptgIndAsistencialesAll_1er_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Agosto 30 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	--@id_dato 		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
COD_MD_MEDS int, 
FECHA_HISTORIA datetime, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int, 
VDF_VDEFXDATO int,  
TIP_DATO int, 
VDF_VDEFXDATO_VLR NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_VDEF_VDEFXDATO INT, 
ID_HISTORIA INT, 
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
 
INSERT INTO @INDASISTENCIAL 	 
	SELECT DISTINCT  
                      dbo.T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS,T_HISTORIAS.FECHA_HISTORIA, 
			dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO, 
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		'1' 
		end) as VDF_VDEFXDATO,  
		'0' as TIP_DATO, 
		dbo.T_VLRDEFXDATO.VDF_VDEFXDATO as VDF_VDEFXDATO_VLR,  
			ID_VDEF_VDEFXDATO, 
			dbo.T_HISTORIAS.ID_HISTORIA, dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM         dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_BOOL ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_BOOL.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_BOOL.ID_DATO INNER JOIN 
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV INNER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO AND  
                      dbo.T_VLR_BOOL.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO AND  
                      dbo.T_VLR_BOOL.VLR_DATO = dbo.T_VLRDEFXDATO.ID_VDEF_VDEFXDATO 
	WHERE   
	(T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
	ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
	ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
	ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
 
	INSERT INTO @INDASISTENCIAL  
	SELECT   
				T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS,T_HISTORIAS.FECHA_HISTORIA, 
	                      dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO,  
				dbo.T_DATOS_PLTA.ID_TIPO_DATO,'0' as VDF_VDEFXDATO, 
				'1' as TIP_DATO, 
				CAST(T_VLR_NUM.VLR_DATO AS FLOAT) AS VDF_VDEFXDATO_VLR, 
				0 AS ID_VDEF_VDEFXDATO, 
				T_HISTORIAS.ID_HISTORIA, 
				dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_NUM ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_NUM.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_NUM.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV 
 
	WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
		(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
		(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
	 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
		(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
		T_DATOS_PLTA.EST_IND_DATO= 1 AND 
		T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
		--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
		T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
 
 
 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT    T_HISTORIAS.ID_PLTA_HTA,T_HISTORIAS.COD_MD_MEDS, 
			T_HISTORIAS.FECHA_HISTORIA, 
		dbo.T_DATOS_PLTA.ID_DATO,NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,   
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		'1' 
		end) as VDF_VDEFXDATO, 
		'0' as TIP_DATO, 
		(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		T_VLRDEFXDATO.VDF_VDEFXDATO 
		    end) as VDF_VDEFXDATO_VLR, 
		ID_VDEF_VDEFXDATO, 
		T_HISTORIAS.ID_HISTORIA, 
	  	dbo.T_ADMISIONES.ID_PCTE_ADM 
	FROM         dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_TEXTO ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_TEXTO.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_TEXTO.ID_DATO INNER JOIN 
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV LEFT OUTER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_VLR_TEXTO.VLR_DATO = cast(dbo.T_VLRDEFXDATO.ID_VDEF_VDEFXDATO as nvarchar(255)) AND  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO 
 
	WHERE   (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	--T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fun_calc_edad]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fun_calc_edad];
GO
/*******************************************************************************************************************  
FUNCION MODIFICADA POR :	JUAN CARLOS REYES  
DESCRIPCION MODIFICACION:	CALCULA LA EDAD Y ADICIONA LA PALABRA AÑOS, MESES O DIAS  
*******************************************************************************************************************/
CREATE FUNCTION [dbo].[fun_calc_edad] (
	@fechncto DATETIME
	,@today DATETIME
	)
RETURNS NVARCHAR(50)
AS
BEGIN
	DECLARE @edad NVARCHAR(50) = ''
	DECLARE @dias INT

	IF @fechncto > @today
		RETURN 'Fecha inválida'

	SET @dias = DATEDIFF(DAY, @fechncto, @today)

	IF @dias < 31
		SET @edad = CONVERT(VARCHAR, @dias) + ' Días'
	ELSE IF @dias < 365
		SET @edad = CONVERT(VARCHAR, DATEDIFF(MONTH, @fechncto, @today)) + ' Meses'
	ELSE
		SET @edad = CONVERT(VARCHAR, DATEDIFF(YEAR, @fechncto, @today) - CASE 
					WHEN DATEADD(YEAR, DATEDIFF(YEAR, @fechncto, @today), @fechncto) > @today
						THEN 1
					ELSE 0
					END) + ' Años'

	RETURN @edad
END

GO
IF OBJECT_ID('[dbo].[Qty_Ser_SinDctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_Ser_SinDctos];
GO
/*Funcion  para contar los servicios que NO  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Qty_Ser_SinDctos] 
	( 
	@fechainicial		DATETIME, 
	@fechafinal		DATETIME, 
	@CODSER_MVTO	BIGINT, 
	@COD_SER		BIGINT = NULL  
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS  NULL)   OR (TM.NU_FACPAC_MVTO =  '0'))  AND 
							(TM.CODSER_MVTO = @CODSER_MVTO)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND 
							(S.COD_SER = ISNULL(@COD_SER, S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesAll_2do_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesAll_2do_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesAll_2do_nivel] 
/***************************************************************************************************** 
Procedimiento:	spRptgIndAsistencialesText_2do_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Julio 22 de 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@id_datoy 		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
ID_DATO int,  
NOMBRE_DATO nvarchar(510),  
ID_VDEF_VDEFXDATO int,  
ID_TIPO_DATO int, 
VDF_VDEFXDATO nvarchar(200),  
ID_PCTE_ADM int, 
ID_VDEF_VDEFXDATOY float 
) 
AS 
BEGIN 
IF  ltrim(rtrim(@compara))='IM'  
BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,ID_PCTE_ADM, 
		(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				CAST(VDF_VDEFXDATO_VLR AS FLOAT) >= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnIndAsisAll.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		as fnIndAsisAll  
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO) AND 
			 (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)  AND 
				CAST(VDF_VDEFXDATO_VLR AS FLOAT) >= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) 
				) 
			   ))) 
--GROUP BY ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,TIP_DATO 
END 
ELSE IF  ltrim(rtrim(@compara))='MI'  
		BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,ID_PCTE_ADM, 
		(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				VDF_VDEFXDATO_VLR <= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnIndAsisAll.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                     As fnIndAsisAll 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			  (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) AND 
			CAST(VDF_VDEFXDATO_VLR AS FLOAT) <= isnull(@vlr_dato,VDF_VDEFXDATO_VLR)  
			   )) 
 
--GROUP BY ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,TIP_DATO 
END 
ELSE IF  ltrim(rtrim(@compara))='I'  
BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,ID_PCTE_ADM, 
		(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				VDF_VDEFXDATO_VLR = isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnIndAsisAll.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      As fnIndAsisAll 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO) AND 
			  (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO) 
				AND 
			CAST(VDF_VDEFXDATO_VLR AS FLOAT) = isnull(@vlr_dato,VDF_VDEFXDATO_VLR)  
				) 
 
			   ))) 
 
--GROUP BY ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,TIP_DATO 
END 
ELSE 
BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,ID_PCTE_ADM, 
		(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
			ID_PCTE_ADM = fnIndAsisAll.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      As fnIndAsisAll 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			  (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAll_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
			   )) 
 
--GROUP BY ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,TIP_DATO 
END 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[Qty_SinDctoPcte]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_SinDctoPcte];
GO
CREATE FUNCTION [dbo].[Qty_SinDctoPcte] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@ID_PCTE			BIGINT, 
	@ambito				nvarchar(2), 
	@iduneg				int = null   
) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT 		COUNT(*) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS  NULL) OR (TM.NU_FACPAC_MVTO =  '0')) 
						AND (P.ID_PCTE = @ID_PCTE) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal )and (a.tp_aten_adm = @ambito) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))		 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesBool_1er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesBool_1er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesBool_1er_nivel] 
/***************************************************************************************************** 
Funcion:	fnRptgIndAsistencialesText_1er_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Agosto 30 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int,  
VDF_VDEFXDATO NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT  
                      T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO,NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,  
			(case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO is not null then 
		'1' 
		end) as VDF_VDEFXDATO, 
                      COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM) AS ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_BOOL ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_BOOL.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_BOOL.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV LEFT OUTER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO 
	WHERE   
	(T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_VLRDEFXDATO.VDF_VDEFXDATO=isnull(@vlr_dato,T_VLRDEFXDATO.VDF_VDEFXDATO) AND 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
GROUP BY T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,  
	 dbo.T_VLRDEFXDATO.VDF_VDEFXDATO 
	 
	 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[Qty_SinDctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_SinDctos];
GO
/*Funcion  para contar los movimientos que NO  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Qty_SinDctos] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_CTOSER	NVARCHAR(4) , 
	@COD_SER	BIGINT = NULL 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS  NULL)   OR (TM.NU_FACPAC_MVTO =  '0'))  AND 
							(TM.COD_CTO_SER_MVTO = @ID_CTOSER)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND 
							(S.COD_SER = ISNULL(@COD_SER,S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesBool_2do_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesBool_2do_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesBool_2do_nivel] 
/***************************************************************************************************** 
Procedimiento:	fnRptgIndAsistencialesBool_2do_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Julio 22 de 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb		int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_dato		int,  
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(510),  
ID_VDEF_VDEFXDATO int,  
VDF_VDEFXDATO NVARCHAR(200),  
ID_PCTE_ADM INT 
) 
 
AS 
BEGIN 
 
INSERT INTO @INDASISTENCIAL  
SELECT DISTINCT   dbo.T_DATOS_PLTA.ID_DATO,dbo.T_DATOS_PLTA.NOMBRE_DATO,T_VLRDEFXDATO.ID_VDEF_VDEFXDATO, dbo.T_VLRDEFXDATO.VDF_VDEFXDATO,COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM)  AS ID_PCTE_ADM 
 
FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_BOOL ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_BOOL.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_BOOL.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV LEFT OUTER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO AND  
	        T_VLR_BOOL.VLR_DATO = dbo.T_VLRDEFXDATO.ID_VDEF_VDEFXDATO 
WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
	ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
	ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
	ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_VLR_BOOL.ID_DATO = isnull(@id_dato,T_VLR_BOOL.ID_DATO) AND	 
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
GROUP BY dbo.T_DATOS_PLTA.ID_DATO,dbo.T_DATOS_PLTA.NOMBRE_DATO, T_VLRDEFXDATO.ID_VDEF_VDEFXDATO,dbo.T_VLRDEFXDATO.VDF_VDEFXDATO 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[Qty_SinDctosUneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_SinDctosUneg];
GO
/*Funcion  para contar los movimientos que NO  tienen un numero de documento asociado por unidad de negocio*/ 
CREATE FUNCTION [dbo].[Qty_SinDctosUneg] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT, 
	@COD_SER	BIGINT = NULL 
	) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT COUNT(*) 
			FROM				T_CTO_SER TC, T_MVTOS TM,T_SER S, 
							T_UNID_NEGOC TU, T_ADMISIONES AD 
					 
			WHERE			(TC.ID_CTOSER = TM.COD_CTO_SER_MVTO) AND  
							(TM.CODSER_MVTO = S.COD_SER) AND 
							(TU.ID_UNEG =AD.ID_UNEG_ADM) AND 
							(AD.ID_AMSION = TM.ID_ADM_MVTO) AND 
							((TM.NU_FACPAC_MVTO  IS  NULL)   OR (TM.NU_FACPAC_MVTO =  '0'))  AND 
							(TU.ID_UNEG = @ID_UNEG)AND 
							(TM.HORA_MVTO BETWEEN  @fechainicial AND @fechafinal) AND  
							(S.COD_SER = ISNULL(@COD_SER, S.COD_SER))) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesTextSAgrup_2do_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesTextSAgrup_2do_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesTextSAgrup_2do_nivel] 
/***************************************************************************************************** 
Procedimiento:	spRptgIndAsistencialesText_2do_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Julio 22 de 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@id_datoy 		int = null, 
	@id_defdato		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
COD_MD_MEDS int, 
FECHA_HISTORIA datetime, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int, 
VDF_VDEFXDATO int,  
VDF_VDEFXDATO_VLR NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_VDEF_VDEFXDATO INT, 
ID_HISTORIA INT, 
ID_PCTE_ADM INT, 
ID_VDEF_VDEFXDATOY float 
) 
AS 
BEGIN 
 
IF  ltrim(rtrim(@compara))='IM'  
BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT 		ID_PLTA_HTA, 
		COD_MD_MEDS, 
		FECHA_HISTORIA, 
		ID_DATO, 
		NOMBRE_DATO, 
		ID_TIPO_DATO, 
		VDF_VDEFXDATO,  
		VDF_VDEFXDATO_VLR,  
		ID_VDEF_VDEFXDATO, 
		ID_HISTORIA,  
		ID_PCTE_ADM, 
(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				CAST(VDF_VDEFXDATO_VLR AS FLOAT) >= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnRptgIndAsistencialesAllSAgrup_1er_nivel.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      fnRptgIndAsistencialesAllSAgrup_1er_nivel 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			 (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)  AND 
				VDF_VDEFXDATO_VLR >= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) 
				) 
			   )) 
END 
ELSE IF  ltrim(rtrim(@compara))='MI'  
		BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT 		ID_PLTA_HTA, 
		COD_MD_MEDS, 
		FECHA_HISTORIA, 
		ID_DATO, 
		NOMBRE_DATO, 
		ID_TIPO_DATO, 
		VDF_VDEFXDATO,  
		VDF_VDEFXDATO_VLR,  
		ID_VDEF_VDEFXDATO, 
		ID_HISTORIA,  
		ID_PCTE_ADM, 
(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				CAST(VDF_VDEFXDATO_VLR AS FLOAT) <= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnRptgIndAsistencialesAllSAgrup_1er_nivel.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 					) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      fnRptgIndAsistencialesAllSAgrup_1er_nivel 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			 (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)  AND 
				VDF_VDEFXDATO_VLR <= isnull(@vlr_dato,VDF_VDEFXDATO_VLR) 
				) 
			   )) 
END 
ELSE IF  ltrim(rtrim(@compara))='I'  
		BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT 		ID_PLTA_HTA, 
		COD_MD_MEDS, 
		FECHA_HISTORIA, 
		ID_DATO, 
		NOMBRE_DATO, 
		ID_TIPO_DATO, 
		VDF_VDEFXDATO,  
		VDF_VDEFXDATO_VLR,  
		ID_VDEF_VDEFXDATO, 
		ID_HISTORIA,  
		ID_PCTE_ADM, 
(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
				CAST(VDF_VDEFXDATO_VLR AS FLOAT) = isnull(@vlr_dato,VDF_VDEFXDATO_VLR) AND 
			ID_PCTE_ADM = fnRptgIndAsistencialesAllSAgrup_1er_nivel.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      fnRptgIndAsistencialesAllSAgrup_1er_nivel 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			 (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)  AND 
				VDF_VDEFXDATO_VLR = isnull(@vlr_dato,VDF_VDEFXDATO_VLR) 
				) 
			   )) 
END 
ELSE 
BEGIN 
INSERT INTO @INDASISTENCIAL  
SELECT 		ID_PLTA_HTA, 
		COD_MD_MEDS, 
		FECHA_HISTORIA, 
		ID_DATO, 
		NOMBRE_DATO, 
		ID_TIPO_DATO, 
		VDF_VDEFXDATO,  
		VDF_VDEFXDATO_VLR,  
		ID_VDEF_VDEFXDATO, 
		ID_HISTORIA,  
		ID_PCTE_ADM, 
(SELECT DISTINCT avg(cast(VDF_VDEFXDATO_VLR as float)) 
                FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		WHERE (ID_DATO = isnull(@id_dato,ID_DATO) AND 
			ID_PCTE_ADM = fnRptgIndAsistencialesAllSAgrup_1er_nivel.ID_PCTE_ADM AND 
				(ID_PCTE_ADM IN ( 
		SELECT distinct    id_pcte_adm 
                 FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
		 WHERE (ID_DATO = isnull(@id_dato,ID_DATO)) 
		)) 
			) 
			 			 
		) 
		 as ID_VDEF_VDEFXDATOY 
FROM         dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
                      fnRptgIndAsistencialesAllSAgrup_1er_nivel 
WHERE      (ID_DATO = isnull(@id_datoy,ID_DATO)) AND 
			 (ID_PCTE_ADM IN 
                          (SELECT distinct    id_pcte_adm 
                            FROM          dbo.fnRptgIndAsistencialesAllSAgrup_1er_nivel(@id_uneg, @cod_med, @id_apb, @id_sucapb, @id_conv, @id_plta, @fechainicial, @fechafinal)  
			    WHERE (ID_DATO = isnull(@id_dato,ID_DATO)   
				) 
			   )) 
END 
 
 
 
 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[Qty_SinDctos_Adm]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Qty_SinDctos_Adm];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Qty_SinDctos_Adm] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@COD_AMB_PROC		NVARCHAR(2) , 
	@iduneg				int = null 
) 
RETURNS BIGINT/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor bigint 
 
		set @valor=(SELECT 		COUNT(*) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS  NULL) OR (TM.NU_FACPAC_MVTO =  '0')) 
						AND (AP.COD_AMB_PROC = @COD_AMB_PROC) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal ) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))		 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesText_1er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesText_1er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesText_1er_nivel] 
/***************************************************************************************************** 
Funcion:	fnRptgIndAsistencialesText_1er_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Agosto 30 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int,  
VDF_VDEFXDATO NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT    T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO,NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,   
           (case  
		when T_VLRDEFXDATO.VDF_VDEFXDATO is null then 
		'0' 
		when T_VLRDEFXDATO.VDF_VDEFXDATO  is not null then 
		'1' 
		end) as VDF_VDEFXDATO, 
	   COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM) AS ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_TEXTO ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_TEXTO.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_TEXTO.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV LEFT OUTER JOIN 
                      dbo.T_VLRDEFXDATO ON dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLRDEFXDATO.ID_DATO_VDEFXDATO 
	WHERE   (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
	(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
	(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
	(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
	T_DATOS_PLTA.EST_IND_DATO= 1 AND 
	T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
	T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
	T_VLRDEFXDATO.VDF_VDEFXDATO=isnull(@vlr_dato,T_VLRDEFXDATO.VDF_VDEFXDATO)AND  
	T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
GROUP BY T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO,  
	dbo.T_VLRDEFXDATO.VDF_VDEFXDATO 
	 
	 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[sum_condctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[sum_condctos];
GO
/*Funcion  para sumar  los movimientos que  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[sum_condctos] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@tpsermvto		nvarchar(2), 
	@codser			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns real 
as 
begin 
declare @valor real 
 
if  @tpsermvto = 3  
	begin 
		set @valor=(select  
					isnull(sum(	mv.vl_tot_mvto),0) 
					from		t_cto_ser ct, 
								t_mvtos mv, 
								t_elementos ele, 
								t_unid_negoc un, 
								t_admisiones ad				 
					where		(ct.id_ctoser = mv.cod_cto_ser_mvto)  
								and (mv.codser_mvto = ELE.cd_ele) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and ((mv.nu_facpac_mvto  is not null)   or (mv.nu_facpac_mvto <> '0')) 
								and	(un.id_uneg = isnull (@iduneg,un.id_uneg)) 
								and	(mv.cod_cto_ser_mvto = isnull(@idctoser,mv.cod_cto_ser_mvto))							 
								and (ele.cd_ele = isnull(@codser, ele.cd_ele)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
								and (mv.tp_ser_mvto=3) 
					) 
 
	end 
else 
	if  @tpsermvto = 2 	 
		begin 
			set @valor=(select  
						isnull(sum(	mv.vl_tot_mvto),0) 
						from		t_cto_ser ct, 
									t_mvtos mv, 
									t_medicamento md, 
									t_unid_negoc un, 
									t_admisiones ad				 
						where		(ct.id_ctoser = mv.cod_cto_ser_mvto)  
									and (mv.codser_mvto = MD.ID_MED) 
									and	(un.id_uneg =ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and ((mv.nu_facpac_mvto  is not null)   or (mv.nu_facpac_mvto <> '0')) 
									and	(un.id_uneg = isnull (@iduneg,un.id_uneg)) 
									and	(mv.cod_cto_ser_mvto = isnull(@idctoser,mv.cod_cto_ser_mvto))							 
									and (MD.ID_MED = isnull(@codser, MD.ID_MED)) 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and (mv.tp_ser_mvto=2) 
						) 
 
		end							 
	else 
		begin	 
			set @valor=(select  
						isnull(sum(	mv.vl_tot_mvto),0) 
						from		t_cto_ser ct, 
									t_mvtos mv, 
									t_SER SER, 
									t_unid_negoc un, 
									t_admisiones ad 
						where		(ct.id_ctoser = mv.cod_cto_ser_mvto)  
									and (mv.codser_mvto = SER.cOd_SER) 
									and	(un.id_uneg =ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and ((mv.nu_facpac_mvto  is not null)   or (mv.nu_facpac_mvto <> '0')) 
									and	(un.id_uneg = isnull (@iduneg,un.id_uneg)) 
									and	(mv.cod_cto_ser_mvto = isnull(@idctoser,mv.cod_cto_ser_mvto))							 
									and (SER.cOd_SER = isnull(@codser, SER.cOd_SER)) 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and (mv.tp_ser_mvto=1) 
						) 
		end 
return @valor 
end 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesText_2do_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesText_2do_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesText_2do_nivel] 
/***************************************************************************************************** 
Procedimiento:	spRptgIndAsistencialesText_2do_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Julio 22 de 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@id_datoy 		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
ID_DATO int,  
NOMBRE_DATO nvarchar(510),  
ID_VDEF_VDEFXDATO int,  
ID_TIPO_DATO int, 
VDF_VDEFXDATO nvarchar(200),  
ID_PCTE_ADM int, 
PROMEDIO float 
) 
AS 
BEGIN 
 
INSERT INTO @INDASISTENCIAL  
SELECT ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO,COUNT(ID_PCTE_ADM) AS ID_PCTE_ADM, 
AVG(ID_VDEF_VDEFXDATOY) as PROMEDIO 
FROM         dbo.fnRptgIndAsistencialesAll_2do_nivel(@id_uneg,@cod_med,@id_apb,@id_sucapb,@id_conv,@id_plta,@id_dato,@compara,@vlr_dato,@id_datoy,@fechainicial,@fechafinal)  
		as fnIndAsisAll  
 
GROUP BY ID_PLTA_HTA, ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,ID_TIPO_DATO,VDF_VDEFXDATO 
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[sum_condctosuneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[sum_condctosuneg];
GO
/*Funcion  para sumar  los movimientos que  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[sum_condctosuneg] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@tpsermvto		nvarchar(2), 
	@codser			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns real 
as 
begin 
declare @valor real 
if  @tpsermvto = 3  
	begin 
		set @valor=(	select  
						isnull(sum(	vl_tot_mvto),0) 
						from	t_cto_ser ct, 
								t_mvtos mv, 
								t_elementos ele, 
								t_unid_negoc un, 
								t_admisiones ad 
						where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
								and (mv.codser_mvto = ele.cd_ele) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and	((mv.nu_facpac_mvto  is not  null) or (mv.nu_facpac_mvto <>  '0'))   
								and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
								and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
								and	(ele.cd_ele = isnull(@codser, ele.cd_ele)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
								and (mv.tp_ser_mvto=3) 
 
					) 
	end 
else 
	if  @tpsermvto = 2 	 
		begin 
		set @valor=(	select  
						isnull(sum(	vl_tot_mvto),0) 
						from	t_cto_ser ct, 
								t_mvtos mv, 
								t_medicamento md, 
								t_unid_negoc un, 
								t_admisiones ad 
						where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
								and (mv.codser_mvto = md.id_med) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and	((mv.nu_facpac_mvto  is not  null) or (mv.nu_facpac_mvto <>  '0'))   
								and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
								and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
								and	(md.id_med = isnull(@codser, md.id_med)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
								and (mv.tp_ser_mvto=2) 
					) 
		end							 
	else 
		begin 
			set @valor=(	select  
							isnull(sum(	vl_tot_mvto),0) 
							from	t_cto_ser ct, 
									t_mvtos mv, 
									t_ser ser, 
									t_unid_negoc un, 
									t_admisiones ad 
							where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
									and (mv.codser_mvto = ser.cod_ser) 
									and	(un.id_uneg =ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and	((mv.nu_facpac_mvto  is not  null) or (mv.nu_facpac_mvto <>  '0'))   
									and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
									and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
									and	(ser.cod_ser = isnull(@codser,ser.cod_ser)) 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and (mv.tp_ser_mvto=1) 
						) 
		end 
return @valor 
end 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistencialesText_3er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistencialesText_3er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistencialesText_3er_nivel] 
/***************************************************************************************************** 
Procedimiento:	spRptgIndAsistencialesText_2do_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Julio 22 de 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb			int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@id_datoy 		int = null, 
	@id_defdato		int = null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(510),  
ID_VDEF_VDEFXDATO int,  
ID_TIPO_DATO int,  
VDF_VDEFXDATO nvarchar(200), 
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
declare 
@promedio int, 
@vlrDef int  
 
 
IF @id_datoy is null  
set @vlrDef = @id_dato 
else 
set @vlrDef = @id_datoy 
 
 
insert into  @INDASISTENCIAL 
SELECT DISTINCT     ID_DATO, NOMBRE_DATO, ID_VDEF_VDEFXDATO,  
ID_TIPO_DATO,VDF_VDEFXDATO, 
                      ISNULL(fnRptgIndAsistencialesText_2do_nivel.ID_PCTE_ADM, 0) AS ID_PCTE_ADM 
FROM          
                      dbo.fnRptgIndAsistencialesText_2do_nivel(@id_uneg,@cod_med,@id_apb, @id_sucapb, @id_conv,@id_plta,@id_dato,@compara,@vlr_dato,@id_datoy,@fechainicial, @fechafinal)  
                      fnRptgIndAsistencialesText_2do_nivel  
 
WHERE     (fnRptgIndAsistencialesText_2do_nivel.ID_VDEF_VDEFXDATO = isnull(@id_defdato,fnRptgIndAsistencialesText_2do_nivel.ID_VDEF_VDEFXDATO))  
 
RETURN 
 
END 

GO
IF OBJECT_ID('[dbo].[CalcularDigitoVerificacion]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[CalcularDigitoVerificacion];
GO
CREATE FUNCTION dbo.CalcularDigitoVerificacion (@Numero BIGINT)
RETURNS INT
AS
BEGIN
    DECLARE @Pesos TABLE (Posicion INT, Peso INT);
    DECLARE @Resultado INT = 0;
    DECLARE @Resto INT;
    DECLARE @Digito INT;

    -- Pesos predefinidos según la posición
    INSERT INTO @Pesos VALUES
        (1, 71), (2, 67), (3, 59), (4, 53), (5, 47),
        (6, 43), (7, 41), (8, 37), (9, 29), (10, 23), 
        (11, 19), (12, 17), (13, 13);

    -- Variables auxiliares
    DECLARE @NumeroTexto NVARCHAR(13) = CAST(@Numero AS NVARCHAR(13));
    DECLARE @Longitud INT = LEN(@NumeroTexto);
    DECLARE @Indice INT = 0;

    -- Recorrer cada dígito del número
    WHILE @Indice < @Longitud
    BEGIN
        SET @Indice = @Indice + 1;
        DECLARE @DigitoActual INT = CAST(SUBSTRING(@NumeroTexto, @Indice, 1) AS INT);
        DECLARE @Peso INT = (SELECT TOP 1 Peso FROM @Pesos WHERE Posicion = (@Longitud - @Indice + 1));

        SET @Resultado = @Resultado + (@DigitoActual * @Peso);
    END

    -- Cálculo del dígito de verificación
    SET @Resto = @Resultado % 11;
    IF @Resto = 0 OR @Resto = 1
        SET @Digito = @Resto;
    ELSE
        SET @Digito = 11 - @Resto;

    RETURN @Digito;
END;

GO
IF OBJECT_ID('[dbo].[Sum_Dctos_Adm]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_Dctos_Adm];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Sum_Dctos_Adm] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@COD_AMB_PROC		NVARCHAR(2), 
	@iduneg				int = null	  
) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT 		SUM(TM.VL_TOT_MVTO) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS NOT NULL) OR (TM.NU_FACPAC_MVTO <> '0')) 
						AND (AP.COD_AMB_PROC = @COD_AMB_PROC) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))	 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgIndAsistenciales_1er_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgIndAsistenciales_1er_nivel];
GO
CREATE FUNCTION [dbo].[fnRptgIndAsistenciales_1er_nivel] 
/***************************************************************************************************** 
Funcion:	fnRptgIndAsistenciales_1er_nivel 
Creado por:	Carolina Diaz 
Fecha:			 
Modificado por:	 
Fecha Modific:	Agosto 30 2007 
descripcion:	Este reporte obtiene los documentos paciente por usuario filtrado por unidad 
				de negocio y ambito. 
******************************************************************************************************/ 
( 
	@id_uneg		int = null, 
	@cod_med		nvarchar(8) = null, 
	@id_apb		int = null, 
	@id_sucapb		int = null, 
	@id_conv		int = null, 
	@id_plta		int = null, 
	@id_dato 		int = null, 
	@compara		nchar(2)=null, 
	@vlr_dato		nvarchar(205)=null, 
	@fechainicial		datetime = null, 
	@fechafinal		datetime = null 
) 
RETURNS @INDASISTENCIAL TABLE 
( 
ID_PLTA_HTA int, 
ID_DATO int,  
NOMBRE_DATO NVARCHAR(255) collate Modern_Spanish_CI_AS,  
ID_TIPO_DATO int,  
VDF_VDEFXDATO NVARCHAR(100) collate Modern_Spanish_CI_AS,  
ID_PCTE_ADM INT 
) 
AS 
BEGIN 
 
 
 
/*IF  ltrim(rtrim(@vlr_dato))<>''  
Begin 
IF ISNUMERIC(CAST(@vlr_dato as real))=1 
BEGIN */ 
	IF  ltrim(rtrim(@compara))='>='  
	BEGIN 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT  
				T_HISTORIAS.ID_PLTA_HTA, 
	                      dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO, '0' AS VDF_VDEFXDATO,  
	                      COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM) AS ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_NUM ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_NUM.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_NUM.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV 
 
	WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
		(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
		(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
	 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
		(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
		T_DATOS_PLTA.EST_IND_DATO= 1 AND 
		T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
		T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
		T_VLR_NUM.VLR_DATO >= isnull(@vlr_dato,T_VLR_NUM.VLR_DATO) AND 
		T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
	GROUP BY T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO 
	END 
	ELSE IF  ltrim(rtrim(@compara))='<='  
	BEGIN 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT  
				T_HISTORIAS.ID_PLTA_HTA,  
	                      dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO, '0' AS VDF_VDEFXDATO,  
	                      COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM) AS ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_NUM ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_NUM.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_NUM.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV 
	WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
		(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
		(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
	 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
		(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
		T_DATOS_PLTA.EST_IND_DATO= 1 AND 
		T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
		T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
		T_VLR_NUM.VLR_DATO <= isnull(@vlr_dato,T_VLR_NUM.VLR_DATO) AND 
		T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
	GROUP BY T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO 
	END 
	ELSE 
	BEGIN 
	INSERT INTO @INDASISTENCIAL  
	SELECT DISTINCT  
	                    T_HISTORIAS.ID_PLTA_HTA, dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO, '0' AS VDF_VDEFXDATO,  
	                      COUNT(dbo.T_ADMISIONES.ID_PCTE_ADM) AS ID_PCTE_ADM 
	FROM       dbo.T_DATOS_PLTA INNER JOIN 
                      dbo.T_ADMISIONES INNER JOIN 
                      dbo.T_HISTORIAS ON dbo.T_ADMISIONES.ID_AMSION = dbo.T_HISTORIAS.ID_AMSION INNER JOIN 
                      dbo.T_VLR_NUM ON dbo.T_HISTORIAS.ID_HISTORIA = dbo.T_VLR_NUM.ID_HISTORIA ON  
                      dbo.T_DATOS_PLTA.ID_DATO = dbo.T_VLR_NUM.ID_DATO  INNER JOIN  
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE INNER JOIN 
                      dbo.T_CONVENIOS ON dbo.T_ADMISIONES.ID_CONV_ADM = dbo.T_CONVENIOS.ID_CONV 
	WHERE     (T_ADMISIONES.ID_UNEG_ADM = isnull(@id_uneg,T_ADMISIONES.ID_UNEG_ADM)) AND 
		(T_HISTORIAS.COD_MD_MEDS = isnull(@cod_med,T_HISTORIAS.COD_MD_MEDS)) AND 
		(T_ADMISIONES.ID_APB_ADM = isnull(@id_apb,T_ADMISIONES.ID_APB_ADM)) AND 
	 	(T_CONVENIOS.ID_SUCAPB_CONV = isnull(@id_sucapb,T_CONVENIOS.ID_SUCAPB_CONV)) AND 
		(ID_CONV_ADM=isnull(@id_conv,ID_CONV_ADM) OR 
		ID_CONV2_ADM=isnull(@id_conv,ID_CONV2_ADM) OR 
		ID_CONV3_ADM=isnull(@id_conv,ID_CONV3_ADM) OR 
		ID_CONV4_ADM=isnull(@id_conv,ID_CONV4_ADM)) AND 
		T_DATOS_PLTA.EST_IND_DATO= 1 AND 
		T_HISTORIAS.ID_PLTA_HTA=isnull(@id_plta,T_HISTORIAS.ID_PLTA_HTA) AND 
		T_DATOS_PLTA.ID_DATO=isnull(@id_dato,T_DATOS_PLTA.ID_DATO) AND 
		T_VLR_NUM.VLR_DATO = isnull(@vlr_dato,T_VLR_NUM.VLR_DATO) AND 
		T_HISTORIAS.FECHA_HISTORIA between @fechainicial and @fechafinal 
	GROUP BY T_HISTORIAS.ID_PLTA_HTA,dbo.T_DATOS_PLTA.ID_DATO, dbo.T_DATOS_PLTA.NOMBRE_DATO, dbo.T_DATOS_PLTA.ID_TIPO_DATO 
/*End	 
End*/ 
END 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[Sum_Dctos_Pcte]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_Dctos_Pcte];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Sum_Dctos_Pcte] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@ID_PCTE			BIGINT, 
	@ambito				nvarchar(2), 
	@iduneg				int = null    
) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT 		SUM(TM.VL_TOT_MVTO) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS NOT NULL) OR (TM.NU_FACPAC_MVTO <> '0')) 
						AND (P.ID_PCTE = @ID_PCTE) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal )and (a.tp_aten_adm = @ambito) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))		 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgLigaCancer]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgLigaCancer];
GO
CREATE FUNCTION [dbo].[fnRptgLigaCancer] 
( 
	@iduneg			int, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
RETURNS @TEMPTABLE TABLE  
( 
	ID_UNEG			INT,  
	NOM_UNEG		NVARCHAR(50), 
	ID_PCTE			BIGINT, 
	ID_EDAD			INT, 
	NOM_EDAD		NVARCHAR(10), 
	ID_DATO			bigint, 
	NOMBRE_DATO		NVARCHAR(255), 
	TOTAL_VL_DATO	INT	 
) 
 
AS 
BEGIN 
 
DECLARE @IDDATO AS NVARCHAR(1000) 
SET @IDDATO = '1004,1005,1006,920,921,922,918,1069,923,924,935,1017,1018,1019,1020,1021,1022,953,1023,1024,1025,1026,1028,1030,1031,1035,1036,1037,968,1038,1039,1040,917' 
 
--T_VLR_BOOL 
--T_VLR_ENTERO 
--T_VLR_FECHA 
--T_VLR_IMAGEN 
--T_VLR_MEMO 
--T_VLR_NUM 
--T_VLR_TEXTO 
 
 
INSERT INTO	@TEMPTABLE 
	 
	--**************************************** 
	--	TIPO T_VLR_TEXTO 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_TEXTO VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 1 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
				 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
 
UNION 
 
 
	--**************************************** 
	--	TIPO T_VLR_NUM 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_NUM VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 2 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
							 
UNION 
 
 
	--**************************************** 
	--	TIPO T_VLR_MEMO 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_MEMO VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 3 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
 
UNION 
 
	--**************************************** 
	--	TIPO T_VLR_FECHA 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_FECHA VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 5 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
 
UNION 
	 
	--**************************************** 
	--	TIPO T_VLR_FECHA 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_BOOL VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 6 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
 
UNION 
	 
	--**************************************** 
	--	TIPO T_VLR_IMAGEN 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_IMAGEN VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 7 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
 
	 
UNION 
	 
	--**************************************** 
	--	TIPO T_VLR_ENTERO 
	--**************************************** 
	SELECT	UN.ID_UNEG, 
			UN.NOM_UNEG, 
			PC.ID_PCTE,	 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
				ELSE 
					9	 
				END 		  
			) AS ID_EDAD, 
			(	 
				CASE  
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
					WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
				ELSE 
					'SIN DATO' 
				END  
			) AS NOM_EDAD, 
			VL.ID_DATO, 
			DP.NOMBRE_DATO, 
			COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	FROM	T_UNID_NEGOC UN 
			INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
			INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
			INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
			INNER JOIN T_VLR_ENTERO VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
			INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
			AND DP.ID_TIPO_DATO = 9 
			AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
	 
	GROUP BY	UN.ID_UNEG, 
				UN.NOM_UNEG, 
				PC.ID_PCTE, 
				PC.FECH_NCTO_PCTE, 
				VL.ID_DATO, 
				DP.NOMBRE_DATO 
			 
--UNION 
		 
	----**************************************** 
	----	TIPO T_VLR_MATRIZ 
	----**************************************** 
	--SELECT	UN.ID_UNEG, 
	--		UN.NOM_UNEG, 
	--		PC.ID_PCTE,	 
	--		(	 
	--			CASE  
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then 1 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then 2 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then 3 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then 4 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then 5 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then 6 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then 7 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then 8 
	--			ELSE 
	--				9	 
	--			END 		  
	--		) AS ID_EDAD, 
	--		(	 
	--			CASE  
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE())< 15 then '< 15 AÑOS' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 15 and 24  then '15-24' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 25 and 34  then '25-34' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 35 and 44  then '35-44' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 45 and 54  then '45-54' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 55 and 64  then '55-64' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) between 65 and 70  then '65-70' 
	--				WHEN dbo.fun_calc_anos(PC.FECH_NCTO_PCTE, GETDATE()) > 70 then '> 70 AÑOS' 
	--			ELSE 
	--				'SIN DATO' 
	--			END  
	--		) AS NOM_EDAD, 
	--		VL.ID_DATO, 
	--		DP.NOMBRE_DATO, 
	--		COUNT(VL.ID_DATO) AS TOTAL_VL_DATO 
					 
	--FROM	T_UNID_NEGOC UN 
	--		INNER JOIN T_ADMISIONES AD ON UN.ID_UNEG = AD.ID_UNEG_ADM 
	--		INNER JOIN T_PACIENTES PC ON AD.ID_PCTE_ADM  = PC.ID_PCTE  
	--		INNER JOIN T_HISTORIAS HC ON AD.ID_AMSION = HC.ID_AMSION  
	--		INNER JOIN T_VLR_MATRIZ VL ON VL.ID_HISTORIA = HC.ID_HISTORIA 
	--		INNER JOIN T_DATOS_PLTA DP ON DP.ID_DATO = VL.ID_DATO 
						 
	--WHERE	HC.FECHA_HISTORIA BETWEEN @fechainicial AND @fechafinal	 
	--		AND DP.ID_TIPO_DATO = 8 
	--		AND VL.ID_DATO IN (SELECT * FROM fnSplit(@IDDATO,',')) 
 
 
	--GROUP BY	UN.ID_UNEG, 
	--			UN.NOM_UNEG, 
	--			PC.ID_PCTE, 
	--			PC.FECH_NCTO_PCTE, 
	--			VL.ID_DATO, 
	--			DP.NOMBRE_DATO 
 
	--ORDER BY ID_EDAD ASC 
 
	 
	 
	 
	 
	 
	 
	 
	 
RETURN 
END 

GO
IF OBJECT_ID('[dbo].[Sum_MedFacturados]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_MedFacturados];
GO
/*Funcion  para sumar  los medicamentos  facturados*/ 
CREATE FUNCTION [dbo].[Sum_MedFacturados] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT = NULL, 
	@ID_MED	BIGINT 
	) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT SUM(T_MVTOS.VL_TOT_MVTO) 
 
		FROM		T_UNID_NEGOC INNER JOIN 
                      			T_MVTOS INNER JOIN 
                      			T_ADMISIONES ON T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION AND T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION ON  
                      			T_UNID_NEGOC.ID_UNEG = T_ADMISIONES.ID_UNEG_ADM INNER JOIN 
                      			T_MEDICAMENTO ON T_MEDICAMENTO.ID_MED = T_MVTOS.CODSER_MVTO 
 
		WHERE    	 (T_MVTOS.TP_SER_MVTO = '2') AND (T_MEDICAMENTO.ID_MED = @ID_MED) 
				AND (T_MVTOS.NOFAC_MVTO =  '4') 
 		 		AND (T_UNID_NEGOC.ID_UNEG=ISNULL(@ID_UNEG,T_UNID_NEGOC.ID_UNEG)) 
 		 		AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgServicioxPortafolioQX_5to_nivel]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgServicioxPortafolioQX_5to_nivel];
GO
--Creamos nuevamente el SP 
CREATE FUNCTION [dbo].[fnRptgServicioxPortafolioQX_5to_nivel] 
( 
@idapb int=NULL, 
@idport int=NULL, 
@idctoser nvarchar(4)=NULL, 
@idser int, 
@idgrp int, 
@idclaser int, 
@idtpqx int 
) 
	returns float 
/***************************************************************************************************** 
Function:	fnRptgServicioxPortafolioQX_5to_nivel 
Creado por:		Carolina Diaz 
Fecha:			Julio 25 de 2006 
Modificado por:	Carolina Diaz 
Fecha Modific:	Julio 25 2007 
Descripcion:	Generar el entorno de datos para el reporte de servicios por portafolio. Se modifica 
				según requerimiento 02.121.248 ya que no muestra todos los servicios. 
******************************************************************************************************/ 
as 
begin 
declare @smvl float 
declare @vlr float 
 
set @smvl = convert(float,(Select SMLVD_EMP From T_EMP)) 
 
	--Iniciamos procedimento 
set @vlr =( 
		SELECT sum(vlrcobro) from dbo.fnRptgServicioxPortafolioQX_5to_nivelT(@idapb,@idport,@idctoser,@idser,@idgrp,@idclaser,@idtpqx) 
	) 
	 
	RETURN @vlr 
end 

GO
IF OBJECT_ID('[dbo].[Sum_MedNoFacturados]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_MedNoFacturados];
GO
/*Funcion  para sumar  los medicamentos no facturados*/ 
CREATE FUNCTION [dbo].[Sum_MedNoFacturados] 
	( 
	@fechainicial	DATETIME, 
	@fechafinal	DATETIME, 
	@ID_UNEG	INT = NULL, 
	@ID_MED	BIGINT 
	) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT SUM(T_MVTOS.VL_TOT_MVTO) 
 
		FROM		T_UNID_NEGOC INNER JOIN 
                      			T_MVTOS INNER JOIN 
                      			T_ADMISIONES ON T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION AND T_MVTOS.ID_ADM_MVTO = T_ADMISIONES.ID_AMSION ON  
                      			T_UNID_NEGOC.ID_UNEG = T_ADMISIONES.ID_UNEG_ADM INNER JOIN 
                      			T_MEDICAMENTO ON T_MEDICAMENTO.ID_MED = T_MVTOS.CODSER_MVTO 
 
		WHERE    	 (T_MVTOS.TP_SER_MVTO = '2') AND (T_MEDICAMENTO.ID_MED = @ID_MED) 
				AND (T_MVTOS.NOFAC_MVTO <> '4') 
 		 		AND (T_UNID_NEGOC.ID_UNEG=ISNULL(@ID_UNEG,T_UNID_NEGOC.ID_UNEG)) 
 		 		AND (T_MVTOS.HORA_MVTO BETWEEN @fechainicial AND @fechafinal)) 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnRptgServicioxPortafolioQX_5to_nivelT]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnRptgServicioxPortafolioQX_5to_nivelT];
GO
--Creamos nuevamente el SP 
CREATE FUNCTION [dbo].[fnRptgServicioxPortafolioQX_5to_nivelT] 
( 
@idapb int=NULL, 
@idport int=NULL, 
@idctoser nvarchar(4)=NULL, 
@idser int, 
@idgrp int, 
@idclaser int, 
@idtpqx int 
) 
RETURNS @VLRCOBRO TABLE 
( 
idapb int, 
nomapb varchar(100), 
idport int, 
nomport varchar(50), 
nomtarser varchar(20), 
idctoser int, 
nomctoser varchar(50), 
codser bigint, 
nomser varchar(500), 
vlrcobro float, 
tipmod varchar(10), 
modDetp real, 
idctoliq int, 
nomctoliq varchar(50) 
) 
 
 
/***************************************************************************************************** 
Function:	fnRptgServicioxPortafolioQX_5to_nivel 
Creado por:		Carolina Diaz 
Fecha:			Julio 25 de 2006 
Modificado por:	Carolina Diaz 
Fecha Modific:	Julio 25 2007 
Descripcion:	Generar el entorno de datos para el reporte de servicios por portafolio. Se modifica 
				según requerimiento 02.121.248 ya que no muestra todos los servicios. 
******************************************************************************************************/ 
as 
begin 
declare @smvl float 
declare @vlr float 
 
set @smvl = convert(float,(Select SMLVD_EMP From T_EMP)) 
 
	--Iniciamos procedimento 
--set @vlr = 
INSERT INTO @VLRCOBRO 	SELECT  DISTINCT 	T_APB.ID_APB, T_APB.NOM_APB, T_PORTAF_GRAL.ID_PORTGRAL, T_PORTAF_GRAL.NOM_PORTGRAL,  
			T_TARSER.NOM_TARSER, T_CTO_SER.ID_CTOSER, T_CTO_SER.NOM_CTOSER,  
                      	isnull(T_SER_CLA.COD_SERCLA,T_SER.COD_SER) AS COD_SER, T_SER.NOM_SER, 
			 
			( 
 
 
				 
				CASE  
						--VALOR 
						WHEN T_QXISS.TIPO_VALOR = '1' THEN  
					 
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast (T_QXISS.VALOR_QX as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX)*(1+(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX)*(1-(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
						--valor fijo 
						WHEN T_QXISS.TIPO_VALOR = '2' THEN  
					 
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast (T_QXISS.VALOR_QX*T_TARXSER.VAL_TARSER as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*T_TARXSER.VAL_TARSER)*(1+(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*T_TARXSER.VAL_TARSER)*(1-(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
 
						--Por porcentaje 
						WHEN T_QXISS.TIPO_VALOR = '3' THEN  
					 
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast ((T_QXISS.VALOR_QX/100)*(T_TARSER.VAL_BASE_TARSER*T_TARXSER.VAL_TARSER) as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast((((T_QXISS.VALOR_QX/100)*(T_TARSER.VAL_BASE_TARSER*T_TARXSER.VAL_TARSER))*(1+(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast((((T_QXISS.VALOR_QX/100)*(T_TARSER.VAL_BASE_TARSER*T_TARXSER.VAL_TARSER))*(1-(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
						--UNIDADES 
						WHEN T_QXISS.TIPO_VALOR = '4' THEN 	 
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast (T_QXISS.VALOR_QX*T_TARSER.VAL_BASE_TARSER as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*T_TARSER.VAL_BASE_TARSER)*(1+(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*T_TARSER.VAL_BASE_TARSER)*(1-(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
						---HORAS 
						WHEN T_QXISS.TIPO_VALOR = '5' THEN  
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast (T_QXISS.VALOR_QX*0 as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*0)*(1+(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast(((T_QXISS.VALOR_QX*0)*(1-(MODI_DETPOR/100))) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
	 
						 
						WHEN T_QXISS.TIPO_VALOR = '6' THEN  
						CASE 
							WHEN TPMODI_DETPOR = 1 THEN 
								dbo.fnRedondeo(cast((T_QXISS.VALOR_QX*@smvl) as float),cast(COD_REDON_TARSER as int)) 
							WHEN TPMODI_DETPOR = 2 THEN 
								(dbo.fnRedondeo(cast((T_QXISS.VALOR_QX*@smvl) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 3 THEN 
								(dbo.fnRedondeo(cast((T_QXISS.VALOR_QX*@smvl) as float),cast(COD_REDON_TARSER as int))) 
							WHEN TPMODI_DETPOR = 4 THEN 
							dbo.fnRedondeo(cast (MODI_DETPOR as float),cast(COD_REDON_TARSER as int)) 
						END 
											 
 
				END 
				 
			) 
			 AS VLR_COBRO, 
			( 
				CASE 
					WHEN TPMODI_DETPOR = 1 THEN 'PLENA' 
					WHEN TPMODI_DETPOR = 2 THEN 'AUMENTO' 
					WHEN TPMODI_DETPOR = 3 THEN 'DESCUENTO' 
					WHEN TPMODI_DETPOR = 4 THEN 'VALOR' 
				END 
			) AS TIP_MODIFICA, 
			MODI_DETPOR, 
			ID_CTOLIQ_SOAT, 
			NOM_CTOLIQ_SOAT 
 
					 
	FROM          T_APB INNER JOIN 
                      T_SUCURSAL_APB ON T_APB.ID_APB = T_SUCURSAL_APB.ID_APB_SUC INNER JOIN 
                      T_CONVENIOS ON T_SUCURSAL_APB.ID_SUC = T_CONVENIOS.ID_SUCAPB_CONV INNER JOIN 
                      T_PORTAF_GRAL ON T_CONVENIOS.ID_PORGRAL_CONV = T_PORTAF_GRAL.ID_PORTGRAL INNER JOIN 
                      T_PORT_SER ON T_PORTAF_GRAL.ID_PORSER_PORTGRAL = T_PORT_SER.ID_PORT_SER INNER JOIN 
                      T_DETPORSER ON T_PORT_SER.ID_PORT_SER = T_DETPORSER.ID_POR_DETPOR INNER JOIN 
                      T_TARXSER ON T_DETPORSER.ID_TRF_DETPOR = T_TARXSER.ID_TAR_TARSER AND  
                      T_DETPORSER.COD_SER_DETPOR = T_TARXSER.COD_SER_TARSER INNER JOIN 
                      T_SER ON T_TARXSER.COD_SER_TARSER = T_SER.COD_SER INNER JOIN 
                      T_CTO_SER ON T_SER.ID_CTOSER_SER = T_CTO_SER.ID_CTOSER INNER JOIN 
                      T_TARSER ON T_TARXSER.ID_TAR_TARSER = T_TARSER.ID_TARSER INNER JOIN 
                      T_SER_CLA ON T_SER.COD_SER = T_SER_CLA.ID_SER_SERCLA AND  
                      T_CONVENIOS.CLASER_RIPS_CONV = T_SER_CLA.ID_CLASER_SERCLA INNER JOIN 
                      T_QXISS ON T_TARSER.ID_TARSER = T_QXISS.ID_TARSER INNER JOIN 
                      T_CTOLIQ_SOAT ON T_QXISS.ID_CTO_QX = T_CTOLIQ_SOAT.ID_CTOLIQ_SOAT 
	WHERE     (T_APB.ID_APB = ISNULL(@idapb,T_APB.ID_APB)) AND 
		  (T_PORTAF_GRAL.ID_PORTGRAL = ISNULL(@idport,T_PORTAF_GRAL.ID_PORTGRAL)) AND 
		  (T_CTO_SER.ID_CTOSER = ISNULL(@idctoser,T_CTO_SER.ID_CTOSER)) AND 
		  T_SER.ID_CTOSER_SER = '04' AND  
		(T_SER.COD_SER = isnull(@idser,T_SER.COD_SER)) AND 
		(T_QXISS.ID_TPQX = isnull(@idtpqx,T_QXISS.ID_TPQX)) AND 
		(@idgrp between T_QXISS.LI_UVR_QX and T_QXISS.LS_UVR_QX)AND 
		(T_CTOLIQ_SOAT.ID_CLA_SER) = isnull(@idclaser,T_CTOLIQ_SOAT.ID_CLA_SER) 
 
 
	 
	 
	RETURN --@vlr 
end 

GO
IF OBJECT_ID('[dbo].[Sum_Ser_Dctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_Ser_Dctos];
GO
/*Funcion  para contar los servicios que tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Sum_Ser_Dctos] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@codser			bigint = null, 
	@tpsermvto		nvarchar(2), 
	@codsermvto		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns bigint 
as 
begin 
declare @valor bigint 
 
if  @tpsermvto = 3  
	begin		 
				set @valor=(	select  
								isnull(Sum(mv.vl_tot_mvto),0)  
 
								from		t_cto_ser ct, 
											t_mvtos mv, 
											T_ELEMENTOS ELE, 
											t_unid_negoc un, 
											t_admisiones ad 
								where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
											and (mv.codser_mvto = ELE.CD_ELE) 
											and	(un.id_uneg = ad.id_uneg_adm) 
											and	(ad.id_amsion = mv.id_adm_mvto) 
											and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
											and (ELE.cd_ELE = isnull(@codser, ELE.cd_ELE)) 
											and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
											and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
											and	((mv.nu_facpac_mvto  is NOT null) or (mv.nu_facpac_mvto <> '0')) 
											and (mv.tp_ser_mvto=3) 
							) 
 
	end 
else	 
	if  @tpsermvto = 2 	 
		begin 
			set @valor=(	select  
							isnull(Sum(mv.vl_tot_mvto),0)  
 
							from		t_cto_ser ct, 
										t_mvtos mv, 
										T_MEDICAMENTO md, 
										t_unid_negoc un, 
										t_admisiones ad 
							where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
										and (mv.codser_mvto = md.id_med) 
										and	(un.id_uneg = ad.id_uneg_adm) 
										and	(ad.id_amsion = mv.id_adm_mvto) 
										and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
										and (md.id_med = isnull(@codser, md.id_med)) 
										and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
										and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
										and	((mv.nu_facpac_mvto  is NOT null) or (mv.nu_facpac_mvto <> '0')) 
										and (mv.tp_ser_mvto=2) 
				 
						) 
 
		end							 
	else 
		begin		 
			set @valor=(select  
						isnull(Sum(mv.vl_tot_mvto),0)  
 
						from		t_cto_ser ct, 
									t_mvtos mv, 
									T_ser ser, 
									t_unid_negoc un, 
									t_admisiones ad 
						where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
									and (mv.codser_mvto = ser.cod_ser) 
									and	(un.id_uneg = ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
									and (ser.cod_ser = isnull(@codser, ser.cod_ser)) 
									and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and	((mv.nu_facpac_mvto  is NOT null) or (mv.nu_facpac_mvto <> '0')) 
									and (mv.tp_ser_mvto=1) 
						) 
 
		end 
return @valor 
end 

GO
IF OBJECT_ID('[dbo].[fnrptg_ConDctosCtos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_ConDctosCtos];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los los movimientos con documento paciente por unidad de negocio y concepto de servicio 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_ConDctosCtos] 
( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') <> '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[Sum_Ser_SinDctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_Ser_SinDctos];
GO
/*Funcion  para contar los servicios que tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[Sum_Ser_SinDctos] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@codser			bigint = null, 
	@tpsermvto		nvarchar(2), 
	@codsermvto		bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns bigint 
as 
begin 
declare @valor bigint 
 
if  @tpsermvto = 3  
	begin		 
				set @valor=(	select  
								isnull(Sum(mv.vl_tot_mvto),0)  
 
								from		t_cto_ser ct, 
											t_mvtos mv, 
											T_ELEMENTOS ELE, 
											t_unid_negoc un, 
											t_admisiones ad 
								where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
											and (mv.codser_mvto = ELE.CD_ELE) 
											and	(un.id_uneg = ad.id_uneg_adm) 
											and	(ad.id_amsion = mv.id_adm_mvto) 
											and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
											and (ELE.cd_ELE = isnull(@codser, ELE.cd_ELE)) 
											and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
											and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
											and	((mv.nu_facpac_mvto  is null) or (mv.nu_facpac_mvto = '0')) 
											and (mv.tp_ser_mvto=3) 
							) 
 
	end 
else	 
	if  @tpsermvto = 2 	 
		begin 
			set @valor=(	select  
							isnull(Sum(mv.vl_tot_mvto),0)  
 
							from		t_cto_ser ct, 
										t_mvtos mv, 
										T_MEDICAMENTO md, 
										t_unid_negoc un, 
										t_admisiones ad 
							where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
										and (mv.codser_mvto = md.id_med) 
										and	(un.id_uneg = ad.id_uneg_adm) 
										and	(ad.id_amsion = mv.id_adm_mvto) 
										and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
										and (md.id_med = isnull(@codser, md.id_med)) 
										and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
										and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
										and	((mv.nu_facpac_mvto  is  null) or (mv.nu_facpac_mvto = '0')) 
										and (mv.tp_ser_mvto=2) 
				 
						) 
 
		end							 
	else 
		begin		 
			set @valor=(select  
						isnull(Sum(mv.vl_tot_mvto),0)  
 
						from		t_cto_ser ct, 
									t_mvtos mv, 
									T_ser ser, 
									t_unid_negoc un, 
									t_admisiones ad 
						where		(ct.id_ctoser = mv.cod_cto_ser_mvto) 
									and (mv.codser_mvto = ser.cod_ser) 
									and	(un.id_uneg = ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and	(un.id_uneg = isnull(@iduneg, un.id_uneg)) 
									and (ser.cod_ser = isnull(@codser, ser.cod_ser)) 
									and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser))		 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and	((mv.nu_facpac_mvto  is  null) or (mv.nu_facpac_mvto = '0')) 
									and (mv.tp_ser_mvto=1) 
						) 
 
		end 
return @valor 
end 

GO
IF OBJECT_ID('[dbo].[fnrptg_ConDctosSer]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_ConDctosSer];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los  movimientos con documento paciente por unidad de negocio,concepto de servicio y servicios 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_ConDctosSer] 
( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@codser			bigint, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
								and mv.codser_mvto = isnull(@codser, mv.codser_mvto) 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') <> '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacnoper]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacnoper];
GO
-------------------------------------------------------------                        
-- SE AJSUTA EL TAMAÑA DE LA VARIABLE @CODALTUNEG PARA QUE TOME ADECUADAMENTE                        
-- EL VALOR CONTENIDO EN LA TABLA T_UNID_NEGOC PARA EL CAMPO COD_UNEG                        
--YSIERRA 20220521  12.048.536                        
-------------------------------------------------------------                        
CREATE FUNCTION [dbo].[fn_generardetcontfacnoper]                        
(                        
 @iduneg int,                        
 @tpdocumcont nvarchar(3) = NULL,                        
 @numtpdoccont int = NULL,                        
 @consecdoccon bigint = NULL,                        
 @consecint bigint = NULL                        
)                        
                        
 RETURNS @DETALLECONTABLE TABLE                        
 (                        
  ID_UNEG INT NOT NULL, COD_DOCCONT NVARCHAR(3) NOT NULL, NUM_DOCCONT NVARCHAR(100) NOT NULL, NUM_TPDOCCONT NVARCHAR(100) NOT NULL,                        
  CUENTA_CONT NVARCHAR(20) NOT NULL, TP_IDPCTE NVARCHAR(2) NOT NULL, CDALT_SUC NVARCHAR(20) NOT NULL, IDENT_PCTE NVARCHAR(50) NOT NULL,                        
  DESCRIPCION NVARCHAR(255) NOT NULL, VALOR FLOAT NOT NULL, NATURALEZA NVARCHAR(1) NOT NULL, VLBASE INT NOT NULL,                        
  ID_CC NVARCHAR(5) NOT NULL, ID_BODEGA NVARCHAR(4) NOT NULL, CODALT_INV NVARCHAR(20) NOT NULL, CANT_INV INT NOT NULL,                        
  CODALT_DEP NVARCHAR(20) NOT NULL, CODALT_BODEGA NVARCHAR(20) NOT NULL, CODALT_UBIC NVARCHAR(3) NOT NULL,                         
  CODALT_CC NVARCHAR(20) NOT NULL, ID_AREA  NVARCHAR(5) NOT NULL, CODALT_SCC NVARCHAR(20) NOT NULL, TP_ID_TER NVARCHAR(2) NOT NULL,                        
  IDENT_TERC NVARCHAR(20) NOT NULL, TP_CON_CAR NVARCHAR(1) NOT NULL, COM_CON_CAR NVARCHAR(100) NOT NULL, NUM_CON_CAR NVARCHAR(100) NOT NULL,                        
  VCT_CONCAR NVARCHAR(100) NOT NULL, FECHA_CONT DATETIME NOT NULL, NOM_TERC_MOVCONT NVARCHAR(100) NOT NULL, CONS_INTERNO_DOC NVARCHAR(100), CARACTERIZACION_MOVCONT CHAR(1),                        
  CONCEPTO_NOM_MOVCONT INT NULL, VARIABLE_ACUM_MOVCONT DECIMAL (5,2) NULL, NROQUIN_ACUM_MOVCONT INT NULL,                        
  NUM_LOTE_MOVCONT NVARCHAR(16) NULL,FECHA_VENC_MOVCONT DATETIME NULL                        
 )                        
                        
 AS                        
 BEGIN                        
                        
 /*                        
 ESTA CONSULTA SE HACE PARA VERIFICAR LAS CUENTAS DE LOS SERVICIOS A ACREDITAR,                        
 AGRUPADAS POR CONVEPTO DE SERVICIO, DEPENDENCIA, ESPECIALIDAD Y CUENTA CONTABLE                        
 */                        
                        
 DECLARE @TPIDENTPCTE NVARCHAR(2)                        
 DECLARE @NUMIDPCTE NVARCHAR(20)                        
 DECLARE @IDSUC NVARCHAR(20)                        
 DECLARE @CODALTUNEG NVARCHAR(4)                        
 DECLARE @TPIDAPB NVARCHAR(50)                     
 DECLARE @CONCEPTOSNOOPER NVARCHAR(50)                     
 DECLARE @NITAPB NVARCHAR(13)                        
 DECLARE @FECHAVCTO DATETIME                        
 DECLARE @DIASVCTO INTEGER                        
 DECLARE @VCTO INTEGER  
 DECLARE @RecaudoCopago BIGINT  
 DECLARE @VCTODT BIGINT  
 DECLARE @IDCONV BIGINT                        
 DECLARE @NOMTER NVARCHAR(100)                 
 DECLARE @NumeroDocumentoContable INT                
  
 SET @VCTO =1   
  
  SET @RecaudoCopago = (SELECT 1 FROM dbo.T_NOTAS_RECAUDO AS nr  
            INNER JOIN dbo.T_UNID_NEGOC AS un ON nr.ID_UNEG_NOTA = un.ID_UNEG  
            INNER JOIN dbo.T_NOTREC_DOCSOP AS doc ON nr.ID_NOTA = doc.ID_NOTA  
            INNER JOIN dbo.T_CUENTASXCOBRAR AS cxc ON doc.NU_DOCSOP_NOTA = cxc.ID_CXC  
            INNER JOIN dbo.T_FACNOPERXCONCEP AS fac_cto ON cxc.COD_INT_CONT = fac_cto.NU_NOOPER  
            INNER JOIN dbo.T_CONCEPTOS_NO_OPER AS ctonoper ON fac_cto.ID_CONCEPTO = ctonoper.ID_CONCEPTO  
            WHERE cxc.CONS_CONT = @consecdoccon   
              AND ctonoper.NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%')  
  
  
    IF @RecaudoCopago <> 0   
 SET @VCTODT = @VCTO + 1  
 else  
 SET @VCTODT = @VCTO  
  
  
  
                        
 /*SE HACE LA ASIGNACION DE ACUERDO AL  TIPO DE CONSECUTIVO QUE SE ESTE ENVIANDO. TODOS LOS PARAMETROS SE DEBEN CONSULTAR POR EL CONSECUTIVO INTERNO*/                        
     SET @CONCEPTOSNOOPER = ISNULL(         
  ( SELECT        TOP (1) ctonoper.ID_CONCEPTO  
FROM            dbo.T_FACNOPERXCONCEP AS fac_cto INNER JOIN  
                         dbo.T_FAC_NOPER ON fac_cto.ID_UNEG_NOOPER = dbo.T_FAC_NOPER.ID_UNEG_NOPER AND fac_cto.NU_NOOPER = dbo.T_FAC_NOPER.NU_NOPER INNER JOIN  
                         dbo.T_UNID_NEGOC AS un ON dbo.T_FAC_NOPER.ID_UNEG_NOPER = un.ID_UNEG RIGHT OUTER JOIN  
                         dbo.T_CUENTASXCOBRAR AS cxc ON dbo.T_FAC_NOPER.NU_NOPER = cxc.COD_INT_CONT AND fac_cto.NU_NOOPER = cxc.COD_INT_CONT LEFT OUTER JOIN  
                         dbo.T_CONCEPTOS_NO_OPER AS ctonoper ON fac_cto.ID_CONCEPTO = ctonoper.ID_CONCEPTO  
WHERE        (cxc.CONS_CONT = @consecdoccon) AND (ctonoper.NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%')),0)    
    
    
    
    
      SET @NumeroDocumentoContable = ( SELECT FAC_CONSECUTIVO FROM T_FACAPBPAC_X_RECAUDO WHERE FAC_RECAUDO_CONSECUTIVO = @consecdoccon)                
 IF @tpdocumcont IS NOT NULL                        
 BEGIN                        
  SET @consecint = ( SELECT DISTINCT NU_NOPER                        
    FROM  T_FAC_NOPER               
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER                         
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER                        
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon                        
     AND TP_DOC_CONT = @tpdocumcont                        
     AND NU_DOC_CONT = @numtpdoccont                        
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg                        
    )                        
 END                        
 SET @IDCONV = 0                        
                        
 SET @DIASVCTO = (SELECT DIAS_VENCE_NOPER                        
    FROM  T_FAC_NOPER                        
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER                         
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER                        
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon                        
     AND TP_DOC_CONT = @tpdocumcont                        
     AND NU_DOC_CONT = @numtpdoccont                        
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg                        
 )                    
                        
 SET  @FECHAVCTO =   (SELECT FECHA_VENCE_NOPER                        
    FROM  T_FAC_NOPER                        
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER                         
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER                        
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon                        
     AND TP_DOC_CONT = @tpdocumcont                        
     AND NU_DOC_CONT = @numtpdoccont                        
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg                        
 )                         
                        
 SET @TPIDENTPCTE= '0'                        
                        
SET @NUMIDPCTE= '0'                        
                        
 SET @IDSUC = '0'                        
                        
 SET @CODALTUNEG = (SELECT DISTINCT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG)                        
                        
SELECT
    @TPIDAPB =
    COALESCE(
        T.TP_ID_TERCERO,
        TP.TP_ID_PCTE,
        PE.TP_ID_PERS,
        T1.TP_ID_PCTE
    )
FROM T_FAC_NOPER NOP
INNER JOIN T_FACNOPER_CONT CONT
    ON CONT.ID_UNEG_FNO_CONT = NOP.ID_UNEG_NOPER
    AND CONT.NU_FACNO_CONT = NOP.NU_NOPER

-- ===== TERCERO =====
LEFT JOIN T_TERCERO T
    ON NOP.ID_TERCERO = T.ID_TERCERO

-- ===== PACIENTE / PERSONAL =====
LEFT JOIN T_FAC_NOPER_ENTIDADES FNE
    ON NOP.NU_NOPER = FNE.NU_NOPER
    AND NOP.ID_UNEG_NOPER = FNE.ID_UNEG_NOPER

LEFT JOIN T_PACIENTES TP
    ON FNE.NUM_DOC_PACIENTE = TP.NUM_ID_PCTE
    AND FNE.TIPO_DOC_PACIENTE = TP.TP_ID_PCTE

LEFT JOIN T_PERSONAL PE
    ON FNE.NUM_DOC_PERSONAL = PE.IDENTIF_PERS
    AND FNE.TIPO_DOC_PERSONAL = PE.TP_ID_PERS

-- ===== RESPALDO CUENTAS POR COBRAR =====
LEFT JOIN T_CUENTASXCOBRAR T2
    ON T2.CONS_CONT = CONT.CONS_DOC_CONT
LEFT JOIN T_PACIENTES T1
    ON T1.ID_PCTE = T2.ID_PCTE

WHERE CONT.CONS_DOC_CONT = @consecdoccon
  AND CONT.TP_DOC_CONT = @tpdocumcont
  AND CONT.NU_DOC_CONT = @numtpdoccont
  AND NOP.ID_UNEG_NOPER = @iduneg
  AND (
        NOP.OBSERVACION_NOPER NOT LIKE '%CUOTAS MODERADORA%'
        OR @CONCEPTOSNOOPER <> 0
      );
         
                  
                    
                    
SELECT 
    @NITAPB =
    COALESCE(
        T.NUM_ID_TERCERO,
        TP.NUM_ID_PCTE,
        PE.IDENTIF_PERS,
        T1.NUM_ID_PCTE   -- respaldo por cuentas por cobrar
    )
FROM T_FAC_NOPER NOP
INNER JOIN T_FACNOPER_CONT CONT
    ON CONT.ID_UNEG_FNO_CONT = NOP.ID_UNEG_NOPER
    AND CONT.NU_FACNO_CONT = NOP.NU_NOPER

-- ===== TERCERO =====
LEFT JOIN T_TERCERO T
    ON NOP.ID_TERCERO = T.ID_TERCERO

-- ===== PACIENTE / PERSONAL (MISMA LÓGICA DEL OTRO SP) =====
LEFT JOIN T_FAC_NOPER_ENTIDADES FNE
    ON NOP.NU_NOPER = FNE.NU_NOPER
    AND NOP.ID_UNEG_NOPER = FNE.ID_UNEG_NOPER

LEFT JOIN T_PACIENTES TP
    ON FNE.NUM_DOC_PACIENTE = TP.NUM_ID_PCTE
    AND FNE.TIPO_DOC_PACIENTE = TP.TP_ID_PCTE

LEFT JOIN T_PERSONAL PE
    ON FNE.NUM_DOC_PERSONAL = PE.IDENTIF_PERS
    AND FNE.TIPO_DOC_PERSONAL = PE.TP_ID_PERS

-- ===== RESPALDO CUENTAS POR COBRAR =====
LEFT JOIN T_CUENTASXCOBRAR T2
    ON T2.CONS_CONT = CONT.CONS_DOC_CONT
LEFT JOIN T_PACIENTES T1
    ON T1.ID_PCTE = T2.ID_PCTE

WHERE CONT.CONS_DOC_CONT = @consecdoccon
  AND CONT.TP_DOC_CONT = @tpdocumcont
  AND CONT.NU_DOC_CONT = @numtpdoccont
  AND NOP.ID_UNEG_NOPER = @iduneg
  AND (
        NOP.OBSERVACION_NOPER NOT LIKE '%CUOTAS MODERADORA%'
        OR @CONCEPTOSNOOPER <> 0
      );
       
                
                         
SELECT
    @NOMTER =
    COALESCE(
        NULLIF(LTRIM(RTRIM(T.NOM_TERCERO)), ''),

        NULLIF(LTRIM(RTRIM(
            ISNULL(TP.PRI_NOM_PCTE, '') + ' ' +
            ISNULL(TP.SEG_NOM_PCTE, '') + ' ' +
            ISNULL(TP.PRI_APELL_PCTE, '') + ' ' +
            ISNULL(TP.SEG_APELL_PCTE, '')
        )), ''),

        NULLIF(LTRIM(RTRIM(
            ISNULL(PE.PRINOM_PERS, '') + ' ' +
            ISNULL(PE.SEGNOM_PERS, '') + ' ' +
            ISNULL(PE.PRIAPE_PERS, '') + ' ' +
            ISNULL(PE.SEGAPE_PERS, '')
        )), ''),

        NULLIF(LTRIM(RTRIM(
            ISNULL(T1.PRI_NOM_PCTE, '') + ' ' +
            ISNULL(T1.SEG_NOM_PCTE, '') + ' ' +
            ISNULL(T1.PRI_APELL_PCTE, '') + ' ' +
            ISNULL(T1.SEG_APELL_PCTE, '')
        )), '')
    )
FROM T_FAC_NOPER NOP
INNER JOIN T_FACNOPER_CONT CONT
    ON CONT.ID_UNEG_FNO_CONT = NOP.ID_UNEG_NOPER
    AND CONT.NU_FACNO_CONT = NOP.NU_NOPER

-- ===== TERCERO =====
LEFT JOIN T_TERCERO T
    ON NOP.ID_TERCERO = T.ID_TERCERO

-- ===== PACIENTE / PERSONAL =====
LEFT JOIN T_FAC_NOPER_ENTIDADES FNE
    ON NOP.NU_NOPER = FNE.NU_NOPER
    AND NOP.ID_UNEG_NOPER = FNE.ID_UNEG_NOPER

LEFT JOIN T_PACIENTES TP
    ON FNE.NUM_DOC_PACIENTE = TP.NUM_ID_PCTE
    AND FNE.TIPO_DOC_PACIENTE = TP.TP_ID_PCTE

LEFT JOIN T_PERSONAL PE
    ON FNE.NUM_DOC_PERSONAL = PE.IDENTIF_PERS
    AND FNE.TIPO_DOC_PERSONAL = PE.TP_ID_PERS

-- ===== RESPALDO CUENTAS POR COBRAR =====
LEFT JOIN T_CUENTASXCOBRAR T2
    ON T2.CONS_CONT = CONT.CONS_DOC_CONT
LEFT JOIN T_PACIENTES T1
    ON T1.ID_PCTE = T2.ID_PCTE

WHERE CONT.CONS_DOC_CONT = @consecdoccon
  AND CONT.TP_DOC_CONT = @tpdocumcont
  AND CONT.NU_DOC_CONT = @numtpdoccont
  AND NOP.ID_UNEG_NOPER = @iduneg
  AND (
        NOP.OBSERVACION_NOPER NOT LIKE '%CUOTAS MODERADORA%'
        OR @CONCEPTOSNOOPER <> 0
      );
      
                   
                        
 INSERT INTO @DETALLECONTABLE                        
  SELECT @iduneg ,isnull(@tpdocumcont,''),                        
   isnull(@consecdoccon,''),                         
   isnull(@numtpdoccont,''),                        
   CUENTA_CONT,                        
   @TPIDENTPCTE , @IDSUC ,  @NUMIDPCTE ,                        
   DESCRIPCION,                        
   VALOR,                         
   NATURALEZA,                        
   VLBASE,                        
   ID_CC,                     
   '' AS ID_BOD,                         
   '' AS CODALT_INV,                         
   '' AS CANT_INV,                        
   CODALT_DEP,       
   '' AS CODALT_BOD,                         
   '' AS CODALT_UBIC,                         
   @CODALTUNEG,                         
   ID_AREA,                        
   CODALT_SCC,                        
   TIPO_DOC_APB ,                         
   NIT_APB,                         
   isnull(@tpdocumcont,''),                        
   isnull(@numtpdoccont,''),                        
   isnull(@NumeroDocumentoContable,''),       
   @VCTODT,                         
   @FECHAVCTO,                      
   @NOMTER AS NOMTER,                         
   @consecint, '1', --Quiere Decir que son Ingresos                        
   0,                        
   0,                        
   0,                        
   NULL,                        
   NULL                        
  FROM fn_generardetcontfacnoperconcep(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint)                        
                        
                        
 INSERT INTO @DETALLECONTABLE                        
  SELECT @iduneg, isnull(@tpdocumcont,''),                        
   isnull(@consecdoccon,''),                         
   isnull(@numtpdoccont,''),                        
   CUENTA_CONT,                        
   @TPIDENTPCTE, @IDSUC,  @NUMIDPCTE,                        
   DESCRIPCION,                        
   VALOR,                         
   NATURALEZA,                        
   VLBASE,                        
   ID_CC,                         
   '' AS ID_BOD,                         
   '' AS CODALT_INV,                         
   '' AS CANT_INV,                        
   CODALT_DEP,                        
   '' AS CODALT_BOD,                         
   '' AS CODALT_UBIC,                         
   @CODALTUNEG,                         
   ID_AREA,                        
   CODALT_SCC,                        
   @TPIDAPB ,                         
   @NITAPB,                         
   isnull(@tpdocumcont,''),                        
   isnull(@numtpdoccont,''),                        
   isnull(@consecdoccon,''),                         
   @VCTO,                         
   @FECHAVCTO,                         
   @NOMTER AS NOMTER,                         
   @consecint, '1' ,                        
   0,                        
   0,                        
   0,                        
   NULL,                        
   NULL                        
 FROM fn_generardetcontfacnopercondb(@iduneg, @tpdocumcont, @numtpdoccont, @consecdoccon,@consecint)                        
                        
RETURN                         
END 



GO
IF OBJECT_ID('[dbo].[sum_sindctos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[sum_sindctos];
GO
/*Funcion  para sumar  los movimientos que  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[sum_sindctos] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@tpsermvto		nvarchar(2), 
	@codser			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns real 
as 
	begin 
		 
		declare @valor real 
 
		set @valor=(select sum(	mv.vl_tot_mvto) 
					from		t_cto_ser ct, 
								t_mvtos mv, 
								t_ser ser, 
								t_unid_negoc un, 
								t_admisiones ad 
					 
					where		(ct.id_ctoser = mv.cod_cto_ser_mvto)  
								and (mv.codser_mvto = ser.cod_ser) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and ((mv.nu_facpac_mvto  is  null)   or (mv.nu_facpac_mvto =  '0')) 
								and	(un.id_uneg = isnull (@iduneg,un.id_uneg)) 
								and	(mv.cod_cto_ser_mvto = isnull(@idctoser,mv.cod_cto_ser_mvto))							 
								and (ser.cod_ser = isnull(@codser, ser.cod_ser)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal)) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnrptg_ConDctosUneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_ConDctosUneg];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los los movimientos con documento paciente por unidad de negocio 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_ConDctosUneg] 
( 
	@iduneg			int = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') <> '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 
 
 
 
--execute sprptg_EstadxServPresDet 5,'01',null,'20080501 00:00:00','20080601 23:59:59' 

GO
IF OBJECT_ID('[dbo].[sum_sindctosuneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[sum_sindctosuneg];
GO
/*Funcion  para sumar  los movimientos que  tienen un numero de documento asociado*/ 
CREATE FUNCTION [dbo].[sum_sindctosuneg] 
	( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@tpsermvto		nvarchar(2), 
	@codser			bigint = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
	) 
returns real 
as 
begin 
declare @valor real 
if  @tpsermvto = 3  
	begin 
		set @valor=(	select  
						isnull(sum(	vl_tot_mvto),0) 
						from	t_cto_ser ct, 
								t_mvtos mv, 
								t_elementos ele, 
								t_unid_negoc un, 
								t_admisiones ad 
						where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
								and (mv.codser_mvto = ele.cd_ele) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and	((mv.nu_facpac_mvto  is  null) or (mv.nu_facpac_mvto = '0'))   
								and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
								and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
								and	(ele.cd_ele = isnull(@codser, ele.cd_ele)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
								and (mv.tp_ser_mvto=3) 
 
					) 
	end 
else 
	if  @tpsermvto = 2 	 
		begin 
		set @valor=(	select  
						isnull(sum(	vl_tot_mvto),0) 
						from	t_cto_ser ct, 
								t_mvtos mv, 
								t_medicamento md, 
								t_unid_negoc un, 
								t_admisiones ad 
						where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
								and (mv.codser_mvto = md.id_med) 
								and	(un.id_uneg =ad.id_uneg_adm) 
								and	(ad.id_amsion = mv.id_adm_mvto) 
								and	((mv.nu_facpac_mvto  is  null) or (mv.nu_facpac_mvto = '0'))   
								and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
								and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
								and	(md.id_med = isnull(@codser, md.id_med)) 
								and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
								and (mv.tp_ser_mvto=2) 
					) 
		end							 
	else 
		begin 
			set @valor=(	select  
							isnull(sum(	vl_tot_mvto),0) 
							from	t_cto_ser ct, 
									t_mvtos mv, 
									t_ser ser, 
									t_unid_negoc un, 
									t_admisiones ad 
							where	(ct.id_ctoser = mv.cod_cto_ser_mvto) 
									and (mv.codser_mvto = ser.cod_ser) 
									and	(un.id_uneg =ad.id_uneg_adm) 
									and	(ad.id_amsion = mv.id_adm_mvto) 
									and	((mv.nu_facpac_mvto  is  null) or (mv.nu_facpac_mvto = '0'))   
									and (un.id_uneg = isnull(@iduneg,un.id_uneg)) 
									and (ct.id_ctoser = isnull(@idctoser, ct.id_ctoser)) 
									and	(ser.cod_ser = isnull(@codser,ser.cod_ser)) 
									and	(mv.hora_mvto between  @fechainicial and @fechafinal) 
									and (mv.tp_ser_mvto=1) 
						) 
		end 
return @valor 
end 

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValBruto]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValBruto];
GO
/***************************************************************************************************** 
Funcion:		fnrptg_DocPcteValBruto 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria del valor bruto de todas los doc paciente en una unidad de negocio,  
				apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValBruto] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns float/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor float 
 
		set @valor=(	select sum(valbrut_facpac) 
 
						from 	 (	select distinct fp.nu_facpac,fp.valbrut_facpac 
 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
											inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
												and un.id_uneg = ad.id_uneg_adm 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
	 
								)as t1 
				) 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[Sum_SinDctos_Adm]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_SinDctos_Adm];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Sum_SinDctos_Adm] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@COD_AMB_PROC		NVARCHAR(2), 
	@iduneg				int = null  
) 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT 		SUM(TM.VL_TOT_MVTO) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS  NULL) OR (TM.NU_FACPAC_MVTO =  '0')) 
						AND (AP.COD_AMB_PROC = @COD_AMB_PROC) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal ) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))		 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValComis]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValComis];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de la comision de todos los doc paciente en una unidad de negocio, apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValComis] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
		set @valor=(	select sum(val_com_facpac) 
 
						from 	 (	select distinct fp.nu_facpac,fp.val_com_facpac 
 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
								)as t1 
				) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[Sum_SinDctos_Pcte]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[Sum_SinDctos_Pcte];
GO
/*Funcion  para contar los movimientos que tienen un numero de documento asociado de los pacientes admitidos*/ 
CREATE FUNCTION [dbo].[Sum_SinDctos_Pcte] 
( 
	@fechainicial		DATETIME, 
	@fechafinal			DATETIME, 
	@ID_PCTE			BIGINT, 
	@ambito				nvarchar(2), 
	@iduneg				int = null    
) 
 
RETURNS REAL/* datatype */ 
AS 
	BEGIN 
		/* sql statement ... */ 
		DECLARE @valor REAL 
 
		set @valor=(SELECT 		SUM(TM.VL_TOT_MVTO) 
				FROM		T_AMBITO_PROC  AP, T_ADMISIONES A, T_MVTOS TM, T_PACIENTES P  
 
				WHERE 	(AP.COD_AMB_PROC = A.TP_ATEN_ADM) AND (TM.ID_ADM_MVTO = A.ID_AMSION) 
						AND (A.ID_PCTE_ADM = P.ID_PCTE) AND ((TM.NU_FACPAC_MVTO IS  NULL) OR (TM.NU_FACPAC_MVTO =  '0')) 
						AND (P.ID_PCTE = @ID_PCTE) AND (A.HORAING_ADM BETWEEN @fechainicial AND @fechafinal )and (a.tp_aten_adm = @ambito) 
						and a.id_uneg_adm = isnull(@iduneg, a.id_uneg_adm))		 
							 
	RETURN @valor/* value */ 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValCopago]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValCopago];
GO
/***************************************************************************************************** 
Funcion:		fnrptg_DocPcteValCopago 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria del copago de todos los doc paciente en una unidad de negocio,  
				apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValCopago] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns float/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor float 
 
		set @valor=(	select sum(val_cop_facpac) 
 
						from 	 (	select distinct fp.nu_facpac, fp.val_cop_facpac 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
											inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
												and un.id_uneg = ad.id_uneg_adm 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
 
								)as t1 
				) 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValDescto]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValDescto];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria del descuento de todos los doc paciente en una unidad de negocio, apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValDescto] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(valdes_sub_facpac) 
 
						from 	 (	select distinct fp.nu_facpac, fp.valdes_sub_facpac 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
								)as t1 
				) 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValModer]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValModer];
GO
/***************************************************************************************************** 
Funcion:		fnrptg_DocPcteValModer 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de la cuota moderadora de todos los doc paciente en una unidad de negocio,  
				apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValModer] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns float/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor float 
 
		set @valor=(	select sum(val_cmod_facpac) 
 
						from 	 (	select distinct fp.nu_facpac, fp.val_cmod_facpac 
 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
											inner join t_unid_negoc un on un.id_uneg = fp.id_uneg_facpac 
												and un.id_uneg = ad.id_uneg_adm 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
 
								)as t1 
				) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnReversoSplit_Antecedes_CRN]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnReversoSplit_Antecedes_CRN];
GO

--=======================================================================
--FECHA:		ABRIL 20 DE 2024
--INGENIERO:	YAMIR SIERRA
--MOTIVO:		REPORTE CONSULTAS CRUZ ROJA NACIONAL CAMPOS ANTECEDENTES
--CODIGO:		
--=======================================================================
--ESTA FUNCION SOLAMENTE SIRVE PARA EL REPORTE DE PLTA CONSULTA
--PARA CRUZ ROJA NACIONAL
CREATE FUNCTION [dbo].[fnReversoSplit_Antecedes_CRN]
(
	@tipo			int,
	@dato			int,
	@ID_Historia	int,
	@ID_admision	int,
	--@ID_Plta		int,
	@ID_Dato2		int
)

RETURNS VARCHAR(MAX)

AS

BEGIN
	DECLARE @csv	varchar(max)

	DECLARE @TABLA TABLE (CAMPO1 VARCHAR(5), CAMPO2 VARCHAR(200))

	-- ANTICEDENTES PATOLOGICOS
	IF @TIPO = 1
	BEGIN
		INSERT INTO @TABLA
		VALUES (
			(SELECT	VXD.VDF_VDEFXDATO
			FROM	T_VLR_TEXTO VT
					INNER JOIN T_VLRDEFXDATO VXD ON VT.VLR_DATO = VXD.ID_VDEF_VDEFXDATO
							AND VT.ID_DATO = VXD.ID_DATO_VDEFXDATO
			WHERE	VT.ID_HISTORIA = @ID_Historia AND VT.ID_AMSION = @ID_admision AND VT.ID_DATO = @dato),
			ISNULL((SELECT	VLR_DATO FROM T_VLR_TEXTO
			WHERE	ID_AMSION = @ID_admision
					AND ID_HISTORIA = @ID_Historia
					AND ID_DATO = @ID_Dato2), ''))

		--INSERT INTO @TABLA
		--VALUES (
		--	(SELECT T_VLRDEFXDATO.VDF_VDEFXDATO
		--	FROM	T_VLR_TEXTO
		--			INNER JOIN T_VLRDEFXDATO ON T_VLR_TEXTO.ID_DATO = T_VLRDEFXDATO.ID_DATO_VDEFXDATO
		--			INNER JOIN T_PLTAS_VS_DATOS PVSD ON T_VLR_TEXTO.ID_DATO = PVSD.ID_DATO
		--					AND PVSD.ID_PLTA = @ID_Plta AND T_VLRDEFXDATO.ID_VDEF_VDEFXDATO = PVSD.VALOR_DEFECTO
		--	WHERE	T_VLR_TEXTO.ID_HISTORIA = @ID_Historia AND T_VLR_TEXTO.ID_AMSION = @ID_admision AND T_VLRDEFXDATO.ID_DATO_VDEFXDATO = @dato),
		--	(SELECT	VLR_DATO FROM T_VLR_TEXTO
		--	WHERE	ID_AMSION = @ID_admision
		--			AND ID_HISTORIA = @ID_Historia
		--			AND ID_DATO = @ID_Dato2))

		SET @csv = (SELECT CAMPO1 + ' - ' + RTRIM(CAMPO2) FROM @TABLA)
	END

	RETURN @csv
END

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValPcte]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValPcte];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			24-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria del total pcte de todos los doc paciente en una unidad de negocio, apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValPcte] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(total_pcte_facpac) 
 
						from 	 (	select distinct fp.nu_facpac, fp.total_pcte_facpac 
 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
								)as t1 
				) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnReversoSplit_CRN]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnReversoSplit_CRN];
GO

--=======================================================================
--FECHA:		FEBRERO 15 DE 2024
--INGENIERO:	YAMIR SIERRA
--MOTIVO:		REPORTE CONSULTAS CRUZ ROJA NACIONAL CAMPO EXAMEN FISICO
--CODIGO:		
--=======================================================================
--ESTA FUNCION SOLAMENTE SIRVE PARA EL REPORTE DE PLTA CONSULTA
--PARA CRUZ ROJA NACIONAL
CREATE FUNCTION [dbo].[fnReversoSplit_CRN]
(
	@dato			int,
	@ID_Historia	int
)

RETURNS VARCHAR(MAX)

AS

BEGIN
	DECLARE @csv	varchar(max)
	-- COLUMNA RECOMENDACIONES EN SALUD OCUPACIONAL
	IF @dato = 1
	BEGIN
		SELECT @csv = coalesce(@csv + ', ' + CHAR(13) + CHAR(10) , '') + RESULTADO
		FROM	(SELECT	VT.ID_DATO,
						RTRIM(DP.NOMBRE_DATO) + ' = ' + (SELECT	VDD.VDF_VDEFXDATO
														  FROM	T_VLRDEFXDATO VDD
														  WHERE	VDD.ID_DATO_VDEFXDATO = VT.ID_DATO
																AND VT.VLR_DATO = VDD.ID_VDEF_VDEFXDATO)
						AS RESULTADO
				FROM	T_VLR_TEXTO VT
						INNER JOIN T_DATOS_PLTA DP ON VT.ID_DATO = DP.ID_DATO
				WHERE	VT.ID_HISTORIA = @ID_Historia
						AND VT.ID_DATO IN (92, 811, 174, 219, 175, 177, 2)

				)TMP_PRUEBA1
		END

		RETURN @csv
END

GO
IF OBJECT_ID('[dbo].[fnrptg_DocPcteValSaldoApb]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_DocPcteValSaldoApb];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			30-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria del valor del saldo a la apb de todas los doc paciente en una unidad de negocio, apb y cto de servicio en un rangode fechas 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_DocPcteValSaldoApb] 
( 
	@iduneg			int = null, 
	@idapb			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(saldo_apb_facpac) 
 
						from 	 (	select distinct fp.nu_facpac,fp.saldo_apb_facpac 
 
									from	t_fac_pac fp  
											inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
											inner join t_sucursal_apb sc on fp.id_sucapb_facpac = sc.id_suc 
									where	fp.id_uneg_facpac = isnull(@iduneg, fp.id_uneg_facpac) 
											and	sc.id_apb_suc = isnull(@idapb, sc.id_apb_suc)  
											and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
											and	fp.fech_facpac between  @fechainicial and @fechafinal 
	 
								)as t1 
				) 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_SaldoAnteriorxIdPcte]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_SaldoAnteriorxIdPcte];
GO
/***************************************************************************************************** 
Funcion:		fnrptg_SaldoAnteriorxIdPcte 
Creado por:		Raul Bobadilla 
Fecha:			28-10-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Calcula el saldo anterior a la fecha por paciente de los recibos de caja, notas credito y documentos paciente 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_SaldoAnteriorxIdPcte] 
( 
	@iduneg			int, 
	@idpcte			bigint, 
	@fecha			datetime 
) 
 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor				real 
		declare @reciboscaja		real 
		declare	@anulrecibosacaja	real 
		declare	@notascredito		real 
		declare	@anulnotascredito	real 
		declare	@docpcte			real 
		declare	@anuldocpcte		real 
		declare	@anuldocpcte1		real 
		 
		--RECIBOS DE CAJA 
		set	@reciboscaja = 	(	--select  (sum (rf.vl_pago)* -1) 
		--						from	t_recaja re  
		--								left join t_fac_pac fa on fa.nu_facpac = re.nu_facpac_recaja  
		--									and re.id_uneg = fa.id_uneg_facpac 
		--								left join  t_facpac_cont fc on fc.id_uneg_fpa_cont = fa.id_uneg_facpac  
		--									and fc.nu_facpac_cont = fa.nu_facpac  
		--								inner join t_recaja_frmpago rf on re.id_uneg = rf.id_uneg  
		--									and re.nu_recaja = rf.nu_reca_pago  
		--								inner join t_pacientes pc on re.id_pcte = pc.id_pcte 
		--								inner join t_unid_negoc un on re.id_uneg = un.id_uneg 
		--						where  	pc.id_pcte = @idpcte 
		--								and (un.id_uneg = @iduneg) 
		--								and (re.fech_recaja < @fecha) 
		select  (sum (rf.vl_pago)* -1) 
		from	t_recaja re  
				left join T_RECAJA_DOCPCTE on re.NU_RECAJA = T_RECAJA_DOCPCTE.NU_RECAJA 
					and re.ID_UNEG = T_RECAJA_DOCPCTE.ID_UNEG_RECAJA 
				left join t_fac_pac fa on fa.nu_facpac = T_RECAJA_DOCPCTE.NU_FACPAC 
					and fa.PRE_FACPAC = T_RECAJA_DOCPCTE.PRE_FACPAC 
					and T_RECAJA_DOCPCTE.ID_UNEG_FACPAC = fa.id_uneg_facpac 
				left join  t_facpac_cont fc on fc.id_uneg_fpa_cont = fa.id_uneg_facpac  
					and fc.nu_facpac_cont = fa.nu_facpac  
				inner join t_recaja_frmpago rf on re.id_uneg = rf.id_uneg  
					and re.nu_recaja = rf.nu_reca_pago  
				inner join t_unid_negoc un on re.id_uneg = un.id_uneg 
		where  	re.id_pcte = @idpcte 
				and (un.id_uneg = @iduneg) 
				and (re.fech_recaja <=@fecha) 
							)  
 
		--ANULACION DE RECIBOS DE CAJA 
		set @anulrecibosacaja = (	select (sum(rf.vl_pago)) 
									from	t_docs_anulados dan 
											inner join	t_recaja re on dan.id_uneg = re.id_uneg  
												and dan.nu_doc_anular = re.nu_recaja 
											inner join	t_recaja_frmpago rf on re.id_uneg = rf.id_uneg  
												and re.nu_recaja = rf.nu_reca_pago 
											inner join	t_formapago fp on rf.id_frm_pago =fp.id_frmpago  
											inner join t_pacientes pc on re.id_pcte = pc.id_pcte 
											inner join t_unid_negoc un on re.id_uneg = un.id_uneg 
									where  	pc.id_pcte = @idpcte 
											and (re.num_anul_recaja<>0) 
											and (dan.tp_doc_anul='5')  
											and (un.id_uneg = @iduneg) 
											and (re.fech_anul_recaja >= @fecha) 
							) 
 
		--NOTAS CREDITO 
		set @notascredito  = (	select (sum(nf.valor)) 
								from	t_notas_recaudo nr 
										inner join  t_notrec_frmpago nf on nr.id_nota = nf.id_nota 
										inner join  t_unid_negoc un on nr.id_uneg_nota = un.id_uneg  
										inner join  t_pacientes pc on nr.id_pcte_nota = pc.id_pcte  
										inner join  t_formapago fp on nf.id_frmpago = fp.id_frmpago 
								where  	pc.id_pcte = @idpcte 
										and (un.id_uneg = @iduneg) 
										and (nr.fecha_nota <= @fecha)	 
							) 
 
		--ANULACION NOTAS CREDITO 
		set @anulnotascredito = (	select	(sum(nf.valor) * -1) 
									from	t_notas_recaudo nr 
											inner join  t_notrec_frmpago nf on nr.id_nota = nf.id_nota	 
											inner join  t_docs_anulados dan on nr.num_nota = nu_doc_anular 
												and dan.id_uneg = nr.id_uneg_nota  
											inner join  t_unid_negoc un on nr.id_uneg_nota = un.id_uneg  
											inner join  t_pacientes pc on nr.id_pcte_nota = pc.id_pcte  
											inner join  t_formapago fp on nf.id_frmpago = fp.id_frmpago 
									where  	pc.id_pcte = @idpcte 
											and (un.id_uneg = @iduneg) 
											and (nr.num_anul_nota<>0) 
											and (dan.tp_doc_anul='6')   
											and (nr.fech_anul_nota <= @fecha) 
								) 
 
		--DOCUMENTO PACIENTE 
		set @docpcte =		(	select (sum(total_pcte_facpac))  
										 
								from	(	select distinct fp.nu_facpac, fp.total_pcte_facpac	 
											from	t_fac_pac fp 
													left join t_facpac_cont fpc on fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
														and fp.nu_facpac = fpc.nu_facpac_cont  
													inner join t_unid_negoc un on fp.id_uneg_facpac = un.id_uneg 
													inner join t_mvtos mv on mv.nu_facpac_mvto = fp.pre_facpac + convert(nvarchar(15),fp.nu_facpac) 
													inner join t_admisiones ad on mv.id_adm_mvto = ad.id_amsion 
														and un.id_uneg = ad.id_uneg_adm 
													inner join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte 
											where	pc.id_pcte = @idpcte 
													and (un.id_uneg = @iduneg) 
													and isnull(fp.nu_anul_facpac, 0) = 0 
													and (fp.fech_facpac <= @fecha) 
										)as t1 
										 
							) 
 
		--DOCUMENTOS PACIENTE ANULADOS 
		set @anuldocpcte =	(	select (sum(fp.total_pcte_facpac)*-1) 
								from	t_fac_pac fp 
										left join t_facpac_cont fpc on fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
											and fp.nu_facpac = fpc.nu_facpac_cont  
										inner join t_unid_negoc un on fp.id_uneg_facpac = un.id_uneg 
										inner join  t_docs_anulados dan on  fp.id_uneg_facpac = dan.id_uneg 
											and fp.pre_facpac = dan.pre_doc_anul 
											and fp.nu_facpac = dan.nu_doc_anular 
										inner join  t_adxfac af on un.id_uneg = af.id_uneg_adxfac 
											and fp.nu_facpac = af.nu_factpac_adxfac  
											and fp.pre_facpac = af.pref_factpac_adxfac  
										inner join t_admisiones ad on af.id_admis_adxfac = ad.id_amsion 
											and af.id_uneg_adxfac = ad.id_uneg_adm 
										inner join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte 
								where  	pc.id_pcte = @idpcte 
										and (dan.tp_doc_anul = '1') 
										and (un.id_uneg = @iduneg)  
										and (fp.nu_anul_facpac <> 0) 
										and (fp.fech_anul_facpac <= @fecha) 
							) 
 
		--DOCUMENTOS PACIENTE ANULADOS 
		set @anuldocpcte1 =	(	select (sum(fp.total_pcte_facpac))  
								from	t_fac_pac fp 
										left join t_facpac_cont fpc on fp.id_uneg_facpac = fpc.id_uneg_fpa_cont 
											and fp.nu_facpac = fpc.nu_facpac_cont  
										inner join t_unid_negoc un on fp.id_uneg_facpac = un.id_uneg 
										inner join  t_docs_anulados dan on  fp.id_uneg_facpac = dan.id_uneg 
											and fp.pre_facpac = dan.pre_doc_anul 
											and fp.nu_facpac = dan.nu_doc_anular 
										inner join  t_adxfac af on un.id_uneg = af.id_uneg_adxfac 
											and fp.nu_facpac = af.nu_factpac_adxfac  
											and fp.pre_facpac = af.pref_factpac_adxfac  
										inner join t_admisiones ad on af.id_admis_adxfac = ad.id_amsion 
											and af.id_uneg_adxfac = ad.id_uneg_adm 
										inner join t_pacientes pc on ad.id_pcte_adm = pc.id_pcte 
								where  	pc.id_pcte = @idpcte 
										and (dan.tp_doc_anul = '1') 
										and (un.id_uneg = @iduneg)  
										and (fp.nu_anul_facpac <> 0) 
										and (fp.fech_facpac<= @fecha) 
							) 
 
		set @valor = ( isnull(@reciboscaja,0) + isnull(@anulrecibosacaja,0) + isnull(@notascredito,0) + isnull(@anulnotascredito,0) + isnull(@docpcte,0) + isnull(@anuldocpcte,0) + isnull(@anuldocpcte1,0)) 
 
 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_SinDctosCtos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_SinDctosCtos];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los  movimientos sin documento paciente por unidad de negocio y concepto de servicio 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_SinDctosCtos] 
( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto)	 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') = '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 

GO
IF OBJECT_ID('[dbo].[fnrptg_SinDctosSer]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_SinDctosSer];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los  movimientos sin documento paciente por unidad de negocio,concepto de servicio y servicios 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_SinDctosSer] 
( 
	@iduneg			int = null, 
	@idctoser		nvarchar(4) = null, 
	@codser			bigint, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.cod_cto_ser_mvto = isnull(@idctoser ,mv.cod_cto_ser_mvto) 
								and mv.codser_mvto = isnull(@codser, mv.codser_mvto) 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') = '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 
 
 
 
--execute sprptg_EstadxServPresDet 5,'01',null,'20080501 00:00:00','20080601 23:59:59' 

GO
IF OBJECT_ID('[dbo].[fn_generardoccontfacnoper]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardoccontfacnoper];
GO
/*****************************************************************************************************  
Nombre :  fn_generardoccontfacnoper  
Modificado por: Jully Montoya  
fecha:   08/03/2011  
Descripcion:    Se inserta el Id_usuario para la tabla t_docum_contable  
******************************************************************************************************/  
/*****************************************************************************************************  
Modificado por: Jully Montoya  
fecha:   01/12/2011  
Descripcion:    Si la variable @DVAPB es null retorna un vacio Mantis 5003   
******************************************************************************************************/  
/*encabezado contable*/  
CREATE FUNCTION [dbo].[fn_generardoccontfacnoper]  
(  
 @iduneg int,  
 @tpdocumcont nvarchar(3) = null,  
 @numtpdoccont smallint= null,  
 @consecdoccon bigint = null,  
 @consecint bigint = null  
   
)  
 RETURNS @TEMPTABLE TABLE   
 (  
  ID_UNEG INT, CD_DOC_CONT NVARCHAR(3), NU_CONT BIGINT,  
  NU_DOC_SOP SMALLINT, TP_DOC_SOP NVARCHAR(1), FECHA_CONT DATETIME,  
  TPID_APB NVARCHAR(2), NIT_APB NVARCHAR(20), DVAPB NVARCHAR(1),  
  ID_SUC_CONT INT, DEBITOS FLOAT, CREDITOS FLOAT, IND_INCORP NVARCHAR(1),  
  CODALTUNEG NVARCHAR(20), CODALTEMP NVARCHAR(4), CDERR NVARCHAR(50),  
  IND_ANUL CHAR(1), ARCHIVO CHAR(10), ERROR_ARCH CHAR(10),DES_ERROR NVARCHAR(255), ID_USUARIO NVARCHAR (20)  
 )  
 AS  
 BEGIN  
 DECLARE @IDSUC INT  
 DECLARE @CODALTUNEG NVARCHAR(20)  
 DECLARE @CODALTEMP NVARCHAR(4)  
 DECLARE @TPIDAPB NVARCHAR(2)  
 DECLARE @NITAPB NVARCHAR(13)  
 DECLARE @DVAPB NVARCHAR(1)  
  
 IF @tpdocumcont IS NOT NULL  
 BEGIN  
  SET @consecint = ( SELECT DISTINCT NU_NOPER  
    FROM  T_FAC_NOPER  
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER   
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER  
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon  
     AND TP_DOC_CONT = @tpdocumcont  
     AND NU_DOC_CONT = @numtpdoccont  
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg  
    )  
 END  
    
 SET @IDSUC = 0  
   
 SET @CODALTUNEG = (SELECT T_UNID_NEGOC.COD_UNEG FROM T_UNID_NEGOC WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG)  
  
 SET @CODALTEMP = (SELECT T_EMP.COD_ALT_EMP FROM T_EMP INNER JOIN  T_UNID_NEGOC ON T_UNID_NEGOC.ID_EMP_UNEG = T_EMP.ID_EMP WHERE T_UNID_NEGOC.ID_UNEG= @IDUNEG)  
  
  
 SET @TPIDAPB =(SELECT ISNULL(T_APB.TIPO_DOC_APB,T.TP_ID_TERCERO)  
   FROM  T_FAC_NOPER  
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER   
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER  
    LEFT JOIN T_APB ON T_APB.ID_APB = T_FAC_NOPER.APB_NOPER  
    LEFT JOIN T_TERCERO T ON T_FAC_NOPER.ID_TERCERO = T.ID_TERCERO  
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon  
     AND TP_DOC_CONT = @tpdocumcont  
     AND NU_DOC_CONT = @numtpdoccont  
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg  
    )  
  
 SET @NITAPB = (
    SELECT COALESCE(
        T_APB.NIT_APB,          
        T.NUM_ID_TERCERO,        
        FNE.NUM_DOC_PACIENTE,    
        FNE.NUM_DOC_PERSONAL     
    ) AS NIT_DOCUMENTO
    FROM T_FAC_NOPER  
    INNER JOIN T_FACNOPER_CONT 
        ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER   
        AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER  
    LEFT JOIN T_APB 
        ON T_APB.ID_APB = T_FAC_NOPER.APB_NOPER  
    LEFT JOIN T_TERCERO T 
        ON T_FAC_NOPER.ID_TERCERO = T.ID_TERCERO  
    LEFT JOIN T_FAC_NOPER_ENTIDADES FNE 
        ON T_FAC_NOPER.NU_NOPER = FNE.NU_NOPER 
        AND T_FAC_NOPER.ID_UNEG_NOPER = FNE.ID_UNEG_NOPER
    WHERE T_FACNOPER_CONT.CONS_DOC_CONT = @consecdoccon
        AND TP_DOC_CONT = @tpdocumcont 
        AND NU_DOC_CONT = @numtpdoccont  
        AND T_FAC_NOPER.ID_UNEG_NOPER = @iduneg  
)
  
 SET @DVAPB =ISNULL((SELECT T_APB.DV_APB  
   FROM  T_FAC_NOPER  
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER   
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER  
    INNER JOIN T_APB ON T_APB.ID_APB = T_FAC_NOPER.APB_NOPER  
    where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon  
     AND TP_DOC_CONT = @tpdocumcont  
     AND NU_DOC_CONT = @numtpdoccont  
     AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg),'')  
  
 INSERT INTO  @TEMPTABLE  
 SELECT @iduneg, 'FPA', isnull(@consecdoccon,''), isnull(@numtpdoccont,''), isnull(@tpdocumcont,''), T_FAC_NOPER.FECHA_NOPER,  
  @TPIDAPB, @NITAPB, @DVAPB, @IDSUC, '0', '0', '2', @CODALTUNEG, @CODALTEMP, '000', 'N', '', '','',T_FAC_NOPER.USR_NOPER  
 FROM T_FAC_NOPER  
  LEFT OUTER JOIN T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER   
  AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER  
 WHERE ISNULL(T_FACNOPER_CONT.CONS_DOC_CONT, '1') = ISNULL(@consecdoccon,isnull(T_FACNOPER_CONT.CONS_DOC_CONT, '1'))  
  AND ISNULL(TP_DOC_CONT,'1')= ISNULL(@tpdocumcont, ISNULL(TP_DOC_CONT,'1'))    
  AND ISNULL(NU_DOC_CONT,'1') = ISNULL(@numtpdoccont,ISNULL(NU_DOC_CONT,'1') )      
  AND T_FAC_NOPER.NU_NOPER = ISNULL(@consecint, T_FAC_NOPER.NU_NOPER )  
  AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg  
 RETURN  
END  
  
  
GO
IF OBJECT_ID('[dbo].[fnrptg_SinDctosUneg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnrptg_SinDctosUneg];
GO
/***************************************************************************************************** 
Procedimiento:	 
Creado por:		Raul Bobadilla 
Fecha:			06-09-2008 
Modificado por:	 
Fecha Modific:   
Descripcion:	Retorna la sumatoria de todas los  movimientos sin documento paciente por unidad de negocio 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnrptg_SinDctosUneg] 
( 
	@iduneg			int = null, 
	@fechainicial	datetime, 
	@fechafinal		datetime 
) 
returns real/* datatype */ 
as 
	begin 
		/* sql statement ... */ 
		declare @valor real 
 
		set @valor=(	select sum(	vl_tot_mvto) 
 
						from	t_mvtos mv 
								inner join t_admisiones ad  on ad.id_amsion = mv.id_adm_mvto 
						where	ad.id_uneg_adm = isnull(@iduneg,ad.id_uneg_adm) 
								and mv.tp_ser_mvto ='1' 
								and isnull(mv.nu_facpac_mvto,'0') = '0' 
								and	mv.hora_mvto between  @fechainicial and @fechafinal) 
								 
	RETURN @valor 
	END 
 
 
 
--execute sprptg_EstadxServPresDet 5,'01',null,'20080501 00:00:00','20080601 23:59:59' 

GO
IF OBJECT_ID('[dbo].[fnSaldoxCtaBancaria]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnSaldoxCtaBancaria];
GO
/***************************************************************************************************** 
Procedimiento:	fnSaldoxCtaBancaria 
Creado por:		Raul Bobadilla 
Fecha:			02-03-2009 
Descripcion:	Devuelve el saldo por cuenta bancaria 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnSaldoxCtaBancaria] 
( 
		@idctabancaria	int 
) 
 
returns real 
 
as 
	begin 
 
		declare @valor real 
 
		set @valor=(	select 		sum(acum.sumatoria_ingresos) - sum(acum.sumatoria_egresos)  
						from		t_acumxcta_bancaria acum 
	 
							where	acum.id_cta_bancaria = @idctabancaria 
					) 
							 
	return @valor 
	end 

GO
IF OBJECT_ID('[dbo].[fnSeparar]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnSeparar];
GO
-- ============================================= 
-- Author:		Gustavo R. Montero 
-- Create date: 08/04/2011 
-- Description:	funciÃ³n que devuelve los parÃ¡metros concatenados por un delimitadorm como resultado de 
--              una consulta.  uso: select Variables from fnSeparar('a,b,c',',') 
-- ============================================= 
CREATE FUNCTION [dbo].[fnSeparar] (@text text, @delimitor nchar(1)) 
RETURNS 
@table TABLE 
( 
    [Index] int Identity(0,1), 
    [Variables] varchar(11) 
) 
AS 
  
BEGIN 
    declare @current varchar(11) 
    declare @endIndex int 
    declare @textlength int 
    declare @startIndex int 
    set @startIndex = 0 
    if(@text is not null) 
    begin 
        set @textLength = datalength(@text) 
        while(1=1) 
        begin 
            set @endIndex = charindex(@delimitor, @text, @startIndex) 
            if(@endIndex != 0) 
            begin 
				set @current = substring(@text,@startIndex, @endIndex - @startIndex) 
                Insert Into @table ([Variables]) values(@current) 
                set @startIndex = @endIndex + 1    
            end 
            else 
            begin 
                set @current = substring(@text, @startIndex, datalength(@text)-@startIndex+1) 
                Insert Into @table ([Variables]) values(@current) 
                break 
            end 
        end 
    end 
    return 
END 

GO
IF OBJECT_ID('[dbo].[fnSplit]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnSplit];
GO
CREATE FUNCTION [dbo].[fnSplit] 
/************************************** 
DOWNLOADED FROM http://www.devx.com/tips/Tip/20009 
*****************************************/ 
( 
 @String varchar(8000), 
 @Delimiter nvarchar (10) 
 ) 
returns @ValueTable table ([Value] varchar(8000)) 
begin 
 declare @NextString varchar(8000) 
 declare @Pos int 
 declare @NextPos int 
 declare @CommaCheck nvarchar(1) 
  
 --Initialize 
 set @NextString = '' 
 set @CommaCheck = right(@String,1)  
  
 --Check for trailing Comma, if not exists, INSERT 
 --if (@CommaCheck <> @Delimiter ) 
 set @String = @String + @Delimiter 
  
 --Get position of first Comma 
 set @Pos = charindex(@Delimiter,@String) 
 set @NextPos = 1 
  
 --Loop while there is still a comma in the String of levels 
 while (@pos <>  0)   
 begin 
  set @NextString = substring(@String,1,@Pos - 1) 
  
  insert into @ValueTable ( [Value]) Values (@NextString) 
  
  set @String = substring(@String,@pos +1,len(@String)) 
   
  set @NextPos = @Pos 
  set @pos  = charindex(@Delimiter,@String) 
 end 
  
 return 
end 

GO
IF OBJECT_ID('[dbo].[fnSumAcumCxCxGlosa]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnSumAcumCxCxGlosa];
GO
/***************************************************************************************************** 
Procedimiento:	fnSumAcumCxCxGlosa 
Creado por:		Raul Bobadilla 
Fecha:			10-03-2010 
Descripcion:	Trae la sumatoria de los valores glosados de cxc relacionadas a un identificador de cuenta por cobrar 
******************************************************************************************************/ 
/***************************************************************************************************** 
Procedimiento:	fnSumAcumCxCxGlosa 
Creado por:		José Sepulveda 
Fecha:			03-11-2015 
Descripcion:	Se verifica el valor aceptado de la glosa y se resta en el return 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnSumAcumCxCxGlosa] 
 
( 
	@idcxc		int 
) 
 
returns int 
 
AS 
begin 
 
declare @sumcxc	int 
declare @sumclascxc	int 
 
set @sumclascxc	=(		isnull((	select	distinct 
									sum(gcla.VALOR_ACEPTADO) as sum_valor_glosa 
							from	t_glosa_cxc gc 
									inner join t_glosa_recepcion rec on gc.id_glosa_recepcion = rec.id_glosa_recepcion  
									inner join t_histo_glosa_recepcion hrec on rec.id_glosa_recepcion = hrec.id_glosa_recepcion  
									inner join t_histo_glosa_cxc hcxc on gc.id_glosa_cxc = hcxc.id_glosa_cxc  
									inner join T_GLOSA_CXC_MVTO gmvto on gc.id_glosa_cxc = gmvto.ID_GLOSA_CXC  
									inner join T_GLOSA_CXC_CLASIFICAR gcla on gmvto.ID_GLOSA_CXC_MVTO = gcla.ID_GLOSA_CXC_MVTO  
							where	gc.id_histo_glosa_cxc = hcxc.id_histo_glosa_cxc  
									and rec.id_histo_glosa_recepcion = hrec.id_histo_glosa_recepcion  
									and hcxc.estado <> '2' 
									and gc.id_cxc = @idcxc),0) 
				) 
 
--set @sumcxc	=(		isnull((	select	distinct 
--									sum(gc.valor_glosa) as sum_valor_glosa 
--							from	t_glosa_cxc gc 
--									inner join t_glosa_recepcion rec on gc.id_glosa_recepcion = rec.id_glosa_recepcion  
--									inner join t_histo_glosa_recepcion hrec on rec.id_glosa_recepcion = hrec.id_glosa_recepcion  
--									inner join t_histo_glosa_cxc hcxc on gc.id_glosa_cxc = hcxc.id_glosa_cxc  
--							where	gc.id_histo_glosa_cxc = hcxc.id_histo_glosa_cxc  
--									and rec.id_histo_glosa_recepcion = hrec.id_histo_glosa_recepcion  
--									and hcxc.estado <> '2' 
--									and gc.id_cxc = @idcxc),0) 
--				) 
 
		--DECLARE @SUMDEBITNOTE INT = (SELECT SUM(VLR_DOCCXC) FROM T_DOCS_CXC  
		--WHERE ID_CXC = @idcxc AND TIPO_DOCCXC IN (7,11)) 
 
		--return  @sumclascxc - @SUMDEBITNOTE 
		--end  
DECLARE @SUMDEBITNOTE INT = (SELECT SUM(VLR_DOCCXC) FROM T_DOCS_CXC    
WHERE ID_CXC = @idcxc AND TIPO_DOCCXC IN (7,11))   
 
IF @SUMDEBITNOTE is null  
BEGIN 
 SET @SUMDEBITNOTE = 0 
END 
 
return  @sumclascxc - @SUMDEBITNOTE   
end 

GO
IF OBJECT_ID('[dbo].[fnSumVlrGlosaCxCxIdGlosaRecepcionxEstado]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnSumVlrGlosaCxCxIdGlosaRecepcionxEstado];
GO
/***************************************************************************************************** 
Procedimiento:	fnSumVlrGlosaCxCxIdGlosaRecepcionxEstado 
Creado por:		Raul Bobadilla 
Fecha:			10-03-2010 
Descripcion:	Trae la sumatoria de los valores glosados de cxc relacionadas a un consecutivo de recepcion de glosa 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnSumVlrGlosaCxCxIdGlosaRecepcionxEstado] 
 
( 
	@idglosarecepcion		bigint, 
	@estadorec				nvarchar(2), 
	@estadocxc				nvarchar(2) 
) 
 
returns int 
 
AS 
begin 
 
declare @sumcxc	int 
 
set @sumcxc	=(		isnull((	select	distinct 
									sum(gc.valor_glosa) as sum_valor_glosa 
							from	t_glosa_cxc gc 
									inner join t_glosa_recepcion rec on gc.id_glosa_recepcion = rec.id_glosa_recepcion  
									inner join t_histo_glosa_recepcion hrec on rec.id_glosa_recepcion = hrec.id_glosa_recepcion  
									inner join t_histo_glosa_cxc hcxc on gc.id_glosa_cxc = hcxc.id_glosa_cxc  
							where	gc.id_histo_glosa_cxc = hcxc.id_histo_glosa_cxc  
									and rec.id_histo_glosa_recepcion = hrec.id_histo_glosa_recepcion  
									and rec.id_glosa_recepcion = @idglosarecepcion		 
									and hcxc.estado = @estadocxc),0) 
				) 
 
 
return  @sumcxc 
 
end 

GO
IF OBJECT_ID('[dbo].[fnTerapiaspersonalobjseg]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTerapiaspersonalobjseg];
GO
/***************************************************************************************************** 
Procedimiento:	fnTerapiaspersonalobjseg 
Creado por:		Jose Sepulveda 
Fecha:			03-06-2011 
Descripcion:	Trae las ordenes de terapias que no esten finalizadas  
 
Modificador por: YAMIR SIERRA 
Fecha:			 11/08/2015 
Descrpcion:		 se Activa el firntro de finalizada segun parametro 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTerapiaspersonalobjseg] 
( 
	@finalizada int 
) 
returns @tblcxc table	(	ID_ORDEN			bigint not null, 
							ID_LINEA			bigint not null, 
							[NOMBRE SERVICIO]	nvarchar(100) null, 
							ID_AMSION			bigint not null, 
							TP_ID_PERS			nvarchar(4)  null, 
							FECHA_ORDEN			datetime not null, 
							CODIGO_SERVICIO		nvarchar(50) not null, 
							COD_CLASE_ORDEN		nvarchar(20) not null, 
							IDENTIF_PERS		nvarchar(50) not null, 
							ID_PCTE_ADM         bigint not null 
 ) 
as 
begin 
 
insert into @tblcxc 
SELECT    dbo.T_LINEA_ORDEN.ID_ORDEN, dbo.T_LINEA_ORDEN.ID_LINEA,  
                      (SELECT     VLR_TEXTO 
                            FROM          T_ATRIB_TEXTO INNER JOIN 
                                                   T_LINEA_ORDEN T1 ON T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
                            WHERE      T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA AND ID_ATRIBUTO = 38) AS [NOMBRE SERVICIO],  
                      dbo.T_ADMISIONES.ID_AMSION, dbo.T_PERSONAL_LINEA.TP_ID_PERS, dbo.T_ORDEN.FECHA_ORDEN, 
                          (SELECT     dbo.T_ATRIB_TEXTO.VLR_TEXTO 
                            FROM          dbo.T_ATRIB_TEXTO INNER JOIN 
                                                   dbo.T_LINEA_ORDEN AS T1 ON dbo.T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
                            WHERE      (dbo.T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA) AND (dbo.T_ATRIB_TEXTO.ID_ATRIBUTO = 6)) AS CODIGO_SERVICIO,  
                      dbo.T_CLASE_ORDEN.COD_CLASE_ORDEN, isnull(dbo.T_PERSONAL_LINEA.IDENTIF_PERS,'') as IDENTIF_PERS , dbo.T_ADMISIONES.ID_PCTE_ADM 
                       
FROM         dbo.T_LINEA_ORDEN INNER JOIN 
                      dbo.T_ORDEN ON dbo.T_LINEA_ORDEN.ID_ORDEN = dbo.T_ORDEN.ID_ORDEN INNER JOIN 
                      dbo.T_TIPO_ORDEN ON dbo.T_ORDEN.COD_TPORDEN = dbo.T_TIPO_ORDEN.COD_TPORDEN INNER JOIN 
                      dbo.T_CLASE_ORDEN ON dbo.T_TIPO_ORDEN.COD_CLASE_ORDEN = dbo.T_CLASE_ORDEN.COD_CLASE_ORDEN LEFT OUTER JOIN 
                      dbo.T_CC_LINEA ON dbo.T_LINEA_ORDEN.ID_LINEA = dbo.T_CC_LINEA.ID_LINEA LEFT OUTER JOIN 
                      dbo.T_PERSONAL_LINEA ON dbo.T_CC_LINEA.ID_CC_LINEA = dbo.T_PERSONAL_LINEA.ID_CC_LINEA LEFT OUTER JOIN 
                      dbo.T_ADMISIONES ON dbo.T_ORDEN.ID_AMSION = dbo.T_ADMISIONES.ID_AMSION LEFT OUTER JOIN 
                      dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE 
                      WHERE	T_CLASE_ORDEN.COD_CLASE_ORDEN = '13' AND dbo.T_PERSONAL_LINEA.IDENTIF_PERS IS NOT NULL and 
                      (SELECT     dbo.T_ATRIB_TEXTO.VLR_TEXTO 
                            FROM          dbo.T_ATRIB_TEXTO INNER JOIN 
                                                   dbo.T_LINEA_ORDEN AS T1 ON dbo.T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
                            WHERE      (dbo.T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA) AND (dbo.T_ATRIB_TEXTO.ID_ATRIBUTO = 6)) is not null 
                      --and T_LINEA_ORDEN.FINALIZADA < >@finalizada 
 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerCantidadOrdenadaxLinea]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerCantidadOrdenadaxLinea];
GO
-- ============================================= 
-- Author:		<Author,,Name> 
-- Create date: <Create Date, ,> 
-- Description:	<Description, ,> 
-- ============================================= 
CREATE FUNCTION [dbo].[fnTraerCantidadOrdenadaxLinea] 
( 
	@Id_Linea BIGINT, 
	@Id_estado varchar (2) 
) 
 
RETURNS INT 
AS 
BEGIN 
DECLARE @TOTAL INT 
SET @TOTAL =(SELECT  SUM(CANTIDAD_ESTADO) 
							FROM         dbo.T_ESTADOS_LINEA  
							WHERE     ID_LINEA = @Id_Linea  AND (ID_ESTADO = @Id_estado)) 
RETURN @TOTAL  
END 

GO
IF OBJECT_ID('[dbo].[fnTraerEstados]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerEstados];
GO
/***************************************************************************************************** 
Nombre :		fn_CalculoCXPxMed 
Creado por:		Jully Montoya 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna el tipo valor configurado para la cuenta x pagar al medico x servicios Qx 
 
Modificado por:	Juan Carlos Reyes 
fecha:			27/09/2011 
Descripcion:	(mantis 4466): La orden de egreso debe poder anularse por cualquier profesional médico 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerEstados] ( 
	@idusr nvarchar(20), 
	@idlinea bigint, 
	@tpworkflow nvarchar(20) 
) 
RETURNS @table TABLE(estado char(4) collate Modern_Spanish_CI_AS) 
AS 
 
BEGIN 
	DECLARE @generador nvarchar(20) 
	DECLARE @ejecutor nvarchar(20) 
	DECLARE @userPerfil nvarchar(20) 
	DECLARE @pctetraeprod bit 
	 
	SET  @pctetraeprod =(select isnull(PCTE_TRAE_PROD_LINEA_ORDEN,0) from T_LINEA_ORDEN where ID_LINEA = @idlinea) 
	 
	SET @generador = (SELECT T_ORDEN.ID_USR FROM T_LINEA_ORDEN INNER JOIN T_ORDEN ON T_ORDEN.ID_ORDEN=T_LINEA_ORDEN.ID_ORDEN  
			WHERE T_LINEA_ORDEN.ID_LINEA = @idlinea) 
	 
	SET @ejecutor = (SELECT T_USR.ID_USR FROM T_PERSONAL_LINEA INNER JOIN T_CC_LINEA ON T_CC_LINEA.ID_CC_LINEA=T_PERSONAL_LINEA.ID_CC_LINEA   
			INNER JOIN T_USR ON T_USR.TP_ID_PERS = T_PERSONAL_LINEA.TP_ID_PERS AND T_USR.IDENTIF_PERS = T_PERSONAL_LINEA.IDENTIF_PERS  
			WHERE T_CC_LINEA.ID_LINEA = @idlinea AND FUNCION_CC = '2')	 
			 
	----SET	@userPerfil = (SELECT ID_USR FROM T_USR INNER JOIN T_PERFILES ON T_USR.ID_PER_USR = T_PERFILES.ID_PERFIL WHERE T_PERFILES.TP_PERFIL = '1' AND ID_USR = @ejecutor) 
	 
	--Si el usuario generó la orden. 
	--IF @idusr = @generador 
	--BEGIN 
		INSERT INTO @table SELECT '04' 
	--END 
	 
	------Si es personal médico 
	----IF @userPerfil = @ejecutor 
	----BEGIN 
	----	INSERT INTO @table SELECT '04' 
	----END 
	 
	--Si el usuario es el ejecutor de la orden. 
	IF (@idusr = @ejecutor or @tpworkflow = 'Gestor'  or @tpworkflow = 'Todos' ) 
	BEGIN 
		INSERT INTO @table SELECT '03' 
		if (@pctetraeprod=0) 
		begin 
			INSERT INTO @table SELECT '05' 
			INSERT INTO @table SELECT '18' 
		end 
		INSERT INTO @table SELECT '09' 
		INSERT INTO @table SELECT '13' 
		INSERT INTO @table SELECT '14' 
		--INSERT INTO @table SELECT '15'  
	END 
	 
	--Estados que pueden ejecutar todos los usuarios. 
	INSERT INTO @table SELECT '02' 
	INSERT INTO @table SELECT '06' 
	INSERT INTO @table SELECT '08' 
	INSERT INTO @table SELECT '10' 
 
	--**************************** 
	INSERT INTO @table SELECT '12'	 
	 
	INSERT INTO @table SELECT '15'  
	--**************************** 
 
	RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fnTraerFecha]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerFecha];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerFecha 
Creado por:		Raul Bobadilla 
Fecha:			11-02-2009 
Descripcion:	Trae la fecha con un formato standard 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerFecha] 
( 
		@fecha			datetime = null 
) 
 
returns nvarchar(100) 
 
as 
	begin 
		 
		declare @valor		nvarchar(100) 
		declare @mes		nvarchar(20) 
		declare	@dia		nvarchar(2) 
		declare @año	    nvarchar(4) 
		declare @hora		nvarchar(2)	 
		declare @minuto 	nvarchar(2)	 
		declare @segundo 	nvarchar(2)	 
		declare @formato	nvarchar(2) 
 
		set @dia = day(@fecha)	 
 
		set @mes = (	case  
							when month(@fecha) = 1 then 'Ene' 
							when month(@fecha) = 2 then 'Feb' 
							when month(@fecha) = 3 then 'Mar' 
							when month(@fecha) = 4 then 'Abr' 
							when month(@fecha) = 5 then 'May' 
							when month(@fecha) = 6 then 'Jun' 
							when month(@fecha) = 7 then 'Jul' 
							when month(@fecha) = 8 then 'Ago' 
							when month(@fecha) = 9 then 'Sep' 
							when month(@fecha) = 10 then 'Oct' 
							when month(@fecha) = 11 then 'Nov' 
							when month(@fecha) = 12 then 'Dic' 
						end 
					)	 
		set @año = year(@fecha) 
 
		set @hora = (	case  
							when datepart(hh, @fecha) > 12  then  datepart(hh, @fecha)-12 
					 		when datepart(hh, @fecha) <= 12  then  datepart(hh, @fecha) 
						end 
					) 
				 
		set @formato = (	case  
								when datepart(hh, @fecha) >= 12 then 'PM' 
								when datepart(hh, @fecha) < 12 then 'AM' 
							end	 
						) 
 
		set @minuto = datepart(mi, @fecha) 
		 
		set @segundo = datepart(ss, @fecha) 
   
		set @valor =  @dia + ' de ' + @mes + ' del ' + @año + ' ' + @hora + ':' + @minuto + ' ' + @formato  
							 
	return @valor 
 
	end 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacnopercondb]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacnopercondb];
GO
              
CREATE FUNCTION [dbo].[fn_generardetcontfacnopercondb]            
(            
 @iduneg int = NULL,            
 @tpdocumcont nvarchar(3) = NULL,            
 @numtpdoccont smallint = NULL,            
 @consecdoccon bigint = NULL,            
 @consecint bigint = NULL            
)            
            
 RETURNS @DETALLECONTABLE TABLE            
 (            
  CUENTA_CONT NVARCHAR(20) NOT NULL,             
  DESCRIPCION NVARCHAR(255) NOT NULL,             
  VALOR FLOAT NOT NULL,             
  NATURALEZA NVARCHAR(1) NOT NULL,             
  VLBASE INT NOT NULL,            
  ID_CC NVARCHAR(5) NOT NULL,             
  CODALT_DEP NVARCHAR(20) NOT NULL,             
  ID_AREA  NVARCHAR(5) NOT NULL,             
  CODALT_SCC NVARCHAR(20) NOT NULL            
 )            
 AS            
 BEGIN            
 INSERT INTO @DETALLECONTABLE            
 SELECT T2.CUENTA_SERVICIOS,              
  T2.DESCRIPCION,             
  SUM(T2.VALOR) AS VALOR,            
  T2.NATURALEZA,            
  T2.VLR_BASE,            
  T2.ID_CC,            
  T2.CODALT_DEP,            
  T2.ID_AREA,            
  ISNULL((SELECT TOP 1 COD_ALTER_AREA FROM T_AREA WHERE NOM_AREA LIKE '%ADMINISTRACION%'),'999') AS COD_ALTER_AREA               
 FROM (            
 SELECT             
(
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM dbo.T_NOTAS_RECAUDO AS nr
            INNER JOIN dbo.T_UNID_NEGOC AS un ON nr.ID_UNEG_NOTA = un.ID_UNEG
            INNER JOIN dbo.T_NOTREC_DOCSOP AS doc ON nr.ID_NOTA = doc.ID_NOTA
            INNER JOIN dbo.T_CUENTASXCOBRAR AS cxc ON doc.NU_DOCSOP_NOTA = cxc.ID_CXC
            INNER JOIN dbo.T_FACNOPERXCONCEP AS fac_cto ON cxc.COD_INT_CONT = fac_cto.NU_NOOPER
            INNER JOIN dbo.T_CONCEPTOS_NO_OPER AS ctonoper ON fac_cto.ID_CONCEPTO = ctonoper.ID_CONCEPTO
            WHERE cxc.CONS_CONT = @consecdoccon 
              AND ctonoper.NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%'
        ) THEN (
            SELECT TOP 1 CTA_DEUDORA 
            FROM T_CONCEPTOS_NO_OPER 
            WHERE NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%'
        )

        WHEN EXISTS (
            SELECT 1
            FROM T_CUENTASXCOBRAR T1
            INNER JOIN T_FACNOPERXCONCEP T2 ON T1.COD_INT_CONT = T2.NU_NOOPER
            INNER JOIN T_CONCEPTOS_NO_OPER T3 ON T2.ID_CONCEPTO = T3.ID_CONCEPTO
            WHERE T1.CONS_CONT = @consecdoccon
        ) THEN (
            SELECT TOP 1 T3.CTA_DEUDORA
            FROM T_CUENTASXCOBRAR T1
            INNER JOIN T_FACNOPERXCONCEP T2 ON T1.COD_INT_CONT = T2.NU_NOOPER
            INNER JOIN T_CONCEPTOS_NO_OPER T3 ON T2.ID_CONCEPTO = T3.ID_CONCEPTO
            WHERE T1.CONS_CONT = @consecdoccon
        )

        WHEN TER.TipoTercero = 'N' THEN (
            SELECT TOP 1 CTA_CXCANTI_CONV 
            FROM T_CONVENIOS 
            WHERE ID_TP_CONV = 8 
            ORDER BY ID_CONV
        )

        WHEN TER.TipoTercero = 'J' THEN (
            SELECT TOP 1 C.CTA_CXCANTI_CONV
            FROM dbo.TipoContratoTercero AS TC
            INNER JOIN dbo.T_CONVENIOS AS C ON TC.IdTipoContrato = C.ID_TP_CONV
            INNER JOIN dbo.T_FAC_NOPER ON TC.IdTercero = dbo.T_FAC_NOPER.ID_TERCERO
            ORDER BY C.ID_CONV
        )

        ELSE 999999
    END
) AS CUENTA_SERVICIOS,             
  'CUENTA POR COBRAR' AS DESCRIPCION,             
  SUM(T.VALOR_CONXFAC * T.CANTIDA_CONXFAC) AS VALOR,            
  T.NATURALEZA,            
  T.VLR_BASE,            
  T.ID_CC,            
  T.CODALT_DEP,            
  T.ID_AREA,            
  ISNULL((SELECT TOP 1 COD_ALTER_AREA FROM T_AREA WHERE NOM_AREA LIKE '%ADMINISTRACION%'),'0') AS COD_ALTER_AREA              
 FROM (            
  SELECT  DISTINCT            
    isnull(CTA_DEUDORA,'N.P. (99999)') AS CUENTA_SERVICIOS,            
    'Deudora - ' + NOMBRE_CONCEPTO AS DESCRIPCION,            
    T_FACNOPERXCONCEP.VALOR_CONXFAC, T_FACNOPERXCONCEP.CANTIDA_CONXFAC,            
    'D' AS NATURALEZA,            
    '0' AS VLR_BASE,            
    '0' AS ID_CC,             
    '999' AS CODALT_DEP,            
    '0' AS ID_AREA,            
    ISNULL(T_AREA.COD_ALTER_AREA , '99999') AS COD_ALTER_AREA,            
    T_FAC_NOPER.ID_TERCERO            
   FROM  T_FAC_NOPER            
    INNER JOIN  T_FACNOPER_CONT ON T_FACNOPER_CONT.ID_UNEG_FNO_CONT = T_FAC_NOPER.ID_UNEG_NOPER             
     AND T_FACNOPER_CONT.NU_FACNO_CONT = T_FAC_NOPER.NU_NOPER            
    INNER JOIN T_FACNOPERXCONCEP ON T_FACNOPERXCONCEP.ID_UNEG_NOOPER = T_FAC_NOPER.ID_UNEG_NOPER             
     AND T_FACNOPERXCONCEP.NU_NOOPER = T_FAC_NOPER.NU_NOPER             
    INNER JOIN T_CONCEPTOS_NO_OPER ON T_CONCEPTOS_NO_OPER.ID_CONCEPTO = T_FACNOPERXCONCEP.ID_CONCEPTO            
    LEFT JOIN ConceptosNoOperacionalesxCCxUneg ON ConceptosNoOperacionalesxCCxUneg .IdConcepto = T_FACNOPERXCONCEP.ID_CONCEPTO            
    AND ConceptosNoOperacionalesxCCxUneg.IdUneg = T_FACNOPER_CONT.ID_UNEG_FNO_CONT            
    LEFT JOIN T_CC ON T_CC.ID_CC =  ConceptosNoOperacionalesxCCxUneg.IdCC            
    LEFT JOIN T_AREA ON T_CC.ID_AREA_CC = T_AREA.ID_AREA            
   where T_FACNOPER_CONT.CONS_DOC_CONT= @consecdoccon            
    AND TP_DOC_CONT = @tpdocumcont           
    AND NU_DOC_CONT = @numtpdoccont            
    AND T_FAC_NOPER.ID_UNEG_NOPER=@iduneg            
  ) AS T            
  INNER JOIN T_TERCERO TER ON T.ID_TERCERO = TER.ID_TERCERO            
  LEFT JOIN TipoContratoTercero TT ON TER.ID_TERCERO = TT.IdTercero            
  GROUP BY T.CUENTA_SERVICIOS,T.DESCRIPCION, T.NATURALEZA,T.VLR_BASE,            
  T.ID_CC, T.CODALT_DEP, T.ID_AREA,T.COD_ALTER_AREA,TER.TipoTercero,T.ID_TERCERO) AS T2            
  GROUP BY T2.CUENTA_SERVICIOS,T2.DESCRIPCION, T2.NATURALEZA,T2.VLR_BASE,            
  T2.ID_CC, T2.CODALT_DEP, T2.ID_AREA,T2.COD_ALTER_AREA
  
             
 RETURN            
 END   
GO
IF OBJECT_ID('[dbo].[fnTraerHoraAMPM]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerHoraAMPM];
GO
/***************************************************************************************************** 
Nombre :		fnTraerHoraAMPM 
Creado por:		LIVE IT - Juan G. Muñoz 
fecha:			07/02/2014 
Descripcion:	Funcion que retorna la hora en formato AM PM, recibe la fecha de tipo DATETIME 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerHoraAMPM] ( 
	@Fecha datetime 
) 
RETURNS NVARCHAR(20) 
AS 
 
BEGIN 
	DECLARE @Hora AS NVARCHAR(20) 
	SET @Hora = CASE WHEN DATEPART(hh,@Fecha) > 12 THEN  CASE WHEN DATEPART(hh,@Fecha) - 12 > 9 THEN '' ELSE '0' END + CAST((DATEPART(hh,@Fecha) -12)AS NVARCHAR(2)) + ':' + CASE WHEN DATEPART(MINUTE,@Fecha) > 9 THEN '' ELSE '0' END + CAST(DATEPART(MINUTE,@Fecha) AS NVARCHAR(2)) + ' PM' ELSE CASE WHEN DATEPART(hh,@Fecha) > 9 THEN '' ELSE '0' END + CAST((DATEPART(hh,@Fecha))AS NVARCHAR(2)) + ':' + CASE WHEN DATEPART(MINUTE,@Fecha) > 9 THEN '' ELSE '0' END + CAST(DATEPART(MINUTE,@Fecha) AS NVARCHAR(2)) + ' AM' END 
	RETURN @Hora	 
END 

GO
IF OBJECT_ID('[dbo].[fn_generardetcontfacnoperconcep]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fn_generardetcontfacnoperconcep];
GO
CREATE FUNCTION [dbo].[fn_generardetcontfacnoperconcep]
(
    @iduneg INT = NULL,
    @tpdocumcont NVARCHAR(3) = NULL,
    @numtpdoccont INT = NULL,
    @consecdoccon BIGINT = NULL,
    @consecint BIGINT = NULL
)
RETURNS @DETALLECONTABLE TABLE
(
    CUENTA_CONT NVARCHAR(20) NOT NULL,
    DESCRIPCION NVARCHAR(255) NOT NULL,
    VALOR FLOAT NOT NULL,
    NATURALEZA NVARCHAR(1) NOT NULL,
    VLBASE INT NOT NULL,
    ID_CC NVARCHAR(5) NOT NULL,
    CODALT_DEP NVARCHAR(20) NOT NULL,
    ID_AREA NVARCHAR(5) NOT NULL,
    CODALT_SCC NVARCHAR(20) NOT NULL,
    TIPO_DOC_APB NVARCHAR(100) NOT NULL,
    NIT_APB NVARCHAR(26) NOT NULL
)
AS
BEGIN

INSERT INTO @DETALLECONTABLE
SELECT
    T.CUENTA_SERVICIOS,
    T.DESCRIPCION,
    SUM(T.VALOR_CONXFAC * T.CANTIDA_CONXFAC) AS VALOR,
    T.NATURALEZA,
    T.VLR_BASE,
    T.ID_CC,
    T.CODALT_DEP,
    T.ID_AREA,
    T.COD_ALTER_AREA,
    T.TIPO_DOC_APB,
    T.NIT_APB
FROM
(
    SELECT DISTINCT
        CASE
            WHEN EXISTS (
                SELECT 1
                FROM dbo.T_NOTAS_RECAUDO nr
                INNER JOIN dbo.T_NOTREC_DOCSOP doc ON nr.ID_NOTA = doc.ID_NOTA
                INNER JOIN dbo.T_CUENTASXCOBRAR cxc ON doc.NU_DOCSOP_NOTA = cxc.ID_CXC
                INNER JOIN dbo.T_FACNOPERXCONCEP fx ON cxc.COD_INT_CONT = fx.NU_NOOPER
                INNER JOIN dbo.T_CONCEPTOS_NO_OPER cto ON fx.ID_CONCEPTO = cto.ID_CONCEPTO
                WHERE cxc.CONS_CONT = @consecdoccon
                AND cto.NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%'
            )
            THEN COALESCE(
                (
                    SELECT TOP 1 CONV.CTA_RECAU_CONV
                    FROM T_CUENTASXCOBRAR CXC
                    INNER JOIN T_FACAPBPAC_X_RECAUDO FR ON CXC.COD_INT_CONT = FR.FAC_RECAUDO_NUMERO
                    INNER JOIN T_FAC_PAC FP ON FR.FAC_NUMERO = FP.NU_FACPAC
                    INNER JOIN T_CONVENIOS CONV ON FP.ID_CONV_FACPAC = CONV.ID_CONV
                    WHERE CXC.CONS_CONT = @consecdoccon
                ), 99999
            )
            WHEN CTA_CONTABLE IS NOT NULL THEN CTA_CONTABLE
            ELSE 99999
        END AS CUENTA_SERVICIOS,

        'Contable - ' + CNO.NOMBRE_CONCEPTO AS DESCRIPCION,
        FXC.VALOR_CONXFAC,
        FXC.CANTIDA_CONXFAC,
        'C' AS NATURALEZA,
        0 AS VLR_BASE,
        '0' AS ID_CC,
        '999' AS CODALT_DEP,
        '0' AS ID_AREA,
        ISNULL(AR.COD_ALTER_AREA, '999') AS COD_ALTER_AREA,

        -- 🔹 TIPO DOCUMENTO (APB → TERCERO → PACIENTE → PERSONAL)
        COALESCE(
            NULLIF(APB.TIPO_DOC_APB, ''),
            NULLIF(T.TP_ID_TERCERO, ''),
            NULLIF(TP.TP_ID_PCTE, ''),
            NULLIF(PE.TP_ID_PERS, '')
        ) AS TIPO_DOC_APB,

        -- 🔹 IDENTIFICACIÓN / NIT (APB → TERCERO → PACIENTE → PERSONAL)
        COALESCE(
            NULLIF(APB.NIT_APB, ''),
            NULLIF(T.NUM_ID_TERCERO, ''),
            NULLIF(TP.NUM_ID_PCTE, ''),
            NULLIF(PE.IDENTIF_PERS, '')
        ) AS NIT_APB

    FROM T_FAC_NOPER NOP
    INNER JOIN T_FACNOPER_CONT FC
        ON FC.ID_UNEG_FNO_CONT = NOP.ID_UNEG_NOPER
        AND FC.NU_FACNO_CONT = NOP.NU_NOPER
    INNER JOIN T_FACNOPERXCONCEP FXC
        ON FXC.ID_UNEG_NOOPER = NOP.ID_UNEG_NOPER
        AND FXC.NU_NOOPER = NOP.NU_NOPER
    INNER JOIN T_CONCEPTOS_NO_OPER CNO
        ON CNO.ID_CONCEPTO = FXC.ID_CONCEPTO

    LEFT JOIN ConceptosNoOperacionalesxCCxUneg CCU
        ON CCU.IdConcepto = FXC.ID_CONCEPTO
        AND CCU.IdUneg = FC.ID_UNEG_FNO_CONT
    LEFT JOIN T_CC CC ON CC.ID_CC = CCU.IdCC
    LEFT JOIN T_AREA AR ON CC.ID_AREA_CC = AR.ID_AREA

    -- 🔹 APB
    LEFT JOIN T_FACAPBPAC_X_RECAUDO FR ON NOP.NU_NOPER = FR.FAC_RECAUDO_NUMERO
    LEFT JOIN T_FAC_PAC FP ON FP.NU_FACPAC = FR.FAC_NUMERO
    LEFT JOIN T_CONVENIOS CONV ON FP.ID_CONV_FACPAC = CONV.ID_CONV
    LEFT JOIN T_SUCURSAL_APB SAPB ON SAPB.ID_SUC = CONV.ID_SUCAPB_CONV
    LEFT JOIN T_APB APB ON APB.ID_APB = SAPB.ID_APB_SUC

    -- 🔹 NUEVOS JOINS PACIENTE / PERSONAL
    LEFT JOIN T_FAC_NOPER_ENTIDADES FNE
        ON NOP.NU_NOPER = FNE.NU_NOPER
        AND NOP.ID_UNEG_NOPER = FNE.ID_UNEG_NOPER
    LEFT JOIN T_PACIENTES TP
        ON FNE.NUM_DOC_PACIENTE = TP.NUM_ID_PCTE
        AND FNE.TIPO_DOC_PACIENTE = TP.TP_ID_PCTE
    LEFT JOIN T_PERSONAL PE
        ON FNE.NUM_DOC_PERSONAL = PE.IDENTIF_PERS
        AND FNE.TIPO_DOC_PERSONAL = PE.TP_ID_PERS

    -- 🔹 TERCERO
    INNER JOIN T_TERCERO T ON NOP.ID_TERCERO = T.ID_TERCERO

    WHERE FC.CONS_DOC_CONT = @consecdoccon
      AND FC.TP_DOC_CONT = @tpdocumcont
      AND FC.NU_DOC_CONT = @numtpdoccont
      AND NOP.ID_UNEG_NOPER = @iduneg
) T
GROUP BY
    T.CUENTA_SERVICIOS,
    T.DESCRIPCION,
    T.NATURALEZA,
    T.VLR_BASE,
    T.ID_CC,
    T.CODALT_DEP,
    T.ID_AREA,
    T.COD_ALTER_AREA,
    T.TIPO_DOC_APB,
    T.NIT_APB;

RETURN;
END

GO
IF OBJECT_ID('[dbo].[fnTraerOrdenesxEstado]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerOrdenesxEstado];
GO
--*********************************************************************************           
-- Modificado por: Yamir Sierra           
-- Fecha:   11/11/2015           
-- Descripcion:  Se adicionó la unidad de medida del medicamento en el campo DOSIS_LINEA_ORDEN           
--********************************************************************************* 
CREATE FUNCTION [dbo].[fnTraerOrdenesxEstado] ( 
	@codclaseorden CHAR(4) 
	,@idadmon BIGINT 
	,@finalizada BIT = NULL 
	) 
RETURNS @table TABLE ( 
	ID_LINEA BIGINT 
	,FECHA_ORDEN DATETIME 
	,DIAS NVARCHAR(50) 
	,NOMBRE_SERVICIO NVARCHAR(512) 
	,CANTIDAD_ORDENADA INT 
	,DOSIS NVARCHAR(3000) 
	,ESTADO_ACTUAL NVARCHAR(50) 
	,INDICACIONES NVARCHAR(2000) 
	,INVIMA_MED NVARCHAR(20) 
	,FRECUENCIA BIGINT 
	,DURACION BIGINT 
	,PRIORIDAD INT 
	,PRESENTACION NVARCHAR(60) 
	,ID_MED BIGINT 
	,ID_CTC BIGINT 
	,TP_SER NVARCHAR(1) 
	,ID_AMSION BIGINT 
	,PCTE_TRAE_PROD_LINEA_ORDEN BIT 
	,DOSIS_LINEA_ORDEN NVARCHAR(200) 
	,CONTROL_MED NVARCHAR(20) 
	,DESC_FORMA_FARMAC NVARCHAR(20) 
	) 
AS 
BEGIN 
	INSERT INTO @table 
	SELECT ID_LINEA 
		,T_ORDEN.FECHA_ORDEN AS "Fecha Orden" 
		,DATEDIFF(DAY, T_ORDEN.FECHA_ORDEN, GETDATE()) AS DIAS 
		,CASE  
			WHEN T_CLASE_ORDEN.USO_CLASE = 1 
				OR T_CLASE_ORDEN.USO_CLASE = 7 
				THEN ( 
						CASE  
							WHEN ( 
									SELECT VLR_TEXTO 
									FROM T_ATRIB_TEXTO 
									INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
									WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
										AND ID_ATRIBUTO = 13 
									) IS NULL 
								THEN (T_TIPO_ORDEN.NOMBRE_ORDEN) 
							ELSE ( 
									SELECT VLR_TEXTO 
									FROM T_ATRIB_TEXTO 
									INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
									WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
										AND ID_ATRIBUTO = 13 
									) 
							END 
						) 
			WHEN T_CLASE_ORDEN.USO_CLASE = 2 
				THEN ( 
						SELECT VLR_TEXTO 
						FROM T_ATRIB_TEXTO 
						INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
						WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
							AND ID_ATRIBUTO = 7 
						) 
			WHEN T_CLASE_ORDEN.USO_CLASE = 3 
				THEN ( 
						SELECT VLR_TEXTO 
						FROM T_ATRIB_TEXTO 
						INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_TEXTO.ID_LINEA_ORDEN = T1.ID_LINEA 
						WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
							AND ID_ATRIBUTO = 21 
						) 
			ELSE CASE  
					WHEN T_LINEA_ORDEN.TP_SER = 1 
						AND T_CLASE_ORDEN.USO_CLASE = 1 
						THEN ( 
								SELECT NOM_SER 
								FROM T_LINEA_ORDEN T1 
								INNER JOIN T_SER ON T1.CODSER = T_SER.COD_SER 
									AND T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
									AND T_ORDEN.ID_ORDEN = T1.ID_ORDEN 
								WHERE TP_SER = 1 
								) 
					WHEN T_LINEA_ORDEN.TP_SER = 2 
						AND T_CLASE_ORDEN.USO_CLASE = 2 
						THEN ( 
								SELECT DES_GNR_MED 
								FROM T_LINEA_ORDEN T1 
								INNER JOIN T_MEDICAMENTO ON T1.CODSER = T_MEDICAMENTO.ID_MED 
									AND T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
									AND T_ORDEN.ID_ORDEN = T1.ID_ORDEN 
								WHERE TP_SER = 2 
								) 
					WHEN T_LINEA_ORDEN.TP_SER = 3 
						AND T_CLASE_ORDEN.USO_CLASE = 3 
						THEN ( 
								SELECT NOM_ELEMENTO 
								FROM T_LINEA_ORDEN T1 
								INNER JOIN T_ELEMENTOS ON T1.CODSER = T_ELEMENTOS.CD_ELE 
									AND T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
									AND T_ORDEN.ID_ORDEN = T1.ID_ORDEN 
								WHERE TP_SER = 3 
								) 
					WHEN T_LINEA_ORDEN.TP_SER = 1 
						AND T_CLASE_ORDEN.USO_CLASE = 4 
						THEN ( 
								SELECT NOMBRE_SERVICIO 
								FROM T_LINEA_ORDEN T1 
								INNER JOIN T_SERV_APOYO ON T1.CODSER = T_SERV_APOYO.ID_SERVICIO 
									AND T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
									AND T_ORDEN.ID_ORDEN = T1.ID_ORDEN 
								WHERE TP_SER = 1 
								) 
					WHEN T_LINEA_ORDEN.TP_SER = 1 
						AND T_CLASE_ORDEN.USO_CLASE = 9 
						THEN ( 
								SELECT NOM_SER 
								FROM T_LINEA_ORDEN T1 
								INNER JOIN T_SER ON T1.CODSER = T_SER.COD_SER 
									AND T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
									AND T_ORDEN.ID_ORDEN = T1.ID_ORDEN 
								WHERE TP_SER = 1 
								) 
					ELSE T_TIPO_ORDEN.NOMBRE_ORDEN 
					END 
			END AS [NOMBRE SERVICIO] 
		,( 
			ISNULL(( 
					SELECT SUM(cantidad_estado) AS cantidad 
					FROM T_ESTADOS_LINEA 
					WHERE T_ESTADOS_LINEA.id_linea = T_LINEA_ORDEN.ID_LINEA 
						AND ( 
							id_estado = '01' 
							OR ID_ESTADO = '13' 
							) 
					), 0) 
			) AS [CANTIDAD_ORDENADA] 
		,CASE  
			WHEN T_CLASE_ORDEN.USO_CLASE = 1 
				OR T_CLASE_ORDEN.USO_CLASE = 7 
				THEN ( 
						CASE  
							WHEN ( 
									SELECT VLR_MEMO 
									FROM T_ATRIB_MEMO 
									INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_MEMO.ID_LINEA_ORDEN = T1.ID_LINEA 
									WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
										AND ID_ATRIBUTO = 10 
									) IS NULL 
								THEN (T_TIPO_ORDEN.NOMBRE_ORDEN) 
							ELSE ( 
									SELECT VLR_MEMO 
									FROM T_ATRIB_MEMO 
									INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_MEMO.ID_LINEA_ORDEN = T1.ID_LINEA 
									WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
										AND ID_ATRIBUTO = 10 
									) 
							END 
						) 
			WHEN T_CLASE_ORDEN.USO_CLASE = 2 
				THEN ( 
						SELECT VLR_MEMO 
						FROM T_ATRIB_MEMO 
						INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_MEMO.ID_LINEA_ORDEN = T1.ID_LINEA 
						WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
							AND ID_ATRIBUTO = 10 
						) 
			WHEN T_CLASE_ORDEN.USO_CLASE = 3 
				THEN ( 
						SELECT VLR_MEMO 
						FROM T_ATRIB_MEMO 
						INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_MEMO.ID_LINEA_ORDEN = T1.ID_LINEA 
						WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
							AND ID_ATRIBUTO = 10 
						) 
			ELSE ( 
					SELECT VLR_MEMO 
					FROM T_ATRIB_MEMO 
					INNER JOIN T_LINEA_ORDEN T1 ON T_ATRIB_MEMO.ID_LINEA_ORDEN = T1.ID_LINEA 
					WHERE T_LINEA_ORDEN.ID_LINEA = T1.ID_LINEA 
						AND ID_ATRIBUTO = 10 
					) 
			END AS [DOSIS] 
		,( 
			SELECT T_ESTADO.DESCRIPCION 
			FROM T_LINEA_ORDEN T2 
			INNER JOIN T_ESTADOS_LINEA ON T2.ID_ESTADO_LINEA = T_ESTADOS_LINEA.ID_ESTADOLINEA 
			INNER JOIN T_ESTADO ON T_ESTADOS_LINEA.ID_ESTADO = T_ESTADO.COD_ESTADO 
			WHERE T2.ID_LINEA = T_LINEA_ORDEN.ID_LINEA 
			) AS [ESTADO_ACTUAL] 
		,T_LINEA_ORDEN.OBSERVACIONES AS [INDICACIONES] 
		,T_MEDICAMENTO.INVIMA_MED 
		,T_LINEA_ORDEN.FRECUENCIA_LINEA_ORDEN AS FRECUENCIA 
		,T_LINEA_ORDEN.DURACION_LINEA_ORDEN AS DURACION 
		,T_LINEA_ORDEN.ID_PRIORIDAD AS PRIORIDAD 
		,T_FORMAS_FARMACEUTICAS.DESC_FORMA_FARMAC AS PRESENTACION 
		,T_LINEA_ORDEN.CODSER AS ID_MED 
		,T_LINEA_ORDEN.ID_CTC 
		,T_LINEA_ORDEN.TP_SER 
		,T_ORDEN.ID_AMSION 
		,ISNULL(T_LINEA_ORDEN.PCTE_TRAE_PROD_LINEA_ORDEN, 0) 
		,CASE  
			WHEN DOSIS_LINEA_ORDEN LIKE '%[A-Za-z]%' 
				THEN CAST(CAST(CAST(DOSIS_LINEA_ORDEN AS BIGINT) AS NVARCHAR(100)) AS NVARCHAR(100)) + ' ' + ISNULL(( 
							SELECT NOM_UNID_MEDIDA 
							FROM T_UNID_MEDIDA 
							WHERE ID_UNID_MEDIDA = T_MEDICAMENTO.UNIMED_MED 
							), '') 
			ELSE CAST(CAST(CAST(DOSIS_LINEA_ORDEN AS NVARCHAR(100)) AS NVARCHAR(100)) AS NVARCHAR(100)) + ' ' + ISNULL(( 
						SELECT NOM_UNID_MEDIDA 
						FROM T_UNID_MEDIDA 
						WHERE ID_UNID_MEDIDA = T_MEDICAMENTO.UNIMED_MED 
						), '') 
			END AS DOSIS_LINEA_ORDEN 
		,T_MEDICAMENTO.CONTROL_MED 
		,T_FORMAS_FARMACEUTICAS.DESC_FORMA_FARMAC 
	FROM dbo.T_LINEA_ORDEN 
	INNER JOIN dbo.T_ORDEN ON dbo.T_LINEA_ORDEN.ID_ORDEN = dbo.T_ORDEN.ID_ORDEN 
	INNER JOIN dbo.T_TIPO_ORDEN ON dbo.T_ORDEN.COD_TPORDEN = dbo.T_TIPO_ORDEN.COD_TPORDEN 
	INNER JOIN dbo.T_CLASE_ORDEN ON dbo.T_TIPO_ORDEN.COD_CLASE_ORDEN = dbo.T_CLASE_ORDEN.COD_CLASE_ORDEN 
	INNER JOIN dbo.T_PRIORIDAD ON dbo.T_LINEA_ORDEN.ID_PRIORIDAD = dbo.T_PRIORIDAD.ID_PRIORIDAD 
	LEFT OUTER JOIN dbo.T_ADMISIONES ON dbo.T_ORDEN.ID_AMSION = dbo.T_ADMISIONES.ID_AMSION 
	LEFT OUTER JOIN dbo.T_PACIENTES ON dbo.T_ADMISIONES.ID_PCTE_ADM = dbo.T_PACIENTES.ID_PCTE 
	LEFT OUTER JOIN dbo.T_MEDICAMENTO ON dbo.T_MEDICAMENTO.ID_MED = dbo.T_LINEA_ORDEN.CODSER 
	LEFT OUTER JOIN dbo.T_FORMAS_FARMACEUTICAS ON dbo.T_MEDICAMENTO.FRMFAR_MED = dbo.T_FORMAS_FARMACEUTICAS.ID_FORMA_FARMAC 
	WHERE T_CLASE_ORDEN.COD_CLASE_ORDEN = @codclaseorden 
		AND T_ADMISIONES.ID_AMSION = @idadmon 
	ORDER BY T_ORDEN.FECHA_ORDEN DESC; 
 
	WITH CTE 
	AS ( 
		SELECT ID_LINEA 
			,FECHA_ORDEN 
			,DIAS 
			,NOMBRE_SERVICIO 
			,CANTIDAD_ORDENADA 
			,DOSIS 
			,ESTADO_ACTUAL 
			,INDICACIONES 
			,INVIMA_MED 
			,FRECUENCIA 
			,DURACION 
			,PRIORIDAD 
			,PRESENTACION 
			,ID_MED 
			,ID_CTC 
			,TP_SER 
			,ID_AMSION 
			,PCTE_TRAE_PROD_LINEA_ORDEN 
			,CAST(CAST(DOSIS_LINEA_ORDEN AS BIGINT) AS NVARCHAR(100)) AS DOSIS_LINEA_ORDEN 
			,CONTROL_MED 
			,DESC_FORMA_FARMAC 
			,ROW_NUMBER() OVER ( 
				PARTITION BY NOMBRE_SERVICIO ORDER BY NOMBRE_SERVICIO 
				) AS row_num 
		FROM @table 
		) 
	DELETE 
	FROM CTE 
	WHERE row_num > 1; 
 
	RETURN 
END 

GO
IF OBJECT_ID('[dbo].[fnTraerOrdenesxIdAdmision]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerOrdenesxIdAdmision];
GO
-- ============================================= 
-- Author:		<Author,,Name> 
-- Create date: <Create Date, ,> 
-- Description:	<Description, ,> 
-- ============================================= 
CREATE FUNCTION [dbo].[fnTraerOrdenesxIdAdmision] 
( 
	@Id_Admin BIGINT 
) 
 
RETURNS INT 
AS 
BEGIN 
DECLARE @TOTAL INT 
 
SET @TOTAL =(SELECT COUNT(*) 
							FROM         dbo.T_ORDEN  
								INNER JOIN dbo.T_LINEA_ORDEN ON dbo.T_ORDEN.ID_ORDEN = dbo.T_LINEA_ORDEN.ID_ORDEN 
							WHERE     (T_LINEA_ORDEN.FINALIZADA = 0)and id_amsion = @Id_Admin) 
RETURN @TOTAL  
END 

GO
IF OBJECT_ID('[dbo].[fnTraerPlta]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerPlta];
GO

CREATE FUNCTION [dbo].[fnTraerPlta] ( 
	@IDESP NVARCHAR(3) = null, 
	@TPAMBITO CHAR(1) = null, 
	@tpplta CHAR(2) 
) 
returns BIGINT 
AS 
 
BEGIN 
	declare @idplta bigint 
	if @tpplta ='9'  
	begin 
		set @idplta =(select T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.COD_TP_CC = @TPAMBITO AND T_PLTA.ID_ESP=@IDESP and ESDEFAULT='1') 
	end 
	if @tpplta ='10' 
	begin 
		set @idplta =(select T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.ID_ESP=@IDESP and ESDEFAULT='1') 
	end 
	if @tpplta ='0' 
	begin 
		set @idplta =(select top 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta and ESDEFAULT='1') 
	end 
	ELSE 
	BEGIN 
		if @tpplta ='4' OR @tpplta ='6' 
		BEGIN 
		-- Gustavo Montero Guarin - Mantis 4341. 
			IF @IDESP IS NULL 
			BEGIN 
				set @idplta =(select TOP 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.COD_TP_CC = @TPAMBITO and ESDEFAULT='1') 
			END  
			ELSE 
			BEGIN 
				set @idplta =(select TOP 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.COD_TP_CC = @TPAMBITO and ESDEFAULT='1' and T_PLTA.ID_ESP = @IDESP) 
			END 
		END 
		ELSE 
		BEGIN 
		-- Gustavo Montero G. Mantis 4341. 
			if @tpplta ='5' 
			BEGIN 
				set @idplta =(select T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.COD_TP_CC = @TPAMBITO AND ESDEFAULT='1' AND T_PLTA.ID_ESP = @IDESP ) 
			END  
			if @tpplta = '8' 
			BEGIN 
				set @idplta =(select T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.COD_TP_CC = @TPAMBITO AND ESDEFAULT='1') 
			END 
			if @tpplta = '10' 
			BEGIN 
				set @idplta =(select  TOP 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.ID_ESP = @IDESP AND T_PLTA.TP_PLTA = @TPPLTA and ESDEFAULT='1') 
			END 
			ELSE 
			BEGIN 
				set @idplta =(select  TOP 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = @tpplta AND T_PLTA.ID_ESP = @IDESP AND T_PLTA.TP_PLTA = @TPPLTA AND T_PLTA.COD_TP_CC = @TPAMBITO and ESDEFAULT='1') 
			END		 
		END 
	end 
	 
	return(@idplta) 
END 

GO
IF OBJECT_ID('[dbo].[fnTraerPltaSeguimientos]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerPltaSeguimientos];
GO
-- ============================================= 
-- Author:		Gustavo R. Montero 
-- Create date: 03/03/2011 
-- Description:	Esta función trae las plantillas de seguimiento, dependiendo de la especialidad del usuario. 
--Modificado:	Gustavo R. Montero. 
--Mantis 4450 
-- 06/04/2011 
-- ============================================= 
CREATE FUNCTION [dbo].[fnTraerPltaSeguimientos]  
( 
	@codmed NVARCHAR(4) , 
	@TPAMBITO CHAR(1)  
) 
RETURNS BIGINT 
AS 
BEGIN 
	-- Declare the return variable here 
	--  
	declare @idplta bigint 
	set @idplta =( 
	select top 1 T_PLTA.ID_PLTA 
	from  
		T_PLTA  
	where T_PLTA.TP_PLTA = '8'  
	AND T_PLTA.COD_TP_CC = @TPAMBITO 
	AND T_PLTA.ESTADO_PLANTILLA = 1 
	AND T_PLTA.ID_ESP IN (select COD_ESP_MDXESP from dbo.T_MEDICOXESPEC where COD_MD_MDXESP =  @codmed) 
	ORDER BY	 
		T_PLTA.TP_PLTA, T_PLTA.NOMBRE_PLTA 
	) 
	--select TOP 1 T_PLTA.ID_PLTA from T_PLTA where T_PLTA.TP_PLTA = '8' AND T_PLTA.COD_TP_CC = @TPAMBITO AND T_PLTA.ID_ESP IN (select COD_ESP_MDXESP from dbo.T_MEDICOXESPEC where COD_MD_MDXESP =  @codmed) AND ESDEFAULT='1') 
	-- Return the result of the function 
	RETURN @idplta 
END 

GO
IF OBJECT_ID('[dbo].[fnContableInfoTerceroRecaja]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnContableInfoTerceroRecaja];
GO
              
/*****************************************************************************************************   
Funcion:  fnContableInfoTerceroRecaja   
Creado por:  Raul Bobadilla   
Fecha:   25-06-2012   
Descripcion: Trae la informacion del tercero para todo documento contable diferente a formas de pago relacionadas con bancos   
******************************************************************************************************/   
CREATE FUNCTION [dbo].[fnContableInfoTerceroRecaja]   
(   
 @iduneg    int,   
 @tpdoccont   nvarchar(2),   
 @numdoccont   smallint,   
 @consecont   bigint   
)   
   
RETURNS @TEMPTABLE TABLE    
(   
 NOM_TERC_MOVCONT  nvarchar(100),   
 TP_IDTER_MOVCONT  nvarchar(2),   
 IDENT_TER_MOVCONT  nvarchar(20),   
 SUC_MOVCONT    nvarchar(20)   
)   
   
AS   
BEGIN    
   
declare @idconv    bigint   
declare @tpconv    bigint    
declare @idapb    bigint    
   
declare @nomtercero   nvarchar(30)   
declare @tpidenttercero  nvarchar(2)   
declare @numidenttercero nvarchar(20)   
declare @sucmovcont   nvarchar(20)   
   
declare @tpidentpcte  nvarchar(2)   
declare @numidentpcte  nvarchar(20)   
declare @nompcte   nvarchar(200)   
   
declare @tpidentapb   nvarchar(2)   
declare @numidentapb  nvarchar(20)   
declare @nomapb    nvarchar(100)   
declare @nomsucmovcont  nvarchar(20)   
   
declare @idtercero   bigint   
declare @nomtercerotmp  nvarchar(30)   
declare @tpidenttercerotmp nvarchar(2)   
declare @numidenttercerotmp nvarchar(20)   
   
declare @nomuneg   nvarchar(50)   
declare @tpidentemp   nvarchar(3)   
declare @numidentemp  nvarchar(20)   
   
declare @pctextercero  bit   
   
declare @tprecaja   nvarchar(2)   
   
set @idconv = isnull(( select id_conv_recaja     
      from t_recaja    
      where nu_recaja=@consecont    
      and  id_uneg = @iduneg) ,0)   
         
set @tpidentpcte = isnull((select distinct   
        pc.tp_id_pcte    
      from t_pacientes pc    
        inner join t_recaja rec on pc.id_pcte = rec.id_pcte    
      where rec.id_uneg = @iduneg    
        and rec.nu_recaja = @consecont), '')   
           
set @numidentpcte = isnull((select distinct    
         pc.num_id_pcte     
       from t_pacientes pc    
         inner join t_recaja rec on pc.id_pcte = rec.id_pcte    
       where rec.id_uneg = @iduneg    
         and rec.nu_recaja = @consecont), '')    
   
set @nompcte = isnull( (select pc.pri_apell_pcte + ' '  +    
      isnull(pc.seg_apell_pcte,'') + ' ' +    
      pc.pri_nom_pcte + ' ' +    
      isnull(pc.seg_nom_pcte,'')     
    from t_pacientes pc   
    where pc.tp_id_pcte = @tpidentpcte    
      and pc.num_id_pcte = @numidentpcte ),'' )         
           
   
   
set @idtercero = isnull(( select id_tercero     
       from t_recaja    
       where nu_recaja=@consecont    
         and id_uneg = @iduneg) ,0)   
    
set @nomtercerotmp = isnull((select nom_tercero from t_tercero where id_tercero = @idtercero), '' )         
set @tpidenttercerotmp = isnull((select tp_id_tercero from t_tercero where id_tercero = @idtercero), '' )     
set @numidenttercerotmp = isnull((select num_id_tercero from t_tercero where id_tercero = @idtercero), '' )    
         
set @nomuneg =(select nom_uneg from t_unid_negoc where id_uneg = @iduneg)   
set @tpidentemp =(select id_tpiden_emp from t_emp)   
set @numidentemp =(select iden_emp from t_emp)   
       
    
set @pctextercero =(select pctepar_ter_uneg from t_unid_negoc where id_uneg=@iduneg)   
    
set @tprecaja = ( select tipo_recaja     
     from t_recaja    
     where nu_recaja=@consecont    
       and id_uneg = @iduneg)   
     
     
if @idconv = 0    
begin   
 set @tpconv=0    
 set @idapb=0   
 set @tpidentapb = ''   
 set @numidentapb = ''   
 set @nomapb = ''   
 set @nomsucmovcont = ''   
end   
else   
 begin   
 set @tpconv=(select id_tp_conv from t_convenios where id_conv=@idconv)   
 set @idapb = (select distinct   
        pc.ID_PCTE    
      from t_pacientes pc    
        inner join t_recaja rec on pc.id_pcte = rec.id_pcte    
      where rec.id_uneg = @iduneg    
        and rec.nu_recaja = @consecont )   
 set @tpidentapb =(select TP_ID_PCTE from T_PACIENTES where  ID_PCTE=@idapb)   
 set @numidentapb =(select NUM_ID_PCTE from T_PACIENTES where  ID_PCTE=@idapb)   
 set @nomapb =(select PRI_NOM_PCTE + ' ' + SEG_NOM_PCTE + ' ' + PRI_APELL_PCTE + ' ' + SEG_APELL_PCTE from T_PACIENTES where  ID_PCTE=@idapb)   
 set @nomsucmovcont = (select sc.cd_alt_suc    
       from t_sucursal_apb sc   
         inner join t_convenios cn on sc.id_suc = cn.id_sucapb_conv   
       where  cn.id_conv = @idconv)   
end   
   
--Abono   
if @tprecaja = '9'    
begin   
 insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
        [TP_IDTER_MOVCONT],   
        [IDENT_TER_MOVCONT],   
        [SUC_MOVCONT])   
      Values ( substring(@nompcte,1,30),   
        '2',   
        substring(@numidentpcte,1,20),   
        '')   
return   
end   
      
   
if @tpconv = 8   
begin    
 if  @pctextercero = 1   
 begin    
  --IF @tpidentpcte ='CC'   
  --BEGIN   
   SET @tpidentpcte='2'   
  --END   
   
  insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
         [TP_IDTER_MOVCONT],   
         [IDENT_TER_MOVCONT],   
         [SUC_MOVCONT])   
       Values ( @nompcte,   
         @tpidentpcte,   
         @numidentpcte,   
         substring(@nomsucmovcont,1,20))   
 end    
 else   
 begin    
  if @idapb <> 0   
  begin    
   set @nomtercero = @nomapb   
   set @tpidenttercero =  @tpidentapb   
   set @numidenttercero = @numidentapb   
   set @sucmovcont = @nomsucmovcont   
   
   insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
          [TP_IDTER_MOVCONT],   
          [IDENT_TER_MOVCONT],   
          [SUC_MOVCONT])   
        Values ( substring(@nomtercero,1,30),   
          substring(   
           (CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END )   
          ,1,2),   
          substring(@numidenttercero,1,20),   
          substring(@sucmovcont,1,20))   
  end    
  else   
  begin    
      
   if @idtercero <> 0   
   begin   
    set @nomtercero = @nomtercerotmp   
    set @tpidenttercero = @tpidenttercerotmp   
    set @numidenttercero = @numidenttercerotmp   
    set @sucmovcont = ''   
    insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
           [TP_IDTER_MOVCONT],   
           [IDENT_TER_MOVCONT],   
           [SUC_MOVCONT])   
         Values ( substring(@nomtercero,1,30),   
           substring((CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END ),1,2),   
           substring(@numidenttercero,1,20),   
           substring(@sucmovcont,1,20))   
              
   end   
   else   
   begin   
      
    set @nomtercero = @nomuneg   
    set @tpidenttercero = @tpidentemp   
    set @numidenttercero = @numidentemp   
    set @sucmovcont = ''   
    insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
           [TP_IDTER_MOVCONT],   
           [IDENT_TER_MOVCONT],   
           [SUC_MOVCONT])   
         Values ( substring(@nomtercero,1,30),   
           substring((CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END ),1,2),   
           substring(@numidenttercero,1,20),   
           substring(@sucmovcont,1,20))   
              
   end     
      
  end   
 end   
end   
else   
begin   
 if @idapb <> 0   
 begin   
    
  set @nomtercero = @nomapb   
  set @tpidenttercero = @tpidentapb   
  set @numidenttercero = @numidentapb   
  set @sucmovcont = @nomsucmovcont   
   
  insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
         [TP_IDTER_MOVCONT],   
         [IDENT_TER_MOVCONT],   
         [SUC_MOVCONT])   
       Values ( substring(@nomtercero,1,30),   
         substring((CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END ),1,2),   
         substring(@numidenttercero,1,20),   
         substring(@sucmovcont,1,20))   
              
 end   
 else   
 begin   
      
  if @idtercero <> 0   
  begin   
   set @nomtercero = @nomtercerotmp   
   set @tpidenttercero = @tpidenttercerotmp   
   set @numidenttercero = @numidenttercerotmp   
   set @sucmovcont = ''   
   insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
          [TP_IDTER_MOVCONT],   
          [IDENT_TER_MOVCONT],   
          [SUC_MOVCONT])   
        Values ( substring(@nomtercero,1,30),   
          substring((CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END ),1,2),   
          substring(@numidenttercero,1,20),   
          substring(@sucmovcont,1,20))   
             
  end   
  else   
  begin   
     
   set @nomtercero = @nomuneg   
   set @tpidenttercero = @tpidentemp   
   set @numidenttercero = @numidentemp   
   set @sucmovcont = ''   
   insert into @TEMPTABLE ( [NOM_TERC_MOVCONT],   
          [TP_IDTER_MOVCONT],   
          [IDENT_TER_MOVCONT],   
          [SUC_MOVCONT])   
        Values ( substring(@nomtercero,1,30),   
          substring((CASE   
            WHEN @tpidenttercero = 'NI' THEN '1'   
           WHEN @tpidenttercero = 'CC' THEN '2'   
           WHEN @tpidenttercero = 'CE' THEN '3'   
           ELSE @tpidenttercero   
           END ),1,2),   
          substring(@numidenttercero,1,20),   
          substring(@sucmovcont,1,20))   
             
  end          
     
 end   
end   
    
return    
   
END     

GO
IF OBJECT_ID('[dbo].[fnTraerRegistroscontabilizaDescuento]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerRegistroscontabilizaDescuento];
GO
-- ============================================= 
-- Author:		jsepulveda 
-- Create date: 06/11/2013 
-- Description:	funcion que contabiliza los descuentos para la incorporacion de los centros de costo si  
-- la factura solo tiene servicios de uno solo 
-- ============================================= 
CREATE FUNCTION [dbo].[fnTraerRegistroscontabilizaDescuento] 
( 
	@idUneg AS BIGINT, 
	@tpDocCont Nvarchar (2), 
	@NumDocCont int, 
	@ConseCont BIGINT 
) 
 
RETURNS @tblcitasxdia TABLE(ID_CC nvarchar(5), COD_ALTER_CC nvarchar(20),ID_AREA nvarchar(5),COD_ALTER_AREA nvarchar(20)) 
AS 
BEGIN 
insert into @tblcitasxdia 
	SELECT DISTINCT cc.ID_CC,cc.COD_ALTER_CC, ar.ID_AREA, ar.COD_ALTER_AREA 
	FROM T_MVTOS mvto 
	inner join T_MVTOSXFACPAC mvfp on mvto.id_mvto=mvfp.IDMVTO_MVTOXFACPAC 
	inner join t_fac_pac fp on mvfp.UNEGFACPAC_MVTOXFACPAC = fp.ID_UNEG_FACPAC 
			and mvfp.NUFACPAC_MVTOXFACPAC = fp.NU_FACPAC 
			and mvfp.PREFACPAC_MVTOXFACPAC = fp.PRE_FACPAC 
	inner join t_facpac_cont fpc on fp.ID_UNEG_FACPAC= fpc.ID_UNEG_FPA_CONT 
			and fp.NU_FACPAC= fpc.NU_FACPAC_CONT 
	inner join t_cc cc on mvto.CODCC_MVTO = cc.id_cc 
	inner join t_area ar on cc.ID_AREA_CC = ar.ID_AREA 
	where  fpc.CONS_DOC_CONT = @ConseCont 
			AND fpc.TP_DOC_CONT = @tpDocCont 
			AND fpc.NU_DOC_CONT = @NumDocCont 
			AND fp.ID_UNEG_FACPAC=@idUneg; 
RETURN  
END 

GO
IF OBJECT_ID('[dbo].[fnContableInfoTerceroNotaxCxC]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnContableInfoTerceroNotaxCxC];
GO
              
/*****************************************************************************************************     
Funcion:  fnContableInfoTerceroNotaxCxC     
Creado por:  Raul Bobadilla     
Fecha:   21-08-2012     
Descripcion: Trae la informacion del tercero en notas de recaudo relacionadas con una cxc     
     
@tpinfo : 0 = tpidenttercero, 1 = numidenttercero, 2 = nomtercero, 3 = sucmovcontable      
     
Modificado por: Yamir Sierra     
Fecha:   23/01/2017     
Descripcion: Se ajusto el campo del codigo alterno     
******************************************************************************************************/     
CREATE FUNCTION [dbo].[fnContableInfoTerceroNotaxCxC]     
(     
 @iduneg   int,     
 @idcxc   bigint,     
 @tpinfo   tinyint     
)     
     
returns nvarchar(30)     
     
AS     
     
BEGIN     
     
declare @pctextercero  bit     
declare @tpdoccxc   nvarchar(2)     
declare @idtercero   bigint     
declare @idconv    bigint     
declare @tpconv    bigint      
declare @tpidpcte   nvarchar(2)     
declare @numidentpcte  nvarchar(20)     
declare @nompcte   nvarchar(200)     
declare @tpidentapb   nvarchar(50)     
declare @numidentapb  nvarchar(13)     
declare @idapb    int     
declare @nomapb    nvarchar(100)     
declare @nomsucmovcont  nvarchar(20)     
declare @nomuneg   nvarchar(100)     
declare @tpidentemp   nvarchar(3)     
declare @numidentemp  nvarchar(20)     
declare @idsucsubmovcont nvarchar(20)     
     
declare @tpidenttercero  nvarchar(2)     
declare @numidenttercero nvarchar(20)      
declare @nomtercero   nvarchar(30)      
declare @sucmovcont   nvarchar(20)     
declare @sucsubmovcont  nvarchar(20)   
  
IF EXISTS (  
    SELECT 1   
    FROM HISTORICO_RECAJA_DOCPCTE_X_DOCNOOPER H  
    INNER JOIN t_cuentasxcobrar C ON H.NU_FACPAC = C.COD_INT_CONT  
    WHERE C.ID_CXC = @idcxc  
)  
BEGIN  
    SET @idcxc = @idcxc + 1;  
END  
  
  
DECLARE @CONCEPTOSNOOPER NVARCHAR(50)  
SET @CONCEPTOSNOOPER = ISNULL((SELECT TOP 1 ID_CONCEPTO FROM T_CONCEPTOS_NO_OPER AS T1 WHERE T1.NOMBRE_CONCEPTO LIKE '%RECAUDO COPAGO%'),0)   
  
  
  
  
      
SET @pctextercero = (SELECT pctepar_ter_uneg FROM t_unid_negoc WHERE id_uneg=@iduneg)     
     
SET @tpdoccxc = (SELECT tp_doc FROM t_cuentasxcobrar WHERE id_cxc = @idcxc)  
  
  
  
     
SET @idtercero = (SELECT id_tercero FROM t_cuentasxcobrar WHERE id_cxc = @idcxc)     
     
SET @idconv = isnull((SELECT id_conv FROM t_cuentasxcobrar WHERE id_cxc = @idcxc),0)     
           
SET @tpidpcte = isnull((SELECT DISTINCT     
       pc.tp_id_pcte      
      FROM t_pacientes pc      
       INNER JOIN t_cuentasxcobrar cxc on pc.id_pcte = cxc.id_pcte        
      WHERE id_cxc = @idcxc),'')     
             
SET @numidentpcte = isnull((SELECT DISTINCT     
        pc.num_id_pcte      
       FROM t_pacientes pc      
        INNER JOIN t_cuentasxcobrar cxc on pc.id_pcte = cxc.id_pcte        
       WHERE id_cxc = @idcxc),'')     
     
SET @nompcte = (SELECT pc.pri_apell_pcte + ' '  +      
     isnull(pc.seg_apell_pcte,'') + ' ' +      
     pc.pri_nom_pcte + ' ' +      
     isnull(pc.seg_nom_pcte,'')       
    FROM t_pacientes pc     
    WHERE pc.tp_id_pcte = @tpidpcte      
     and pc.num_id_pcte = @numidentpcte)           
          
SET @idapb = isnull((SELECT DISTINCT      
      ap.id_apb       
     FROM t_convenios cn     
      INNER JOIN t_sucursal_apb sc on cn.id_sucapb_conv = sc.id_suc     
      INNER JOIN t_apb ap on sc.id_apb_suc= ap.id_apb     
     WHERE cn.id_conv=@idconv),0)       
           
           
SET @nomuneg = (SELECT nom_uneg FROM t_unid_negoc WHERE id_uneg = @iduneg)     
SET @tpidentemp = (SELECT id_tpiden_emp FROM t_emp)     
SET @numidentemp = (SELECT iden_emp FROM t_emp)                
     
if @idconv = 0      
 BEGIN     
  SET @tpconv=0      
  SET @idapb=0     
  SET @nomapb = ''     
  SET @tpidentapb = ''     
  SET @numidentapb = ''     
  SET @sucmovcont = ''     
 END     
ELSE     
 BEGIN     
  SET @tpconv = (SELECT id_tp_conv FROM t_convenios WHERE id_conv = @idconv)     
  SET @idapb = (SELECT t_apb.id_apb       
      FROM t_convenios     
       INNER JOIN t_sucursal_apb on t_convenios.id_sucapb_conv = t_sucursal_apb.id_suc     
       INNER JOIN t_apb on t_sucursal_apb.id_apb_suc = t_apb.id_apb     
      WHERE t_convenios.id_conv = @idconv)     
  SET @nomapb = (SELECT nom_apb FROM t_apb WHERE id_apb = @idapb)     
  SET @tpidentapb = (SELECT tipo_doc_apb FROM t_apb WHERE id_apb = @idapb)     
  SET @numidentapb = (SELECT nit_apb FROM t_apb WHERE id_apb = @idapb)     
  SET @nomsucmovcont = (SELECT sc.cd_alt_suc      
       FROM t_sucursal_apb sc     
        INNER JOIN t_convenios cn on sc.id_suc = cn.id_sucapb_conv     
       WHERE cn.id_conv = @idconv)     
  SET @idsucsubmovcont = (SELECT TOP 1 CC.COD_ALTER_CC     
       FROM T_GLOSA_CXC GC      
        INNER JOIN T_GLOSA_CXC_MVTO GCM ON GC.ID_GLOSA_CXC = GCM.ID_GLOSA_CXC     
        INNER JOIN T_MVTOS M ON GCM.ID_MVTO = M.ID_MVTO     
        INNER JOIN T_CC CC ON M.CODCC_MVTO = CC.ID_CC     
       WHERE GC.ID_CXC = @idcxc)     
  IF (@idsucsubmovcont is null)     
   BEGIN     
    SET @idsucsubmovcont = '999'     
   END     
 END     
     
--Doc Pcte como cxc     
if @tpdoccxc = '1'     
 BEGIN     
  if @tpconv = 8     
   BEGIN      
    if  @pctextercero = 1     
     BEGIN      
      SET @tpidenttercero = '2'     
      SET @numidenttercero = @numidentpcte     
      SET @nomtercero= @nompcte     
      SET @sucmovcont = @nomsucmovcont     
      SET @sucsubmovcont = @idsucsubmovcont      
     END     
    ELSE     
     BEGIN      
      if @idapb <> 0     
       BEGIN      
        SET @tpidenttercero =  CASE WHEN @tpidentapb = '1' THEN 'NI' END     
        SET @numidenttercero = @numidentapb     
        SET @nomtercero = @nomapb     
        SET @sucmovcont= @nomsucmovcont     
        SET @sucsubmovcont = @idsucsubmovcont      
       END     
      ELSE     
       BEGIN          
        SET @tpidenttercero = @tpidentemp     
        SET @numidenttercero = @numidentemp     
        SET @nomtercero = @nomuneg     
        SET @sucmovcont = ''     
        SET @sucsubmovcont = ''     
       END     
     END     
   END     
  ELSE     
   BEGIN     
    if @idapb <> 0     
     BEGIN     
      SET @tpidenttercero = CASE WHEN @tpidentapb = '1' THEN 'NI' END     
      SET @numidenttercero = @numidentapb     
      SET @nomtercero = @nomapb      
      SET @sucmovcont = @nomsucmovcont     
      SET @sucsubmovcont = @idsucsubmovcont      
     END     
    ELSE     
     BEGIN     
      SET @tpidenttercero =  @tpidentemp     
      SET @numidenttercero = @numidentemp     
      SET @nomtercero = @nomuneg     
      SET @sucmovcont = ''     
      SET @sucsubmovcont = ''     
     END     
   END     
 END     
     
     
  
  
  
--Doc Noper como cxc     
if @tpdoccxc = '3'     
 BEGIN    
   
 SET @tpidenttercero =   
    CASE  
        WHEN @CONCEPTOSNOOPER <> 0 THEN  
            (SELECT T2.TP_ID_PCTE   
             FROM T_CUENTASXCOBRAR T1   
             INNER JOIN T_PACIENTES T2 ON T1.ID_PCTE = T2.ID_PCTE   
             WHERE T1.ID_CXC = @idcxc)  
        ELSE  
            (SELECT tp_id_tercero   
             FROM t_tercero   
             WHERE id_tercero = @idtercero)  
    END  
  
 SET @numidenttercero =   
    CASE  
        WHEN @CONCEPTOSNOOPER <> 0 THEN  
            (SELECT T2.NUM_ID_PCTE   
             FROM T_CUENTASXCOBRAR T1   
             INNER JOIN T_PACIENTES T2 ON T1.ID_PCTE = T2.ID_PCTE   
             WHERE T1.ID_CXC = @idcxc)  
        ELSE  
            (SELECT num_id_tercero nom_tercero FROM t_tercero WHERE id_tercero = @idtercero)  
    END  
  
  
 SET @nomtercero =   
    CASE  
        WHEN @CONCEPTOSNOOPER <> 0 THEN  
            (SELECT T2.PRI_NOM_PCTE + ' ' + T2.SEG_NOM_PCTE + ' ' + T2.PRI_APELL_PCTE + ' ' + T2.SEG_APELL_PCTE   
             FROM T_CUENTASXCOBRAR T1   
             INNER JOIN T_PACIENTES T2 ON T1.ID_PCTE = T2.ID_PCTE   
             WHERE T1.ID_CXC = @idcxc)  
        ELSE  
            (SELECT tp_id_tercero   
             FROM t_tercero   
             WHERE id_tercero = @idtercero)  
    END  
    
  SET @sucmovcont =  ''     
  SET @sucsubmovcont = ''     
 END     
     
--Doc Apb como cxc     
if @tpdoccxc = '2'     
 BEGIN     
  SET @tpidenttercero = CASE WHEN @tpidentapb = '1' THEN 'NI' END     
  SET @numidenttercero = @numidentapb     
  SET @nomtercero = @nomapb     
  SET @sucmovcont =  @nomsucmovcont     
  SET @sucsubmovcont = @idsucsubmovcont     
 END     
       
--@tpinfo : 0 = tpidenttercero, 1 = numidenttercero, 2 = nomtercero, 3 = sucmovcontable     
declare @valor  nvarchar(30)     
      
if @tpinfo  = 0      
 BEGIN     
  SET @valor = substring(@tpidenttercero,1,2)     
 END      
     
if @tpinfo  = 1      
 BEGIN     
  SET @valor = substring(@numidenttercero,1,20)     
 END      
     
if @tpinfo  = 2      
 BEGIN     
  SET @valor = substring(@nomtercero,1,30)     
 END      
     
if @tpinfo  = 3      
 BEGIN     
  SET @valor = substring(@sucmovcont,1,20)     
 END      
     
if @tpinfo  = 4     
 BEGIN     
  SET @valor = substring(@sucsubmovcont,1,20)     
 END     
return @valor     
END 
GO
IF OBJECT_ID('[dbo].[fnTraerServiciosProgramacion_CX]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerServiciosProgramacion_CX];
GO
/***************************************************************************************************** 
Nombre :		fnTraerServiciosProgramacion_CX 
Creado por:		LIVE IT - Juan G. Muñoz 
fecha:			29/05/2011 
Descripcion:	Funcion que retorna una tabla html con la informacion de los servicios programados en una sala de reserva 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerServiciosProgramacion_CX] ( 
	@ID_PRG_CX bigint 
) 
RETURNS NVARCHAR(MAX) 
AS 
 
BEGIN 
	DECLARE @Servicio AS NVARCHAR(512) 
	DECLARE @tblServicio AS NVARCHAR(MAX) 
	DECLARE ServiciosCursor CURSOR FOR 
		SELECT	T_SER.NOM_SER 
		FROM	T_DETALLE_CX 
				INNER JOIN T_SER ON T_DETALLE_CX.COD_SER = T_SER.COD_SER 
		WHERE	T_DETALLE_CX.ID_PRG_CX = @ID_PRG_CX 
	SET @tblServicio = '<table>' 
	OPEN ServiciosCursor  
	FETCH NEXT FROM ServiciosCursor  
	INTO @Servicio 
	WHILE @@FETCH_STATUS = 0 
	BEGIN 
		SET @tblServicio = @tblServicio + '<tr><td class="cuerpoTabla100p" title="' + @Servicio +'">'+ SUBSTRING(@Servicio,0,50) +'</td></tr>' 
		FETCH NEXT FROM ServiciosCursor  
		INTO @Servicio 
	END 
	SET @tblServicio = @tblServicio + '</table>' 
	CLOSE ServiciosCursor  
	DEALLOCATE ServiciosCursor  
	RETURN @tblServicio 
END 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCCartera]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCCartera];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCCartera 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera  
Modificado por:	Yamir Sierra 
Fecha:			31-03-2014 
Descripcion:	Incorpora el campo dias_promedio_estado, que detemrina el promedio de la cantidad de dias 
				que se encuentra en ese estado 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCCartera] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@uneglote		smallint,  
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_est_cta			nvarchar(2) not null, 
							id_estado_rad		int not null, 
							id_uneg				int not null, 
							fecha_inicial		datetime  null, 
							fecha_final			datetime  null, 
							nom_est_cta			nvarchar(20) not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							ruta				nvarchar(100) not null, 
							num_idcxc			bigint not null, 
							saldo	            float not null, 
							dias_promedio		int not null, 
							uneg_lote			smallint, 
							-- YSierra			31/03/2014			Mantis 3891 
							dias_promedio_estado	int not null 
 ) 
as 
begin 
 
if @uneglote = 0 
begin 
insert into @tblcxc 
	select	distinct 
				histo.id_est_cta, 
				isnull(historad.id_estado_rad, 0) as  id_estado_rad, 
				@iduneg as id_uneg, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				'En Cartera' as nom_est_cta, 
				( 
					case  
							when historad.id_estado_rad = '0' then 'En Lote' 
							when historad.id_estado_rad = '1' then 'Recibida' 
							when historad.id_estado_rad = '2' then 'Enviada' 
							when historad.id_estado_rad = '3' then 'Confirmada' 
							when historad.id_estado_rad = '4' then 'Devuelta' 
							when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
							when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
						end 
				) as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count( distinct cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(cxc.saldo),0) as saldo, 
				isnull(avg(datediff(day, historad.fecha_entrega_rad , getdate())),0) as dias_promedio, 
				@uneglote as uneg_lote,										 
				-- YSierra			31/03/2014			Mantis 3891 
				isnull(avg(datediff(day, histo.FECHA_HISTO_CTA , getdate())),0) as dias_promedio_estado 
				-- 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg = @iduneg  
				and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '2' 
				and cxc.saldo <> 0				 
	group by	histo.id_est_cta, 
				cxc.id_uneg_lote, 
				id_estado_rad 
 
end 
else 
begin 
 
insert into @tblcxc 
	select	distinct 
				histo.id_est_cta, 
				isnull(historad.id_estado_rad, 0) as  id_estado_rad, 
				@iduneg as id_uneg, 
				@fechainicial as fecha_inicial, 
				@fechafinal as fecha_final, 
				'En Cartera' as nom_est_cta, 
				( 
					case  
							when historad.id_estado_rad = '0' then 'En Lote' 
							when historad.id_estado_rad = '1' then 'Recibida' 
							when historad.id_estado_rad = '2' then 'Enviada' 
							when historad.id_estado_rad = '3' then 'Confirmada' 
							when historad.id_estado_rad = '4' then 'Devuelta' 
							when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
							when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
						end 
				) as nombre_estado_rad, 
				( select	ruta  
					from	t_estado_rad  
					where	id_estado_rad = 0 
				) as ruta, 
				isnull(count( distinct cxc.id_cxc),0) as num_idcxc, 
				isnull(sum(cxc.saldo),0) as saldo, 
				isnull(avg(datediff(day, historad.fecha_entrega_rad , getdate())),0) as dias_promedio, 
				@uneglote as uneg_lote,										 
				-- YSierra			31/03/2014			Mantis 3891 
				isnull(avg(datediff(day, histo.FECHA_HISTO_CTA, getdate())),0) as dias_promedio_estado 
				-- 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg_lote = @iduneg  
				and cxc.id_tercero = isnull(@idtercero, cxc.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '2' 
				and cxc.saldo <> 0				 
	group by	histo.id_est_cta, 
				cxc.id_uneg_lote, 
				id_estado_rad 
				 
end 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetCartera]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetCartera];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetCartera 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en cartera 
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetCartera] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@estadorad		nvarchar(2), 
	@uneglote		smallint,		 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
if @uneglote = 0 
begin 
 
insert into @tblcxc 
		select	distinct 
				cxc.id_cxc, 
				un.id_uneg, 
				un.nom_uneg, 
				(	select	t_unid_negoc.nom_uneg 
					from	t_unid_negoc 
					where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
				) as nom_uneg_lote, 
				ter.id_tercero, 
				ter.nom_tercero, 
				isnull(ap.id_apb, 0) as id_apb, 
				isnull(ap.nom_apb, '') as nom_apb, 
				cxc.cod_int_cont, 
				cxc.tp_doc_cont, 
				cxc.nu_tp_cont, 
				cxc.cons_cont, 
				(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.cons_cont)),' ') 
				) as doc_contable,	 
				cxc.fecha_gen, 
				cxc.fecha_venc_gen,  
				cxc.fecha_radicacion, 
				cxc.fecha_venc_rad, 
				cxc.vlr_total, 
				cxc.vlr_db_cont, 
				cxc.vlr_cr_cont, 
				cxc.vlr_recaudo_cont, 
				cxc.vlr_glosado, 
				cxc.vlr_sin_glosa, 
				cxc.saldo, 
				isnull(historad.id_estado_rad, 0) as id_estado_rad, 
				( 
					case  
						when historad.id_estado_rad = '0' then 'En Lote' 
						when historad.id_estado_rad = '1' then 'Recibida' 
						when historad.id_estado_rad = '2' then 'Enviada' 
						when historad.id_estado_rad = '3' then 'Confirmada' 
						when historad.id_estado_rad = '4' then 'Devuelta' 
						when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
						when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
					else 
						'En Lote'			 
					end 
				) as nombre_estado_rad, 
				histo.id_est_cta, 
				'En Cartera' as nom_est_cta								 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				left join t_apb ap on ter.id_tercero = ap.id_tercero	 
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg = @iduneg  
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and historad.id_estado_rad = @estadorad		 
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '2' 
				and cxc.saldo <> 0 
				 
end 
else 
begin 
 
 
insert into @tblcxc 
		select	distinct 
				cxc.id_cxc, 
				un.id_uneg, 
				un.nom_uneg, 
				(	select	t_unid_negoc.nom_uneg 
					from	t_unid_negoc 
					where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
				) as nom_uneg_lote, 
				ter.id_tercero, 
				ter.nom_tercero, 
				isnull(ap.id_apb, 0) as id_apb, 
				isnull(ap.nom_apb, '') as nom_apb, 
				cxc.cod_int_cont, 
				cxc.tp_doc_cont, 
				cxc.nu_tp_cont, 
				cxc.cons_cont, 
				(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.cons_cont)),' ') 
				) as doc_contable,	 
				cxc.fecha_gen, 
				cxc.fecha_venc_gen,  
				cxc.fecha_radicacion, 
				cxc.fecha_venc_rad, 
				cxc.vlr_total, 
				cxc.vlr_db_cont, 
				cxc.vlr_cr_cont, 
				cxc.vlr_recaudo_cont, 
				cxc.vlr_glosado, 
				cxc.vlr_sin_glosa, 
				cxc.saldo, 
				isnull(historad.id_estado_rad, 0) as id_estado_rad, 
				( 
					case  
						when historad.id_estado_rad = '0' then 'En Lote' 
						when historad.id_estado_rad = '1' then 'Recibida' 
						when historad.id_estado_rad = '2' then 'Enviada' 
						when historad.id_estado_rad = '3' then 'Confirmada' 
						when historad.id_estado_rad = '4' then 'Devuelta' 
						when historad.id_estado_rad = '5' then 'Devuelta a Facturacion' 
						when historad.id_estado_rad = '6' then 'Anulada Radicacion' 
					else 
						'En Lote'			 
					end 
				) as nombre_estado_rad, 
				histo.id_est_cta, 
				'En Cartera' as nom_est_cta								 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				left join t_apb ap on ter.id_tercero = ap.id_tercero	 
				inner join t_radicacion_cxc rad on cxc.id_cxc = rad.id_cxc  
				inner join t_histo_radicacion_cxc historad on rad.id_radicacion = historad.id_radicacion 
		where	cxc.id_uneg_lote = @iduneg  
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and historad.id_histo_rad = rad.id_historad  
				and historad.id_estado_rad = @estadorad		 
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '2' 
				and cxc.saldo <> 0 
				 
end						 
return  
 
end 

GO
IF OBJECT_ID('[dbo].[fnTraerTotalesCxCDetFactConLote]', 'FN') IS NOT NULL DROP FUNCTION [dbo].[fnTraerTotalesCxCDetFactConLote];
GO
/***************************************************************************************************** 
Procedimiento:	fnTraerTotalesCxCDetFactConLote 
Creado por:		Raul Bobadilla 
Fecha:			03-06-2011 
Descripcion:	Trae las cxc que estan actualmente en facturacion y con lote  
 
Modificado por:	Yamir Sierra 
Fecha:			04/12/2015 
Descripcion:	Se cambio el ancho de las columnas nom_tercero y nom_apb a 250 caracteres 
******************************************************************************************************/ 
CREATE FUNCTION [dbo].[fnTraerTotalesCxCDetFactConLote] 
 
( 
	@iduneg			int, 
	@idtercero		bigint = null, 
	@uneglote		smallint, 
	@fechainicial	datetime = null, 
	@fechafinal		datetime = null 
 
) 
 
returns @tblcxc table	(	id_cxc				bigint not null, 
							id_uneg				int not null, 
							nom_uneg			nvarchar(50) not null, 
							nom_uneg_lote		nvarchar(50) not null, 
							id_tercero			bigint not null, 
							nom_tercero			nvarchar(250) not null, 
							id_apb				int not null, 
							nom_apb				nvarchar(250) not null, 
							cod_int_cont		bigint not null, 
							tp_doc_cont			nvarchar(1) not null, 
							nu_tp_cont			smallint not null, 
							cons_cont			bigint	not null, 
							doc_contable		nvarchar(50) not null,	 
							fecha_gen			datetime not null, 
							fecha_venc_gen		datetime not null, 
							fecha_radicacion	datetime null, 
							fecha_venc_rad      datetime null, 
							vlr_total			float not null, 
							vlr_db_cont			float not null, 
							vlr_cr_cont			float not null, 
							vlr_recaudo_cont	float not null, 
							vlr_glosado			float not null, 
							vlr_sin_glosa		float not null, 
							saldo				float not null, 
							id_estado_rad		int not null, 
							nombre_estado_rad	nvarchar(20) not null, 
							id_est_cta			nvarchar(2) not null, 
							nom_est_cta			nvarchar(20) not null 
							 
 ) 
as 
begin 
 
if @uneglote = 0 
begin 
insert into @tblcxc 
	 
			select distinct	 
				cxc.id_cxc, 
				un.id_uneg, 
				un.nom_uneg, 
				isnull((	select	t_unid_negoc.nom_uneg 
					from	t_unid_negoc 
					where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
				), '') as nom_uneg_lote, 
				ter.id_tercero, 
				ter.nom_tercero, 
				isnull(ap.id_apb, 0) as id_apb, 
				isnull(ap.nom_apb, '') as nom_apb, 
				cxc.cod_int_cont, 
				cxc.tp_doc_cont, 
				cxc.nu_tp_cont, 
				cxc.cons_cont, 
				(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.cons_cont)),' ') 
				) as doc_contable,	 
				cxc.fecha_gen, 
				cxc.fecha_venc_gen,  
				cxc.fecha_radicacion, 
				cxc.fecha_venc_rad, 
				cxc.vlr_total, 
				cxc.vlr_db_cont, 
				cxc.vlr_cr_cont, 
				cxc.vlr_recaudo_cont, 
				cxc.vlr_glosado, 
				cxc.vlr_sin_glosa, 
				cxc.saldo, 
				0 as id_estado_rad, 
				'En Lote'			 
				 as nombre_estado_rad, 
				histo.id_est_cta, 
				'En Facturacion' as nom_est_cta 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				left join t_apb ap on ter.id_tercero = ap.id_tercero	 
		where	cxc.id_uneg = @iduneg  
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '1' 
				and cxc.saldo <> 0 
				and cxc.id_cxc in (select top 1 hxf.id_cxc  
										from	t_histo_fact_cxc hxf  
										where	cxc.id_cxc = hxf.id_cxc 	   
												and hxf.est_fact_cxc = '1' 
									order by	hxf.fecha_reg desc) 
 
												 
end 
else 
begin 
 
insert into @tblcxc 
	 
			select distinct	 
				cxc.id_cxc, 
				un.id_uneg, 
				un.nom_uneg, 
				isnull((	select	t_unid_negoc.nom_uneg 
					from	t_unid_negoc 
					where	t_unid_negoc.id_uneg = cxc.id_uneg_lote 
				), '') as nom_uneg_lote, 
				ter.id_tercero, 
				ter.nom_tercero, 
				isnull(ap.id_apb, 0) as id_apb, 
				isnull(ap.nom_apb, '') as nom_apb, 
				cxc.cod_int_cont, 
				cxc.tp_doc_cont, 
				cxc.nu_tp_cont, 
				cxc.cons_cont, 
				(	isnull((convert(nvarchar, cxc.tp_doc_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.nu_tp_cont)),' ') + ' ' + 
					isnull((convert(nvarchar, cxc.cons_cont)),' ') 
				) as doc_contable,	 
				cxc.fecha_gen, 
				cxc.fecha_venc_gen,  
				cxc.fecha_radicacion, 
				cxc.fecha_venc_rad, 
				cxc.vlr_total, 
				cxc.vlr_db_cont, 
				cxc.vlr_cr_cont, 
				cxc.vlr_recaudo_cont, 
				cxc.vlr_glosado, 
				cxc.vlr_sin_glosa, 
				cxc.saldo, 
				0 as id_estado_rad, 
				'En Lote'			 
				 as nombre_estado_rad, 
				histo.id_est_cta, 
				'En Facturacion' as nom_est_cta 
		from	t_cuentasxcobrar cxc 
				inner join t_histo_cuenta histo on cxc.id_cxc = histo.id_cxc  
				inner join t_tercero ter on cxc.id_tercero = ter.id_tercero  
				inner join t_unid_negoc un on cxc.id_uneg = un.id_uneg  
				left join t_apb ap on ter.id_tercero = ap.id_tercero	 
		where	cxc.id_uneg_lote = @iduneg  
				and ter.id_tercero = isnull(@idtercero, ter.id_tercero) 
				and cxc.fecha_gen between isnull(@fechainicial, cxc.fecha_gen) and isnull(@fechafinal, cxc.fecha_gen) 
				and	cxc.id_histocuenta = histo.id_histo_cta  
				and cxc.ind_anulacion ='0' 
				and histo.id_est_cta = '1' 
				and cxc.saldo <> 0 
				and cxc.id_cxc in (select top 1 hxf.id_cxc  
										from	t_histo_fact_cxc hxf  
										where	cxc.id_cxc = hxf.id_cxc 	   
												and hxf.est_fact_cxc = '1' 
									order by	hxf.fecha_reg desc) 
				 
					 
end						  
				 
return 
 
end 

GO
