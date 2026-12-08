# Sistema de Gestão Hospitalar

Trabalho final (Parte 2) da disciplina **Banco de Dados**, da Profa. Daniela Leal Musa, no Instituto de Ciência e Tecnologia da Universidade Federal de São Paulo (Unifesp).

**Integrantes**

- Vinícius de Oliveira Elias
- Luiza Dugois Silva Alves
- Maria Clara Freire Araújo

O relatório completo está em [`docs/Relatório Trabalho Final BD.pdf`](docs/Relatório%20Trabalho%20Final%20BD.pdf).

## Sobre o projeto

O projeto modela um banco de dados para a gestão de um hospital. Em vez de planilhas, fichas de papel e sistemas isolados por setor, uma única base reúne os dados de:

- pacientes, convênios (o SUS conta como convênio) e prontuários;
- profissionais de saúde (médicos e enfermeiros), departamentos e hierarquia de supervisão;
- agendamentos e consultas, com diagnóstico e observações;
- medicamentos prescritos (dose, posologia e duração) e exames solicitados, com data e resultado;
- leitos por departamento e internações, com o médico responsável.

O tema se relaciona à **ODS 3 – Saúde e Bem-Estar** da ONU.

## Regras de negócio

- Todo paciente tem exatamente um convênio e de 1 a 3 telefones.
- Todo paciente tem exatamente um prontuário, e todo prontuário pertence a um único paciente.
- O prontuário é formado por entradas numeradas dentro dele (entidade fraca). Cada entrada é registrada por um profissional de saúde.
- Todo profissional de saúde é médico ou enfermeiro, pertence a um departamento e pode ter um supervisor, que também é profissional.
- Todo médico tem exatamente uma especialidade.
- Todo agendamento é solicitado por um paciente e reservado para um médico. Um agendamento gera no máximo uma consulta, porque pode ser cancelado ou o paciente pode faltar. Toda consulta decorre de um agendamento.
- Uma consulta pode ter vários medicamentos prescritos e vários exames solicitados. O mesmo medicamento ou exame pode aparecer em várias consultas.
- Os leitos pertencem a um departamento. Cada internação envolve um paciente, um leito e um médico responsável.

## Modelo

### Modelo ER

O modelo tem 15 entidades e 16 relacionamentos, mais uma especialização. O diagrama foi feito no brModelo.

![Diagrama do modelo ER](img/diagrama.jpeg)

| Entidade | Observação |
| --- | --- |
| Pacientes | Telefone multivalorado (1,3) |
| Convenios | |
| Prontuarios | |
| EntradasProntuario | Entidade fraca de Prontuarios |
| ProfissionaisSaude | Entidade genérica, com Telefone multivalorado (1,2) |
| Medicos | Especialização, com CRM |
| Enfermeiros | Especialização, com COREN |
| Especialidades | |
| Departamentos | |
| Leitos | |
| Internacoes | |
| Agendamentos | |
| Consultas | |
| Medicamentos | |
| Exames | |

### Modelo relacional

O mapeamento ER → relacional gerou 16 tabelas:

```
Convenios (CodConvenio, NomeConvenio, Tipo)
Pacientes (ID_Paciente, CPF, Nome, DataNascimento, Sexo, TipoSanguineo, Endereco,
           CartaoSUS, NroProntuario, DataAbertura, Telefone1, Telefone2, Telefone3,
           #CodConvenio)
EntradasProntuario (#IDdoPaciente, NroEntrada, DataHora, TipoEntrada, Descricao,
                    #IDdoProfissional)
Departamentos (CodDepartamento, NomeDepartamento, Andar)
ProfissionaisSaude (ID_Profissional_Saude, CPF, Nome, DataNascimento, DataAdmissao,
                    Salario, Telefone1, Telefone2, #CodDepartamento, DataLotacao,
                    #IDSupervisor)
Especialidades (CodEspecialidade, NomeEspecialidade)
Medicos (#ID_Profissional_Saude, CRM, #CodEspecialidade)
Enfermeiros (#ID_Profissional_Saude, COREN)
Leitos (CodLeito, Numero, Tipo, Situacao, #CodDepartamento)
Agendamentos (CodAgendamento, DataHoraAgendada, Status, DataCriacao,
              #IDdoPaciente, #IDdoMedico)
Consultas (CodConsulta, DataHoraInicio, DataHoraFim, Diagnostico, Observacoes,
           #CodAgendamento)
Internacoes (CodInternacao, DataEntrada, DataSaida, Motivo, #IDdoPaciente,
             #CodLeito, #IDdoMedico)
Medicamentos (CodMedicamento, NomeMedicamento, PrincipioAtivo, Observacao)
Exames (CodExame, NomeExame, TipoExame)
Prescricao (#CodConsulta, #CodMedicamento, Dose, Posologia, DuracaoDias)
Requisicao (#CodConsulta, #CodExame, DataSolicitacao, DataResultado, Resultado)
```

