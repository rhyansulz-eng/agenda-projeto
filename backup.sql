--
-- PostgreSQL database dump
--

\restrict mChDQSV4MxCIYD8cJtTcllaiIRg0oBl97FjGfygaLRm2oPzmSMlqVIsalLTTeL5

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Task; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Task" (
    id integer NOT NULL,
    text text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    date timestamp(3) without time zone,
    notes text,
    notify boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Task" OWNER TO postgres;

--
-- Name: Task_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Task_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Task_id_seq" OWNER TO postgres;

--
-- Name: Task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Task_id_seq" OWNED BY public."Task".id;


--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: Task id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Task" ALTER COLUMN id SET DEFAULT nextval('public."Task_id_seq"'::regclass);


--
-- Data for Name: Task; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Task" (id, text, "createdAt", date, notes, notify) FROM stdin;
32	almoçar	2026-04-06 18:50:06.091	2026-12-15 15:00:00		f
9	limpar quarto	2026-03-27 02:54:15.584	2026-03-29 12:00:00	aspirador, pano	t
37	tirar titulo	2026-04-06 22:11:33.075	2026-04-07 19:00:00		t
34	trabalhar	2026-04-06 19:28:04.847	2026-04-07 17:00:00	realizar atestados\nenviar	f
36	alistar exercito	2026-04-06 21:05:55.44	2026-04-07 18:00:00		t
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
9c7cdc9d-5b93-4b3d-95e4-8a3a2225cab6	fab144c1ad6438b17f86270020e0ac1635913f68f72ae0d2417b529f3300d011	2026-03-17 21:31:28.961385-03	20260318003128_init	\N	\N	2026-03-17 21:31:28.936405-03	1
092f0e5d-4317-457e-9cd0-16d6eebf8c79	710d44c33be291c8a44397c6d2e5b99a010314030aa31b69dcb67754fb5b2e04	2026-03-26 23:19:47.641243-03	20260327021947_agenda_atualizada	\N	\N	2026-03-26 23:19:47.633843-03	1
\.


--
-- Name: Task_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Task_id_seq"', 37, true);


--
-- Name: Task Task_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Task"
    ADD CONSTRAINT "Task_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict mChDQSV4MxCIYD8cJtTcllaiIRg0oBl97FjGfygaLRm2oPzmSMlqVIsalLTTeL5

