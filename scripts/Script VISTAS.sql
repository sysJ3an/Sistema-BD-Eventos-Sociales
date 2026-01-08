--VISTAS (5)
--VISTA PARA EL RESUMEN DE LOS CONTRATOS DE LOS MOZOS
CREATE VIEW VistaContratosMozos AS
SELECT  
		M.CodigoMozo					CODIGO,
		DCM.CodigoContrato				CONTRATO,
		M.NombreMozo					[NOMBRE MOZO],
		DCM.NumeroHorasMozo				[HORAS TRABAJADAS],   
		DCM.PrecioHoraMozo				[PRECIO POR HORA],
		(DCM.NumeroHorasMozo*DCM.PrecioHoraMozo)     [PAGO TOTAL]

	FROM DETALLE_CONTRATO_MOZO DCM
	inner join MOZO M						on DCM.CodigoMozo = M.CodigoMozo;

SELECT * FROM VistaContratosMozos

--VISTA PARA EL RESUMEN DE CONTRATO DE PROVEEDORES
CREATE VIEW VistaContratosProveedores AS
SELECT  
		DCP.CodigoContrato					CONTRATO, 
		P.NombreProveedor					NOMBRE, 
		DCP.RUCProveedor					RUC, 
		DCP.FechaContratoProveedor			[FECHA CONTRATO], 
		DCP.MontoContratoProveedor			[MONTO CONTRATO],
		P.RubroProveedor					[SERVICIO/RUBRO]

	FROM DETALLE_CONTRATO_PROVEEDOR DCP
	inner join PROVEEDOR P					on DCP.RUCProveedor = P.RUCProveedor;

SELECT * FROM VistaContratosProveedores

--VISTA PARA VER CUANTO SE COBRO POR EVENTO 
CREATE VIEW VistaTotalFacturadoEvento AS
SELECT 
		CE.CodigoEvento 								[CODIGO EVENTO],
		TE.DescripcionTipoEvento						EVENTO, 
		C.NombreCliente									[NOMBRE CLIENTE], 
		SUM(DC.NumeroHoras * DC.PrecioHoraEvento)	    [TOTAL FACTURADO]

	FROM CLIENTE_EVENTO CE
	inner join CLIENTE C						        on C.CodigoCliente = CE.CodigoCliente
	inner join DETALLE_CONTRATO_CLIENTE DC				on CE.CodigoEvento = DC.CodigoEvento
	inner join EVENTO E									on E.CodigoEvento = CE.CodigoEvento
	inner join TIPO_EVENTO TE							on TE.IdTipoEvento = E.IdTipoEvento

GROUP BY CE.CodigoEvento,C.NombreCliente, TE.DescripcionTipoEvento;

SELECT * FROM VistaTotalFacturadoEvento

-- VISTA PARA VER A LOS EVENTOS QUE NO TIENEN PERMISO
CREATE VIEW VistaEventoSinPermiso AS
SELECT  
		E.CodigoEvento								[Código Evento],
		C.CodigoCliente								[Código Cliente], 
		C.NombreCliente								[Nombre Cliente], 
		C.TipoDocCliente+': '+C.NumeroDocCliente	Documento,  
		E.NombreLocal								[Local Evento],
		E.TematicaEvento							[Temática Evento]

	FROM CLIENTE C
    inner join CLIENTE_EVENTO CE					ON C.CodigoCliente = CE.CodigoCliente
	inner join EVENTO E							    ON E.CodigoEvento = CE.CodigoEvento
    WHERE E.IdPermiso = 5;

SELECT * FROM VistaEventoSinPermiso

--VISTA QUE PERMITE OBSERVAR TODOS LOS PROVEEDORES QUE COBRAN MÁS DE 1000 Y QUE PERTENEZCAN DEL CONTRATO HC01 HASTA HC07
CREATE VIEW FacturaProveedores AS
SELECT 
		P.RUCProveedor                                      RUC,
		P.NombreProveedor									EMPRESA,
		TP.DescripcionServicio								SERVICIO,	
		SUM(CP.MontoContratoProveedor)						[Total Facturado]

	FROM PROVEEDOR P
	inner join DETALLE_CONTRATO_PROVEEDOR CP				on P.RUCProveedor = CP.RUCProveedor
	inner join TIPO_SERVICIO_PROVEEDOR TP					on P.IdTipoServicioProveedor = TP.IdTipoServicioProveedor
	WHERE CP.CodigoContrato BETWEEN 'HC01' AND 'HC07'
	GROUP BY P.RUCProveedor, P.NombreProveedor,TP.DescripcionServicio	
	HAVING SUM(CP.MontoContratoProveedor) > 1000; 

SELECT * FROM FacturaProveedores
