select * from CLIENTE
	exec SP_InsertarCliente	'C001', 'JEAN SALDAÑA AMAYA', 'DNI', '932840380', 'jsaldana@unitru.edu.pe', 1, '72727030'
	exec SP_InsertarCliente	'C002', 'NOELIA CERNA QUIROGA', 'DNI', '987869687', 'nquiroga@unitru.edu.pe', 1, '74291068'
	exec SP_InsertarCliente	'C003', 'ISAIAS VASQUEZ PEREZ', 'DNI', '916607918', 'ivasquez@unitru.edu.pe', 1, '78425010'
	exec SP_InsertarCliente	'C004', 'EDU MELGAREJO ADRIANZEN', 'DNI', '965629967', 'emelgarejo@unitru.edu.pe', 1, '74109830'
	exec SP_InsertarCliente	'C005', 'SAUL MALCA CERNA', 'DNI', '943390473', 'smalca@unitru.edu.pe', 1, '70204538'
	exec SP_InsertarCliente	'C006', 'OBANDO SAC', 'RUC', '923456789', 'jobando@unitru.edu.pe', 2, '20395148623'
	exec SP_InsertarCliente	'C007', 'ROLDAN MOTORES', 'RUC', '949865222', 'croldan@unitru.edu.pe', 2, '20395148623'

select * from REPRESENTANTE_PROVEEDOR
	insert into REPRESENTANTE_PROVEEDOR
	values
	('60805315', 'Andrea Sanchez', '934567891', 'asanchez@gmail.com.', 'DNI'),
	('72409771', 'Elizabeth Carranza', '987654321', 'ecarranza@outlook.com.', 'DNI'),
	('19248983', 'Luis Quispe', '912345679', 'lquispe@hotmail.com', 'DNI'),
	('ESK962173', 'Marthita Sanchez', '945678912', 'msanchez@gmail.com', 'PASAPORTE'),
	('WNR978514', 'Julian perez', '978912345', 'jperez@outlook.com', 'PASAPORTE'),
	('75233840', 'Fernando Cornejo', '912349876', 'fcornejo@gmail.com.', 'DNI'),
	('65385338', 'Elmer Yupanqui', '912345687', 'eyupanqui@outlook.com.', 'DNI'),
	('19291865', 'Ariana Ferre', '912315468', 'aferre@hotmail.com', 'DNI'),
	('XLP790451', 'Liliabeth Avalos', '934567819', 'lavalos@gmail.com', 'PASAPORTE'),
	('MJF146579', 'Virgilio Veliz', '987651234', 'vveliz@outlook.com', 'PASAPORTE'),
	('IFE153946', 'Andres Padilla', '912345796', 'apadilla@gmail.com', 'PASAPORTE'),
	('77503020', 'Pepe Quiroga', '945678921', 'pquiroga@hotmail.com', 'DNI');

select * from PROVEEDOR
	insert into PROVEEDOR
	values
	('Hermes', 'SEGURIDAD',  '20103050701', '60805315', 1, 'APROBADO'),
	('Decora Todo', 'AMBIENTACION INTERIORES', '20113151712', '72409771', 2, 'APROBADO'),
	('Zumo', 'IMPRENTA',  '20123252723', '19248983', 3, 'APROBADO'),
	('Siempre Felices', 'EQUIPO AUDOVISUAL', '20133353734', 'ESK962173', 4, 'APROBADO'),
	('Dulce Delicia', 'BOCADITOS Y BEBIDAS', '20143454745', 'WNR978514', 5, 'APROBADO'),
	('Orion', 'MOBILIARIOS', '20154555756', '75233840', 6, 'APROBADO'),
	('Pelotazos', 'BAR',  '20163656767', '65385338', 7, 'APROBADO'),
	('Huarique Sampredrano', 'COMIDA CRIOLLA',  '20173757778', '19291865', 8, 'APROBADO'),
	('Oriental Pasta', 'COMIDA ORIENTAL',  '20183858789', 'XLP790451', 9, 'APROBADO'),
	('Ceferino Ristorante', 'COMIDA EUROPEA',  '20193959790', 'MJF146579', 10, 'APROBADO'),
	('Audio Master', 'SONIDO Y MUSICA',  '20204060801', 'IFE153946', 11, 'APROBADO'),
	('Agua Marina', 'ORQUESTA',  '20214161812', '77503020', 12, 'APROBADO');

select * from EVENTO
	insert into EVENTO
	values
	('E001', '2022/05/06', 'CARNAVAL', '0500', 1 , 1 , 1 , 'Los Patos', 'Chepen'),
	('E002', '2022/10/07', 'FIESTA', '0200', 5 , 5 , 1 , 'Los Faroles', 'San Pedro'),
	('E003', '2022/14/08', 'COLOR FEST', '0300', 4 ,  1 , 2 , 'Tiburoncin', 'Poemape'),
	('E004', '2022/18/09', 'FEXTICUM', '0200', 3 , 5 , 1 , 'Los Robles', 'Pacasmayo'),
	('E005', '2023/23/10', 'HALLOWEN', '0150', 2 ,  7 ,  2 , 'Casa Comunal', 'Guadalupe'),
	('E006', '2023/28/11', 'CEREMONIA', '0500', 1 , 3 , 2 , 'La Rumba', 'San Pedro'),
	('E007', '2023/30/12', 'GENERACION', '0500', 5 , 5 , 1 , 'Galaxia VIP', 'Chepen');

