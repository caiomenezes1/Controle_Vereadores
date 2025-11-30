--Execute cada insert separadamente para criar os dados do banco caso tenha algum erro ao
--inserir os dados execute o script para deletar os dados da tabela  utilizar o (Script_delete.sql)

insert into "Vereadores"
(nome,partido,idade)
values
('Caio Menezes', 'PartidoExemplo', 30),
('Maria', 'PartidoExemplo2', 30),
('Joao', 'PartidoExemplo3', 60)


INSERT INTO "Sessao" (tema, data, descricao)
VALUES
('Construção civil', current_date, 'Problemas e soluções na construção civil'),
('Falta de comida nas escolas', current_date, 'Como resolver o problema da falta de comida'),
('Transporte Público', current_date, 'Discussão sobre superlotação, atrasos e baixa qualidade do transporte coletivo'),
('Saúde Pública', current_date, 'Análise dos desafios no atendimento médico, filas e falta de profissionais na rede pública'),
('Educação Básica', current_date, 'Debate sobre a queda na qualidade do ensino e infraestrutura das escolas'),
('Segurança Pública', current_date, 'Avaliação do aumento da criminalidade e estratégias de policiamento'),
('Desemprego Juvenil', current_date, 'Estudo sobre a dificuldade dos jovens em ingressar no mercado de trabalho'),
('Saneamento Básico', current_date, 'Problemas relacionados à falta de água tratada, esgoto e coleta adequada'),
('Mobilidade Urbana', current_date, 'Impactos dos congestionamentos e necessidade de planejamento urbano eficiente'),
('Meio Ambiente', current_date, 'Questões sobre poluição, preservação de áreas verdes e descarte irregular de lixo');

INSERT INTO "Presenca" (id_sessao, id_vereador, presenca, justificativa, usuario)
SELECT
    s.id_sessao,
    v.id_vereador,
    CASE 
        WHEN (ROW_NUMBER() OVER (PARTITION BY v.id_vereador ORDER BY s.id_sessao)) % 3 = 0 
            THEN 'ausente'
        ELSE 'presente'
    END AS presenca,
    NULL AS justificativa,
    'admin' AS usuario
FROM "Vereadores" v
CROSS JOIN (
    SELECT id_sessao
    FROM "Sessao"
    ORDER BY id_sessao
    LIMIT 10
) s
ORDER BY v.id_vereador, s.id_sessao;


--Para a tabela presenca historico os dados inseridos sao gerados a partir de uma consulta na tabela
--Presenca e Sessao
INSERT INTO "PresencaHistorico" (id_vereador, faltas, percentual)
SELECT
    id_vereador,
    COUNT(*) FILTER (WHERE presenca = 'ausente') AS faltas,
    ROUND(
        COUNT(*) FILTER (WHERE presenca = 'ausente') * 100.0 / COUNT(*)
    ) AS percentual
FROM "Presenca"
GROUP BY id_vereador;



