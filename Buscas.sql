
-- Pacientes e o nome do seu convênio
SELECT p.Nome AS Paciente, c.NomeConvenio, c.Tipo
FROM Pacientes p
JOIN Convenios c ON p.CodConvenio = c.CodConvenio
ORDER BY p.Nome;

-- Agendamentos realizados, com paciente e médico
SELECT a.CodAgendamento, a.DataHoraAgendada, pac.Nome AS Paciente, prof.Nome AS Medico
FROM Agendamentos a
JOIN Pacientes pac ON a.IDdoPaciente = pac.ID_Paciente
JOIN ProfissionaisSaude prof ON a.IDdoMedico = prof.ID_Profissional_Saude
WHERE a.Status = 'Realizado'
ORDER BY a.DataHoraAgendada;

-- Consultas com diagnóstico, mostrando o paciente atendido
SELECT co.CodConsulta, co.Diagnostico, pac.Nome AS Paciente, co.DataHoraInicio
FROM Consultas co
JOIN Agendamentos a ON co.CodAgendamento = a.CodAgendamento
JOIN Pacientes pac  ON a.IDdoPaciente = pac.ID_Paciente
ORDER BY co.DataHoraInicio;

-- Médicos e suas especialidades
SELECT prof.Nome AS Medico, m.CRM, e.NomeEspecialidade
FROM Medicos m
JOIN ProfissionaisSaude prof ON m.ID_Profissional_Saude = prof.ID_Profissional_Saude
JOIN Especialidades e ON m.CodEspecialidade = e.CodEspecialidade
ORDER BY e.NomeEspecialidade, prof.Nome;

-- Profissionais e o departamento em que estão lotados
SELECT prof.Nome AS Profissional, d.NomeDepartamento, d.Andar
FROM ProfissionaisSaude prof
JOIN Departamentos d ON prof.CodDepartamento = d.CodDepartamento
ORDER BY d.NomeDepartamento, prof.Nome;

-- Medicamentos prescritos em cada consulta, com dose e posologia
SELECT co.CodConsulta, med.NomeMedicamento, pr.Dose, pr.Posologia, pr.DuracaoDias
FROM Prescricao pr
JOIN Consultas co     ON pr.CodConsulta = co.CodConsulta
JOIN Medicamentos med ON pr.CodMedicamento = med.CodMedicamento
ORDER BY co.CodConsulta, med.NomeMedicamento;

-- Exames solicitados em consultas, com resultado ja disponível
SELECT co.CodConsulta, ex.NomeExame, rq.DataSolicitacao, rq.Resultado
FROM Requisicao rq
JOIN Consultas co ON rq.CodConsulta = co.CodConsulta
JOIN Exames ex    ON rq.CodExame = ex.CodExame
WHERE rq.Resultado IS NOT NULL
ORDER BY co.CodConsulta, ex.NomeExame;

-- Internações em andamento (sem data de saída), com paciente, leito e médico
SELECT i.CodInternacao, pac.Nome AS Paciente, l.Numero AS Leito,
       prof.Nome AS MedicoResponsavel, i.DataEntrada
FROM Internacoes i
JOIN Pacientes pac ON i.IDdoPaciente = pac.ID_Paciente
JOIN Leitos l      ON i.CodLeito = l.CodLeito
JOIN ProfissionaisSaude prof ON i.IDdoMedico = prof.ID_Profissional_Saude
WHERE i.DataSaida IS NULL
ORDER BY i.DataEntrada;

-- Leitos ocupados e em qual departamento ficam
SELECT l.Numero AS Leito, l.Tipo, l.Situacao, d.NomeDepartamento
FROM Leitos l
JOIN Departamentos d ON l.CodDepartamento = d.CodDepartamento
WHERE l.Situacao = 'Ocupado'
ORDER BY d.NomeDepartamento;

