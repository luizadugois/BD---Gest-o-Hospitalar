-- Convenios
INSERT INTO Convenios (CodConvenio, NomeConvenio, Tipo) VALUES
(1,'SUS','Publico'),
(2,'Unimed','Privado'),
(3,'Bradesco Saude','Privado'),
(4,'Amil','Privado'),
(5,'SulAmerica','Privado'),
(6,'NotreDame Intermedica','Privado'),
(7,'Hapvida','Privado'),
(8,'IPESP','Publico'),
(9,'Cassi','Privado'),
(10,'Particular','Particular');

-- Pacientes
INSERT INTO Pacientes (ID_Paciente, CPF, Nome, DataNascimento, Sexo, TipoSanguineo, Endereco, CartaoSUS, NroProntuario, DataAbertura, Telefone1, Telefone2, Telefone3, CodConvenio) VALUES
(1 ,'11122233301','Aline Barros'             ,'1990-03-12','F','O+' ,'Rua A, 100 - Xique Xique'          ,'700001000000001',1001,'2024-01-10','12991110001',NULL,NULL,1),
(2 ,'11122233302','Bruno Gagliasso'          ,'1985-07-22','M','A-' ,'Rua B, 220 - Barra do Garcas'      ,'700001000000002',1002,'2024-01-15','12991110002','1233330002',NULL,2),
(3 ,'11122233303','Celine Dion'              ,'2000-11-05','F','B+' ,'Av. C, 55 - Vinhedo'               ,'700001000000003',1003,'2024-02-01','12991110003',NULL,NULL,1),
(4 ,'11122233304','Duda Nagli'               ,'1978-01-30','F','AB+','Rua D, 410 - Santo Andre'          ,'700001000000004',1004,'2024-02-20','12991110004','1233330004','12988880004',3),
(5 ,'11122233305','Ednaldo Pereira'          ,'1995-09-18','M','O-' ,'Rua E, 12 - Osasco'                ,'700001000000005',1005,'2024-03-05','12991110005',NULL,NULL,4),
(6 ,'11122233306','Fabio Porchat'            ,'1969-05-14','M','A+' ,'Av. F, 900 - Brasilia'             ,'700001000000006',1006,'2024-03-11','12991110006',NULL,NULL,1),
(7 ,'11122233307','Gustavo Mioto'            ,'2010-12-25','M','B-' ,'Rua G, 77 - Goiania'               ,'700001000000007',1007,'2024-04-02','12991110007','1233330007',NULL,5),
(8 ,'11122233308','Hebe Camargo'             ,'1982-08-08','F','O+' ,'Rua H, 333 - Sao Jose dos Campos'  ,'700001000000008',1008,'2024-04-19','12991110008',NULL,NULL,2),
(9 ,'11122233309','Isis Valverde'            ,'1999-02-28','F','A+' ,'Av. I, 150 - Pindamonhangaba'      ,'700001000000009',1009,'2024-05-07','12991110009',NULL,NULL,1),
(10,'11122233310','Joao Gomes'               ,'1955-10-10','M','AB-','Rua J, 8 - Jaboatao dos Guararapes','700001000000010',1010,'2024-05-21','12991110010','1233330010','12988880010',6),
(11,'11122233311','Kim Kardashian'           ,'1988-06-03','F','O+' ,'Rua K, 64 - Diadema'               ,'700001000000011',1011,'2024-06-01','12991110011',NULL,NULL,10),
(12,'11122233312','Luis Inacio Lula da Silva','2003-04-17','M','B+' ,'Av. L, 500 - Taubate'              ,'700001000000012',1012,'2024-06-14','12991110012',NULL,NULL,1);

-- Departamentos
INSERT INTO Departamentos (CodDepartamento, NomeDepartamento, Andar) VALUES
(1,'Clinica Geral',1),
(2,'Cardiologia',2),
(3,'Pediatria',1),
(4,'Ortopedia',3),
(5,'Ginecologia',2),
(6,'Neurologia',4),
(7,'Emergencia',0),
(8,'UTI',5),
(9,'Dermatologia',3),
(10,'Radiologia',0);