Chaves estrangeiras são precedidas de `#`. As chaves primárias de cada tabela estão listadas na Seção 4.1 do relatório.

As tabelas como aparecem no Supabase:

![Tabelas no Supabase](img/tabelas.png)

Decisões de mapeamento:

- **Prontuário e paciente:** a relação 1:1 virou fusão de tabelas. `NroProntuario` e `DataAbertura` ficam em `Pacientes`, e a chave de `EntradasProntuario` usa `ID_Paciente`.
- **Telefones:** viraram colunas (`Telefone1` a `Telefone3` em pacientes, `Telefone1` e `Telefone2` em profissionais), porque a quantidade é pequena.
- **Especialização:** foram criadas três tabelas (`ProfissionaisSaude`, `Medicos` e `Enfermeiros`), com FK = PK nas especializadas. Isso evita campos opcionais e permite que só médicos recebam as chaves de Habilitação, Reserva e Responsabilidade.
- **Relacionamentos n:n:** Prescrição e Requisição viraram tabelas próprias (`Prescricao` e `Requisicao`).

## SGBD

O banco foi criado no **Supabase**, que roda sobre o **PostgreSQL**. Todo o SQL do projeto é PostgreSQL.

Como o SQL não aceita hífen em nomes de colunas, os identificadores do modelo usam sublinhado (`ID-Paciente` virou `ID_Paciente`). O PostgreSQL converte nomes sem aspas para minúsculas, por isso o Supabase mostra tabelas e colunas em minúsculas.

As restrições de integridade usam `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` (CPF, NroProntuario, CRM, COREN e o agendamento de cada consulta), `NOT NULL` e `CHECK` (sexo, situação do leito e status do agendamento).

## Arquivos

| Arquivo | Conteúdo |
| --- | --- |
| `sql/Create.sql` | Criação das tabelas. Começa com `DROP TABLE IF EXISTS`, então pode ser executado de novo para recriar o banco. |
| `sql/Insert.sql` | Inserção dos dados de exemplo. |
| `sql/Buscas.sql` | Consultas SQL C01 a C18 do relatório. |
| `docs/Relatório Trabalho Final BD.pdf` | Relatório completo do trabalho. |

## Como executar

1. Crie um projeto no [Supabase](https://supabase.com/) ou use um banco PostgreSQL.
2. No SQL Editor, execute `sql/Create.sql`.
3. Execute `sql/Insert.sql`.
4. Execute as consultas de `sql/Buscas.sql`.

A ordem importa: `Insert.sql` depende das tabelas criadas por `Create.sql`.

## Consultas

O arquivo `sql/Buscas.sql` tem 18 consultas, e o relatório mostra o enunciado e o resultado de cada uma.

| Grupo | Consultas | Exemplos |
| --- | --- | --- |
| Operadores básicos e junção | C01 a C10 | Pacientes e convênio, médicos e especialidade, internações em andamento, profissionais e seus supervisores (auto-relacionamento) |
| `LEFT JOIN` e `RIGHT JOIN` | C11 a C13 | Agendamentos sem consulta gerada, leitos sem internação, convênios sem pacientes |
| Agregação, `GROUP BY`, `HAVING` e `ORDER BY` | C14 a C18 | Convênios com menos de 2 pacientes, departamentos com salário médio acima de R$ 12.000, médicos com mais de uma consulta, consultas com 10 ou mais dias de medicamento, departamentos com 2 ou mais leitos |

## Referências

- Slides da disciplina: BD1 – Aula ER-Relacional (Mapeamento ER → Relacional), Profa. Daniela Leal Musa, Unifesp.
- Heuser, C. A. *Projeto de Banco de Dados*. 5ª ed. Bookman, Série Livros Didáticos, nº 4.
- Elmasri, R.; Navathe, S. B. *Sistemas de Banco de Dados*. 4ª ed. Addison-Wesley, 2005.
- ONU Brasil. [Objetivos de Desenvolvimento Sustentável – ODS 3](https://brasil.un.org/pt-br/sdgs).
