--FUNCIONES ESCALARES(3)
--F. para calcular el Precio Total a pagar de un cliente por todo el evento
if OBJECT_ID('dbo.CalcularPrecioTotal','fn') is not null
	drop function dbo.CalcularPrecioTotal
go
create function dbo.CalcularPrecioTotal (@codigoContrato char(4))
	returns money
as
begin
    declare @precioTotal money;

    select @precioTotal = (PrecioHoraEvento * NumeroHoras)
    from DETALLE_CONTRATO_CLIENTE
    where CodigoContrato = @codigoContrato;

    select @precioTotal = @precioTotal + (MontoContratoProveedor)
    from DETALLE_CONTRATO_PROVEEDOR
    where CodigoContrato = @codigoContrato;

    select @precioTotal = @precioTotal + (PrecioHoraMozo * NumeroHorasMozo)
    from DETALLE_CONTRATO_MOZO
    where CodigoContrato = @codigoContrato;

    return @precioTotal;
end
go

SELECT dbo.CalcularPrecioTotal('HC01') AS PrecioTotal;

--F. para calcular los mozos por cada Evento
if OBJECT_ID('dbo.CantidadMozosEvento','fn') is not null
	drop function dbo.CantidadMozosEvento
go
CREATE FUNCTION dbo.CantidadMozosEvento (@CodigoEvento char(04))
	RETURNS INT
	AS
BEGIN
    DECLARE @CantidadMozos INT

    SELECT @CantidadMozos = COUNT(CodigoMozo)
    FROM DETALLE_CONTRATO_MOZO
    WHERE CodigoContrato IN (
        SELECT CodigoContrato
        FROM DETALLE_CONTRATO_CLIENTE
        WHERE CodigoEvento = @CodigoEvento
    )

    RETURN @CantidadMozos
END
go

SELECT dbo.CantidadMozosEvento('E006') AS TotalMozos

--F. para la suma del numero de documento
if OBJECT_ID('dbo.CalcularSumaDigitos','fn') is not null
	drop function dbo.CalcularSumaDigitos
go
CREATE FUNCTION dbo.CalcularSumaDigitos (@NumeroDocumento VARCHAR(12))
	RETURNS INT
	AS
BEGIN
    DECLARE @Suma INT;
    SET @Suma = 0;
    
    WHILE LEN(@NumeroDocumento) > 0
    BEGIN
        SET @Suma = @Suma + CAST(LEFT(@NumeroDocumento, 1) AS INT);
        SET @NumeroDocumento = RIGHT(@NumeroDocumento, LEN(@NumeroDocumento) - 1);
    END;
    
    RETURN @Suma;
END
go

SELECT dbo.CalcularSumaDigitos('72727030') AS [Suma Digitos]
