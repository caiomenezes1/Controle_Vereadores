select * from "Vereadores"
select * from "Sessao"
select * from "Presenca"
select * from "PresencaHistorico"

--Listar dados das presencas detalhadas por vereador
select * from "Vereadores" v
inner join "Presenca" p
	on v.id_vereador = p.id_vereador

--Listar percentual e faltas por vereador
--Obs o percentual irá ficar igual para todos devido ao insert na tabela ser igual para todos ids gerados
select * from "Vereadores" v
inner join "PresencaHistorico" h
	on v.id_vereador = h.id_vereador

--Relatorio detalhado de todas sessoes e presencas/faltas e justificativas por vereador
select * from "Vereadores" v
inner join "Presenca" p
	on v.id_vereador = p.id_vereador	
inner join "Sessao"	s
	on p.id_sessao = s.id_sessao
order by v.id_vereador

	