-- 4 TRIGGERS

CREATE TABLE USUARIO
(
    IdUsuario			CHAR(09) primary key,
    xLogin				VARCHAR(35) NOT NULL,
    Contraseña			CHAR(10) NOT NULL,
    FechaRegistro		DATE NOT NULL
)

if OBJECT_ID('CalcularSumaDigitos', 'fn') is not null
    drop function CalcularSumaDigitos;
go
create function CalcularSumaDigitos (@NumeroDocumento VARCHAR(9))
	returns int
	as
begin
    declare @Suma int;
    set @Suma = 0;
    
    while LEN(@NumeroDocumento) > 0
    begin
        set @Suma = @Suma + CAST(LEFT(@NumeroDocumento, 1) as INT);
        set @NumeroDocumento = RIGHT(@NumeroDocumento, LEN(@NumeroDocumento) - 1);
    end
    
    return @Suma;
end
go

create trigger CrearUsuario_Gerente
	on GERENTE
	for insert
as
begin
    declare @IdGerente						INT, 
			@NombreGerente					VARCHAR(30), 
			@NumeroDocGerente				VARCHAR(09), 
			@CodigoAsistente				CHAR(04), 
			@CorreoGerente					VARCHAR(30), 
			@TipoDocGerente					VARCHAR(15),
			@IdUsuario						CHAR(09),
			@xLogin							VARCHAR(35),
			@Contraseña						CHAR(10),
			@FechaRegistro					DATE

    select @IdGerente = IdGerente,
		   @NombreGerente = NombreGerente, 
		   @NumeroDocGerente = NumeroDocGerente, 
		   @CodigoAsistente = CodigoAsistente, 
		   @CorreoGerente = CorreoGerente, 
		   @TipoDocGerente = TipoDocGerente

    from inserted;

    set @IdUsuario = @NumeroDocGerente;
    
    set @xLogin = LEFT(@NombreGerente, 3) + CAST(@IdGerente AS VARCHAR) + '@rnh.com.pe'
    
    if EXISTS (SELECT 1 FROM USUARIO WHERE xLogin = @xLogin)
		begin
		 RAISERROR('El xLogin ya existe en la tabla USUARIO.', -1, -1, -5)
         ROLLBACK 
         RETURN
		end

    set @Contraseña = LEFT(@NombreGerente, 3) + CAST(@IdGerente AS VARCHAR) + CAST(dbo.CalcularSumaDigitos(@NumeroDocGerente) AS VARCHAR)
    
    set @FechaRegistro = GETDATE()
    
    insert into USUARIO (IdUsuario, xLogin, Contraseña, FechaRegistro)
    values (@IdUsuario, @xLogin, @Contraseña, @FechaRegistro)
end;
go 





create trigger CrearUsuario_JefeMozos
	on JEFE_MOZOS
	for insert
as
begin
    declare @CodigoJefeMozos		CHAR(04), 
			@NombreJefeMozo			VARCHAR(30), 
			@NumeroDocJefeMozo		VARCHAR(09), 
			@CelularJefeMozo		CHAR(09), 
			@CorreoJefeMozo			VARCHAR(30), 
			@TipoDocJefeMozo		VARCHAR(15),
			@IdUsuario				CHAR(09),
			@xLogin					VARCHAR(35),
			@Contraseña				CHAR(10),
			@FechaRegistro			DATE

    select @CodigoJefeMozos = CodigoJefeMozos, 
		   @NombreJefeMozo = NombreJefeMozo, 
		   @NumeroDocJefeMozo = NumeroDocJefeMozo, 
		   @CelularJefeMozo = CelularJefeMozo, 
		   @CorreoJefeMozo = CorreoJefeMozo, 
		   @TipoDocJefeMozo = TipoDocJefeMozo
    from inserted;
    
    set @IdUsuario = @NumeroDocJefeMozo
    
    set @xLogin = LEFT(@NombreJefeMozo, 3) + @CodigoJefeMozos  + '@rnh.com.pe'
    
    if EXISTS (SELECT 1 FROM USUARIO WHERE xLogin = @xLogin)
		begin
         RAISERROR('El xLogin ya existe en la tabla USUARIO.', -1, -1, -5)
         ROLLBACK 
         RETURN
		end
    
    set @Contraseña = LEFT(@NombreJefeMozo, 3) + @CodigoJefeMozos + CAST(dbo.CalcularSumaDigitos(@CelularJefeMozo) AS VARCHAR);
    
    set @FechaRegistro = GETDATE();
    
    insert into USUARIO (IdUsuario, xLogin, Contraseña, FechaRegistro)
    values (@IdUsuario, @xLogin, @Contraseña, @FechaRegistro)
