--
-- PostgreSQL database dump
--

\restrict aalNiSIWFSbSgqXmIZAomolwhlDdhvuKguh6fpJIMSw8bPtaEpDMFvKnhIBH6xg

-- Dumped from database version 19.0 (Debian 19.0-1.pgdg13+1)
-- Dumped by pg_dump version 19.0 (Debian 19.0-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.variante DROP CONSTRAINT IF EXISTS variante_modelo_fk;
ALTER TABLE IF EXISTS ONLY public.tienda_modelo_nn DROP CONSTRAINT IF EXISTS tienda_modelo_fk;
ALTER TABLE IF EXISTS ONLY public.precio DROP CONSTRAINT IF EXISTS precio_tienda_fk;
ALTER TABLE IF EXISTS ONLY public.precio DROP CONSTRAINT IF EXISTS precio_temporada_fk;
ALTER TABLE IF EXISTS ONLY public.precio DROP CONSTRAINT IF EXISTS precio_modelo_fk;
ALTER TABLE IF EXISTS ONLY public.modelo DROP CONSTRAINT IF EXISTS modelo_marca_fk;
ALTER TABLE IF EXISTS ONLY public.variante DROP CONSTRAINT IF EXISTS variante_pkey;
ALTER TABLE IF EXISTS ONLY public.tienda DROP CONSTRAINT IF EXISTS tienda_pkey;
ALTER TABLE IF EXISTS ONLY public.tienda_modelo_nn DROP CONSTRAINT IF EXISTS tienda_modelo_pkey;
ALTER TABLE IF EXISTS ONLY public.temporada DROP CONSTRAINT IF EXISTS temporada_pkey;
ALTER TABLE IF EXISTS ONLY public.precio DROP CONSTRAINT IF EXISTS precio_pkey;
ALTER TABLE IF EXISTS ONLY public.modelo DROP CONSTRAINT IF EXISTS modelo_pk;
ALTER TABLE IF EXISTS ONLY public.marcas DROP CONSTRAINT IF EXISTS marcas_pkey;
ALTER TABLE IF EXISTS ONLY public.marcas DROP CONSTRAINT IF EXISTS c;
DROP TABLE IF EXISTS public.variante;
DROP TABLE IF EXISTS public.tienda_modelo_nn;
DROP TABLE IF EXISTS public.tienda;
DROP TABLE IF EXISTS public.temporada;
DROP TABLE IF EXISTS public.precio;
DROP TABLE IF EXISTS public.modelo;
DROP TABLE IF EXISTS public.marcas;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: marcas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marcas (
    nombre text NOT NULL,
    correo character varying(255) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.marcas OWNER TO postgres;

--
-- Name: modelo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modelo (
    "nombre " text NOT NULL,
    id_modelo integer NOT NULL
);


ALTER TABLE public.modelo OWNER TO postgres;

--
-- Name: precio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.precio (
    importe integer NOT NULL,
    descuento integer NOT NULL,
    id_model integer NOT NULL,
    nombre_tienda character varying NOT NULL,
    id_temporada integer NOT NULL
);


ALTER TABLE public.precio OWNER TO postgres;

--
-- Name: temporada; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temporada (
    "inicio " integer NOT NULL,
    "fin " integer NOT NULL,
    id_temporada integer NOT NULL
);


ALTER TABLE public.temporada OWNER TO postgres;

--
-- Name: tienda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tienda (
    "nombre " character varying NOT NULL,
    "dirección" character varying NOT NULL
);


ALTER TABLE public.tienda OWNER TO postgres;

--
-- Name: tienda_modelo_nn; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tienda_modelo_nn (
    nombre_tienda character varying(255) NOT NULL,
    id_modelo integer NOT NULL
);


ALTER TABLE public.tienda_modelo_nn OWNER TO postgres;

--
-- Name: variante; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.variante (
    nombre text NOT NULL,
    talla integer NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.variante OWNER TO postgres;

--
-- Data for Name: marcas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marcas (nombre, correo, id) FROM stdin;
\.


--
-- Data for Name: modelo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modelo ("nombre ", id_modelo) FROM stdin;
\.


--
-- Data for Name: precio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.precio (importe, descuento, id_model, nombre_tienda, id_temporada) FROM stdin;
\.


--
-- Data for Name: temporada; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temporada ("inicio ", "fin ", id_temporada) FROM stdin;
\.


--
-- Data for Name: tienda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tienda ("nombre ", "dirección") FROM stdin;
\.


--
-- Data for Name: tienda_modelo_nn; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tienda_modelo_nn (nombre_tienda, id_modelo) FROM stdin;
\.


--
-- Data for Name: variante; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.variante (nombre, talla, id) FROM stdin;
\.


--
-- Name: marcas c; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marcas
    ADD CONSTRAINT c UNIQUE (correo);


--
-- Name: marcas marcas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marcas
    ADD CONSTRAINT marcas_pkey PRIMARY KEY (id);


--
-- Name: modelo modelo_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo
    ADD CONSTRAINT modelo_pk PRIMARY KEY (id_modelo) INCLUDE (id_modelo);


--
-- Name: precio precio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.precio
    ADD CONSTRAINT precio_pkey PRIMARY KEY (importe, descuento);


--
-- Name: temporada temporada_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temporada
    ADD CONSTRAINT temporada_pkey PRIMARY KEY (id_temporada);


--
-- Name: tienda_modelo_nn tienda_modelo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tienda_modelo_nn
    ADD CONSTRAINT tienda_modelo_pkey PRIMARY KEY (nombre_tienda) INCLUDE (id_modelo);


--
-- Name: tienda tienda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tienda
    ADD CONSTRAINT tienda_pkey PRIMARY KEY ("nombre ");


--
-- Name: variante variante_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.variante
    ADD CONSTRAINT variante_pkey PRIMARY KEY (id);


--
-- Name: modelo modelo_marca_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo
    ADD CONSTRAINT modelo_marca_fk FOREIGN KEY (id_modelo) REFERENCES public.marcas(id);


--
-- Name: precio precio_modelo_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.precio
    ADD CONSTRAINT precio_modelo_fk FOREIGN KEY (id_model) REFERENCES public.modelo(id_modelo) NOT VALID;


--
-- Name: precio precio_temporada_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.precio
    ADD CONSTRAINT precio_temporada_fk FOREIGN KEY (id_temporada) REFERENCES public.temporada(id_temporada) NOT VALID;


--
-- Name: precio precio_tienda_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.precio
    ADD CONSTRAINT precio_tienda_fk FOREIGN KEY (nombre_tienda) REFERENCES public.tienda("nombre ") NOT VALID;


--
-- Name: tienda_modelo_nn tienda_modelo_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tienda_modelo_nn
    ADD CONSTRAINT tienda_modelo_fk FOREIGN KEY (nombre_tienda) REFERENCES public.tienda("nombre ") NOT VALID;


--
-- Name: variante variante_modelo_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.variante
    ADD CONSTRAINT variante_modelo_fk FOREIGN KEY (id) REFERENCES public.modelo(id_modelo) NOT VALID;


--
-- PostgreSQL database dump complete
--

\unrestrict aalNiSIWFSbSgqXmIZAomolwhlDdhvuKguh6fpJIMSw8bPtaEpDMFvKnhIBH6xg

