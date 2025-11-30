-- Table: public.Presenca

-- DROP TABLE IF EXISTS public."Presenca";

CREATE TABLE IF NOT EXISTS public."Presenca"
(
    id_sessao bigint NOT NULL,
    id_vereador bigint NOT NULL,
    presenca character varying(10) COLLATE pg_catalog."default",
    justificativa character varying(100) COLLATE pg_catalog."default",
    usuario character varying(20) COLLATE pg_catalog."default",
    CONSTRAINT "Presenca_pkey" PRIMARY KEY (id_vereador, id_sessao),
    CONSTRAINT fk_id_sessao FOREIGN KEY (id_sessao)
        REFERENCES public."Sessao" (id_sessao) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID,
    CONSTRAINT fk_id_vereador FOREIGN KEY (id_vereador)
        REFERENCES public."Vereadores" (id_vereador) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."Presenca"
    OWNER to postgres;