end
go

create trigger CrearUsuario_Asistente
	on ASISTENTE
	for insert
as
begin
    declare @CodigoAsistente		CHAR(04), 
			@NombreAsistente		VARCHAR(30), 
			@NumeroDocAsistente		VARCHAR(12), 
			@CelularAsistente		CHAR(09), 
			@CorreoAsistente		VARCHAR(30), 
			@TipoDocAsistente		VARCHAR(15),
			@IdUsuario				CHAR(09),
			@xLogin					VARCHAR(35),
			@Contraseña				CHAR(10),
			@FechaRegistro			DATE

    select @CodigoAsistente = CodigoAsistente, 
		   @NombreAsistente = NombreAsistente, 
		   @NumeroDocAsistente = NumeroDocAsistente, 
		   @CelularAsistente = CelularAsistente, 
		   @CorreoAsistente = CorreoAsistente, 
		   @TipoDocAsistente = TipoDocAsistente
    from inserted;
    
    set @IdUsuario = @NumeroDocAsistente;
    
    set @xLogin = LEFT(@NombreAsistente, 3) + CAST(@CodigoAsistente AS VARCHAR) + '@rnh.com.pe';
    
    if EXISTS (SELECT 1 FROM USUARIO WHERE xLogin = @xLogin)
		begin
         RAISERROR('El xLogin ya existe en la tabla USUARIO.', -1, -1, -5)
         ROLLBACK 
         RETURN
		end
    
    set @Contraseña = LEFT(@NombreAsistente, 3) + CAST(@CodigoAsistente AS VARCHAR) + CAST(dbo.CalcularSumaDigitos(@CelularAsistente) AS VARCHAR);
    
    set @FechaRegistro = GETDATE();
    
    insert into USUARIO (IdUsuario, xLogin, Contraseña, FechaRegistro)
    values (@IdUsuario, @xLogin, @Contraseña, @FechaRegistro)
end
go


create trigger ValidarFechaEvento
	on EVENTO
	for insert
as
begin
  declare @FechaEvento datetime

  select @FechaEvento = FechaEvento
  from inserted

  if EXISTS (
    select 1
    from EVENTO 
    where FechaEvento = @FechaEvento AND CodigoEvento NOT IN (SELECT CodigoEvento FROM inserted)
  )
  BEGIN
    RAISERROR('Ya existe un evento en la fecha especificada ...', -1, -1, -5)
    ROLLBACK
  END
end
go


create trigger Trg_LlenarOperacion
	on HOJA_CONTRATO
	for insert
as
begin
    declare @CodigoContrato		CHAR(04),
			@IdGerente	INT

    select @CodigoContrato = I.CodigoContrato
    from inserted I

    select @IdGerente = IdGerente
    from GERENTE

    insert into OPERACION (CodigoContrato, IdGerente)
    values (@CodigoContrato, @IdGerente)
end
go

create trigger PermitirUnaVezRegistroGerente
	on Gerente
	for insert
as
begin
    IF (SELECT COUNT(*) FROM Gerente) > 1
    begin
        RAISERROR('Solo se permite un registro de gerente.', -1, -1, -5);
        rollback transaction
        return
    end
end
go

select * from usuario