-- ProfissionaisSaude (medicos e enfermeiros; supervisao referenciando IDs ja inseridos)
INSERT INTO ProfissionaisSaude (ID_Profissional_Saude, CPF, Nome, DataNascimento, DataAdmissao, Salario, Telefone1, Telefone2, CodDepartamento, DataLotacao, IDSupervisor) VALUES
(1 ,'22233344401','Dr. Rey'                      ,'1970-02-10','2010-03-01',22000.00,'12997770001',NULL,2 ,'2010-03-01',NULL),
(2 ,'22233344402','Dr. Who'                      ,'1975-06-20','2012-08-15',21000.00,'12997770002',NULL,2 ,'2012-08-15',1),
(3 ,'22233344403','Dr. Estranho'                 ,'1980-11-11','2014-01-20',20000.00,'12997770003',NULL,3 ,'2014-01-20',NULL),
(4 ,'22233344404','Dr. Pimpolho'                 ,'1983-03-25','2015-05-10',19500.00,'12997770004',NULL,4 ,'2015-05-10',NULL),
(5 ,'22233344405','Dr. House'                    ,'1968-09-30','2008-02-01',24000.00,'12997770005',NULL,6 ,'2008-02-01',NULL),
(6 ,'22233344406','Dra. Brinquedos'              ,'1979-07-07','2013-09-01',20500.00,'12997770006',NULL,5 ,'2013-09-01',NULL),
(7 ,'22233344407','Enf. Joy'                     ,'1988-04-12','2016-03-01', 6500.00,'12997770007',NULL,7 ,'2016-03-01',1),
(8 ,'22233344408','Enf. Xuxa Meneghel'           ,'1990-08-22','2017-07-15', 6200.00,'12997770008',NULL,8 ,'2017-07-15',5),
(9 ,'22233344409','Enf. Maria Paula Paschoalotto','1992-12-01','2018-01-10', 6000.00,'12997770009',NULL,3 ,'2018-01-10',3),
(10,'22233344410','Enf. Zeca Pagodinho'          ,'1985-05-05','2015-11-20', 6800.00,'12997770010',NULL,7 ,'2015-11-20',7),
(11,'22233344411','Dr. Good'                     ,'1982-01-15','2016-06-01',19000.00,'12997770011',NULL,1 ,'2016-06-01',1),
(12,'22233344412','Dr. Drauzio Varella'          ,'1986-10-09','2019-02-01',18500.00,'12997770012',NULL,9 ,'2019-02-01',NULL),
(13,'22233344413','Dr. Davi Britto'              ,'1984-02-18','2017-04-01',18800.00,'12997770013',NULL,8 ,'2017-04-01',5),
(14,'22233344414','Dra. Manu Cit'                ,'1987-11-23','2018-08-10',18200.00,'12997770014',NULL,10,'2018-08-10',NULL),
(15,'22233344415','Enf. Gabriel Vaz'             ,'1991-03-14','2019-05-02', 5900.00,'12997770015',NULL,8 ,'2019-05-02',8),
(16,'22233344416','Enf. Daniela Musa'            ,'1993-07-19','2020-01-15', 5800.00,'12997770016',NULL,1 ,'2020-01-15',7),
(17,'22233344417','Enf. Vini Jr.'                ,'1989-09-09','2018-10-01', 6100.00,'12997770017',NULL,5 ,'2018-10-01',6),
(18,'22233344418','Enf. Marcos G. Quiles'        ,'1994-01-27','2021-02-01', 5700.00,'12997770018',NULL,2 ,'2021-02-01',1),
(19,'22233344419','Enf. Marcelo Rossi'           ,'1990-06-30','2019-09-12', 6000.00,'12997770019',NULL,4 ,'2019-09-12',4),
(20,'22233344420','Enf. Giovanne Suss'           ,'1992-10-05','2020-07-20', 5950.00,'12997770020',NULL,6 ,'2020-07-20',5);

-- Especialidades
INSERT INTO Especialidades (CodEspecialidade, NomeEspecialidade) VALUES
(1,'Cardiologia'),
(2,'Pediatria'),
(3,'Ortopedia'),
(4,'Neurologia'),
(5,'Ginecologia'),
(6,'Clinica Geral'),
(7,'Dermatologia'),
(8,'Endocrinologia'),
(9,'Radiologia'),
(10,'Psiquiatria');