select * from JEFE_MOZOS
	exec InsertarJefeMozos	'JM01', 'Jazmin Arevalo', 'PASAPORTE', '994417597', 'jarevalo@gmail.com', 'XLP790451'
	exec InsertarJefeMozos	'JM02', 'Cristian Huaman', 'DNI', '943658715', 'chuaman@outlook.com', '19432754'
	exec InsertarJefeMozos	'JM03', 'Miriam Chavez', 'PASAPORTE', '979298764', 'mchavez@gmail.com', 'HLC139047'
	exec InsertarJefeMozos	'JM04', 'Martin Rojas', 'DNI', '965368516', 'mrojas@hotmail.com', '19258967'

select * from ASISTENTE
	exec InsertarAsistente	'A010', 'Sofia Mendonza', '942756213', 'smendoza@gmail.com', '80957241', 'DNI'
	exec InsertarAsistente	'A020', 'Zoraida Melgarejo', '907548493', 'zmelgarejo@outlook.com', '71162010', 'DNI'

select * from GERENTE
	insert into GERENTE
	values
	(1, 'Renzo Novoa', '945516689', '19257405', 'A010', 'rnovoa@gmail.com', 'DNI');

select * from EMPRESA
	insert into EMPRESA
	values
	('RNH EVENTOS', '10603645948', '044243678', 'rnheventos@gmail.com', 'Dos de Mayo', 1 , 'JM01');

select * from HOJA_CONTRATO
exec LlenarHojaContrato	'HC01', '2022/05/04', '10603645948'
exec LlenarHojaContrato	'HC02', '2022/10/06', '10603645948'
exec LlenarHojaContrato	'HC03', '2022/14/07', '10603645948'
exec LlenarHojaContrato	'HC04', '2022/18/08', '10603645948'
exec LlenarHojaContrato	'HC05', '2023/23/09', '10603645948'
exec LlenarHojaContrato	'HC06', '2023/01/01', '10603645948'
exec LlenarHojaContrato	'HC07', '2023/30/11', '10603645948'

select * from DETALLE_CONTRATO_PROVEEDOR
	insert into DETALLE_CONTRATO_PROVEEDOR
	values
	('HC01', '2022/15/04', 1200 , '20133353734', 'APROBADO'),
	('HC01', '2022/15/04', 1500 , '20204060801', 'APROBADO'),
	('HC01', '2022/15/04', 1500 , '20173757778', 'APROBADO'),
	('HC02', '2022/17/06', 2000 , '20214161812', 'APROBADO'),
	('HC02', '2022/17/06', 1800 , '20143454745', 'APROBADO'),
	('HC02', '2022/17/06', 1000 , '20204060801', 'APROBADO'),
	('HC03', '2022/20/07', 1200 , '20204060801', 'APROBADO'),
	('HC03', '2022/20/07', 1500 , '20143454745', 'APROBADO'),
	('HC03', '2022/20/07', 1500 , '20163656767', 'APROBADO'),
	('HC03', '2022/20/07', 1000 , '20103050701', 'APROBADO'),
	('HC04', '2022/25/08', 1500 , '20103050701', 'APROBADO'),
	('HC04', '2022/25/08', 2000 , '20113151712', 'APROBADO'),
	('HC04', '2022/25/08', 2000 , '20133353734', 'APROBADO'),
	('HC04', '2022/25/08', 1800 , '20173757778', 'APROBADO'),
	('HC04', '2022/25/08', 1000 , '20183858789', 'APROBADO'),
	('HC05', '2023/30/09', 1200 , '20113151712', 'APROBADO'),
	('HC05', '2023/30/09', 1500 , '20143454745', 'APROBADO'),
	('HC05', '2023/30/09', 1500 , '20204060801', 'APROBADO'),
	('HC06', '2023/01/02', 2000 , '20103050701', 'APROBADO'),
	('HC06', '2023/28/02', 1800 , '20113151712', 'APROBADO'),
	('HC06', '2023/15/03', 1000 , '20123252723', 'APROBADO'),
	('HC06', '2023/30/03', 1000 , '20133353734', 'APROBADO'),
	('HC06', '2023/28/10', 1000 , '20143454745', 'APROBADO'),
	('HC06', '2023/21/11', 1000 , '20154555756', 'APROBADO'),
	('HC06', '2023/21/11', 1000 , '20163656767', 'APROBADO'),
	('HC06', '2023/14/11', 1000 , '20173757778', 'APROBADO'),
	('HC06', '2023/21/11', 1000 , '20204060801', 'APROBADO'),
	('HC06', '2023/28/10', 1000 , '20214161812', 'APROBADO'),
	('HC07', '2023/30/11', 2000 , '20204060801', 'APROBADO'),
	('HC07', '2023/30/11', 1800 , '20143454745', 'APROBADO'),
	('HC07', '2023/30/11', 1000 , '20113151712', 'APROBADO'),
	('HC07', '2023/30/11', 1000 , '20103050701', 'APROBADO');

