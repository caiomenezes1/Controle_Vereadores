-- Table: public.Sessao

-- DROP TABLE IF EXISTS public."Sessao";

CREATE TABLE IF NOT EXISTS public."Sessao"
(
    id_sessao bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    tema character varying(100) COLLATE pg_catalog."default",
    data date,
    descricao character varying(100) COLLATE pg_catalog."default",
    CONSTRAINT "Sessao_pkey" PRIMARY KEY (id_sessao)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."Sessao"
    OWNER to postgres;