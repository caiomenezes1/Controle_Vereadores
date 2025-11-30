-- Table: public.Vereadores

-- DROP TABLE IF EXISTS public."Vereadores";

CREATE TABLE IF NOT EXISTS public."Vereadores"
(
    id_vereador bigint NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 9223372036854775807 CACHE 1 ),
    nome character varying(50) COLLATE pg_catalog."default",
    partido character varying(50) COLLATE pg_catalog."default",
    idade smallint,
    CONSTRAINT "Vereadores_pkey" PRIMARY KEY (id_vereador)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."Vereadores"
    OWNER to postgres;