-- Profissionais e o nome do seu supervisor (auto-relacionamento)
SELECT sub.Nome AS Profissional, sup.Nome AS Supervisor
FROM ProfissionaisSaude sub
JOIN ProfissionaisSaude sup ON sub.IDSupervisor = sup.ID_Profissional_Saude
ORDER BY sup.Nome, sub.Nome;

-- Todos os agendamentos, mostrando a consulta quando existir.
    -- Agendamentos cancelados, faltados ou futuros aparecem com consulta NULL.
SELECT a.CodAgendamento, a.Status, a.DataHoraAgendada, co.CodConsulta, co.Diagnostico
FROM Agendamentos a
LEFT JOIN Consultas co ON a.CodAgendamento = co.CodAgendamento
ORDER BY a.CodAgendamento;

-- Todos os leitos e a internação atual, se houver.
    -- Leitos livres ou em manutenção aparecem sem internação.
SELECT l.Numero AS Leito, l.Situacao, i.CodInternacao, i.Motivo
FROM Leitos l
LEFT JOIN Internacoes i ON l.CodLeito = i.CodLeito AND i.DataSaida IS NULL
ORDER BY l.Numero;

-- Todos os convênios e os pacientes cobertos por cada um.
    -- Convênios sem nenhum paciente aparecem com paciente NULL.
SELECT p.Nome AS Paciente, c.NomeConvenio
FROM Pacientes p
RIGHT JOIN Convenios c ON p.CodConvenio = c.CodConvenio
ORDER BY c.NomeConvenio, p.Nome;

-- Convênios pouco utilizados, com menos de 2 pacientes (inclusive os que não cobrem nenhum paciente)
SELECT c.NomeConvenio, COUNT(p.ID_Paciente) AS TotalPacientes
FROM Convenios c
LEFT JOIN Pacientes p ON c.CodConvenio = p.CodConvenio
GROUP BY c.NomeConvenio
HAVING COUNT(p.ID_Paciente) < 2
ORDER BY TotalPacientes DESC, c.NomeConvenio;

-- Departamentos cujo salário médio dos profissionais passa de R$ 12.000
SELECT d.NomeDepartamento, ROUND(AVG(prof.Salario),2) AS SalarioMedio,
       COUNT(*) AS QtdeProfissionais
FROM ProfissionaisSaude prof
JOIN Departamentos d ON prof.CodDepartamento = d.CodDepartamento
GROUP BY d.NomeDepartamento
HAVING AVG(prof.Salario) > 12000
ORDER BY SalarioMedio DESC;

-- Mèdicos que realizaram mais de uma consulta
SELECT prof.Nome AS Medico, COUNT(co.CodConsulta) AS TotalConsultas
FROM Consultas co
JOIN Agendamentos a ON co.CodAgendamento = a.CodAgendamento
JOIN ProfissionaisSaude prof ON a.IDdoMedico = prof.ID_Profissional_Saude
GROUP BY prof.Nome
HAVING COUNT(co.CodConsulta) > 1
ORDER BY TotalConsultas DESC, prof.Nome;

-- Consultas cujo total de dias de medicamento prescrito e de pelo menos 10 dias
SELECT co.CodConsulta, SUM(pr.DuracaoDias) AS TotalDiasPrescritos
FROM Prescricao pr
JOIN Consultas co ON pr.CodConsulta = co.CodConsulta
GROUP BY co.CodConsulta
HAVING SUM(pr.DuracaoDias) >= 10
ORDER BY TotalDiasPrescritos DESC, co.CodConsulta;

-- Departamentos com 2 ou mais leitos
SELECT d.NomeDepartamento, COUNT(l.CodLeito) AS TotalLeitos
FROM Departamentos d
JOIN Leitos l ON d.CodDepartamento = l.CodDepartamento
GROUP BY d.NomeDepartamento
HAVING COUNT(l.CodLeito) >= 2
ORDER BY TotalLeitos DESC, d.NomeDepartamento;
