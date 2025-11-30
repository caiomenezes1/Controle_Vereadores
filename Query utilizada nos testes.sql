

insert into "Vereadores"
(nome,partido,idade)
values
('Caio Menezes', 'PartidoExemplo', 30)

insert into "Vereadores"
(nome,partido,idade)
values
('Maria', 'PartidoExemplo2', 45)

insert into "Vereadores"
(nome,partido,idade)
values
('Joao', 'PartidoExemplo2', 60)

insert into "Sessao" (tema,data,descricao)
values
('Construção civil', current_date, 'Problemas e soluções na construção civil')

INSERT INTO "Sessao" (tema, data, descricao) VALUES
('Transporte Público', current_date, 'Discussão sobre superlotação, atrasos e baixa qualidade do transporte coletivo'),
('Saúde Pública', current_date, 'Análise dos desafios no atendimento médico, filas e falta de profissionais na rede pública'),
('Educação Básica', current_date, 'Debate sobre a queda na qualidade do ensino e infraestrutura das escolas'),
('Segurança Pública', current_date, 'Avaliação do aumento da criminalidade e estratégias de policiamento'),
('Desemprego Juvenil', current_date, 'Estudo sobre a dificuldade dos jovens em ingressar no mercado de trabalho'),
('Saneamento Básico', current_date, 'Problemas relacionados à falta de água tratada, esgoto e coleta adequada'),
('Mobilidade Urbana', current_date, 'Impactos dos congestionamentos e necessidade de planejamento urbano eficiente'),
('Meio Ambiente', current_date, 'Questões sobre poluição, preservação de áreas verdes e descarte irregular de lixo');


INSERT INTO "Presenca" (id_sessao, id_vereador, presenca, justificativa, usuario)
VALUES
(3, 1, 'presente', null, 'admin'),
(4, 1, 'presente', null, 'admin'),
(5, 1, 'presente', null, 'admin'),
(6, 1, 'presente', null, 'admin'),
(7, 1, 'presente', null, 'admin'),
(8, 1, 'presente', null, 'admin'),
(9, 1, 'presente', null, 'admin'),
(10, 1, 'ausente', null, 'admin')

INSERT INTO "Presenca" (id_sessao, id_vereador, presenca, justificativa, usuario)
VALUES
(1, 2, 'presente', null, 'admin'),
(2, 2, 'presente', null, 'admin'),
(3, 2, 'presente', null, 'admin'),
(4, 2, 'presente', null, 'admin'),
(5, 2, 'ausente', null, 'admin'),
(6, 2, 'ausente', null, 'admin'),
(7, 2, 'ausente', null, 'admin'),
(8, 2, 'ausente', null, 'admin'),
(9, 2, 'ausente', null, 'admin'),
(10, 2, 'ausente', null, 'admin')


INSERT INTO "Presenca" (id_sessao, id_vereador, presenca, justificativa, usuario)
VALUES
(1, 3, 'presente', null, 'admin'),
(2, 3, 'presente', null, 'admin'),
(3, 3, 'presente', null, 'admin'),
(4, 3, 'presente', null, 'admin'),
(5, 3, 'presente', null, 'admin'),
(6, 3, 'presente', null, 'admin'),
(7, 3, 'ausente', null, 'admin'),
(8, 3, 'ausente', null, 'admin'),
(9, 3, 'ausente', null, 'admin'),
(10, 3, 'ausente', null, 'admin')


INSERT INTO "PresencaHistorico" (id_vereador, faltas, percentual) 
SELECT
    p.id_vereador,
    COUNT(*) FILTER (WHERE presenca = 'ausente') AS faltas,
    ROUND(COUNT(*) FILTER (WHERE presenca = 'ausente') * 100.0 / COUNT(*)) AS percentual
FROM "Presenca" p
WHERE NOT EXISTS (
    SELECT 1
    FROM "PresencaHistorico" h
    WHERE h.id_vereador = p.id_vereador
)
GROUP BY p.id_vereador;

--rotina que deverá sempre ser rodada para atualizar os calculos de faltas e percentual de cada vereador
UPDATE "PresencaHistorico" h
SET
    faltas = stats.faltas,
    percentual = stats.percentual
FROM (
    SELECT
        id_vereador,
        COUNT(*) FILTER (WHERE presenca = 'ausente') AS faltas,
        ROUND(COUNT(*) FILTER (WHERE presenca = 'ausente') * 100.0 / COUNT(*)) AS percentual
    FROM "Presenca"
    GROUP BY id_vereador
) AS stats
WHERE h.id_vereador = stats.id_vereador;


select * from "Vereadores"
select * from "Sessao"
select * from "Presenca"
select * from "PresencaHistorico"