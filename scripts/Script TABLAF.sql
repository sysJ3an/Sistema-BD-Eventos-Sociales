--FUNCIONES DE TABLA(2)
CREATE FUNCTION ObtenerProveedoresEvento (@CodigoEvento char(04))
RETURNS @ProveedoresEvento TABLE (
    NombreProveedor varchar(30),
    RubroProveedor varchar(30),
    RUCProveedor char(11),
    NombreRepresentanteProveedor varchar(30),
    CelularRepresentateProveedor char(9),
    CorreoRepresentanteProveedor varchar(30)
)
AS
BEGIN
    INSERT INTO @ProveedoresEvento (NombreProveedor, RubroProveedor, RUCProveedor, NombreRepresentanteProveedor, CelularRepresentateProveedor, CorreoRepresentanteProveedor)
    SELECT P.NombreProveedor,
           P.RubroProveedor,
           P.RUCProveedor,
           RP.NombreRepresentanteProveedor,
           RP.CelularRepresentateProveedor,
           RP.CorreoRepresentanteProveedor
    FROM PROVEEDOR AS P
    INNER JOIN REPRESENTANTE_PROVEEDOR AS RP ON P.NroDocRepProveedor = RP.NroDocRepProveedor
    INNER JOIN DETALLE_CONTRATO_PROVEEDOR AS DCP ON P.RUCProveedor = DCP.RUCProveedor
	INNER JOIN DETALLE_CONTRATO_CLIENTE AS CE ON DCP.CodigoContrato = CE.CodigoContrato
    WHERE CE.CodigoEvento = @CodigoEvento;

    RETURN;
END;
go

DECLARE @CodigoCliente char(04) = 'E001'
SELECT *
	FROM dbo.ObtenerProveedoresEvento(@CodigoCliente)
go

------------------------------------------------------------------------------

CREATE FUNCTION CrearTablaEventosCliente (@CodigoCliente char(04))
RETURNS @TablaEventosCliente TABLE (
    CodigoEvento char(20),
    FechaEvento date,
    TematicaEvento varchar(30),
    NombreLocal varchar(30),
    DireccionLocal varchar(30)
)
AS
BEGIN
        INSERT INTO @TablaEventosCliente (CodigoEvento, FechaEvento, TematicaEvento, NombreLocal, DireccionLocal)
        SELECT E.CodigoEvento,
            E.FechaEvento,
            E.TematicaEvento,
            E.NombreLocal,
            E.DireccionLocal
        FROM CLIENTE_EVENTO AS CE
        INNER JOIN EVENTO AS E ON CE.CodigoEvento = E.CodigoEvento
        WHERE CE.CodigoCliente = @CodigoCliente;

    RETURN;
END;
go

DECLARE @CodigoCliente char(04) = 'C001'
SELECT *
	FROM dbo.CrearTablaEventosCliente(@CodigoCliente)
go