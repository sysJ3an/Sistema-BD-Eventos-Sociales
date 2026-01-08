--PROCEDIMIENTOS ALMACENADOS (5)
--1)	SP para Insertar nuevos datos en la tabla CLIENTE
create procedure SP_InsertarCliente
(		@CodigoCliente						char(4),
		@NombreCliente						varchar(30),
		@TipoDocCliente						varchar(15),
		@CelularCliente						char(9),
		@CorreoCliente						varchar(30),
		@IdTipoCliente						int,
		@NumeroDocCliente					varchar(12)
)
as
begin
	INSERT INTO CLIENTE (CodigoCliente, NombreCliente, TipoDocCliente, CelularCliente,CorreoCliente, IdTipoCliente, NumeroDocCliente)
	VALUES (@CodigoCliente, @NombreCliente, @TipoDocCliente, @CelularCliente, @CorreoCliente, @IdTipoCliente, @NumeroDocCliente)
end
go
--EJECUCION SP
exec SP_InsertarCliente 'C008', 'SEGUNDO RAMIREZ', 'DNI', '985465248', 'sramirez@gmail.com', 1, '19207034'

SELECT * FROM CLIENTE

--2)	SP para saber los clientes segun su tipo
create procedure SP_ObtenerClientesPorTipoDescripcion
		@DescripcionTipoCliente				varchar(60)
as
begin
    SELECT 	C.CodigoCliente				AS			Codigo,
			C.NombreCLiente				AS			Cliente,
		    C.CorreoCliente				AS			Correo
		FROM CLIENTE C
		INNER JOIN TIPO_CLIENTE TC		ON			C.IdTipoCliente=TC.IdTipoCliente
    WHERE TC.DescripcionTC = @DescripcionTipoCliente
end
go
--EJECUCION SP
exec SP_ObtenerClientesPorTipoDescripcion 'Natural'

--3)	SP para Actualizar datos de la tabla CLIENTE
create procedure SP_ActualizarCliente
(		@CodigoCliente						char(04),
		@NombreCliente						varchar(30),
		@TipoDocCliente						varchar(15),
		@CelularCliente						char(9),
		@CorreoCliente						varchar(30),
		@IdTipoCliente						int,
		@NumeroDocCliente					varchar(12)
)
as
begin
    UPDATE CLIENTE
    SET NombreCliente = @NombreCliente,
        TipoDocCliente = @TipoDocCliente,
        CelularCliente = @CelularCliente,
        CorreoCliente = @CorreoCliente,
        IdTipoCliente = @IdTipoCliente,
        NumeroDocCliente = @NumeroDocCliente
    WHERE CodigoCliente = @CodigoCliente
end
go
--EJECUCION SP
exec SP_ActualizarCliente 'C008', 'MIGUEL CORDOVA', 'DNI', '985465248', 'mcordova@unitru.edu.pe', 1, '19207034'

SELECT * FROM CLIENTE

--4)	SP para obtener los detalles mas importantes de un evento con el cliente
create procedure SP_DetallesEventoCliente
		@CodigoContrato						char(4)
as
begin
    SELECT	DC.CodigoContrato				AS			ContratoID, 
            DC.CodigoEvento					AS			EventoID, 
            C.NombreCliente					AS			Cliente, 
            HC.FechaContrato				AS			[Fecha Contrato], 
            TE.DescripcionTipoEvento		AS			[Tipo Evento],
            EV.FechaEvento					AS			[Fecha Evento], 
			DC.NumeroHoras					AS			[Horas Evento]

		FROM DETALLE_CONTRATO_CLIENTE DC
		INNER JOIN HOJA_CONTRATO HC			ON			DC.CodigoContrato = HC.CodigoContrato
		INNER JOIN CLIENTE_EVENTO CE		ON			DC.CodigoEvento = CE.CodigoEvento
		INNER JOIN CLIENTE C				ON			CE.CodigoCliente = C.CodigoCliente
		INNER JOIN EVENTO EV				ON			DC.CodigoEvento = EV.CodigoEvento
		INNER JOIN TIPO_EVENTO TE			ON			EV.IdTipoEvento = TE.IdTipoEvento
	WHERE DC.CodigoContrato = @CodigoContrato