select * from DETALLE_CONTRATO_CLIENTE
	insert into DETALLE_CONTRATO_CLIENTE
	values
	('HC01', 'E001', '5', 1000),
	('HC02', 'E002', '6', 1500),
	('HC03', 'E003', '5', 1000),
	('HC04', 'E004', '6', 2000),
	('HC05', 'E005', '5', 1000),
	('HC06', 'E006', '10',3500),
	('HC07', 'E007', '5', 1500);

select * from OBSERVACION
	insert into OBSERVACION
	values
	('HC03', 'E003', 'Efecto de sonidos especiales', 'A010'),
	('HC04', 'E004', 'Tematica en partes distintas', 'A020'),
	('HC06', 'E006', 'Reposicion de bocaditos', 'A020');


select * from MOZO
	insert into MOZO
	values
	('M001', 'Fernando Ruiz', 'DNI', '940453512', 'fruiz@gmail.com', '32', '76818580', '5 años'),
	('M002', 'Pablo De la Cruz', 'DNI', '975326481', 'pdlcruz@gmail.com', '28', '74136985', '6 años'),
	('M003', 'Carlo Romero', 'DNI', '998564521', 'carromero@gmail.com', '24', '18932785', '2 años'),
	('M004', 'Mariela Pollio', 'DNI', '974585236', 'marpollio@gmail.com', '35', '96527413', '11 años'),
	('M005', 'Edgar Paz', 'DNI', '974639614', 'epaz@gmail.com', '20', '18162547', '1 año'),
	('M006', 'Jesús Montenegro', 'DNI', '904452895', 'jmontenegro@gmail.com', '27', '19251708', '2 años');

select * from DETALLE_CONTRATO_MOZO
	insert into DETALLE_CONTRATO_MOZO
	values
	('HC01', '03', '22', '5 años', 'M001', 'JM01', 140),
	('HC01', '03', '30', '6 años', 'M002', 'JM01', 150),
	('HC02', '04', '20', '1 año', 'M005', 'JM04', 110),
	('HC02', '04', '22', '2 años', 'M003', 'JM02', 120),
	('HC03', '03', '30', '11 años', 'M004', 'JM03', 170),
	('HC03', '03', '22', '5 años', 'M001', 'JM01', 140),
	('HC04', '04', '30', '6 años', 'M002', 'JM01', 150),
	('HC04', '04', '20', '1 año', 'M005', 'JM04', 110),
	('HC05', '03', '22', '2 años', 'M003', 'JM02', 120),
	('HC05', '03', '30', '11 años', 'M004', 'JM03', 170),
	('HC06', '06', '32', '5 años', 'M001', 'JM01', 140),
	('HC06', '06', '28', '6 años', 'M002', 'JM01', 150),
	('HC06', '06', '24', '2 años', 'M003', 'JM02', 120),
	('HC06', '06', '35', '11 años', 'M004', 'JM03', 170),
	('HC06', '06', '20', '1 año', 'M005', 'JM04', 110),
	('HC06', '06', '27', '2 años', 'M006', 'JM04', 120),
	('HC07', '03', '22', '2 años', 'M003', 'JM02', 120),
	('HC07', '03', '30', '11 años', 'M004', 'JM03', 170);

select * from ADICIONAL_COMODIN
	insert into ADICIONAL_COMODIN
	values
	('HC01', 'E001', 1),
	('HC02', 'E002', 5),
	('HC03', 'E003', 5),
	('HC04', 'E004', 4),
	('HC05', 'E005', 2),
	('HC06', 'E006', 3),
	('HC07', 'E007', 1);

select * from CLIENTE_EVENTO
	insert into CLIENTE_EVENTO
	values
	('C001', 'E001'),
	('C002', 'E002'),
	('C003', 'E003'),
	('C004', 'E004'),
	('C005', 'E005'),
	('C006', 'E006'),
	('C007', 'E007');

select * from REPRESENTANTE
	insert into REPRESENTANTE
	values
	('74541982', 'Karina Ventura', 'kventura@gmail.com','044602411'),
	('19188050', 'Fabiola Quiroga', 'fquiroga@hotmail.com','044508175');

select * from CLIENTE_JURIDICO
	insert into CLIENTE_JURIDICO
	values
	('C006', '74541982'),
	('C007', '19188050');

select * from CLIENTE_NATURAL
	insert into CLIENTE_NATURAL
	values
	('C001', '2003/20/05', 'Lima'),
	('C002', '2004/28/08', 'Chiclayo'),
	('C003', '2003/22/06', 'Trujillo'),
	('C004', '2004/12/02', 'Guadalupe'),
	('C005', '2003/05/12', 'Chepén');

select * from OPERACION
