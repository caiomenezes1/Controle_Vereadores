-- Table: public.PresencaHistorico

-- DROP TABLE IF EXISTS public."PresencaHistorico";

CREATE TABLE IF NOT EXISTS public."PresencaHistorico"
(
    id_vereador bigint NOT NULL,
    faltas bigint,
    percentual bigint,
    CONSTRAINT "PresencaHistorico_pkey" PRIMARY KEY (id_vereador),
    CONSTRAINT fk_id_vereador02 FOREIGN KEY (id_vereador)
        REFERENCES public."Vereadores" (id_vereador) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."PresencaHistorico"
    OWNER to postgres;