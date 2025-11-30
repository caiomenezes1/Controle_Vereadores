

insert into "Vereadores"
(nome,partido,idade)
values
('Caio Menezes', 'PartidoExemplo', 30)

insert into "Sessao" (tema,data,descricao)
values
('Construção civil', current_date, 'Problemas e soluções na construção civil')

insert into "Sessao" (tema,data,descricao)
values
('Falta de comida nas escolas', current_date, 'Como resolver o problema da falta de comida')

insert into "Presenca" (id_sessao,id_vereador,presenca,justificativa,usuario)
values
(1, 1, 'presente',null,'admin')

insert into "Presenca" (id_sessao,id_vereador,presenca,justificativa,usuario)
values
(2, 1, 'ausente',null,'admin')


insert into "PresencaHistorico" (id_vereador,faltas,percentual)
SELECT
    1,
    COUNT(*) FILTER (WHERE presenca = 'ausente') AS faltas,
    ROUND(COUNT(*) FILTER (WHERE presenca = 'ausente') * 100.0 / COUNT(*)) AS percentual
FROM "Presenca"
GROUP BY id_vereador;




select * from "Vereadores"
select * from "Sessao"
select * from "Presenca"
select * from "PresencaHistorico"