-- Medicos (IDs 1-6 e 11-14 sao medicos)
INSERT INTO Medicos (ID_Profissional_Saude, CRM, CodEspecialidade) VALUES
(1 ,'CRM-SP-10001',1),
(2 ,'CRM-SP-10002',1),
(3 ,'CRM-SP-10003',2),
(4 ,'CRM-SP-10004',3),
(5 ,'CRM-SP-10005',4),
(6 ,'CRM-SP-10006',5),
(11,'CRM-SP-10011',6),
(12,'CRM-SP-10012',7),
(13,'CRM-SP-10013',8),
(14,'CRM-SP-10014',10);

-- Enfermeiros (IDs 7-10 e 15-20 sao enfermeiros)
INSERT INTO Enfermeiros (ID_Profissional_Saude, COREN) VALUES
(7 ,'COREN-SP-20007'),
(8 ,'COREN-SP-20008'),
(9 ,'COREN-SP-20009'),
(10,'COREN-SP-20010'),
(15,'COREN-SP-20015'),
(16,'COREN-SP-20016'),
(17,'COREN-SP-20017'),
(18,'COREN-SP-20018'),
(19,'COREN-SP-20019'),
(20,'COREN-SP-20020');

-- EntradasProntuario (entidade fraca)
INSERT INTO EntradasProntuario (IDdoPaciente, NroEntrada, DataHora, TipoEntrada, Descricao, IDdoProfissional) VALUES
(1 ,1,'2024-01-10 09:00','Admissao'  ,'Gravidez Psicologica'             ,11),
(1 ,2,'2024-02-10 10:30','Evolucao'  ,'Retorno, pressao controlada'      ,1 ),
(2 ,1,'2024-01-15 08:15','Admissao'  ,'Dor toracica investigada'         ,1 ),
(3 ,1,'2024-02-01 14:00','Admissao'  ,'Consulta pediatrica de rotina'    ,3 ),
(4 ,1,'2024-02-20 16:45','Admissao'  ,'Fratura em braco direito'         ,4 ),
(5 ,1,'2024-03-05 11:20','Admissao'  ,'Avaliacao ginecologica'           ,6 ),
(6 ,1,'2024-03-11 09:50','Admissao'  ,'Precisava de atestado'            ,5 ),
(7 ,1,'2024-04-02 13:10','Admissao'  ,'Vacinacao e peso'                 ,3 ),
(8 ,1,'2024-04-19 15:30','Admissao'  ,'Check-up cardiologico'            ,2 ),
(9 ,1,'2024-05-07 10:00','Admissao'  ,'Consulta clinica geral'           ,11),
(10,1,'2024-05-21 08:40','Admissao'  ,'Dores articulares'                ,4 ),
(11,1,'2024-06-01 17:00','Admissao'  ,'Lesao de pele'                    ,12);

-- Medicamentos
INSERT INTO Medicamentos (CodMedicamento, NomeMedicamento, PrincipioAtivo, Observacao) VALUES
(1 ,'Losartana 50mg'   ,'Losartana potassica' ,'Generico'),
(2 ,'AAS 100mg'        ,'Acido acetilsalicilico','Referencia'),
(3 ,'Dipirona 500mg'   ,'Dipirona sodica'     ,'Similar'),
(4 ,'Amoxicilina 500mg','Amoxicilina'         ,'Generico'),
(5 ,'Paracetamol 750mg','Paracetamol'         ,'Generico'),
(6 ,'Ibuprofeno 600mg' ,'Ibuprofeno'          ,'Similar'),
(7 ,'Omeprazol 20mg'   ,'Omeprazol'           ,'Generico'),
(8 ,'Metformina 850mg' ,'Cloridrato de metformina','Generico'),
(9 ,'Enalapril 10mg'   ,'Maleato de enalapril','Referencia'),
(10,'Cefalexina 500mg' ,'Cefalexina'          ,'Similar');

