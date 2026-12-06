DROP TABLE IF EXISTS Requisicao        CASCADE;
DROP TABLE IF EXISTS Prescricao        CASCADE;
DROP TABLE IF EXISTS Internacoes       CASCADE;
DROP TABLE IF EXISTS Consultas         CASCADE;
DROP TABLE IF EXISTS Agendamentos      CASCADE;
DROP TABLE IF EXISTS Leitos            CASCADE;
DROP TABLE IF EXISTS Exames            CASCADE;
DROP TABLE IF EXISTS Medicamentos      CASCADE;
DROP TABLE IF EXISTS EntradasProntuario CASCADE;
DROP TABLE IF EXISTS Medicos           CASCADE;
DROP TABLE IF EXISTS Enfermeiros       CASCADE;
DROP TABLE IF EXISTS ProfissionaisSaude CASCADE;
DROP TABLE IF EXISTS Especialidades    CASCADE;
DROP TABLE IF EXISTS Departamentos     CASCADE;
DROP TABLE IF EXISTS Pacientes         CASCADE;
DROP TABLE IF EXISTS Convenios         CASCADE;

CREATE TABLE Convenios (
    CodConvenio    INTEGER      PRIMARY KEY,
    NomeConvenio   VARCHAR(80)  NOT NULL,
    Tipo           VARCHAR(30)  NOT NULL
);

CREATE TABLE Pacientes (
    ID_Paciente     INTEGER      PRIMARY KEY,
    CPF             CHAR(11)     NOT NULL UNIQUE,
    Nome            VARCHAR(100) NOT NULL,
    DataNascimento  DATE         NOT NULL,
    Sexo            CHAR(1)      CHECK (Sexo IN ('M','F','O')),
    TipoSanguineo   VARCHAR(3),
    Endereco        VARCHAR(150),
    CartaoSUS       CHAR(15),
    NroProntuario   INTEGER      NOT NULL UNIQUE,
    DataAbertura    DATE         NOT NULL,
    Telefone1       VARCHAR(15),
    Telefone2       VARCHAR(15),
    Telefone3       VARCHAR(15),
    CodConvenio     INTEGER      NOT NULL,
    FOREIGN KEY (CodConvenio) REFERENCES Convenios(CodConvenio)
);

CREATE TABLE Departamentos (
    CodDepartamento  INTEGER      PRIMARY KEY,
    NomeDepartamento VARCHAR(80)  NOT NULL,
    Andar            INTEGER
);

CREATE TABLE ProfissionaisSaude (
    ID_Profissional_Saude INTEGER      PRIMARY KEY,
    CPF             CHAR(11)     NOT NULL UNIQUE,
    Nome            VARCHAR(100) NOT NULL,
    DataNascimento  DATE,
    DataAdmissao    DATE         NOT NULL,
    Salario         NUMERIC(10,2),
    Telefone1       VARCHAR(15),
    Telefone2       VARCHAR(15),
    CodDepartamento INTEGER      NOT NULL,
    DataLotacao     DATE,
    IDSupervisor    INTEGER,
    FOREIGN KEY (CodDepartamento) REFERENCES Departamentos(CodDepartamento),
    FOREIGN KEY (IDSupervisor)    REFERENCES ProfissionaisSaude(ID_Profissional_Saude)
);

CREATE TABLE Especialidades (
    CodEspecialidade  INTEGER      PRIMARY KEY,
    NomeEspecialidade VARCHAR(80)  NOT NULL
);

-- Medicos (especializada: FK = PK)
CREATE TABLE Medicos (
    ID_Profissional_Saude INTEGER   PRIMARY KEY,
    CRM             VARCHAR(15)  NOT NULL UNIQUE,
    CodEspecialidade INTEGER     NOT NULL,
    FOREIGN KEY (ID_Profissional_Saude) REFERENCES ProfissionaisSaude(ID_Profissional_Saude),
    FOREIGN KEY (CodEspecialidade)      REFERENCES Especialidades(CodEspecialidade)
);

-- Enfermeiros (especializada: FK = PK)
CREATE TABLE Enfermeiros (
    ID_Profissional_Saude INTEGER   PRIMARY KEY,
    COREN           VARCHAR(15)  NOT NULL UNIQUE,
    FOREIGN KEY (ID_Profissional_Saude) REFERENCES ProfissionaisSaude(ID_Profissional_Saude)
);