end
go
--EJECUCION SP
exec SP_DetallesEventoCliente 'HC01'

--5)	SP para listar los mozos que tiene a cargo cada Jefe de Mozo
create procedure SP_ListarMozosPorJefeMozo
		@CodigoJefeMozos					char(04),
		@CodigoContrato						char(04)
as
begin
    SELECT	DCM.CodigoContrato						AS	Contrato,
			M.CodigoMozo							AS	MozoID,
			M.NombreMozo							AS	Nombre,
			M.TipoDocMozo+':'+M.NumeroDocMozo		AS	Documento,
			M.CelularMozo							AS	Teléfono

		FROM DETALLE_CONTRATO_MOZO DCM
		INNER JOIN MOZO M					ON		DCM.CodigoMozo = M.CodigoMozo
    WHERE DCM.CodigoJefeMozos = @CodigoJefeMozos and DCM.CodigoContrato = @CodigoContrato
end
go
--EJECUCION SP
exec SP_ListarMozosPorJefeMozo 'JM01', 'HC01'

--------------------------------------------------------------------------------------------

use RNH_EVENTO
go

CREATE PROCEDURE InsertarJefeMozos
    @CodigoJefeMozos CHAR(4),
    @NombreJefeMozo VARCHAR(30),
    @TipoDocJefeMozo VARCHAR(15),
    @CelularJefeMozo CHAR(9),
    @CorreoJefeMozo VARCHAR(30),
    @NumeroDocJefeMozo VARCHAR(12)
AS
BEGIN
	IF EXISTS (SELECT 1 FROM JEFE_MOZOS WHERE CodigoJefeMozos = @CodigoJefeMozos)
    BEGIN
        RAISERROR('El Jefe de Mozo con el mismo código ya existe.', -1,-1,-5);
        RETURN;
    END
    INSERT INTO JEFE_MOZOS (CodigoJefeMozos, NombreJefeMozo, TipoDocJefeMozo, CelularJefeMozo, CorreoJefeMozo, NumeroDocJefeMozo)
    VALUES (@CodigoJefeMozos, @NombreJefeMozo, @TipoDocJefeMozo, @CelularJefeMozo, @CorreoJefeMozo, @NumeroDocJefeMozo)
END
go
--EJECUCION SP
exec InsertarJefeMozos 'JM05', 'Antony Miranda', 'PASAPORTE', '947538060', 'amiranda@outlook.com', 'XNH813469'

SELECT * FROM JEFE_MOZOS

CREATE PROCEDURE InsertarAsistente
    @CodigoAsistente CHAR(4),
    @NombreAsistente VARCHAR(30),
    @CelularAsistente CHAR(9),
    @CorreoAsistente VARCHAR(30),
    @NumeroDocAsistente VARCHAR(12),
    @TipoDocAsistente VARCHAR(15)
AS
BEGIN
	IF EXISTS (SELECT 1 FROM ASISTENTE WHERE CodigoAsistente = @CodigoAsistente)
    BEGIN
        RAISERROR('El asistente con el mismo código ya existe.', -1,-1,-5);
        RETURN;
    END
    INSERT INTO ASISTENTE (CodigoAsistente, NombreAsistente, CelularAsistente, CorreoAsistente, NumeroDocAsistente, TipoDocAsistente)
    VALUES (@CodigoAsistente, @NombreAsistente, @CelularAsistente, @CorreoAsistente, @NumeroDocAsistente, @TipoDocAsistente)
END
go
--EJECUCION SP
exec InsertarAsistente 'A030', 'Fabiana Perez', '976812038', 'fperez@hotmail.com', 'QOW569384', 'PASAPORTE'

SELECT * FROM ASISTENTE

CREATE PROCEDURE LlenarHojaContrato
    @CodigoContrato CHAR(4),
    @FechaContrato DATETIME,
    @RUCEmpresa CHAR(11)
AS
BEGIN
    INSERT INTO HOJA_CONTRATO (CodigoContrato, FechaContrato, RUCEmpresa)
    VALUES (@CodigoContrato, @FechaContrato, @RUCEmpresa)
END
go
--EJECUCION SP
exec LlenarHojaContrato 'HC08', '2023/15/05', '10603645948'

SELECT * FROM HOJA_CONTRATO