-- Exames
INSERT INTO Exames (CodExame, NomeExame, TipoExame) VALUES
(1 ,'Hemograma completo'    ,'Laboratorial'),
(2 ,'Glicemia de jejum'     ,'Laboratorial'),
(3 ,'Eletrocardiograma'     ,'Cardiologico'),
(4 ,'Raio-X de torax'       ,'Imagem'),
(5 ,'Ultrassom abdominal'   ,'Imagem'),
(6 ,'Ressonancia magnetica' ,'Imagem'),
(7 ,'Tomografia computadorizada','Imagem'),
(8 ,'Colesterol total'      ,'Laboratorial'),
(9 ,'Teste ergometrico'     ,'Cardiologico'),
(10,'Densitometria ossea'   ,'Imagem');

-- Leitos
INSERT INTO Leitos (CodLeito, Numero, Tipo, Situacao, CodDepartamento) VALUES
(1 ,'101','Enfermaria','Livre'     ,1),
(2 ,'102','Enfermaria','Livre'     ,1),
(3 ,'201','Apartamento','Ocupado'  ,2),
(4 ,'202','Apartamento','Livre'    ,2),
(5 ,'301','Pediatrico','Ocupado'   ,3),
(6 ,'302','Pediatrico','Livre'     ,3),
(7 ,'401','Enfermaria','Manutencao',4),
(8 ,'501','UTI'       ,'Livre'     ,8),
(9 ,'502','UTI'       ,'Ocupado'   ,8),
(10,'601','Enfermaria','Livre'     ,6);

-- Agendamentos
INSERT INTO Agendamentos (CodAgendamento, DataHoraAgendada, Status, DataCriacao, IDdoPaciente, IDdoMedico) VALUES
(1 ,'2024-06-10 09:00','Realizado','2024-06-01',1 ,1 ),
(2 ,'2024-06-10 10:00','Realizado','2024-06-01',2 ,1 ),
(3 ,'2024-06-11 14:00','Realizado','2024-06-02',3 ,3 ),
(4 ,'2024-06-12 16:00','Realizado','2024-06-03',4 ,4 ),
(5 ,'2024-06-13 11:00','Realizado','2024-06-04',5 ,6 ),
(6 ,'2024-06-14 09:30','Cancelado','2024-06-05',6 ,5 ),
(7 ,'2024-06-15 13:00','Realizado','2024-06-06',7 ,3 ),
(8 ,'2024-06-16 15:00','Faltou'   ,'2024-06-07',8 ,2 ),
(9 ,'2024-06-17 10:00','Realizado','2024-06-08',9 ,11),
(10,'2024-06-18 08:30','Realizado','2024-06-09',10,4 ),
(11,'2024-06-19 17:00','Agendado' ,'2024-06-10',11,12),
(12,'2024-06-20 11:30','Realizado','2024-06-11',12,11),
(13,'2024-06-21 09:00','Realizado','2024-06-12',6 ,5 ),
(14,'2024-06-21 14:00','Realizado','2024-06-12',8 ,2 );

-- Consultas (apenas para agendamentos Realizados)
INSERT INTO Consultas (CodConsulta, DataHoraInicio, DataHoraFim, Diagnostico, Observacoes, CodAgendamento) VALUES
(1 ,'2024-06-10 09:05','2024-06-10 09:35','Hipertensao arterial'   ,'Manter medicacao'            ,1 ),
(2 ,'2024-06-10 10:05','2024-06-10 10:40','Arritmia leve'          ,'Solicitar ECG'               ,2 ),
(3 ,'2024-06-11 14:05','2024-06-11 14:30','Resfriado comum'        ,'Hidratacao e repouso'        ,3 ),
(4 ,'2024-06-12 16:05','2024-06-12 16:50','Fratura de radio'       ,'Imobilizacao'                ,4 ),
(5 ,'2024-06-13 11:05','2024-06-13 11:35','Avaliacao de rotina'    ,'Exames preventivos'          ,5 ),
(6 ,'2024-06-15 13:05','2024-06-15 13:25','Atualizacao vacinal'    ,'Proxima dose em 30 dias'     ,7 ),
(7 ,'2024-06-17 10:05','2024-06-17 10:45','Gastrite'               ,'Dieta e omeprazol'           ,9 ),
(8 ,'2024-06-18 08:35','2024-06-18 09:10','Artrose de joelho'      ,'Encaminhar a fisioterapia'   ,10),
(9 ,'2024-06-20 11:35','2024-06-20 12:00','Diabetes tipo 2'        ,'Iniciar metformina'          ,12),
(10,'2024-06-21 09:05','2024-06-21 09:40','Enxaqueca cronica'      ,'Encaminhar a neurologia'     ,13),
(11,'2024-06-21 14:05','2024-06-21 14:35','Check-up cardiologico'  ,'Sem alteracoes relevantes'   ,14);