-- EntradasProntuario (entidade fraca; PK composta)
CREATE TABLE EntradasProntuario (
    IDdoPaciente    INTEGER      NOT NULL,
    NroEntrada      INTEGER      NOT NULL,
    DataHora        TIMESTAMP    NOT NULL,
    TipoEntrada     VARCHAR(40),
    Descricao       TEXT,
    IDdoProfissional INTEGER     NOT NULL,
    PRIMARY KEY (IDdoPaciente, NroEntrada),
    FOREIGN KEY (IDdoPaciente)     REFERENCES Pacientes(ID_Paciente),
    FOREIGN KEY (IDdoProfissional) REFERENCES ProfissionaisSaude(ID_Profissional_Saude)
);

CREATE TABLE Medicamentos (
    CodMedicamento  INTEGER      PRIMARY KEY,
    NomeMedicamento VARCHAR(100) NOT NULL,
    PrincipioAtivo  VARCHAR(100),
    Observacao      VARCHAR(100)
);

CREATE TABLE Exames (
    CodExame   INTEGER      PRIMARY KEY,
    NomeExame  VARCHAR(100) NOT NULL,
    TipoExame  VARCHAR(50)
);

CREATE TABLE Leitos (
    CodLeito        INTEGER      PRIMARY KEY,
    Numero          VARCHAR(10)  NOT NULL,
    Tipo            VARCHAR(30),
    Situacao        VARCHAR(20)  CHECK (Situacao IN ('Livre','Ocupado','Manutencao')),
    CodDepartamento INTEGER      NOT NULL,
    FOREIGN KEY (CodDepartamento) REFERENCES Departamentos(CodDepartamento)
);

CREATE TABLE Agendamentos (
    CodAgendamento   INTEGER      PRIMARY KEY,
    DataHoraAgendada TIMESTAMP    NOT NULL,
    Status           VARCHAR(20)  CHECK (Status IN ('Agendado','Realizado','Cancelado','Faltou')),
    DataCriacao      DATE         NOT NULL,
    IDdoPaciente     INTEGER      NOT NULL,
    IDdoMedico       INTEGER      NOT NULL,
    FOREIGN KEY (IDdoPaciente) REFERENCES Pacientes(ID_Paciente),
    FOREIGN KEY (IDdoMedico)   REFERENCES Medicos(ID_Profissional_Saude)
);

CREATE TABLE Consultas (
    CodConsulta     INTEGER      PRIMARY KEY,
    DataHoraInicio  TIMESTAMP    NOT NULL,
    DataHoraFim     TIMESTAMP,
    Diagnostico     TEXT,
    Observacoes     TEXT,
    CodAgendamento  INTEGER      NOT NULL UNIQUE,
    FOREIGN KEY (CodAgendamento) REFERENCES Agendamentos(CodAgendamento)
);

CREATE TABLE Internacoes (
    CodInternacao   INTEGER      PRIMARY KEY,
    DataEntrada     DATE         NOT NULL,
    DataSaida       DATE,
    Motivo          VARCHAR(150),
    IDdoPaciente    INTEGER      NOT NULL,
    CodLeito        INTEGER      NOT NULL,
    IDdoMedico      INTEGER      NOT NULL,
    FOREIGN KEY (IDdoPaciente) REFERENCES Pacientes(ID_Paciente),
    FOREIGN KEY (CodLeito)     REFERENCES Leitos(CodLeito),
    FOREIGN KEY (IDdoMedico)   REFERENCES Medicos(ID_Profissional_Saude)
);

CREATE TABLE Prescricao (
    CodConsulta    INTEGER   NOT NULL,
    CodMedicamento INTEGER   NOT NULL,
    Dose           VARCHAR(40),
    Posologia      VARCHAR(80),
    DuracaoDias    INTEGER,
    PRIMARY KEY (CodConsulta, CodMedicamento),
    FOREIGN KEY (CodConsulta)    REFERENCES Consultas(CodConsulta),
    FOREIGN KEY (CodMedicamento) REFERENCES Medicamentos(CodMedicamento)
);

CREATE TABLE Requisicao (
    CodConsulta    INTEGER   NOT NULL,
    CodExame       INTEGER   NOT NULL,
    DataSolicitacao DATE,
    DataResultado  DATE,
    Resultado      TEXT,
    PRIMARY KEY (CodConsulta, CodExame),
    FOREIGN KEY (CodConsulta) REFERENCES Consultas(CodConsulta),
    FOREIGN KEY (CodExame)    REFERENCES Exames(CodExame)
);