-- Internacoes
INSERT INTO Internacoes (CodInternacao, DataEntrada, DataSaida, Motivo, IDdoPaciente, CodLeito, IDdoMedico) VALUES
(1 ,'2024-06-10','2024-06-15','Controle de hipertensao grave',1 ,1 ,1 ),
(2 ,'2024-06-10',NULL        ,'Observacao cardiaca'          ,2 ,3 ,1 ),
(3 ,'2024-06-12','2024-06-14','Pos-operatorio de fratura'    ,4 ,8 ,4 ),
(4 ,'2024-06-13','2024-06-16','Monitoramento intensivo'      ,5 ,9 ,6 ),
(5 ,'2024-06-15',NULL        ,'Quadro pediatrico grave'      ,7 ,5 ,3 ),
(6 ,'2024-06-17','2024-06-19','Crise gastrica'               ,9 ,1 ,11),
(7 ,'2024-06-18','2024-06-20','Cirurgia ortopedica'          ,10,8 ,4 ),
(8 ,'2024-06-20',NULL        ,'Descompensacao diabetica'     ,12,9 ,11),
(9 ,'2024-05-01','2024-05-05','Pneumonia'                    ,3 ,1 ,3 ),
(10,'2024-05-10','2024-05-12','Enxaqueca severa'             ,6 ,10,5 );

-- Prescricao (n:n Consultas x Medicamentos)
INSERT INTO Prescricao (CodConsulta, CodMedicamento, Dose, Posologia, DuracaoDias) VALUES
(1 ,1 ,'50mg' ,'1x ao dia'      ,30),
(1 ,2 ,'100mg','1x ao dia'      ,30),
(2 ,9 ,'10mg' ,'2x ao dia'      ,20),
(3 ,5 ,'750mg','a cada 8h'      ,5 ),
(3 ,3 ,'500mg','se dor'         ,3 ),
(4 ,6 ,'600mg','a cada 12h'     ,7 ),
(5 ,7 ,'20mg' ,'1x ao dia jejum',14),
(7 ,7 ,'20mg' ,'1x ao dia jejum',28),
(7 ,3 ,'500mg','se dor'         ,5 ),
(8 ,6 ,'600mg','a cada 8h'      ,10),
(9 ,8 ,'850mg','2x ao dia'      ,60),
(6 ,5 ,'750mg','se febre'       ,3 );

-- Requisicao (n:n Consultas x Exames)
INSERT INTO Requisicao (CodConsulta, CodExame, DataSolicitacao, DataResultado, Resultado) VALUES
(1 ,3 ,'2024-06-10','2024-06-11','Ritmo sinusal normal'),
(2 ,3 ,'2024-06-10','2024-06-12','Extrassistoles ocasionais'),
(2 ,9 ,'2024-06-10',NULL        ,NULL),
(3 ,1 ,'2024-06-11','2024-06-12','Dentro da normalidade'),
(4 ,4 ,'2024-06-12','2024-06-12','Fratura confirmada no radio'),
(5 ,1 ,'2024-06-13','2024-06-14','Sem alteracoes'),
(5 ,8 ,'2024-06-13','2024-06-14','Colesterol limitrofe'),
(7 ,5 ,'2024-06-17','2024-06-18','Gastrite leve'),
(8 ,10,'2024-06-18','2024-06-19','Reducao de massa ossea'),
(9 ,2 ,'2024-06-20','2024-06-21','Glicemia elevada: 180 mg/dL');
