--
-- PostgreSQL database dump
--

\restrict kWjg5DXrCRxgfcSGrrnWe5tMQX2VAXFQAMjTNgBAL5oQj898RTOMgx2WdksHQjA

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dim_cliente; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_cliente (
    sk_cliente integer CONSTRAINT dim_cliente_chave_cliente_not_null NOT NULL,
    nome character varying,
    email character varying,
    telefone character varying,
    endereco character varying,
    data_cadastro date,
    id_cliente_erp integer,
    data_inicio date DEFAULT CURRENT_DATE,
    data_fim date,
    status_ativo boolean DEFAULT true
);


--
-- Name: dim_cliente_chave_cliente_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dim_cliente ALTER COLUMN sk_cliente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dim_cliente_chave_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_data; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_data (
    chave_data integer NOT NULL,
    dia integer,
    mes integer,
    ano integer,
    dia_semana_venda character varying,
    dia_util integer
);


--
-- Name: dim_loja; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_loja (
    chave_loja integer NOT NULL,
    numero_filial integer,
    categoria character varying,
    endereco character varying,
    cidade character varying,
    estado character varying
);


--
-- Name: dim_loja_chave_loja_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dim_loja ALTER COLUMN chave_loja ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dim_loja_chave_loja_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_produto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_produto (
    chave_produto integer NOT NULL,
    nome character varying,
    categoria character varying,
    preco integer
);


--
-- Name: dim_produto_chave_produto_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dim_produto ALTER COLUMN chave_produto ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dim_produto_chave_produto_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_vendedor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_vendedor (
    chave_vendedor integer NOT NULL,
    nome character varying,
    cargo character varying,
    departamento character varying,
    data_admissao date,
    endereco character varying,
    tem_filhos character varying,
    turno character varying
);


--
-- Name: dim_vendedor_chave_vendedor_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dim_vendedor ALTER COLUMN chave_vendedor ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dim_vendedor_chave_vendedor_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: fato_vendas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.fato_vendas (
    chave_cliente integer,
    chave_produto integer,
    chave_data integer,
    chave_loja integer,
    chave_vendedor integer,
    valor_venda double precision,
    chave_vendas integer NOT NULL
);


--
-- Name: fato_vendas_chave_vendas_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.fato_vendas ALTER COLUMN chave_vendas ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.fato_vendas_chave_vendas_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mini_dim; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mini_dim (
    id_mini_dim integer,
    nome character varying,
    email character varying,
    telefone character varying,
    endereco character varying,
    data_cadastro date,
    id_cliente_erp integer,
    sk_cliente integer,
    data_inicio date,
    data_fim date
);


--
-- Data for Name: dim_cliente; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dim_cliente (sk_cliente, nome, email, telefone, endereco, data_cadastro, id_cliente_erp, data_inicio, data_fim, status_ativo) FROM stdin;
5	Juliana Souza	juliana@gmail.com	11955555555	Rua dos Pássaros	2021-01-11	5	2026-07-03	\N	t
6	Carlos Rodrigues	carlos@gmail.com	11966666666	Rua das Orquídeas	2020-06-19	6	2026-07-03	\N	t
7	Marcia Almeida	marcia@gmail.com	11977777777	Avenida Rebouças	2019-08-02	7	2026-07-03	\N	t
8	Luiza Fernandes	luiza@gmail.com	11988888888	Rua dos Jardins	2018-10-15	8	2026-07-03	\N	t
9	Bruno Perez	bruno@gmail.com	11999999999	Avenida Nove de Julho	2021-01-23	9	2026-07-03	\N	t
10	Beatriz Garcia	beatriz@gmail.com	119111111110	Rua das Rosas	2020-07-11	10	2026-07-03	\N	t
11	Antonio Smith	antonio@gmail.com	11912222222	Avenida das Américas	2019-09-04	11	2026-07-03	\N	t
12	Sofia Williams	sofia@gmail.com	11913333333	Rua dos Coqueiros	2018-11-08	12	2026-07-03	\N	t
13	Gabriel Jones	gabriel@gmail.com	11914444444	Avenida Europa	2021-01-30	13	2026-07-03	\N	t
14	Juliana Brown	juliana@gmail.com	11915555555	Rua das Aves	2020-08-20	14	2026-07-03	\N	t
15	Lucas Taylor	lucas@gmail.com	11916666666	Avenida Pacaembu	2019-10-10	15	2026-07-03	\N	t
16	Ana Davis	ana@gmail.com	11917777777	Rua dos Bicicletas	2018-12-01	16	2026-07-03	\N	t
17	Ricardo Rodriguez	ricardo@gmail.com	11918888888	Avenida Ibirapuera	2021-02-07	17	2026-07-03	\N	t
18	Beatriz Martin	beatriz@gmail.com	11919999999	Rua dos Passarinhos	2020-09-15	18	2026-07-03	\N	t
19	Gabriel Anderson	gabriel@gmail.com	11921111110	Avenida Interlagos	2019-11-03	19	2026-07-03	\N	t
20	Maria Thompson	maria@gmail.com	11922222221	Rua das Abelhas	2018-12-25	20	2026-07-03	\N	t
1	Maria da Silva	maria@gmail.com	11911111111	Rua das Flores	2021-01-01	1	2026-07-03	2026-07-03	f
21	Maria da Silva	mariazinha123@gmail.com	11911111111	Rua das Flores	2021-01-01	1	2026-07-03	\N	t
2	João Santos	joão@gmail.com	11922222222	Avenida Paulista	2020-05-12	2	2026-07-03	2026-07-04	f
22	João Santos	JOAO123@gmail.com	11922222222	Avenida Paulista	2020-05-12	2	2026-07-04	\N	t
3	Ana Oliveira	ana@gmail.com	11933333333	Rua das Palmeiras	2019-07-21	3	2026-07-03	2026-07-13	f
23	Ana Oliveira	ola123@gmail.com	11933333333	Rua das Palmeiras	2019-07-21	3	2026-07-13	\N	t
4	Pedro Costa	pedro@gmail.com	11944444444	Avenida Brasil	2018-09-30	4	2026-07-03	2026-07-17	f
24	Pedro Costa	pedro123@gmail.com	11944444444	Avenida Brasil	2018-09-30	4	2026-07-17	\N	t
\.


--
-- Data for Name: dim_data; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dim_data (chave_data, dia, mes, ano, dia_semana_venda, dia_util) FROM stdin;
20230101	1	1	2023	Sunday   	0
20230102	2	1	2023	Monday   	1
20230103	3	1	2023	Tuesday  	1
20230104	4	1	2023	Wednesday	1
20230105	5	1	2023	Thursday 	1
20230106	6	1	2023	Friday   	1
20230107	7	1	2023	Saturday 	0
20230108	8	1	2023	Sunday   	0
20230109	9	1	2023	Monday   	1
20230110	10	1	2023	Tuesday  	1
20230111	11	1	2023	Wednesday	1
20230112	12	1	2023	Thursday 	1
20230113	13	1	2023	Friday   	1
20230114	14	1	2023	Saturday 	0
20230115	15	1	2023	Sunday   	0
20230116	16	1	2023	Monday   	1
20230117	17	1	2023	Tuesday  	1
20230118	18	1	2023	Wednesday	1
20230119	19	1	2023	Thursday 	1
20230120	20	1	2023	Friday   	1
20230121	21	1	2023	Saturday 	0
20230122	22	1	2023	Sunday   	0
20230123	23	1	2023	Monday   	1
20230124	24	1	2023	Tuesday  	1
20230125	25	1	2023	Wednesday	1
20230126	26	1	2023	Thursday 	1
20230127	27	1	2023	Friday   	1
20230128	28	1	2023	Saturday 	0
20230129	29	1	2023	Sunday   	0
20230130	30	1	2023	Monday   	1
20230131	31	1	2023	Tuesday  	1
20230201	1	2	2023	Wednesday	1
20230202	2	2	2023	Thursday 	1
20230203	3	2	2023	Friday   	1
20230204	4	2	2023	Saturday 	0
20230205	5	2	2023	Sunday   	0
20230206	6	2	2023	Monday   	1
20230207	7	2	2023	Tuesday  	1
20230208	8	2	2023	Wednesday	1
20230209	9	2	2023	Thursday 	1
20230210	10	2	2023	Friday   	1
20230211	11	2	2023	Saturday 	0
20230212	12	2	2023	Sunday   	0
20230213	13	2	2023	Monday   	1
20230214	14	2	2023	Tuesday  	1
20230215	15	2	2023	Wednesday	1
20230216	16	2	2023	Thursday 	1
20230217	17	2	2023	Friday   	1
20230218	18	2	2023	Saturday 	0
20230219	19	2	2023	Sunday   	0
20230220	20	2	2023	Monday   	1
20230221	21	2	2023	Tuesday  	1
20230222	22	2	2023	Wednesday	1
20230223	23	2	2023	Thursday 	1
20230224	24	2	2023	Friday   	1
20230225	25	2	2023	Saturday 	0
20230226	26	2	2023	Sunday   	0
20230227	27	2	2023	Monday   	1
20230228	28	2	2023	Tuesday  	1
20230301	1	3	2023	Wednesday	1
20230302	2	3	2023	Thursday 	1
20230303	3	3	2023	Friday   	1
20230304	4	3	2023	Saturday 	0
20230305	5	3	2023	Sunday   	0
20230306	6	3	2023	Monday   	1
20230307	7	3	2023	Tuesday  	1
20230308	8	3	2023	Wednesday	1
20230309	9	3	2023	Thursday 	1
20230310	10	3	2023	Friday   	1
20230311	11	3	2023	Saturday 	0
20230312	12	3	2023	Sunday   	0
20230313	13	3	2023	Monday   	1
20230314	14	3	2023	Tuesday  	1
20230315	15	3	2023	Wednesday	1
20230316	16	3	2023	Thursday 	1
20230317	17	3	2023	Friday   	1
20230318	18	3	2023	Saturday 	0
20230319	19	3	2023	Sunday   	0
20230320	20	3	2023	Monday   	1
20230321	21	3	2023	Tuesday  	1
20230322	22	3	2023	Wednesday	1
20230323	23	3	2023	Thursday 	1
20230324	24	3	2023	Friday   	1
20230325	25	3	2023	Saturday 	0
20230326	26	3	2023	Sunday   	0
20230327	27	3	2023	Monday   	1
20230328	28	3	2023	Tuesday  	1
20230329	29	3	2023	Wednesday	1
20230330	30	3	2023	Thursday 	1
20230331	31	3	2023	Friday   	1
20230401	1	4	2023	Saturday 	0
20230402	2	4	2023	Sunday   	0
20230403	3	4	2023	Monday   	1
20230404	4	4	2023	Tuesday  	1
20230405	5	4	2023	Wednesday	1
20230406	6	4	2023	Thursday 	1
20230407	7	4	2023	Friday   	1
20230408	8	4	2023	Saturday 	0
20230409	9	4	2023	Sunday   	0
20230410	10	4	2023	Monday   	1
20230411	11	4	2023	Tuesday  	1
20230412	12	4	2023	Wednesday	1
20230413	13	4	2023	Thursday 	1
20230414	14	4	2023	Friday   	1
20230415	15	4	2023	Saturday 	0
20230416	16	4	2023	Sunday   	0
20230417	17	4	2023	Monday   	1
20230418	18	4	2023	Tuesday  	1
20230419	19	4	2023	Wednesday	1
20230420	20	4	2023	Thursday 	1
20230421	21	4	2023	Friday   	1
20230422	22	4	2023	Saturday 	0
20230423	23	4	2023	Sunday   	0
20230424	24	4	2023	Monday   	1
20230425	25	4	2023	Tuesday  	1
20230426	26	4	2023	Wednesday	1
20230427	27	4	2023	Thursday 	1
20230428	28	4	2023	Friday   	1
20230429	29	4	2023	Saturday 	0
20230430	30	4	2023	Sunday   	0
20230501	1	5	2023	Monday   	1
20230502	2	5	2023	Tuesday  	1
20230503	3	5	2023	Wednesday	1
20230504	4	5	2023	Thursday 	1
20230505	5	5	2023	Friday   	1
20230506	6	5	2023	Saturday 	0
20230507	7	5	2023	Sunday   	0
20230508	8	5	2023	Monday   	1
20230509	9	5	2023	Tuesday  	1
20230510	10	5	2023	Wednesday	1
20230511	11	5	2023	Thursday 	1
20230512	12	5	2023	Friday   	1
20230513	13	5	2023	Saturday 	0
20230514	14	5	2023	Sunday   	0
20230515	15	5	2023	Monday   	1
20230516	16	5	2023	Tuesday  	1
20230517	17	5	2023	Wednesday	1
20230518	18	5	2023	Thursday 	1
20230519	19	5	2023	Friday   	1
20230520	20	5	2023	Saturday 	0
20230521	21	5	2023	Sunday   	0
20230522	22	5	2023	Monday   	1
20230523	23	5	2023	Tuesday  	1
20230524	24	5	2023	Wednesday	1
20230525	25	5	2023	Thursday 	1
20230526	26	5	2023	Friday   	1
20230527	27	5	2023	Saturday 	0
20230528	28	5	2023	Sunday   	0
20230529	29	5	2023	Monday   	1
20230530	30	5	2023	Tuesday  	1
20230531	31	5	2023	Wednesday	1
20230601	1	6	2023	Thursday 	1
20230602	2	6	2023	Friday   	1
20230603	3	6	2023	Saturday 	0
20230604	4	6	2023	Sunday   	0
20230605	5	6	2023	Monday   	1
20230606	6	6	2023	Tuesday  	1
20230607	7	6	2023	Wednesday	1
20230608	8	6	2023	Thursday 	1
20230609	9	6	2023	Friday   	1
20230610	10	6	2023	Saturday 	0
20230611	11	6	2023	Sunday   	0
20230612	12	6	2023	Monday   	1
20230613	13	6	2023	Tuesday  	1
20230614	14	6	2023	Wednesday	1
20230615	15	6	2023	Thursday 	1
20230616	16	6	2023	Friday   	1
20230617	17	6	2023	Saturday 	0
20230618	18	6	2023	Sunday   	0
20230619	19	6	2023	Monday   	1
20230620	20	6	2023	Tuesday  	1
20230621	21	6	2023	Wednesday	1
20230622	22	6	2023	Thursday 	1
20230623	23	6	2023	Friday   	1
20230624	24	6	2023	Saturday 	0
20230625	25	6	2023	Sunday   	0
20230626	26	6	2023	Monday   	1
20230627	27	6	2023	Tuesday  	1
20230628	28	6	2023	Wednesday	1
20230629	29	6	2023	Thursday 	1
20230630	30	6	2023	Friday   	1
20230701	1	7	2023	Saturday 	0
20230702	2	7	2023	Sunday   	0
20230703	3	7	2023	Monday   	1
20230704	4	7	2023	Tuesday  	1
20230705	5	7	2023	Wednesday	1
20230706	6	7	2023	Thursday 	1
20230707	7	7	2023	Friday   	1
20230708	8	7	2023	Saturday 	0
20230709	9	7	2023	Sunday   	0
20230710	10	7	2023	Monday   	1
20230711	11	7	2023	Tuesday  	1
20230712	12	7	2023	Wednesday	1
20230713	13	7	2023	Thursday 	1
20230714	14	7	2023	Friday   	1
20230715	15	7	2023	Saturday 	0
20230716	16	7	2023	Sunday   	0
20230717	17	7	2023	Monday   	1
20230718	18	7	2023	Tuesday  	1
20230719	19	7	2023	Wednesday	1
20230720	20	7	2023	Thursday 	1
20230721	21	7	2023	Friday   	1
20230722	22	7	2023	Saturday 	0
20230723	23	7	2023	Sunday   	0
20230724	24	7	2023	Monday   	1
20230725	25	7	2023	Tuesday  	1
20230726	26	7	2023	Wednesday	1
20230727	27	7	2023	Thursday 	1
20230728	28	7	2023	Friday   	1
20230729	29	7	2023	Saturday 	0
20230730	30	7	2023	Sunday   	0
20230731	31	7	2023	Monday   	1
20230801	1	8	2023	Tuesday  	1
20230802	2	8	2023	Wednesday	1
20230803	3	8	2023	Thursday 	1
20230804	4	8	2023	Friday   	1
20230805	5	8	2023	Saturday 	0
20230806	6	8	2023	Sunday   	0
20230807	7	8	2023	Monday   	1
20230808	8	8	2023	Tuesday  	1
20230809	9	8	2023	Wednesday	1
20230810	10	8	2023	Thursday 	1
20230811	11	8	2023	Friday   	1
20230812	12	8	2023	Saturday 	0
20230813	13	8	2023	Sunday   	0
20230814	14	8	2023	Monday   	1
20230815	15	8	2023	Tuesday  	1
20230816	16	8	2023	Wednesday	1
20230817	17	8	2023	Thursday 	1
20230818	18	8	2023	Friday   	1
20230819	19	8	2023	Saturday 	0
20230820	20	8	2023	Sunday   	0
20230821	21	8	2023	Monday   	1
20230822	22	8	2023	Tuesday  	1
20230823	23	8	2023	Wednesday	1
20230824	24	8	2023	Thursday 	1
20230825	25	8	2023	Friday   	1
20230826	26	8	2023	Saturday 	0
20230827	27	8	2023	Sunday   	0
20230828	28	8	2023	Monday   	1
20230829	29	8	2023	Tuesday  	1
20230830	30	8	2023	Wednesday	1
20230831	31	8	2023	Thursday 	1
20230901	1	9	2023	Friday   	1
20230902	2	9	2023	Saturday 	0
20230903	3	9	2023	Sunday   	0
20230904	4	9	2023	Monday   	1
20230905	5	9	2023	Tuesday  	1
20230906	6	9	2023	Wednesday	1
20230907	7	9	2023	Thursday 	1
20230908	8	9	2023	Friday   	1
20230909	9	9	2023	Saturday 	0
20230910	10	9	2023	Sunday   	0
20230911	11	9	2023	Monday   	1
20230912	12	9	2023	Tuesday  	1
20230913	13	9	2023	Wednesday	1
20230914	14	9	2023	Thursday 	1
20230915	15	9	2023	Friday   	1
20230916	16	9	2023	Saturday 	0
20230917	17	9	2023	Sunday   	0
20230918	18	9	2023	Monday   	1
20230919	19	9	2023	Tuesday  	1
20230920	20	9	2023	Wednesday	1
20230921	21	9	2023	Thursday 	1
20230922	22	9	2023	Friday   	1
20230923	23	9	2023	Saturday 	0
20230924	24	9	2023	Sunday   	0
20230925	25	9	2023	Monday   	1
20230926	26	9	2023	Tuesday  	1
20230927	27	9	2023	Wednesday	1
20230928	28	9	2023	Thursday 	1
20230929	29	9	2023	Friday   	1
20230930	30	9	2023	Saturday 	0
20231001	1	10	2023	Sunday   	0
20231002	2	10	2023	Monday   	1
20231003	3	10	2023	Tuesday  	1
20231004	4	10	2023	Wednesday	1
20231005	5	10	2023	Thursday 	1
20231006	6	10	2023	Friday   	1
20231007	7	10	2023	Saturday 	0
20231008	8	10	2023	Sunday   	0
20231009	9	10	2023	Monday   	1
20231010	10	10	2023	Tuesday  	1
20231011	11	10	2023	Wednesday	1
20231012	12	10	2023	Thursday 	1
20231013	13	10	2023	Friday   	1
20231014	14	10	2023	Saturday 	0
20231015	15	10	2023	Sunday   	0
20231016	16	10	2023	Monday   	1
20231017	17	10	2023	Tuesday  	1
20231018	18	10	2023	Wednesday	1
20231019	19	10	2023	Thursday 	1
20231020	20	10	2023	Friday   	1
20231021	21	10	2023	Saturday 	0
20231022	22	10	2023	Sunday   	0
20231023	23	10	2023	Monday   	1
20231024	24	10	2023	Tuesday  	1
20231025	25	10	2023	Wednesday	1
20231026	26	10	2023	Thursday 	1
20231027	27	10	2023	Friday   	1
20231028	28	10	2023	Saturday 	0
20231029	29	10	2023	Sunday   	0
20231030	30	10	2023	Monday   	1
20231031	31	10	2023	Tuesday  	1
20231101	1	11	2023	Wednesday	1
20231102	2	11	2023	Thursday 	1
20231103	3	11	2023	Friday   	1
20231104	4	11	2023	Saturday 	0
20231105	5	11	2023	Sunday   	0
20231106	6	11	2023	Monday   	1
20231107	7	11	2023	Tuesday  	1
20231108	8	11	2023	Wednesday	1
20231109	9	11	2023	Thursday 	1
20231110	10	11	2023	Friday   	1
20231111	11	11	2023	Saturday 	0
20231112	12	11	2023	Sunday   	0
20231113	13	11	2023	Monday   	1
20231114	14	11	2023	Tuesday  	1
20231115	15	11	2023	Wednesday	1
20231116	16	11	2023	Thursday 	1
20231117	17	11	2023	Friday   	1
20231118	18	11	2023	Saturday 	0
20231119	19	11	2023	Sunday   	0
20231120	20	11	2023	Monday   	1
20231121	21	11	2023	Tuesday  	1
20231122	22	11	2023	Wednesday	1
20231123	23	11	2023	Thursday 	1
20231124	24	11	2023	Friday   	1
20231125	25	11	2023	Saturday 	0
20231126	26	11	2023	Sunday   	0
20231127	27	11	2023	Monday   	1
20231128	28	11	2023	Tuesday  	1
20231129	29	11	2023	Wednesday	1
20231130	30	11	2023	Thursday 	1
20231201	1	12	2023	Friday   	1
20231202	2	12	2023	Saturday 	0
20231203	3	12	2023	Sunday   	0
20231204	4	12	2023	Monday   	1
20231205	5	12	2023	Tuesday  	1
20231206	6	12	2023	Wednesday	1
20231207	7	12	2023	Thursday 	1
20231208	8	12	2023	Friday   	1
20231209	9	12	2023	Saturday 	0
20231210	10	12	2023	Sunday   	0
20231211	11	12	2023	Monday   	1
20231212	12	12	2023	Tuesday  	1
20231213	13	12	2023	Wednesday	1
20231214	14	12	2023	Thursday 	1
20231215	15	12	2023	Friday   	1
20231216	16	12	2023	Saturday 	0
20231217	17	12	2023	Sunday   	0
20231218	18	12	2023	Monday   	1
20231219	19	12	2023	Tuesday  	1
20231220	20	12	2023	Wednesday	1
20231221	21	12	2023	Thursday 	1
20231222	22	12	2023	Friday   	1
20231223	23	12	2023	Saturday 	0
20231224	24	12	2023	Sunday   	0
20231225	25	12	2023	Monday   	1
20231226	26	12	2023	Tuesday  	1
20231227	27	12	2023	Wednesday	1
20231228	28	12	2023	Thursday 	1
20231229	29	12	2023	Friday   	1
20231230	30	12	2023	Saturday 	0
20231231	31	12	2023	Sunday   	0
20240101	1	1	2024	Monday   	1
20240102	2	1	2024	Tuesday  	1
20240103	3	1	2024	Wednesday	1
20240104	4	1	2024	Thursday 	1
20240105	5	1	2024	Friday   	1
20240106	6	1	2024	Saturday 	0
20240107	7	1	2024	Sunday   	0
20240108	8	1	2024	Monday   	1
20240109	9	1	2024	Tuesday  	1
20240110	10	1	2024	Wednesday	1
20240111	11	1	2024	Thursday 	1
20240112	12	1	2024	Friday   	1
20240113	13	1	2024	Saturday 	0
20240114	14	1	2024	Sunday   	0
20240115	15	1	2024	Monday   	1
20240116	16	1	2024	Tuesday  	1
20240117	17	1	2024	Wednesday	1
20240118	18	1	2024	Thursday 	1
20240119	19	1	2024	Friday   	1
20240120	20	1	2024	Saturday 	0
20240121	21	1	2024	Sunday   	0
20240122	22	1	2024	Monday   	1
20240123	23	1	2024	Tuesday  	1
20240124	24	1	2024	Wednesday	1
20240125	25	1	2024	Thursday 	1
20240126	26	1	2024	Friday   	1
20240127	27	1	2024	Saturday 	0
20240128	28	1	2024	Sunday   	0
20240129	29	1	2024	Monday   	1
20240130	30	1	2024	Tuesday  	1
20240131	31	1	2024	Wednesday	1
20240201	1	2	2024	Thursday 	1
20240202	2	2	2024	Friday   	1
20240203	3	2	2024	Saturday 	0
20240204	4	2	2024	Sunday   	0
20240205	5	2	2024	Monday   	1
20240206	6	2	2024	Tuesday  	1
20240207	7	2	2024	Wednesday	1
20240208	8	2	2024	Thursday 	1
20240209	9	2	2024	Friday   	1
20240210	10	2	2024	Saturday 	0
20240211	11	2	2024	Sunday   	0
20240212	12	2	2024	Monday   	1
20240213	13	2	2024	Tuesday  	1
20240214	14	2	2024	Wednesday	1
20240215	15	2	2024	Thursday 	1
20240216	16	2	2024	Friday   	1
20240217	17	2	2024	Saturday 	0
20240218	18	2	2024	Sunday   	0
20240219	19	2	2024	Monday   	1
20240220	20	2	2024	Tuesday  	1
20240221	21	2	2024	Wednesday	1
20240222	22	2	2024	Thursday 	1
20240223	23	2	2024	Friday   	1
20240224	24	2	2024	Saturday 	0
20240225	25	2	2024	Sunday   	0
20240226	26	2	2024	Monday   	1
20240227	27	2	2024	Tuesday  	1
20240228	28	2	2024	Wednesday	1
20240229	29	2	2024	Thursday 	1
20240301	1	3	2024	Friday   	1
20240302	2	3	2024	Saturday 	0
20240303	3	3	2024	Sunday   	0
20240304	4	3	2024	Monday   	1
20240305	5	3	2024	Tuesday  	1
20240306	6	3	2024	Wednesday	1
20240307	7	3	2024	Thursday 	1
20240308	8	3	2024	Friday   	1
20240309	9	3	2024	Saturday 	0
20240310	10	3	2024	Sunday   	0
20240311	11	3	2024	Monday   	1
20240312	12	3	2024	Tuesday  	1
20240313	13	3	2024	Wednesday	1
20240314	14	3	2024	Thursday 	1
20240315	15	3	2024	Friday   	1
20240316	16	3	2024	Saturday 	0
20240317	17	3	2024	Sunday   	0
20240318	18	3	2024	Monday   	1
20240319	19	3	2024	Tuesday  	1
20240320	20	3	2024	Wednesday	1
20240321	21	3	2024	Thursday 	1
20240322	22	3	2024	Friday   	1
20240323	23	3	2024	Saturday 	0
20240324	24	3	2024	Sunday   	0
20240325	25	3	2024	Monday   	1
20240326	26	3	2024	Tuesday  	1
20240327	27	3	2024	Wednesday	1
20240328	28	3	2024	Thursday 	1
20240329	29	3	2024	Friday   	1
20240330	30	3	2024	Saturday 	0
20240331	31	3	2024	Sunday   	0
20240401	1	4	2024	Monday   	1
20240402	2	4	2024	Tuesday  	1
20240403	3	4	2024	Wednesday	1
20240404	4	4	2024	Thursday 	1
20240405	5	4	2024	Friday   	1
20240406	6	4	2024	Saturday 	0
20240407	7	4	2024	Sunday   	0
20240408	8	4	2024	Monday   	1
20240409	9	4	2024	Tuesday  	1
20240410	10	4	2024	Wednesday	1
20240411	11	4	2024	Thursday 	1
20240412	12	4	2024	Friday   	1
20240413	13	4	2024	Saturday 	0
20240414	14	4	2024	Sunday   	0
20240415	15	4	2024	Monday   	1
20240416	16	4	2024	Tuesday  	1
20240417	17	4	2024	Wednesday	1
20240418	18	4	2024	Thursday 	1
20240419	19	4	2024	Friday   	1
20240420	20	4	2024	Saturday 	0
20240421	21	4	2024	Sunday   	0
20240422	22	4	2024	Monday   	1
20240423	23	4	2024	Tuesday  	1
20240424	24	4	2024	Wednesday	1
20240425	25	4	2024	Thursday 	1
20240426	26	4	2024	Friday   	1
20240427	27	4	2024	Saturday 	0
20240428	28	4	2024	Sunday   	0
20240429	29	4	2024	Monday   	1
20240430	30	4	2024	Tuesday  	1
20240501	1	5	2024	Wednesday	1
20240502	2	5	2024	Thursday 	1
20240503	3	5	2024	Friday   	1
20240504	4	5	2024	Saturday 	0
20240505	5	5	2024	Sunday   	0
20240506	6	5	2024	Monday   	1
20240507	7	5	2024	Tuesday  	1
20240508	8	5	2024	Wednesday	1
20240509	9	5	2024	Thursday 	1
20240510	10	5	2024	Friday   	1
20240511	11	5	2024	Saturday 	0
20240512	12	5	2024	Sunday   	0
20240513	13	5	2024	Monday   	1
20240514	14	5	2024	Tuesday  	1
20240515	15	5	2024	Wednesday	1
20240516	16	5	2024	Thursday 	1
20240517	17	5	2024	Friday   	1
20240518	18	5	2024	Saturday 	0
20240519	19	5	2024	Sunday   	0
20240520	20	5	2024	Monday   	1
20240521	21	5	2024	Tuesday  	1
20240522	22	5	2024	Wednesday	1
20240523	23	5	2024	Thursday 	1
20240524	24	5	2024	Friday   	1
20240525	25	5	2024	Saturday 	0
20240526	26	5	2024	Sunday   	0
20240527	27	5	2024	Monday   	1
20240528	28	5	2024	Tuesday  	1
20240529	29	5	2024	Wednesday	1
20240530	30	5	2024	Thursday 	1
20240531	31	5	2024	Friday   	1
20240601	1	6	2024	Saturday 	0
20240602	2	6	2024	Sunday   	0
20240603	3	6	2024	Monday   	1
20240604	4	6	2024	Tuesday  	1
20240605	5	6	2024	Wednesday	1
20240606	6	6	2024	Thursday 	1
20240607	7	6	2024	Friday   	1
20240608	8	6	2024	Saturday 	0
20240609	9	6	2024	Sunday   	0
20240610	10	6	2024	Monday   	1
20240611	11	6	2024	Tuesday  	1
20240612	12	6	2024	Wednesday	1
20240613	13	6	2024	Thursday 	1
20240614	14	6	2024	Friday   	1
20240615	15	6	2024	Saturday 	0
20240616	16	6	2024	Sunday   	0
20240617	17	6	2024	Monday   	1
20240618	18	6	2024	Tuesday  	1
20240619	19	6	2024	Wednesday	1
20240620	20	6	2024	Thursday 	1
20240621	21	6	2024	Friday   	1
20240622	22	6	2024	Saturday 	0
20240623	23	6	2024	Sunday   	0
20240624	24	6	2024	Monday   	1
20240625	25	6	2024	Tuesday  	1
20240626	26	6	2024	Wednesday	1
20240627	27	6	2024	Thursday 	1
20240628	28	6	2024	Friday   	1
20240629	29	6	2024	Saturday 	0
20240630	30	6	2024	Sunday   	0
20240701	1	7	2024	Monday   	1
20240702	2	7	2024	Tuesday  	1
20240703	3	7	2024	Wednesday	1
20240704	4	7	2024	Thursday 	1
20240705	5	7	2024	Friday   	1
20240706	6	7	2024	Saturday 	0
20240707	7	7	2024	Sunday   	0
20240708	8	7	2024	Monday   	1
20240709	9	7	2024	Tuesday  	1
20240710	10	7	2024	Wednesday	1
20240711	11	7	2024	Thursday 	1
20240712	12	7	2024	Friday   	1
20240713	13	7	2024	Saturday 	0
20240714	14	7	2024	Sunday   	0
20240715	15	7	2024	Monday   	1
20240716	16	7	2024	Tuesday  	1
20240717	17	7	2024	Wednesday	1
20240718	18	7	2024	Thursday 	1
20240719	19	7	2024	Friday   	1
20240720	20	7	2024	Saturday 	0
20240721	21	7	2024	Sunday   	0
20240722	22	7	2024	Monday   	1
20240723	23	7	2024	Tuesday  	1
20240724	24	7	2024	Wednesday	1
20240725	25	7	2024	Thursday 	1
20240726	26	7	2024	Friday   	1
20240727	27	7	2024	Saturday 	0
20240728	28	7	2024	Sunday   	0
20240729	29	7	2024	Monday   	1
20240730	30	7	2024	Tuesday  	1
20240731	31	7	2024	Wednesday	1
20240801	1	8	2024	Thursday 	1
20240802	2	8	2024	Friday   	1
20240803	3	8	2024	Saturday 	0
20240804	4	8	2024	Sunday   	0
20240805	5	8	2024	Monday   	1
20240806	6	8	2024	Tuesday  	1
20240807	7	8	2024	Wednesday	1
20240808	8	8	2024	Thursday 	1
20240809	9	8	2024	Friday   	1
20240810	10	8	2024	Saturday 	0
20240811	11	8	2024	Sunday   	0
20240812	12	8	2024	Monday   	1
20240813	13	8	2024	Tuesday  	1
20240814	14	8	2024	Wednesday	1
20240815	15	8	2024	Thursday 	1
20240816	16	8	2024	Friday   	1
20240817	17	8	2024	Saturday 	0
20240818	18	8	2024	Sunday   	0
20240819	19	8	2024	Monday   	1
20240820	20	8	2024	Tuesday  	1
20240821	21	8	2024	Wednesday	1
20240822	22	8	2024	Thursday 	1
20240823	23	8	2024	Friday   	1
20240824	24	8	2024	Saturday 	0
20240825	25	8	2024	Sunday   	0
20240826	26	8	2024	Monday   	1
20240827	27	8	2024	Tuesday  	1
20240828	28	8	2024	Wednesday	1
20240829	29	8	2024	Thursday 	1
20240830	30	8	2024	Friday   	1
20240831	31	8	2024	Saturday 	0
20240901	1	9	2024	Sunday   	0
20240902	2	9	2024	Monday   	1
20240903	3	9	2024	Tuesday  	1
20240904	4	9	2024	Wednesday	1
20240905	5	9	2024	Thursday 	1
20240906	6	9	2024	Friday   	1
20240907	7	9	2024	Saturday 	0
20240908	8	9	2024	Sunday   	0
20240909	9	9	2024	Monday   	1
20240910	10	9	2024	Tuesday  	1
20240911	11	9	2024	Wednesday	1
20240912	12	9	2024	Thursday 	1
20240913	13	9	2024	Friday   	1
20240914	14	9	2024	Saturday 	0
20240915	15	9	2024	Sunday   	0
20240916	16	9	2024	Monday   	1
20240917	17	9	2024	Tuesday  	1
20240918	18	9	2024	Wednesday	1
20240919	19	9	2024	Thursday 	1
20240920	20	9	2024	Friday   	1
20240921	21	9	2024	Saturday 	0
20240922	22	9	2024	Sunday   	0
20240923	23	9	2024	Monday   	1
20240924	24	9	2024	Tuesday  	1
20240925	25	9	2024	Wednesday	1
20240926	26	9	2024	Thursday 	1
20240927	27	9	2024	Friday   	1
20240928	28	9	2024	Saturday 	0
20240929	29	9	2024	Sunday   	0
20240930	30	9	2024	Monday   	1
20241001	1	10	2024	Tuesday  	1
20241002	2	10	2024	Wednesday	1
20241003	3	10	2024	Thursday 	1
20241004	4	10	2024	Friday   	1
20241005	5	10	2024	Saturday 	0
20241006	6	10	2024	Sunday   	0
20241007	7	10	2024	Monday   	1
20241008	8	10	2024	Tuesday  	1
20241009	9	10	2024	Wednesday	1
20241010	10	10	2024	Thursday 	1
20241011	11	10	2024	Friday   	1
20241012	12	10	2024	Saturday 	0
20241013	13	10	2024	Sunday   	0
20241014	14	10	2024	Monday   	1
20241015	15	10	2024	Tuesday  	1
20241016	16	10	2024	Wednesday	1
20241017	17	10	2024	Thursday 	1
20241018	18	10	2024	Friday   	1
20241019	19	10	2024	Saturday 	0
20241020	20	10	2024	Sunday   	0
20241021	21	10	2024	Monday   	1
20241022	22	10	2024	Tuesday  	1
20241023	23	10	2024	Wednesday	1
20241024	24	10	2024	Thursday 	1
20241025	25	10	2024	Friday   	1
20241026	26	10	2024	Saturday 	0
20241027	27	10	2024	Sunday   	0
20241028	28	10	2024	Monday   	1
20241029	29	10	2024	Tuesday  	1
20241030	30	10	2024	Wednesday	1
20241031	31	10	2024	Thursday 	1
20241101	1	11	2024	Friday   	1
20241102	2	11	2024	Saturday 	0
20241103	3	11	2024	Sunday   	0
20241104	4	11	2024	Monday   	1
20241105	5	11	2024	Tuesday  	1
20241106	6	11	2024	Wednesday	1
20241107	7	11	2024	Thursday 	1
20241108	8	11	2024	Friday   	1
20241109	9	11	2024	Saturday 	0
20241110	10	11	2024	Sunday   	0
20241111	11	11	2024	Monday   	1
20241112	12	11	2024	Tuesday  	1
20241113	13	11	2024	Wednesday	1
20241114	14	11	2024	Thursday 	1
20241115	15	11	2024	Friday   	1
20241116	16	11	2024	Saturday 	0
20241117	17	11	2024	Sunday   	0
20241118	18	11	2024	Monday   	1
20241119	19	11	2024	Tuesday  	1
20241120	20	11	2024	Wednesday	1
20241121	21	11	2024	Thursday 	1
20241122	22	11	2024	Friday   	1
20241123	23	11	2024	Saturday 	0
20241124	24	11	2024	Sunday   	0
20241125	25	11	2024	Monday   	1
20241126	26	11	2024	Tuesday  	1
20241127	27	11	2024	Wednesday	1
20241128	28	11	2024	Thursday 	1
20241129	29	11	2024	Friday   	1
20241130	30	11	2024	Saturday 	0
20241201	1	12	2024	Sunday   	0
20241202	2	12	2024	Monday   	1
20241203	3	12	2024	Tuesday  	1
20241204	4	12	2024	Wednesday	1
20241205	5	12	2024	Thursday 	1
20241206	6	12	2024	Friday   	1
20241207	7	12	2024	Saturday 	0
20241208	8	12	2024	Sunday   	0
20241209	9	12	2024	Monday   	1
20241210	10	12	2024	Tuesday  	1
20241211	11	12	2024	Wednesday	1
20241212	12	12	2024	Thursday 	1
20241213	13	12	2024	Friday   	1
20241214	14	12	2024	Saturday 	0
20241215	15	12	2024	Sunday   	0
20241216	16	12	2024	Monday   	1
20241217	17	12	2024	Tuesday  	1
20241218	18	12	2024	Wednesday	1
20241219	19	12	2024	Thursday 	1
20241220	20	12	2024	Friday   	1
20241221	21	12	2024	Saturday 	0
20241222	22	12	2024	Sunday   	0
20241223	23	12	2024	Monday   	1
20241224	24	12	2024	Tuesday  	1
20241225	25	12	2024	Wednesday	1
20241226	26	12	2024	Thursday 	1
20241227	27	12	2024	Friday   	1
20241228	28	12	2024	Saturday 	0
20241229	29	12	2024	Sunday   	0
20241230	30	12	2024	Monday   	1
20241231	31	12	2024	Tuesday  	1
20250101	1	1	2025	Wednesday	1
20250102	2	1	2025	Thursday 	1
20250103	3	1	2025	Friday   	1
20250104	4	1	2025	Saturday 	0
20250105	5	1	2025	Sunday   	0
20250106	6	1	2025	Monday   	1
20250107	7	1	2025	Tuesday  	1
20250108	8	1	2025	Wednesday	1
20250109	9	1	2025	Thursday 	1
20250110	10	1	2025	Friday   	1
20250111	11	1	2025	Saturday 	0
20250112	12	1	2025	Sunday   	0
20250113	13	1	2025	Monday   	1
20250114	14	1	2025	Tuesday  	1
20250115	15	1	2025	Wednesday	1
20250116	16	1	2025	Thursday 	1
20250117	17	1	2025	Friday   	1
20250118	18	1	2025	Saturday 	0
20250119	19	1	2025	Sunday   	0
20250120	20	1	2025	Monday   	1
20250121	21	1	2025	Tuesday  	1
20250122	22	1	2025	Wednesday	1
20250123	23	1	2025	Thursday 	1
20250124	24	1	2025	Friday   	1
20250125	25	1	2025	Saturday 	0
20250126	26	1	2025	Sunday   	0
20250127	27	1	2025	Monday   	1
20250128	28	1	2025	Tuesday  	1
20250129	29	1	2025	Wednesday	1
20250130	30	1	2025	Thursday 	1
20250131	31	1	2025	Friday   	1
20250201	1	2	2025	Saturday 	0
20250202	2	2	2025	Sunday   	0
20250203	3	2	2025	Monday   	1
20250204	4	2	2025	Tuesday  	1
20250205	5	2	2025	Wednesday	1
20250206	6	2	2025	Thursday 	1
20250207	7	2	2025	Friday   	1
20250208	8	2	2025	Saturday 	0
20250209	9	2	2025	Sunday   	0
20250210	10	2	2025	Monday   	1
20250211	11	2	2025	Tuesday  	1
20250212	12	2	2025	Wednesday	1
20250213	13	2	2025	Thursday 	1
20250214	14	2	2025	Friday   	1
20250215	15	2	2025	Saturday 	0
20250216	16	2	2025	Sunday   	0
20250217	17	2	2025	Monday   	1
20250218	18	2	2025	Tuesday  	1
20250219	19	2	2025	Wednesday	1
20250220	20	2	2025	Thursday 	1
20250221	21	2	2025	Friday   	1
20250222	22	2	2025	Saturday 	0
20250223	23	2	2025	Sunday   	0
20250224	24	2	2025	Monday   	1
20250225	25	2	2025	Tuesday  	1
20250226	26	2	2025	Wednesday	1
20250227	27	2	2025	Thursday 	1
20250228	28	2	2025	Friday   	1
20250301	1	3	2025	Saturday 	0
20250302	2	3	2025	Sunday   	0
20250303	3	3	2025	Monday   	1
20250304	4	3	2025	Tuesday  	1
20250305	5	3	2025	Wednesday	1
20250306	6	3	2025	Thursday 	1
20250307	7	3	2025	Friday   	1
20250308	8	3	2025	Saturday 	0
20250309	9	3	2025	Sunday   	0
20250310	10	3	2025	Monday   	1
20250311	11	3	2025	Tuesday  	1
20250312	12	3	2025	Wednesday	1
20250313	13	3	2025	Thursday 	1
20250314	14	3	2025	Friday   	1
20250315	15	3	2025	Saturday 	0
20250316	16	3	2025	Sunday   	0
20250317	17	3	2025	Monday   	1
20250318	18	3	2025	Tuesday  	1
20250319	19	3	2025	Wednesday	1
20250320	20	3	2025	Thursday 	1
20250321	21	3	2025	Friday   	1
20250322	22	3	2025	Saturday 	0
20250323	23	3	2025	Sunday   	0
20250324	24	3	2025	Monday   	1
20250325	25	3	2025	Tuesday  	1
20250326	26	3	2025	Wednesday	1
20250327	27	3	2025	Thursday 	1
20250328	28	3	2025	Friday   	1
20250329	29	3	2025	Saturday 	0
20250330	30	3	2025	Sunday   	0
20250331	31	3	2025	Monday   	1
20250401	1	4	2025	Tuesday  	1
20250402	2	4	2025	Wednesday	1
20250403	3	4	2025	Thursday 	1
20250404	4	4	2025	Friday   	1
20250405	5	4	2025	Saturday 	0
20250406	6	4	2025	Sunday   	0
20250407	7	4	2025	Monday   	1
20250408	8	4	2025	Tuesday  	1
20250409	9	4	2025	Wednesday	1
20250410	10	4	2025	Thursday 	1
20250411	11	4	2025	Friday   	1
20250412	12	4	2025	Saturday 	0
20250413	13	4	2025	Sunday   	0
20250414	14	4	2025	Monday   	1
20250415	15	4	2025	Tuesday  	1
20250416	16	4	2025	Wednesday	1
20250417	17	4	2025	Thursday 	1
20250418	18	4	2025	Friday   	1
20250419	19	4	2025	Saturday 	0
20250420	20	4	2025	Sunday   	0
20250421	21	4	2025	Monday   	1
20250422	22	4	2025	Tuesday  	1
20250423	23	4	2025	Wednesday	1
20250424	24	4	2025	Thursday 	1
20250425	25	4	2025	Friday   	1
20250426	26	4	2025	Saturday 	0
20250427	27	4	2025	Sunday   	0
20250428	28	4	2025	Monday   	1
20250429	29	4	2025	Tuesday  	1
20250430	30	4	2025	Wednesday	1
20250501	1	5	2025	Thursday 	1
20250502	2	5	2025	Friday   	1
20250503	3	5	2025	Saturday 	0
20250504	4	5	2025	Sunday   	0
20250505	5	5	2025	Monday   	1
20250506	6	5	2025	Tuesday  	1
20250507	7	5	2025	Wednesday	1
20250508	8	5	2025	Thursday 	1
20250509	9	5	2025	Friday   	1
20250510	10	5	2025	Saturday 	0
20250511	11	5	2025	Sunday   	0
20250512	12	5	2025	Monday   	1
20250513	13	5	2025	Tuesday  	1
20250514	14	5	2025	Wednesday	1
20250515	15	5	2025	Thursday 	1
20250516	16	5	2025	Friday   	1
20250517	17	5	2025	Saturday 	0
20250518	18	5	2025	Sunday   	0
20250519	19	5	2025	Monday   	1
20250520	20	5	2025	Tuesday  	1
20250521	21	5	2025	Wednesday	1
20250522	22	5	2025	Thursday 	1
20250523	23	5	2025	Friday   	1
20250524	24	5	2025	Saturday 	0
20250525	25	5	2025	Sunday   	0
20250526	26	5	2025	Monday   	1
20250527	27	5	2025	Tuesday  	1
20250528	28	5	2025	Wednesday	1
20250529	29	5	2025	Thursday 	1
20250530	30	5	2025	Friday   	1
20250531	31	5	2025	Saturday 	0
20250601	1	6	2025	Sunday   	0
20250602	2	6	2025	Monday   	1
20250603	3	6	2025	Tuesday  	1
20250604	4	6	2025	Wednesday	1
20250605	5	6	2025	Thursday 	1
20250606	6	6	2025	Friday   	1
20250607	7	6	2025	Saturday 	0
20250608	8	6	2025	Sunday   	0
20250609	9	6	2025	Monday   	1
20250610	10	6	2025	Tuesday  	1
20250611	11	6	2025	Wednesday	1
20250612	12	6	2025	Thursday 	1
20250613	13	6	2025	Friday   	1
20250614	14	6	2025	Saturday 	0
20250615	15	6	2025	Sunday   	0
20250616	16	6	2025	Monday   	1
20250617	17	6	2025	Tuesday  	1
20250618	18	6	2025	Wednesday	1
20250619	19	6	2025	Thursday 	1
20250620	20	6	2025	Friday   	1
20250621	21	6	2025	Saturday 	0
20250622	22	6	2025	Sunday   	0
20250623	23	6	2025	Monday   	1
20250624	24	6	2025	Tuesday  	1
20250625	25	6	2025	Wednesday	1
20250626	26	6	2025	Thursday 	1
20250627	27	6	2025	Friday   	1
20250628	28	6	2025	Saturday 	0
20250629	29	6	2025	Sunday   	0
20250630	30	6	2025	Monday   	1
20250701	1	7	2025	Tuesday  	1
20250702	2	7	2025	Wednesday	1
20250703	3	7	2025	Thursday 	1
20250704	4	7	2025	Friday   	1
20250705	5	7	2025	Saturday 	0
20250706	6	7	2025	Sunday   	0
20250707	7	7	2025	Monday   	1
20250708	8	7	2025	Tuesday  	1
20250709	9	7	2025	Wednesday	1
20250710	10	7	2025	Thursday 	1
20250711	11	7	2025	Friday   	1
20250712	12	7	2025	Saturday 	0
20250713	13	7	2025	Sunday   	0
20250714	14	7	2025	Monday   	1
20250715	15	7	2025	Tuesday  	1
20250716	16	7	2025	Wednesday	1
20250717	17	7	2025	Thursday 	1
20250718	18	7	2025	Friday   	1
20250719	19	7	2025	Saturday 	0
20250720	20	7	2025	Sunday   	0
20250721	21	7	2025	Monday   	1
20250722	22	7	2025	Tuesday  	1
20250723	23	7	2025	Wednesday	1
20250724	24	7	2025	Thursday 	1
20250725	25	7	2025	Friday   	1
20250726	26	7	2025	Saturday 	0
20250727	27	7	2025	Sunday   	0
20250728	28	7	2025	Monday   	1
20250729	29	7	2025	Tuesday  	1
20250730	30	7	2025	Wednesday	1
20250731	31	7	2025	Thursday 	1
20250801	1	8	2025	Friday   	1
20250802	2	8	2025	Saturday 	0
20250803	3	8	2025	Sunday   	0
20250804	4	8	2025	Monday   	1
20250805	5	8	2025	Tuesday  	1
20250806	6	8	2025	Wednesday	1
20250807	7	8	2025	Thursday 	1
20250808	8	8	2025	Friday   	1
20250809	9	8	2025	Saturday 	0
20250810	10	8	2025	Sunday   	0
20250811	11	8	2025	Monday   	1
20250812	12	8	2025	Tuesday  	1
20250813	13	8	2025	Wednesday	1
20250814	14	8	2025	Thursday 	1
20250815	15	8	2025	Friday   	1
20250816	16	8	2025	Saturday 	0
20250817	17	8	2025	Sunday   	0
20250818	18	8	2025	Monday   	1
20250819	19	8	2025	Tuesday  	1
20250820	20	8	2025	Wednesday	1
20250821	21	8	2025	Thursday 	1
20250822	22	8	2025	Friday   	1
20250823	23	8	2025	Saturday 	0
20250824	24	8	2025	Sunday   	0
20250825	25	8	2025	Monday   	1
20250826	26	8	2025	Tuesday  	1
20250827	27	8	2025	Wednesday	1
20250828	28	8	2025	Thursday 	1
20250829	29	8	2025	Friday   	1
20250830	30	8	2025	Saturday 	0
20250831	31	8	2025	Sunday   	0
20250901	1	9	2025	Monday   	1
20250902	2	9	2025	Tuesday  	1
20250903	3	9	2025	Wednesday	1
20250904	4	9	2025	Thursday 	1
20250905	5	9	2025	Friday   	1
20250906	6	9	2025	Saturday 	0
20250907	7	9	2025	Sunday   	0
20250908	8	9	2025	Monday   	1
20250909	9	9	2025	Tuesday  	1
20250910	10	9	2025	Wednesday	1
20250911	11	9	2025	Thursday 	1
20250912	12	9	2025	Friday   	1
20250913	13	9	2025	Saturday 	0
20250914	14	9	2025	Sunday   	0
20250915	15	9	2025	Monday   	1
20250916	16	9	2025	Tuesday  	1
20250917	17	9	2025	Wednesday	1
20250918	18	9	2025	Thursday 	1
20250919	19	9	2025	Friday   	1
20250920	20	9	2025	Saturday 	0
20250921	21	9	2025	Sunday   	0
20250922	22	9	2025	Monday   	1
20250923	23	9	2025	Tuesday  	1
20250924	24	9	2025	Wednesday	1
20250925	25	9	2025	Thursday 	1
20250926	26	9	2025	Friday   	1
20250927	27	9	2025	Saturday 	0
20250928	28	9	2025	Sunday   	0
20250929	29	9	2025	Monday   	1
20250930	30	9	2025	Tuesday  	1
20251001	1	10	2025	Wednesday	1
20251002	2	10	2025	Thursday 	1
20251003	3	10	2025	Friday   	1
20251004	4	10	2025	Saturday 	0
20251005	5	10	2025	Sunday   	0
20251006	6	10	2025	Monday   	1
20251007	7	10	2025	Tuesday  	1
20251008	8	10	2025	Wednesday	1
20251009	9	10	2025	Thursday 	1
20251010	10	10	2025	Friday   	1
20251011	11	10	2025	Saturday 	0
20251012	12	10	2025	Sunday   	0
20251013	13	10	2025	Monday   	1
20251014	14	10	2025	Tuesday  	1
20251015	15	10	2025	Wednesday	1
20251016	16	10	2025	Thursday 	1
20251017	17	10	2025	Friday   	1
20251018	18	10	2025	Saturday 	0
20251019	19	10	2025	Sunday   	0
20251020	20	10	2025	Monday   	1
20251021	21	10	2025	Tuesday  	1
20251022	22	10	2025	Wednesday	1
20251023	23	10	2025	Thursday 	1
20251024	24	10	2025	Friday   	1
20251025	25	10	2025	Saturday 	0
20251026	26	10	2025	Sunday   	0
20251027	27	10	2025	Monday   	1
20251028	28	10	2025	Tuesday  	1
20251029	29	10	2025	Wednesday	1
20251030	30	10	2025	Thursday 	1
20251031	31	10	2025	Friday   	1
20251101	1	11	2025	Saturday 	0
20251102	2	11	2025	Sunday   	0
20251103	3	11	2025	Monday   	1
20251104	4	11	2025	Tuesday  	1
20251105	5	11	2025	Wednesday	1
20251106	6	11	2025	Thursday 	1
20251107	7	11	2025	Friday   	1
20251108	8	11	2025	Saturday 	0
20251109	9	11	2025	Sunday   	0
20251110	10	11	2025	Monday   	1
20251111	11	11	2025	Tuesday  	1
20251112	12	11	2025	Wednesday	1
20251113	13	11	2025	Thursday 	1
20251114	14	11	2025	Friday   	1
20251115	15	11	2025	Saturday 	0
20251116	16	11	2025	Sunday   	0
20251117	17	11	2025	Monday   	1
20251118	18	11	2025	Tuesday  	1
20251119	19	11	2025	Wednesday	1
20251120	20	11	2025	Thursday 	1
20251121	21	11	2025	Friday   	1
20251122	22	11	2025	Saturday 	0
20251123	23	11	2025	Sunday   	0
20251124	24	11	2025	Monday   	1
20251125	25	11	2025	Tuesday  	1
20251126	26	11	2025	Wednesday	1
20251127	27	11	2025	Thursday 	1
20251128	28	11	2025	Friday   	1
20251129	29	11	2025	Saturday 	0
20251130	30	11	2025	Sunday   	0
20251201	1	12	2025	Monday   	1
20251202	2	12	2025	Tuesday  	1
20251203	3	12	2025	Wednesday	1
20251204	4	12	2025	Thursday 	1
20251205	5	12	2025	Friday   	1
20251206	6	12	2025	Saturday 	0
20251207	7	12	2025	Sunday   	0
20251208	8	12	2025	Monday   	1
20251209	9	12	2025	Tuesday  	1
20251210	10	12	2025	Wednesday	1
20251211	11	12	2025	Thursday 	1
20251212	12	12	2025	Friday   	1
20251213	13	12	2025	Saturday 	0
20251214	14	12	2025	Sunday   	0
20251215	15	12	2025	Monday   	1
20251216	16	12	2025	Tuesday  	1
20251217	17	12	2025	Wednesday	1
20251218	18	12	2025	Thursday 	1
20251219	19	12	2025	Friday   	1
20251220	20	12	2025	Saturday 	0
20251221	21	12	2025	Sunday   	0
20251222	22	12	2025	Monday   	1
20251223	23	12	2025	Tuesday  	1
20251224	24	12	2025	Wednesday	1
20251225	25	12	2025	Thursday 	1
20251226	26	12	2025	Friday   	1
20251227	27	12	2025	Saturday 	0
20251228	28	12	2025	Sunday   	0
20251229	29	12	2025	Monday   	1
20251230	30	12	2025	Tuesday  	1
20251231	31	12	2025	Wednesday	1
20260101	1	1	2026	Thursday 	1
20260102	2	1	2026	Friday   	1
20260103	3	1	2026	Saturday 	0
20260104	4	1	2026	Sunday   	0
20260105	5	1	2026	Monday   	1
20260106	6	1	2026	Tuesday  	1
20260107	7	1	2026	Wednesday	1
20260108	8	1	2026	Thursday 	1
20260109	9	1	2026	Friday   	1
20260110	10	1	2026	Saturday 	0
20260111	11	1	2026	Sunday   	0
20260112	12	1	2026	Monday   	1
20260113	13	1	2026	Tuesday  	1
20260114	14	1	2026	Wednesday	1
20260115	15	1	2026	Thursday 	1
20260116	16	1	2026	Friday   	1
20260117	17	1	2026	Saturday 	0
20260118	18	1	2026	Sunday   	0
20260119	19	1	2026	Monday   	1
20260120	20	1	2026	Tuesday  	1
20260121	21	1	2026	Wednesday	1
20260122	22	1	2026	Thursday 	1
20260123	23	1	2026	Friday   	1
20260124	24	1	2026	Saturday 	0
20260125	25	1	2026	Sunday   	0
20260126	26	1	2026	Monday   	1
20260127	27	1	2026	Tuesday  	1
20260128	28	1	2026	Wednesday	1
20260129	29	1	2026	Thursday 	1
20260130	30	1	2026	Friday   	1
20260131	31	1	2026	Saturday 	0
20260201	1	2	2026	Sunday   	0
20260202	2	2	2026	Monday   	1
20260203	3	2	2026	Tuesday  	1
20260204	4	2	2026	Wednesday	1
20260205	5	2	2026	Thursday 	1
20260206	6	2	2026	Friday   	1
20260207	7	2	2026	Saturday 	0
20260208	8	2	2026	Sunday   	0
20260209	9	2	2026	Monday   	1
20260210	10	2	2026	Tuesday  	1
20260211	11	2	2026	Wednesday	1
20260212	12	2	2026	Thursday 	1
20260213	13	2	2026	Friday   	1
20260214	14	2	2026	Saturday 	0
20260215	15	2	2026	Sunday   	0
20260216	16	2	2026	Monday   	1
20260217	17	2	2026	Tuesday  	1
20260218	18	2	2026	Wednesday	1
20260219	19	2	2026	Thursday 	1
20260220	20	2	2026	Friday   	1
20260221	21	2	2026	Saturday 	0
20260222	22	2	2026	Sunday   	0
20260223	23	2	2026	Monday   	1
20260224	24	2	2026	Tuesday  	1
20260225	25	2	2026	Wednesday	1
20260226	26	2	2026	Thursday 	1
20260227	27	2	2026	Friday   	1
20260228	28	2	2026	Saturday 	0
20260301	1	3	2026	Sunday   	0
20260302	2	3	2026	Monday   	1
20260303	3	3	2026	Tuesday  	1
20260304	4	3	2026	Wednesday	1
20260305	5	3	2026	Thursday 	1
20260306	6	3	2026	Friday   	1
20260307	7	3	2026	Saturday 	0
20260308	8	3	2026	Sunday   	0
20260309	9	3	2026	Monday   	1
20260310	10	3	2026	Tuesday  	1
20260311	11	3	2026	Wednesday	1
20260312	12	3	2026	Thursday 	1
20260313	13	3	2026	Friday   	1
20260314	14	3	2026	Saturday 	0
20260315	15	3	2026	Sunday   	0
20260316	16	3	2026	Monday   	1
20260317	17	3	2026	Tuesday  	1
20260318	18	3	2026	Wednesday	1
20260319	19	3	2026	Thursday 	1
20260320	20	3	2026	Friday   	1
20260321	21	3	2026	Saturday 	0
20260322	22	3	2026	Sunday   	0
20260323	23	3	2026	Monday   	1
20260324	24	3	2026	Tuesday  	1
20260325	25	3	2026	Wednesday	1
20260326	26	3	2026	Thursday 	1
20260327	27	3	2026	Friday   	1
20260328	28	3	2026	Saturday 	0
20260329	29	3	2026	Sunday   	0
20260330	30	3	2026	Monday   	1
20260331	31	3	2026	Tuesday  	1
20260401	1	4	2026	Wednesday	1
20260402	2	4	2026	Thursday 	1
20260403	3	4	2026	Friday   	1
20260404	4	4	2026	Saturday 	0
20260405	5	4	2026	Sunday   	0
20260406	6	4	2026	Monday   	1
20260407	7	4	2026	Tuesday  	1
20260408	8	4	2026	Wednesday	1
20260409	9	4	2026	Thursday 	1
20260410	10	4	2026	Friday   	1
20260411	11	4	2026	Saturday 	0
20260412	12	4	2026	Sunday   	0
20260413	13	4	2026	Monday   	1
20260414	14	4	2026	Tuesday  	1
20260415	15	4	2026	Wednesday	1
20260416	16	4	2026	Thursday 	1
20260417	17	4	2026	Friday   	1
20260418	18	4	2026	Saturday 	0
20260419	19	4	2026	Sunday   	0
20260420	20	4	2026	Monday   	1
20260421	21	4	2026	Tuesday  	1
20260422	22	4	2026	Wednesday	1
20260423	23	4	2026	Thursday 	1
20260424	24	4	2026	Friday   	1
20260425	25	4	2026	Saturday 	0
20260426	26	4	2026	Sunday   	0
20260427	27	4	2026	Monday   	1
20260428	28	4	2026	Tuesday  	1
20260429	29	4	2026	Wednesday	1
20260430	30	4	2026	Thursday 	1
20260501	1	5	2026	Friday   	1
20260502	2	5	2026	Saturday 	0
20260503	3	5	2026	Sunday   	0
20260504	4	5	2026	Monday   	1
20260505	5	5	2026	Tuesday  	1
20260506	6	5	2026	Wednesday	1
20260507	7	5	2026	Thursday 	1
20260508	8	5	2026	Friday   	1
20260509	9	5	2026	Saturday 	0
20260510	10	5	2026	Sunday   	0
20260511	11	5	2026	Monday   	1
20260512	12	5	2026	Tuesday  	1
20260513	13	5	2026	Wednesday	1
20260514	14	5	2026	Thursday 	1
20260515	15	5	2026	Friday   	1
20260516	16	5	2026	Saturday 	0
20260517	17	5	2026	Sunday   	0
20260518	18	5	2026	Monday   	1
20260519	19	5	2026	Tuesday  	1
20260520	20	5	2026	Wednesday	1
20260521	21	5	2026	Thursday 	1
20260522	22	5	2026	Friday   	1
20260523	23	5	2026	Saturday 	0
20260524	24	5	2026	Sunday   	0
20260525	25	5	2026	Monday   	1
20260526	26	5	2026	Tuesday  	1
20260527	27	5	2026	Wednesday	1
20260528	28	5	2026	Thursday 	1
20260529	29	5	2026	Friday   	1
20260530	30	5	2026	Saturday 	0
20260531	31	5	2026	Sunday   	0
20260601	1	6	2026	Monday   	1
20260602	2	6	2026	Tuesday  	1
20260603	3	6	2026	Wednesday	1
20260604	4	6	2026	Thursday 	1
20260605	5	6	2026	Friday   	1
20260606	6	6	2026	Saturday 	0
20260607	7	6	2026	Sunday   	0
20260608	8	6	2026	Monday   	1
20260609	9	6	2026	Tuesday  	1
20260610	10	6	2026	Wednesday	1
20260611	11	6	2026	Thursday 	1
20260612	12	6	2026	Friday   	1
20260613	13	6	2026	Saturday 	0
20260614	14	6	2026	Sunday   	0
20260615	15	6	2026	Monday   	1
20260616	16	6	2026	Tuesday  	1
20260617	17	6	2026	Wednesday	1
20260618	18	6	2026	Thursday 	1
20260619	19	6	2026	Friday   	1
20260620	20	6	2026	Saturday 	0
20260621	21	6	2026	Sunday   	0
20260622	22	6	2026	Monday   	1
20260623	23	6	2026	Tuesday  	1
20260624	24	6	2026	Wednesday	1
20260625	25	6	2026	Thursday 	1
20260626	26	6	2026	Friday   	1
20260627	27	6	2026	Saturday 	0
20260628	28	6	2026	Sunday   	0
20260629	29	6	2026	Monday   	1
20260630	30	6	2026	Tuesday  	1
20260701	1	7	2026	Wednesday	1
20260702	2	7	2026	Thursday 	1
20260703	3	7	2026	Friday   	1
20260704	4	7	2026	Saturday 	0
20260705	5	7	2026	Sunday   	0
20260706	6	7	2026	Monday   	1
20260707	7	7	2026	Tuesday  	1
20260708	8	7	2026	Wednesday	1
20260709	9	7	2026	Thursday 	1
20260710	10	7	2026	Friday   	1
20260711	11	7	2026	Saturday 	0
20260712	12	7	2026	Sunday   	0
20260713	13	7	2026	Monday   	1
20260714	14	7	2026	Tuesday  	1
20260715	15	7	2026	Wednesday	1
20260716	16	7	2026	Thursday 	1
20260717	17	7	2026	Friday   	1
20260718	18	7	2026	Saturday 	0
20260719	19	7	2026	Sunday   	0
20260720	20	7	2026	Monday   	1
20260721	21	7	2026	Tuesday  	1
20260722	22	7	2026	Wednesday	1
20260723	23	7	2026	Thursday 	1
20260724	24	7	2026	Friday   	1
20260725	25	7	2026	Saturday 	0
20260726	26	7	2026	Sunday   	0
20260727	27	7	2026	Monday   	1
20260728	28	7	2026	Tuesday  	1
20260729	29	7	2026	Wednesday	1
20260730	30	7	2026	Thursday 	1
20260731	31	7	2026	Friday   	1
20260801	1	8	2026	Saturday 	0
20260802	2	8	2026	Sunday   	0
20260803	3	8	2026	Monday   	1
20260804	4	8	2026	Tuesday  	1
20260805	5	8	2026	Wednesday	1
20260806	6	8	2026	Thursday 	1
20260807	7	8	2026	Friday   	1
20260808	8	8	2026	Saturday 	0
20260809	9	8	2026	Sunday   	0
20260810	10	8	2026	Monday   	1
20260811	11	8	2026	Tuesday  	1
20260812	12	8	2026	Wednesday	1
20260813	13	8	2026	Thursday 	1
20260814	14	8	2026	Friday   	1
20260815	15	8	2026	Saturday 	0
20260816	16	8	2026	Sunday   	0
20260817	17	8	2026	Monday   	1
20260818	18	8	2026	Tuesday  	1
20260819	19	8	2026	Wednesday	1
20260820	20	8	2026	Thursday 	1
20260821	21	8	2026	Friday   	1
20260822	22	8	2026	Saturday 	0
20260823	23	8	2026	Sunday   	0
20260824	24	8	2026	Monday   	1
20260825	25	8	2026	Tuesday  	1
20260826	26	8	2026	Wednesday	1
20260827	27	8	2026	Thursday 	1
20260828	28	8	2026	Friday   	1
20260829	29	8	2026	Saturday 	0
20260830	30	8	2026	Sunday   	0
20260831	31	8	2026	Monday   	1
20260901	1	9	2026	Tuesday  	1
20260902	2	9	2026	Wednesday	1
20260903	3	9	2026	Thursday 	1
20260904	4	9	2026	Friday   	1
20260905	5	9	2026	Saturday 	0
20260906	6	9	2026	Sunday   	0
20260907	7	9	2026	Monday   	1
20260908	8	9	2026	Tuesday  	1
20260909	9	9	2026	Wednesday	1
20260910	10	9	2026	Thursday 	1
20260911	11	9	2026	Friday   	1
20260912	12	9	2026	Saturday 	0
20260913	13	9	2026	Sunday   	0
20260914	14	9	2026	Monday   	1
20260915	15	9	2026	Tuesday  	1
20260916	16	9	2026	Wednesday	1
20260917	17	9	2026	Thursday 	1
20260918	18	9	2026	Friday   	1
20260919	19	9	2026	Saturday 	0
20260920	20	9	2026	Sunday   	0
20260921	21	9	2026	Monday   	1
20260922	22	9	2026	Tuesday  	1
20260923	23	9	2026	Wednesday	1
20260924	24	9	2026	Thursday 	1
20260925	25	9	2026	Friday   	1
20260926	26	9	2026	Saturday 	0
20260927	27	9	2026	Sunday   	0
20260928	28	9	2026	Monday   	1
20260929	29	9	2026	Tuesday  	1
20260930	30	9	2026	Wednesday	1
20261001	1	10	2026	Thursday 	1
20261002	2	10	2026	Friday   	1
20261003	3	10	2026	Saturday 	0
20261004	4	10	2026	Sunday   	0
20261005	5	10	2026	Monday   	1
20261006	6	10	2026	Tuesday  	1
20261007	7	10	2026	Wednesday	1
20261008	8	10	2026	Thursday 	1
20261009	9	10	2026	Friday   	1
20261010	10	10	2026	Saturday 	0
20261011	11	10	2026	Sunday   	0
20261012	12	10	2026	Monday   	1
20261013	13	10	2026	Tuesday  	1
20261014	14	10	2026	Wednesday	1
20261015	15	10	2026	Thursday 	1
20261016	16	10	2026	Friday   	1
20261017	17	10	2026	Saturday 	0
20261018	18	10	2026	Sunday   	0
20261019	19	10	2026	Monday   	1
20261020	20	10	2026	Tuesday  	1
20261021	21	10	2026	Wednesday	1
20261022	22	10	2026	Thursday 	1
20261023	23	10	2026	Friday   	1
20261024	24	10	2026	Saturday 	0
20261025	25	10	2026	Sunday   	0
20261026	26	10	2026	Monday   	1
20261027	27	10	2026	Tuesday  	1
20261028	28	10	2026	Wednesday	1
20261029	29	10	2026	Thursday 	1
20261030	30	10	2026	Friday   	1
20261031	31	10	2026	Saturday 	0
20261101	1	11	2026	Sunday   	0
20261102	2	11	2026	Monday   	1
20261103	3	11	2026	Tuesday  	1
20261104	4	11	2026	Wednesday	1
20261105	5	11	2026	Thursday 	1
20261106	6	11	2026	Friday   	1
20261107	7	11	2026	Saturday 	0
20261108	8	11	2026	Sunday   	0
20261109	9	11	2026	Monday   	1
20261110	10	11	2026	Tuesday  	1
20261111	11	11	2026	Wednesday	1
20261112	12	11	2026	Thursday 	1
20261113	13	11	2026	Friday   	1
20261114	14	11	2026	Saturday 	0
20261115	15	11	2026	Sunday   	0
20261116	16	11	2026	Monday   	1
20261117	17	11	2026	Tuesday  	1
20261118	18	11	2026	Wednesday	1
20261119	19	11	2026	Thursday 	1
20261120	20	11	2026	Friday   	1
20261121	21	11	2026	Saturday 	0
20261122	22	11	2026	Sunday   	0
20261123	23	11	2026	Monday   	1
20261124	24	11	2026	Tuesday  	1
20261125	25	11	2026	Wednesday	1
20261126	26	11	2026	Thursday 	1
20261127	27	11	2026	Friday   	1
20261128	28	11	2026	Saturday 	0
20261129	29	11	2026	Sunday   	0
20261130	30	11	2026	Monday   	1
20261201	1	12	2026	Tuesday  	1
20261202	2	12	2026	Wednesday	1
20261203	3	12	2026	Thursday 	1
20261204	4	12	2026	Friday   	1
20261205	5	12	2026	Saturday 	0
20261206	6	12	2026	Sunday   	0
20261207	7	12	2026	Monday   	1
20261208	8	12	2026	Tuesday  	1
20261209	9	12	2026	Wednesday	1
20261210	10	12	2026	Thursday 	1
20261211	11	12	2026	Friday   	1
20261212	12	12	2026	Saturday 	0
20261213	13	12	2026	Sunday   	0
20261214	14	12	2026	Monday   	1
20261215	15	12	2026	Tuesday  	1
20261216	16	12	2026	Wednesday	1
20261217	17	12	2026	Thursday 	1
20261218	18	12	2026	Friday   	1
20261219	19	12	2026	Saturday 	0
20261220	20	12	2026	Sunday   	0
20261221	21	12	2026	Monday   	1
20261222	22	12	2026	Tuesday  	1
20261223	23	12	2026	Wednesday	1
20261224	24	12	2026	Thursday 	1
20261225	25	12	2026	Friday   	1
20261226	26	12	2026	Saturday 	0
20261227	27	12	2026	Sunday   	0
20261228	28	12	2026	Monday   	1
20261229	29	12	2026	Tuesday  	1
20261230	30	12	2026	Wednesday	1
20261231	31	12	2026	Thursday 	1
20270101	1	1	2027	Friday   	1
20270102	2	1	2027	Saturday 	0
20270103	3	1	2027	Sunday   	0
20270104	4	1	2027	Monday   	1
20270105	5	1	2027	Tuesday  	1
20270106	6	1	2027	Wednesday	1
20270107	7	1	2027	Thursday 	1
20270108	8	1	2027	Friday   	1
20270109	9	1	2027	Saturday 	0
20270110	10	1	2027	Sunday   	0
20270111	11	1	2027	Monday   	1
20270112	12	1	2027	Tuesday  	1
20270113	13	1	2027	Wednesday	1
20270114	14	1	2027	Thursday 	1
20270115	15	1	2027	Friday   	1
20270116	16	1	2027	Saturday 	0
20270117	17	1	2027	Sunday   	0
20270118	18	1	2027	Monday   	1
20270119	19	1	2027	Tuesday  	1
20270120	20	1	2027	Wednesday	1
20270121	21	1	2027	Thursday 	1
20270122	22	1	2027	Friday   	1
20270123	23	1	2027	Saturday 	0
20270124	24	1	2027	Sunday   	0
20270125	25	1	2027	Monday   	1
20270126	26	1	2027	Tuesday  	1
20270127	27	1	2027	Wednesday	1
20270128	28	1	2027	Thursday 	1
20270129	29	1	2027	Friday   	1
20270130	30	1	2027	Saturday 	0
20270131	31	1	2027	Sunday   	0
20270201	1	2	2027	Monday   	1
20270202	2	2	2027	Tuesday  	1
20270203	3	2	2027	Wednesday	1
20270204	4	2	2027	Thursday 	1
20270205	5	2	2027	Friday   	1
20270206	6	2	2027	Saturday 	0
20270207	7	2	2027	Sunday   	0
20270208	8	2	2027	Monday   	1
20270209	9	2	2027	Tuesday  	1
20270210	10	2	2027	Wednesday	1
20270211	11	2	2027	Thursday 	1
20270212	12	2	2027	Friday   	1
20270213	13	2	2027	Saturday 	0
20270214	14	2	2027	Sunday   	0
20270215	15	2	2027	Monday   	1
20270216	16	2	2027	Tuesday  	1
20270217	17	2	2027	Wednesday	1
20270218	18	2	2027	Thursday 	1
20270219	19	2	2027	Friday   	1
20270220	20	2	2027	Saturday 	0
20270221	21	2	2027	Sunday   	0
20270222	22	2	2027	Monday   	1
20270223	23	2	2027	Tuesday  	1
20270224	24	2	2027	Wednesday	1
20270225	25	2	2027	Thursday 	1
20270226	26	2	2027	Friday   	1
20270227	27	2	2027	Saturday 	0
20270228	28	2	2027	Sunday   	0
20270301	1	3	2027	Monday   	1
20270302	2	3	2027	Tuesday  	1
20270303	3	3	2027	Wednesday	1
20270304	4	3	2027	Thursday 	1
20270305	5	3	2027	Friday   	1
20270306	6	3	2027	Saturday 	0
20270307	7	3	2027	Sunday   	0
20270308	8	3	2027	Monday   	1
20270309	9	3	2027	Tuesday  	1
20270310	10	3	2027	Wednesday	1
20270311	11	3	2027	Thursday 	1
20270312	12	3	2027	Friday   	1
20270313	13	3	2027	Saturday 	0
20270314	14	3	2027	Sunday   	0
20270315	15	3	2027	Monday   	1
20270316	16	3	2027	Tuesday  	1
20270317	17	3	2027	Wednesday	1
20270318	18	3	2027	Thursday 	1
20270319	19	3	2027	Friday   	1
20270320	20	3	2027	Saturday 	0
20270321	21	3	2027	Sunday   	0
20270322	22	3	2027	Monday   	1
20270323	23	3	2027	Tuesday  	1
20270324	24	3	2027	Wednesday	1
20270325	25	3	2027	Thursday 	1
20270326	26	3	2027	Friday   	1
20270327	27	3	2027	Saturday 	0
20270328	28	3	2027	Sunday   	0
20270329	29	3	2027	Monday   	1
20270330	30	3	2027	Tuesday  	1
20270331	31	3	2027	Wednesday	1
20270401	1	4	2027	Thursday 	1
20270402	2	4	2027	Friday   	1
20270403	3	4	2027	Saturday 	0
20270404	4	4	2027	Sunday   	0
20270405	5	4	2027	Monday   	1
20270406	6	4	2027	Tuesday  	1
20270407	7	4	2027	Wednesday	1
20270408	8	4	2027	Thursday 	1
20270409	9	4	2027	Friday   	1
20270410	10	4	2027	Saturday 	0
20270411	11	4	2027	Sunday   	0
20270412	12	4	2027	Monday   	1
20270413	13	4	2027	Tuesday  	1
20270414	14	4	2027	Wednesday	1
20270415	15	4	2027	Thursday 	1
20270416	16	4	2027	Friday   	1
20270417	17	4	2027	Saturday 	0
20270418	18	4	2027	Sunday   	0
20270419	19	4	2027	Monday   	1
20270420	20	4	2027	Tuesday  	1
20270421	21	4	2027	Wednesday	1
20270422	22	4	2027	Thursday 	1
20270423	23	4	2027	Friday   	1
20270424	24	4	2027	Saturday 	0
20270425	25	4	2027	Sunday   	0
20270426	26	4	2027	Monday   	1
20270427	27	4	2027	Tuesday  	1
20270428	28	4	2027	Wednesday	1
20270429	29	4	2027	Thursday 	1
20270430	30	4	2027	Friday   	1
20270501	1	5	2027	Saturday 	0
20270502	2	5	2027	Sunday   	0
20270503	3	5	2027	Monday   	1
20270504	4	5	2027	Tuesday  	1
20270505	5	5	2027	Wednesday	1
20270506	6	5	2027	Thursday 	1
20270507	7	5	2027	Friday   	1
20270508	8	5	2027	Saturday 	0
20270509	9	5	2027	Sunday   	0
20270510	10	5	2027	Monday   	1
20270511	11	5	2027	Tuesday  	1
20270512	12	5	2027	Wednesday	1
20270513	13	5	2027	Thursday 	1
20270514	14	5	2027	Friday   	1
20270515	15	5	2027	Saturday 	0
20270516	16	5	2027	Sunday   	0
20270517	17	5	2027	Monday   	1
20270518	18	5	2027	Tuesday  	1
20270519	19	5	2027	Wednesday	1
20270520	20	5	2027	Thursday 	1
20270521	21	5	2027	Friday   	1
20270522	22	5	2027	Saturday 	0
20270523	23	5	2027	Sunday   	0
20270524	24	5	2027	Monday   	1
20270525	25	5	2027	Tuesday  	1
20270526	26	5	2027	Wednesday	1
20270527	27	5	2027	Thursday 	1
20270528	28	5	2027	Friday   	1
20270529	29	5	2027	Saturday 	0
20270530	30	5	2027	Sunday   	0
20270531	31	5	2027	Monday   	1
20270601	1	6	2027	Tuesday  	1
20270602	2	6	2027	Wednesday	1
20270603	3	6	2027	Thursday 	1
20270604	4	6	2027	Friday   	1
20270605	5	6	2027	Saturday 	0
20270606	6	6	2027	Sunday   	0
20270607	7	6	2027	Monday   	1
20270608	8	6	2027	Tuesday  	1
20270609	9	6	2027	Wednesday	1
20270610	10	6	2027	Thursday 	1
20270611	11	6	2027	Friday   	1
20270612	12	6	2027	Saturday 	0
20270613	13	6	2027	Sunday   	0
20270614	14	6	2027	Monday   	1
20270615	15	6	2027	Tuesday  	1
20270616	16	6	2027	Wednesday	1
20270617	17	6	2027	Thursday 	1
20270618	18	6	2027	Friday   	1
20270619	19	6	2027	Saturday 	0
20270620	20	6	2027	Sunday   	0
20270621	21	6	2027	Monday   	1
20270622	22	6	2027	Tuesday  	1
20270623	23	6	2027	Wednesday	1
20270624	24	6	2027	Thursday 	1
20270625	25	6	2027	Friday   	1
20270626	26	6	2027	Saturday 	0
20270627	27	6	2027	Sunday   	0
20270628	28	6	2027	Monday   	1
20270629	29	6	2027	Tuesday  	1
20270630	30	6	2027	Wednesday	1
20270701	1	7	2027	Thursday 	1
20270702	2	7	2027	Friday   	1
20270703	3	7	2027	Saturday 	0
20270704	4	7	2027	Sunday   	0
20270705	5	7	2027	Monday   	1
20270706	6	7	2027	Tuesday  	1
20270707	7	7	2027	Wednesday	1
20270708	8	7	2027	Thursday 	1
20270709	9	7	2027	Friday   	1
20270710	10	7	2027	Saturday 	0
20270711	11	7	2027	Sunday   	0
20270712	12	7	2027	Monday   	1
20270713	13	7	2027	Tuesday  	1
20270714	14	7	2027	Wednesday	1
20270715	15	7	2027	Thursday 	1
20270716	16	7	2027	Friday   	1
20270717	17	7	2027	Saturday 	0
20270718	18	7	2027	Sunday   	0
20270719	19	7	2027	Monday   	1
20270720	20	7	2027	Tuesday  	1
20270721	21	7	2027	Wednesday	1
20270722	22	7	2027	Thursday 	1
20270723	23	7	2027	Friday   	1
20270724	24	7	2027	Saturday 	0
20270725	25	7	2027	Sunday   	0
20270726	26	7	2027	Monday   	1
20270727	27	7	2027	Tuesday  	1
20270728	28	7	2027	Wednesday	1
20270729	29	7	2027	Thursday 	1
20270730	30	7	2027	Friday   	1
20270731	31	7	2027	Saturday 	0
20270801	1	8	2027	Sunday   	0
20270802	2	8	2027	Monday   	1
20270803	3	8	2027	Tuesday  	1
20270804	4	8	2027	Wednesday	1
20270805	5	8	2027	Thursday 	1
20270806	6	8	2027	Friday   	1
20270807	7	8	2027	Saturday 	0
20270808	8	8	2027	Sunday   	0
20270809	9	8	2027	Monday   	1
20270810	10	8	2027	Tuesday  	1
20270811	11	8	2027	Wednesday	1
20270812	12	8	2027	Thursday 	1
20270813	13	8	2027	Friday   	1
20270814	14	8	2027	Saturday 	0
20270815	15	8	2027	Sunday   	0
20270816	16	8	2027	Monday   	1
20270817	17	8	2027	Tuesday  	1
20270818	18	8	2027	Wednesday	1
20270819	19	8	2027	Thursday 	1
20270820	20	8	2027	Friday   	1
20270821	21	8	2027	Saturday 	0
20270822	22	8	2027	Sunday   	0
20270823	23	8	2027	Monday   	1
20270824	24	8	2027	Tuesday  	1
20270825	25	8	2027	Wednesday	1
20270826	26	8	2027	Thursday 	1
20270827	27	8	2027	Friday   	1
20270828	28	8	2027	Saturday 	0
20270829	29	8	2027	Sunday   	0
20270830	30	8	2027	Monday   	1
20270831	31	8	2027	Tuesday  	1
20270901	1	9	2027	Wednesday	1
20270902	2	9	2027	Thursday 	1
20270903	3	9	2027	Friday   	1
20270904	4	9	2027	Saturday 	0
20270905	5	9	2027	Sunday   	0
20270906	6	9	2027	Monday   	1
20270907	7	9	2027	Tuesday  	1
20270908	8	9	2027	Wednesday	1
20270909	9	9	2027	Thursday 	1
20270910	10	9	2027	Friday   	1
20270911	11	9	2027	Saturday 	0
20270912	12	9	2027	Sunday   	0
20270913	13	9	2027	Monday   	1
20270914	14	9	2027	Tuesday  	1
20270915	15	9	2027	Wednesday	1
20270916	16	9	2027	Thursday 	1
20270917	17	9	2027	Friday   	1
20270918	18	9	2027	Saturday 	0
20270919	19	9	2027	Sunday   	0
20270920	20	9	2027	Monday   	1
20270921	21	9	2027	Tuesday  	1
20270922	22	9	2027	Wednesday	1
20270923	23	9	2027	Thursday 	1
20270924	24	9	2027	Friday   	1
20270925	25	9	2027	Saturday 	0
20270926	26	9	2027	Sunday   	0
20270927	27	9	2027	Monday   	1
20270928	28	9	2027	Tuesday  	1
20270929	29	9	2027	Wednesday	1
20270930	30	9	2027	Thursday 	1
20271001	1	10	2027	Friday   	1
20271002	2	10	2027	Saturday 	0
20271003	3	10	2027	Sunday   	0
20271004	4	10	2027	Monday   	1
20271005	5	10	2027	Tuesday  	1
20271006	6	10	2027	Wednesday	1
20271007	7	10	2027	Thursday 	1
20271008	8	10	2027	Friday   	1
20271009	9	10	2027	Saturday 	0
20271010	10	10	2027	Sunday   	0
20271011	11	10	2027	Monday   	1
20271012	12	10	2027	Tuesday  	1
20271013	13	10	2027	Wednesday	1
20271014	14	10	2027	Thursday 	1
20271015	15	10	2027	Friday   	1
20271016	16	10	2027	Saturday 	0
20271017	17	10	2027	Sunday   	0
20271018	18	10	2027	Monday   	1
20271019	19	10	2027	Tuesday  	1
20271020	20	10	2027	Wednesday	1
20271021	21	10	2027	Thursday 	1
20271022	22	10	2027	Friday   	1
20271023	23	10	2027	Saturday 	0
20271024	24	10	2027	Sunday   	0
20271025	25	10	2027	Monday   	1
20271026	26	10	2027	Tuesday  	1
20271027	27	10	2027	Wednesday	1
20271028	28	10	2027	Thursday 	1
20271029	29	10	2027	Friday   	1
20271030	30	10	2027	Saturday 	0
20271031	31	10	2027	Sunday   	0
20271101	1	11	2027	Monday   	1
20271102	2	11	2027	Tuesday  	1
20271103	3	11	2027	Wednesday	1
20271104	4	11	2027	Thursday 	1
20271105	5	11	2027	Friday   	1
20271106	6	11	2027	Saturday 	0
20271107	7	11	2027	Sunday   	0
20271108	8	11	2027	Monday   	1
20271109	9	11	2027	Tuesday  	1
20271110	10	11	2027	Wednesday	1
20271111	11	11	2027	Thursday 	1
20271112	12	11	2027	Friday   	1
20271113	13	11	2027	Saturday 	0
20271114	14	11	2027	Sunday   	0
20271115	15	11	2027	Monday   	1
20271116	16	11	2027	Tuesday  	1
20271117	17	11	2027	Wednesday	1
20271118	18	11	2027	Thursday 	1
20271119	19	11	2027	Friday   	1
20271120	20	11	2027	Saturday 	0
20271121	21	11	2027	Sunday   	0
20271122	22	11	2027	Monday   	1
20271123	23	11	2027	Tuesday  	1
20271124	24	11	2027	Wednesday	1
20271125	25	11	2027	Thursday 	1
20271126	26	11	2027	Friday   	1
20271127	27	11	2027	Saturday 	0
20271128	28	11	2027	Sunday   	0
20271129	29	11	2027	Monday   	1
20271130	30	11	2027	Tuesday  	1
20271201	1	12	2027	Wednesday	1
20271202	2	12	2027	Thursday 	1
20271203	3	12	2027	Friday   	1
20271204	4	12	2027	Saturday 	0
20271205	5	12	2027	Sunday   	0
20271206	6	12	2027	Monday   	1
20271207	7	12	2027	Tuesday  	1
20271208	8	12	2027	Wednesday	1
20271209	9	12	2027	Thursday 	1
20271210	10	12	2027	Friday   	1
20271211	11	12	2027	Saturday 	0
20271212	12	12	2027	Sunday   	0
20271213	13	12	2027	Monday   	1
20271214	14	12	2027	Tuesday  	1
20271215	15	12	2027	Wednesday	1
20271216	16	12	2027	Thursday 	1
20271217	17	12	2027	Friday   	1
20271218	18	12	2027	Saturday 	0
20271219	19	12	2027	Sunday   	0
20271220	20	12	2027	Monday   	1
20271221	21	12	2027	Tuesday  	1
20271222	22	12	2027	Wednesday	1
20271223	23	12	2027	Thursday 	1
20271224	24	12	2027	Friday   	1
20271225	25	12	2027	Saturday 	0
20271226	26	12	2027	Sunday   	0
20271227	27	12	2027	Monday   	1
20271228	28	12	2027	Tuesday  	1
20271229	29	12	2027	Wednesday	1
20271230	30	12	2027	Thursday 	1
20271231	31	12	2027	Friday   	1
20280101	1	1	2028	Saturday 	0
20280102	2	1	2028	Sunday   	0
20280103	3	1	2028	Monday   	1
20280104	4	1	2028	Tuesday  	1
20280105	5	1	2028	Wednesday	1
20280106	6	1	2028	Thursday 	1
20280107	7	1	2028	Friday   	1
20280108	8	1	2028	Saturday 	0
20280109	9	1	2028	Sunday   	0
20280110	10	1	2028	Monday   	1
20280111	11	1	2028	Tuesday  	1
20280112	12	1	2028	Wednesday	1
20280113	13	1	2028	Thursday 	1
20280114	14	1	2028	Friday   	1
20280115	15	1	2028	Saturday 	0
20280116	16	1	2028	Sunday   	0
20280117	17	1	2028	Monday   	1
20280118	18	1	2028	Tuesday  	1
20280119	19	1	2028	Wednesday	1
20280120	20	1	2028	Thursday 	1
20280121	21	1	2028	Friday   	1
20280122	22	1	2028	Saturday 	0
20280123	23	1	2028	Sunday   	0
20280124	24	1	2028	Monday   	1
20280125	25	1	2028	Tuesday  	1
20280126	26	1	2028	Wednesday	1
20280127	27	1	2028	Thursday 	1
20280128	28	1	2028	Friday   	1
20280129	29	1	2028	Saturday 	0
20280130	30	1	2028	Sunday   	0
20280131	31	1	2028	Monday   	1
20280201	1	2	2028	Tuesday  	1
20280202	2	2	2028	Wednesday	1
20280203	3	2	2028	Thursday 	1
20280204	4	2	2028	Friday   	1
20280205	5	2	2028	Saturday 	0
20280206	6	2	2028	Sunday   	0
20280207	7	2	2028	Monday   	1
20280208	8	2	2028	Tuesday  	1
20280209	9	2	2028	Wednesday	1
20280210	10	2	2028	Thursday 	1
20280211	11	2	2028	Friday   	1
20280212	12	2	2028	Saturday 	0
20280213	13	2	2028	Sunday   	0
20280214	14	2	2028	Monday   	1
20280215	15	2	2028	Tuesday  	1
20280216	16	2	2028	Wednesday	1
20280217	17	2	2028	Thursday 	1
20280218	18	2	2028	Friday   	1
20280219	19	2	2028	Saturday 	0
20280220	20	2	2028	Sunday   	0
20280221	21	2	2028	Monday   	1
20280222	22	2	2028	Tuesday  	1
20280223	23	2	2028	Wednesday	1
20280224	24	2	2028	Thursday 	1
20280225	25	2	2028	Friday   	1
20280226	26	2	2028	Saturday 	0
20280227	27	2	2028	Sunday   	0
20280228	28	2	2028	Monday   	1
20280229	29	2	2028	Tuesday  	1
20280301	1	3	2028	Wednesday	1
20280302	2	3	2028	Thursday 	1
20280303	3	3	2028	Friday   	1
20280304	4	3	2028	Saturday 	0
20280305	5	3	2028	Sunday   	0
20280306	6	3	2028	Monday   	1
20280307	7	3	2028	Tuesday  	1
20280308	8	3	2028	Wednesday	1
20280309	9	3	2028	Thursday 	1
20280310	10	3	2028	Friday   	1
20280311	11	3	2028	Saturday 	0
20280312	12	3	2028	Sunday   	0
20280313	13	3	2028	Monday   	1
20280314	14	3	2028	Tuesday  	1
20280315	15	3	2028	Wednesday	1
20280316	16	3	2028	Thursday 	1
20280317	17	3	2028	Friday   	1
20280318	18	3	2028	Saturday 	0
20280319	19	3	2028	Sunday   	0
20280320	20	3	2028	Monday   	1
20280321	21	3	2028	Tuesday  	1
20280322	22	3	2028	Wednesday	1
20280323	23	3	2028	Thursday 	1
20280324	24	3	2028	Friday   	1
20280325	25	3	2028	Saturday 	0
20280326	26	3	2028	Sunday   	0
20280327	27	3	2028	Monday   	1
20280328	28	3	2028	Tuesday  	1
20280329	29	3	2028	Wednesday	1
20280330	30	3	2028	Thursday 	1
20280331	31	3	2028	Friday   	1
20280401	1	4	2028	Saturday 	0
20280402	2	4	2028	Sunday   	0
20280403	3	4	2028	Monday   	1
20280404	4	4	2028	Tuesday  	1
20280405	5	4	2028	Wednesday	1
20280406	6	4	2028	Thursday 	1
20280407	7	4	2028	Friday   	1
20280408	8	4	2028	Saturday 	0
20280409	9	4	2028	Sunday   	0
20280410	10	4	2028	Monday   	1
20280411	11	4	2028	Tuesday  	1
20280412	12	4	2028	Wednesday	1
20280413	13	4	2028	Thursday 	1
20280414	14	4	2028	Friday   	1
20280415	15	4	2028	Saturday 	0
20280416	16	4	2028	Sunday   	0
20280417	17	4	2028	Monday   	1
20280418	18	4	2028	Tuesday  	1
20280419	19	4	2028	Wednesday	1
20280420	20	4	2028	Thursday 	1
20280421	21	4	2028	Friday   	1
20280422	22	4	2028	Saturday 	0
20280423	23	4	2028	Sunday   	0
20280424	24	4	2028	Monday   	1
20280425	25	4	2028	Tuesday  	1
20280426	26	4	2028	Wednesday	1
20280427	27	4	2028	Thursday 	1
20280428	28	4	2028	Friday   	1
20280429	29	4	2028	Saturday 	0
20280430	30	4	2028	Sunday   	0
20280501	1	5	2028	Monday   	1
20280502	2	5	2028	Tuesday  	1
20280503	3	5	2028	Wednesday	1
20280504	4	5	2028	Thursday 	1
20280505	5	5	2028	Friday   	1
20280506	6	5	2028	Saturday 	0
20280507	7	5	2028	Sunday   	0
20280508	8	5	2028	Monday   	1
20280509	9	5	2028	Tuesday  	1
20280510	10	5	2028	Wednesday	1
20280511	11	5	2028	Thursday 	1
20280512	12	5	2028	Friday   	1
20280513	13	5	2028	Saturday 	0
20280514	14	5	2028	Sunday   	0
20280515	15	5	2028	Monday   	1
20280516	16	5	2028	Tuesday  	1
20280517	17	5	2028	Wednesday	1
20280518	18	5	2028	Thursday 	1
20280519	19	5	2028	Friday   	1
20280520	20	5	2028	Saturday 	0
20280521	21	5	2028	Sunday   	0
20280522	22	5	2028	Monday   	1
20280523	23	5	2028	Tuesday  	1
20280524	24	5	2028	Wednesday	1
20280525	25	5	2028	Thursday 	1
20280526	26	5	2028	Friday   	1
20280527	27	5	2028	Saturday 	0
20280528	28	5	2028	Sunday   	0
20280529	29	5	2028	Monday   	1
20280530	30	5	2028	Tuesday  	1
20280531	31	5	2028	Wednesday	1
20280601	1	6	2028	Thursday 	1
20280602	2	6	2028	Friday   	1
20280603	3	6	2028	Saturday 	0
20280604	4	6	2028	Sunday   	0
20280605	5	6	2028	Monday   	1
20280606	6	6	2028	Tuesday  	1
20280607	7	6	2028	Wednesday	1
20280608	8	6	2028	Thursday 	1
20280609	9	6	2028	Friday   	1
20280610	10	6	2028	Saturday 	0
20280611	11	6	2028	Sunday   	0
20280612	12	6	2028	Monday   	1
20280613	13	6	2028	Tuesday  	1
20280614	14	6	2028	Wednesday	1
20280615	15	6	2028	Thursday 	1
20280616	16	6	2028	Friday   	1
20280617	17	6	2028	Saturday 	0
20280618	18	6	2028	Sunday   	0
20280619	19	6	2028	Monday   	1
20280620	20	6	2028	Tuesday  	1
20280621	21	6	2028	Wednesday	1
20280622	22	6	2028	Thursday 	1
20280623	23	6	2028	Friday   	1
20280624	24	6	2028	Saturday 	0
20280625	25	6	2028	Sunday   	0
20280626	26	6	2028	Monday   	1
20280627	27	6	2028	Tuesday  	1
20280628	28	6	2028	Wednesday	1
20280629	29	6	2028	Thursday 	1
20280630	30	6	2028	Friday   	1
20280701	1	7	2028	Saturday 	0
20280702	2	7	2028	Sunday   	0
20280703	3	7	2028	Monday   	1
20280704	4	7	2028	Tuesday  	1
20280705	5	7	2028	Wednesday	1
20280706	6	7	2028	Thursday 	1
20280707	7	7	2028	Friday   	1
20280708	8	7	2028	Saturday 	0
20280709	9	7	2028	Sunday   	0
20280710	10	7	2028	Monday   	1
20280711	11	7	2028	Tuesday  	1
20280712	12	7	2028	Wednesday	1
20280713	13	7	2028	Thursday 	1
20280714	14	7	2028	Friday   	1
20280715	15	7	2028	Saturday 	0
20280716	16	7	2028	Sunday   	0
20280717	17	7	2028	Monday   	1
20280718	18	7	2028	Tuesday  	1
20280719	19	7	2028	Wednesday	1
20280720	20	7	2028	Thursday 	1
20280721	21	7	2028	Friday   	1
20280722	22	7	2028	Saturday 	0
20280723	23	7	2028	Sunday   	0
20280724	24	7	2028	Monday   	1
20280725	25	7	2028	Tuesday  	1
20280726	26	7	2028	Wednesday	1
20280727	27	7	2028	Thursday 	1
20280728	28	7	2028	Friday   	1
20280729	29	7	2028	Saturday 	0
20280730	30	7	2028	Sunday   	0
20280731	31	7	2028	Monday   	1
20280801	1	8	2028	Tuesday  	1
20280802	2	8	2028	Wednesday	1
20280803	3	8	2028	Thursday 	1
20280804	4	8	2028	Friday   	1
20280805	5	8	2028	Saturday 	0
20280806	6	8	2028	Sunday   	0
20280807	7	8	2028	Monday   	1
20280808	8	8	2028	Tuesday  	1
20280809	9	8	2028	Wednesday	1
20280810	10	8	2028	Thursday 	1
20280811	11	8	2028	Friday   	1
20280812	12	8	2028	Saturday 	0
20280813	13	8	2028	Sunday   	0
20280814	14	8	2028	Monday   	1
20280815	15	8	2028	Tuesday  	1
20280816	16	8	2028	Wednesday	1
20280817	17	8	2028	Thursday 	1
20280818	18	8	2028	Friday   	1
20280819	19	8	2028	Saturday 	0
20280820	20	8	2028	Sunday   	0
20280821	21	8	2028	Monday   	1
20280822	22	8	2028	Tuesday  	1
20280823	23	8	2028	Wednesday	1
20280824	24	8	2028	Thursday 	1
20280825	25	8	2028	Friday   	1
20280826	26	8	2028	Saturday 	0
20280827	27	8	2028	Sunday   	0
20280828	28	8	2028	Monday   	1
20280829	29	8	2028	Tuesday  	1
20280830	30	8	2028	Wednesday	1
20280831	31	8	2028	Thursday 	1
20280901	1	9	2028	Friday   	1
20280902	2	9	2028	Saturday 	0
20280903	3	9	2028	Sunday   	0
20280904	4	9	2028	Monday   	1
20280905	5	9	2028	Tuesday  	1
20280906	6	9	2028	Wednesday	1
20280907	7	9	2028	Thursday 	1
20280908	8	9	2028	Friday   	1
20280909	9	9	2028	Saturday 	0
20280910	10	9	2028	Sunday   	0
20280911	11	9	2028	Monday   	1
20280912	12	9	2028	Tuesday  	1
20280913	13	9	2028	Wednesday	1
20280914	14	9	2028	Thursday 	1
20280915	15	9	2028	Friday   	1
20280916	16	9	2028	Saturday 	0
20280917	17	9	2028	Sunday   	0
20280918	18	9	2028	Monday   	1
20280919	19	9	2028	Tuesday  	1
20280920	20	9	2028	Wednesday	1
20280921	21	9	2028	Thursday 	1
20280922	22	9	2028	Friday   	1
20280923	23	9	2028	Saturday 	0
20280924	24	9	2028	Sunday   	0
20280925	25	9	2028	Monday   	1
20280926	26	9	2028	Tuesday  	1
20280927	27	9	2028	Wednesday	1
20280928	28	9	2028	Thursday 	1
20280929	29	9	2028	Friday   	1
20280930	30	9	2028	Saturday 	0
20281001	1	10	2028	Sunday   	0
20281002	2	10	2028	Monday   	1
20281003	3	10	2028	Tuesday  	1
20281004	4	10	2028	Wednesday	1
20281005	5	10	2028	Thursday 	1
20281006	6	10	2028	Friday   	1
20281007	7	10	2028	Saturday 	0
20281008	8	10	2028	Sunday   	0
20281009	9	10	2028	Monday   	1
20281010	10	10	2028	Tuesday  	1
20281011	11	10	2028	Wednesday	1
20281012	12	10	2028	Thursday 	1
20281013	13	10	2028	Friday   	1
20281014	14	10	2028	Saturday 	0
20281015	15	10	2028	Sunday   	0
20281016	16	10	2028	Monday   	1
20281017	17	10	2028	Tuesday  	1
20281018	18	10	2028	Wednesday	1
20281019	19	10	2028	Thursday 	1
20281020	20	10	2028	Friday   	1
20281021	21	10	2028	Saturday 	0
20281022	22	10	2028	Sunday   	0
20281023	23	10	2028	Monday   	1
20281024	24	10	2028	Tuesday  	1
20281025	25	10	2028	Wednesday	1
20281026	26	10	2028	Thursday 	1
20281027	27	10	2028	Friday   	1
20281028	28	10	2028	Saturday 	0
20281029	29	10	2028	Sunday   	0
20281030	30	10	2028	Monday   	1
20281031	31	10	2028	Tuesday  	1
20281101	1	11	2028	Wednesday	1
20281102	2	11	2028	Thursday 	1
20281103	3	11	2028	Friday   	1
20281104	4	11	2028	Saturday 	0
20281105	5	11	2028	Sunday   	0
20281106	6	11	2028	Monday   	1
20281107	7	11	2028	Tuesday  	1
20281108	8	11	2028	Wednesday	1
20281109	9	11	2028	Thursday 	1
20281110	10	11	2028	Friday   	1
20281111	11	11	2028	Saturday 	0
20281112	12	11	2028	Sunday   	0
20281113	13	11	2028	Monday   	1
20281114	14	11	2028	Tuesday  	1
20281115	15	11	2028	Wednesday	1
20281116	16	11	2028	Thursday 	1
20281117	17	11	2028	Friday   	1
20281118	18	11	2028	Saturday 	0
20281119	19	11	2028	Sunday   	0
20281120	20	11	2028	Monday   	1
20281121	21	11	2028	Tuesday  	1
20281122	22	11	2028	Wednesday	1
20281123	23	11	2028	Thursday 	1
20281124	24	11	2028	Friday   	1
20281125	25	11	2028	Saturday 	0
20281126	26	11	2028	Sunday   	0
20281127	27	11	2028	Monday   	1
20281128	28	11	2028	Tuesday  	1
20281129	29	11	2028	Wednesday	1
20281130	30	11	2028	Thursday 	1
20281201	1	12	2028	Friday   	1
20281202	2	12	2028	Saturday 	0
20281203	3	12	2028	Sunday   	0
20281204	4	12	2028	Monday   	1
20281205	5	12	2028	Tuesday  	1
20281206	6	12	2028	Wednesday	1
20281207	7	12	2028	Thursday 	1
20281208	8	12	2028	Friday   	1
20281209	9	12	2028	Saturday 	0
20281210	10	12	2028	Sunday   	0
20281211	11	12	2028	Monday   	1
20281212	12	12	2028	Tuesday  	1
20281213	13	12	2028	Wednesday	1
20281214	14	12	2028	Thursday 	1
20281215	15	12	2028	Friday   	1
20281216	16	12	2028	Saturday 	0
20281217	17	12	2028	Sunday   	0
20281218	18	12	2028	Monday   	1
20281219	19	12	2028	Tuesday  	1
20281220	20	12	2028	Wednesday	1
20281221	21	12	2028	Thursday 	1
20281222	22	12	2028	Friday   	1
20281223	23	12	2028	Saturday 	0
20281224	24	12	2028	Sunday   	0
20281225	25	12	2028	Monday   	1
20281226	26	12	2028	Tuesday  	1
20281227	27	12	2028	Wednesday	1
20281228	28	12	2028	Thursday 	1
20281229	29	12	2028	Friday   	1
20281230	30	12	2028	Saturday 	0
20281231	31	12	2028	Sunday   	0
20290101	1	1	2029	Monday   	1
20290102	2	1	2029	Tuesday  	1
20290103	3	1	2029	Wednesday	1
20290104	4	1	2029	Thursday 	1
20290105	5	1	2029	Friday   	1
20290106	6	1	2029	Saturday 	0
20290107	7	1	2029	Sunday   	0
20290108	8	1	2029	Monday   	1
20290109	9	1	2029	Tuesday  	1
20290110	10	1	2029	Wednesday	1
20290111	11	1	2029	Thursday 	1
20290112	12	1	2029	Friday   	1
20290113	13	1	2029	Saturday 	0
20290114	14	1	2029	Sunday   	0
20290115	15	1	2029	Monday   	1
20290116	16	1	2029	Tuesday  	1
20290117	17	1	2029	Wednesday	1
20290118	18	1	2029	Thursday 	1
20290119	19	1	2029	Friday   	1
20290120	20	1	2029	Saturday 	0
20290121	21	1	2029	Sunday   	0
20290122	22	1	2029	Monday   	1
20290123	23	1	2029	Tuesday  	1
20290124	24	1	2029	Wednesday	1
20290125	25	1	2029	Thursday 	1
20290126	26	1	2029	Friday   	1
20290127	27	1	2029	Saturday 	0
20290128	28	1	2029	Sunday   	0
20290129	29	1	2029	Monday   	1
20290130	30	1	2029	Tuesday  	1
20290131	31	1	2029	Wednesday	1
20290201	1	2	2029	Thursday 	1
20290202	2	2	2029	Friday   	1
20290203	3	2	2029	Saturday 	0
20290204	4	2	2029	Sunday   	0
20290205	5	2	2029	Monday   	1
20290206	6	2	2029	Tuesday  	1
20290207	7	2	2029	Wednesday	1
20290208	8	2	2029	Thursday 	1
20290209	9	2	2029	Friday   	1
20290210	10	2	2029	Saturday 	0
20290211	11	2	2029	Sunday   	0
20290212	12	2	2029	Monday   	1
20290213	13	2	2029	Tuesday  	1
20290214	14	2	2029	Wednesday	1
20290215	15	2	2029	Thursday 	1
20290216	16	2	2029	Friday   	1
20290217	17	2	2029	Saturday 	0
20290218	18	2	2029	Sunday   	0
20290219	19	2	2029	Monday   	1
20290220	20	2	2029	Tuesday  	1
20290221	21	2	2029	Wednesday	1
20290222	22	2	2029	Thursday 	1
20290223	23	2	2029	Friday   	1
20290224	24	2	2029	Saturday 	0
20290225	25	2	2029	Sunday   	0
20290226	26	2	2029	Monday   	1
20290227	27	2	2029	Tuesday  	1
20290228	28	2	2029	Wednesday	1
20290301	1	3	2029	Thursday 	1
20290302	2	3	2029	Friday   	1
20290303	3	3	2029	Saturday 	0
20290304	4	3	2029	Sunday   	0
20290305	5	3	2029	Monday   	1
20290306	6	3	2029	Tuesday  	1
20290307	7	3	2029	Wednesday	1
20290308	8	3	2029	Thursday 	1
20290309	9	3	2029	Friday   	1
20290310	10	3	2029	Saturday 	0
20290311	11	3	2029	Sunday   	0
20290312	12	3	2029	Monday   	1
20290313	13	3	2029	Tuesday  	1
20290314	14	3	2029	Wednesday	1
20290315	15	3	2029	Thursday 	1
20290316	16	3	2029	Friday   	1
20290317	17	3	2029	Saturday 	0
20290318	18	3	2029	Sunday   	0
20290319	19	3	2029	Monday   	1
20290320	20	3	2029	Tuesday  	1
20290321	21	3	2029	Wednesday	1
20290322	22	3	2029	Thursday 	1
20290323	23	3	2029	Friday   	1
20290324	24	3	2029	Saturday 	0
20290325	25	3	2029	Sunday   	0
20290326	26	3	2029	Monday   	1
20290327	27	3	2029	Tuesday  	1
20290328	28	3	2029	Wednesday	1
20290329	29	3	2029	Thursday 	1
20290330	30	3	2029	Friday   	1
20290331	31	3	2029	Saturday 	0
20290401	1	4	2029	Sunday   	0
20290402	2	4	2029	Monday   	1
20290403	3	4	2029	Tuesday  	1
20290404	4	4	2029	Wednesday	1
20290405	5	4	2029	Thursday 	1
20290406	6	4	2029	Friday   	1
20290407	7	4	2029	Saturday 	0
20290408	8	4	2029	Sunday   	0
20290409	9	4	2029	Monday   	1
20290410	10	4	2029	Tuesday  	1
20290411	11	4	2029	Wednesday	1
20290412	12	4	2029	Thursday 	1
20290413	13	4	2029	Friday   	1
20290414	14	4	2029	Saturday 	0
20290415	15	4	2029	Sunday   	0
20290416	16	4	2029	Monday   	1
20290417	17	4	2029	Tuesday  	1
20290418	18	4	2029	Wednesday	1
20290419	19	4	2029	Thursday 	1
20290420	20	4	2029	Friday   	1
20290421	21	4	2029	Saturday 	0
20290422	22	4	2029	Sunday   	0
20290423	23	4	2029	Monday   	1
20290424	24	4	2029	Tuesday  	1
20290425	25	4	2029	Wednesday	1
20290426	26	4	2029	Thursday 	1
20290427	27	4	2029	Friday   	1
20290428	28	4	2029	Saturday 	0
20290429	29	4	2029	Sunday   	0
20290430	30	4	2029	Monday   	1
20290501	1	5	2029	Tuesday  	1
20290502	2	5	2029	Wednesday	1
20290503	3	5	2029	Thursday 	1
20290504	4	5	2029	Friday   	1
20290505	5	5	2029	Saturday 	0
20290506	6	5	2029	Sunday   	0
20290507	7	5	2029	Monday   	1
20290508	8	5	2029	Tuesday  	1
20290509	9	5	2029	Wednesday	1
20290510	10	5	2029	Thursday 	1
20290511	11	5	2029	Friday   	1
20290512	12	5	2029	Saturday 	0
20290513	13	5	2029	Sunday   	0
20290514	14	5	2029	Monday   	1
20290515	15	5	2029	Tuesday  	1
20290516	16	5	2029	Wednesday	1
20290517	17	5	2029	Thursday 	1
20290518	18	5	2029	Friday   	1
20290519	19	5	2029	Saturday 	0
20290520	20	5	2029	Sunday   	0
20290521	21	5	2029	Monday   	1
20290522	22	5	2029	Tuesday  	1
20290523	23	5	2029	Wednesday	1
20290524	24	5	2029	Thursday 	1
20290525	25	5	2029	Friday   	1
20290526	26	5	2029	Saturday 	0
20290527	27	5	2029	Sunday   	0
20290528	28	5	2029	Monday   	1
20290529	29	5	2029	Tuesday  	1
20290530	30	5	2029	Wednesday	1
20290531	31	5	2029	Thursday 	1
20290601	1	6	2029	Friday   	1
20290602	2	6	2029	Saturday 	0
20290603	3	6	2029	Sunday   	0
20290604	4	6	2029	Monday   	1
20290605	5	6	2029	Tuesday  	1
20290606	6	6	2029	Wednesday	1
20290607	7	6	2029	Thursday 	1
20290608	8	6	2029	Friday   	1
20290609	9	6	2029	Saturday 	0
20290610	10	6	2029	Sunday   	0
20290611	11	6	2029	Monday   	1
20290612	12	6	2029	Tuesday  	1
20290613	13	6	2029	Wednesday	1
20290614	14	6	2029	Thursday 	1
20290615	15	6	2029	Friday   	1
20290616	16	6	2029	Saturday 	0
20290617	17	6	2029	Sunday   	0
20290618	18	6	2029	Monday   	1
20290619	19	6	2029	Tuesday  	1
20290620	20	6	2029	Wednesday	1
20290621	21	6	2029	Thursday 	1
20290622	22	6	2029	Friday   	1
20290623	23	6	2029	Saturday 	0
20290624	24	6	2029	Sunday   	0
20290625	25	6	2029	Monday   	1
20290626	26	6	2029	Tuesday  	1
20290627	27	6	2029	Wednesday	1
20290628	28	6	2029	Thursday 	1
20290629	29	6	2029	Friday   	1
20290630	30	6	2029	Saturday 	0
20290701	1	7	2029	Sunday   	0
20290702	2	7	2029	Monday   	1
20290703	3	7	2029	Tuesday  	1
20290704	4	7	2029	Wednesday	1
20290705	5	7	2029	Thursday 	1
20290706	6	7	2029	Friday   	1
20290707	7	7	2029	Saturday 	0
20290708	8	7	2029	Sunday   	0
20290709	9	7	2029	Monday   	1
20290710	10	7	2029	Tuesday  	1
20290711	11	7	2029	Wednesday	1
20290712	12	7	2029	Thursday 	1
20290713	13	7	2029	Friday   	1
20290714	14	7	2029	Saturday 	0
20290715	15	7	2029	Sunday   	0
20290716	16	7	2029	Monday   	1
20290717	17	7	2029	Tuesday  	1
20290718	18	7	2029	Wednesday	1
20290719	19	7	2029	Thursday 	1
20290720	20	7	2029	Friday   	1
20290721	21	7	2029	Saturday 	0
20290722	22	7	2029	Sunday   	0
20290723	23	7	2029	Monday   	1
20290724	24	7	2029	Tuesday  	1
20290725	25	7	2029	Wednesday	1
20290726	26	7	2029	Thursday 	1
20290727	27	7	2029	Friday   	1
20290728	28	7	2029	Saturday 	0
20290729	29	7	2029	Sunday   	0
20290730	30	7	2029	Monday   	1
20290731	31	7	2029	Tuesday  	1
20290801	1	8	2029	Wednesday	1
20290802	2	8	2029	Thursday 	1
20290803	3	8	2029	Friday   	1
20290804	4	8	2029	Saturday 	0
20290805	5	8	2029	Sunday   	0
20290806	6	8	2029	Monday   	1
20290807	7	8	2029	Tuesday  	1
20290808	8	8	2029	Wednesday	1
20290809	9	8	2029	Thursday 	1
20290810	10	8	2029	Friday   	1
20290811	11	8	2029	Saturday 	0
20290812	12	8	2029	Sunday   	0
20290813	13	8	2029	Monday   	1
20290814	14	8	2029	Tuesday  	1
20290815	15	8	2029	Wednesday	1
20290816	16	8	2029	Thursday 	1
20290817	17	8	2029	Friday   	1
20290818	18	8	2029	Saturday 	0
20290819	19	8	2029	Sunday   	0
20290820	20	8	2029	Monday   	1
20290821	21	8	2029	Tuesday  	1
20290822	22	8	2029	Wednesday	1
20290823	23	8	2029	Thursday 	1
20290824	24	8	2029	Friday   	1
20290825	25	8	2029	Saturday 	0
20290826	26	8	2029	Sunday   	0
20290827	27	8	2029	Monday   	1
20290828	28	8	2029	Tuesday  	1
20290829	29	8	2029	Wednesday	1
20290830	30	8	2029	Thursday 	1
20290831	31	8	2029	Friday   	1
20290901	1	9	2029	Saturday 	0
20290902	2	9	2029	Sunday   	0
20290903	3	9	2029	Monday   	1
20290904	4	9	2029	Tuesday  	1
20290905	5	9	2029	Wednesday	1
20290906	6	9	2029	Thursday 	1
20290907	7	9	2029	Friday   	1
20290908	8	9	2029	Saturday 	0
20290909	9	9	2029	Sunday   	0
20290910	10	9	2029	Monday   	1
20290911	11	9	2029	Tuesday  	1
20290912	12	9	2029	Wednesday	1
20290913	13	9	2029	Thursday 	1
20290914	14	9	2029	Friday   	1
20290915	15	9	2029	Saturday 	0
20290916	16	9	2029	Sunday   	0
20290917	17	9	2029	Monday   	1
20290918	18	9	2029	Tuesday  	1
20290919	19	9	2029	Wednesday	1
20290920	20	9	2029	Thursday 	1
20290921	21	9	2029	Friday   	1
20290922	22	9	2029	Saturday 	0
20290923	23	9	2029	Sunday   	0
20290924	24	9	2029	Monday   	1
20290925	25	9	2029	Tuesday  	1
20290926	26	9	2029	Wednesday	1
20290927	27	9	2029	Thursday 	1
20290928	28	9	2029	Friday   	1
20290929	29	9	2029	Saturday 	0
20290930	30	9	2029	Sunday   	0
20291001	1	10	2029	Monday   	1
20291002	2	10	2029	Tuesday  	1
20291003	3	10	2029	Wednesday	1
20291004	4	10	2029	Thursday 	1
20291005	5	10	2029	Friday   	1
20291006	6	10	2029	Saturday 	0
20291007	7	10	2029	Sunday   	0
20291008	8	10	2029	Monday   	1
20291009	9	10	2029	Tuesday  	1
20291010	10	10	2029	Wednesday	1
20291011	11	10	2029	Thursday 	1
20291012	12	10	2029	Friday   	1
20291013	13	10	2029	Saturday 	0
20291014	14	10	2029	Sunday   	0
20291015	15	10	2029	Monday   	1
20291016	16	10	2029	Tuesday  	1
20291017	17	10	2029	Wednesday	1
20291018	18	10	2029	Thursday 	1
20291019	19	10	2029	Friday   	1
20291020	20	10	2029	Saturday 	0
20291021	21	10	2029	Sunday   	0
20291022	22	10	2029	Monday   	1
20291023	23	10	2029	Tuesday  	1
20291024	24	10	2029	Wednesday	1
20291025	25	10	2029	Thursday 	1
20291026	26	10	2029	Friday   	1
20291027	27	10	2029	Saturday 	0
20291028	28	10	2029	Sunday   	0
20291029	29	10	2029	Monday   	1
20291030	30	10	2029	Tuesday  	1
20291031	31	10	2029	Wednesday	1
20291101	1	11	2029	Thursday 	1
20291102	2	11	2029	Friday   	1
20291103	3	11	2029	Saturday 	0
20291104	4	11	2029	Sunday   	0
20291105	5	11	2029	Monday   	1
20291106	6	11	2029	Tuesday  	1
20291107	7	11	2029	Wednesday	1
20291108	8	11	2029	Thursday 	1
20291109	9	11	2029	Friday   	1
20291110	10	11	2029	Saturday 	0
20291111	11	11	2029	Sunday   	0
20291112	12	11	2029	Monday   	1
20291113	13	11	2029	Tuesday  	1
20291114	14	11	2029	Wednesday	1
20291115	15	11	2029	Thursday 	1
20291116	16	11	2029	Friday   	1
20291117	17	11	2029	Saturday 	0
20291118	18	11	2029	Sunday   	0
20291119	19	11	2029	Monday   	1
20291120	20	11	2029	Tuesday  	1
20291121	21	11	2029	Wednesday	1
20291122	22	11	2029	Thursday 	1
20291123	23	11	2029	Friday   	1
20291124	24	11	2029	Saturday 	0
20291125	25	11	2029	Sunday   	0
20291126	26	11	2029	Monday   	1
20291127	27	11	2029	Tuesday  	1
20291128	28	11	2029	Wednesday	1
20291129	29	11	2029	Thursday 	1
20291130	30	11	2029	Friday   	1
20291201	1	12	2029	Saturday 	0
20291202	2	12	2029	Sunday   	0
20291203	3	12	2029	Monday   	1
20291204	4	12	2029	Tuesday  	1
20291205	5	12	2029	Wednesday	1
20291206	6	12	2029	Thursday 	1
20291207	7	12	2029	Friday   	1
20291208	8	12	2029	Saturday 	0
20291209	9	12	2029	Sunday   	0
20291210	10	12	2029	Monday   	1
20291211	11	12	2029	Tuesday  	1
20291212	12	12	2029	Wednesday	1
20291213	13	12	2029	Thursday 	1
20291214	14	12	2029	Friday   	1
20291215	15	12	2029	Saturday 	0
20291216	16	12	2029	Sunday   	0
20291217	17	12	2029	Monday   	1
20291218	18	12	2029	Tuesday  	1
20291219	19	12	2029	Wednesday	1
20291220	20	12	2029	Thursday 	1
20291221	21	12	2029	Friday   	1
20291222	22	12	2029	Saturday 	0
20291223	23	12	2029	Sunday   	0
20291224	24	12	2029	Monday   	1
20291225	25	12	2029	Tuesday  	1
20291226	26	12	2029	Wednesday	1
20291227	27	12	2029	Thursday 	1
20291228	28	12	2029	Friday   	1
20291229	29	12	2029	Saturday 	0
20291230	30	12	2029	Sunday   	0
20291231	31	12	2029	Monday   	1
20300101	1	1	2030	Tuesday  	1
20300102	2	1	2030	Wednesday	1
20300103	3	1	2030	Thursday 	1
20300104	4	1	2030	Friday   	1
20300105	5	1	2030	Saturday 	0
20300106	6	1	2030	Sunday   	0
20300107	7	1	2030	Monday   	1
20300108	8	1	2030	Tuesday  	1
20300109	9	1	2030	Wednesday	1
20300110	10	1	2030	Thursday 	1
20300111	11	1	2030	Friday   	1
20300112	12	1	2030	Saturday 	0
20300113	13	1	2030	Sunday   	0
20300114	14	1	2030	Monday   	1
20300115	15	1	2030	Tuesday  	1
20300116	16	1	2030	Wednesday	1
20300117	17	1	2030	Thursday 	1
20300118	18	1	2030	Friday   	1
20300119	19	1	2030	Saturday 	0
20300120	20	1	2030	Sunday   	0
20300121	21	1	2030	Monday   	1
20300122	22	1	2030	Tuesday  	1
20300123	23	1	2030	Wednesday	1
20300124	24	1	2030	Thursday 	1
20300125	25	1	2030	Friday   	1
20300126	26	1	2030	Saturday 	0
20300127	27	1	2030	Sunday   	0
20300128	28	1	2030	Monday   	1
20300129	29	1	2030	Tuesday  	1
20300130	30	1	2030	Wednesday	1
20300131	31	1	2030	Thursday 	1
20300201	1	2	2030	Friday   	1
20300202	2	2	2030	Saturday 	0
20300203	3	2	2030	Sunday   	0
20300204	4	2	2030	Monday   	1
20300205	5	2	2030	Tuesday  	1
20300206	6	2	2030	Wednesday	1
20300207	7	2	2030	Thursday 	1
20300208	8	2	2030	Friday   	1
20300209	9	2	2030	Saturday 	0
20300210	10	2	2030	Sunday   	0
20300211	11	2	2030	Monday   	1
20300212	12	2	2030	Tuesday  	1
20300213	13	2	2030	Wednesday	1
20300214	14	2	2030	Thursday 	1
20300215	15	2	2030	Friday   	1
20300216	16	2	2030	Saturday 	0
20300217	17	2	2030	Sunday   	0
20300218	18	2	2030	Monday   	1
20300219	19	2	2030	Tuesday  	1
20300220	20	2	2030	Wednesday	1
20300221	21	2	2030	Thursday 	1
20300222	22	2	2030	Friday   	1
20300223	23	2	2030	Saturday 	0
20300224	24	2	2030	Sunday   	0
20300225	25	2	2030	Monday   	1
20300226	26	2	2030	Tuesday  	1
20300227	27	2	2030	Wednesday	1
20300228	28	2	2030	Thursday 	1
20300301	1	3	2030	Friday   	1
20300302	2	3	2030	Saturday 	0
20300303	3	3	2030	Sunday   	0
20300304	4	3	2030	Monday   	1
20300305	5	3	2030	Tuesday  	1
20300306	6	3	2030	Wednesday	1
20300307	7	3	2030	Thursday 	1
20300308	8	3	2030	Friday   	1
20300309	9	3	2030	Saturday 	0
20300310	10	3	2030	Sunday   	0
20300311	11	3	2030	Monday   	1
20300312	12	3	2030	Tuesday  	1
20300313	13	3	2030	Wednesday	1
20300314	14	3	2030	Thursday 	1
20300315	15	3	2030	Friday   	1
20300316	16	3	2030	Saturday 	0
20300317	17	3	2030	Sunday   	0
20300318	18	3	2030	Monday   	1
20300319	19	3	2030	Tuesday  	1
20300320	20	3	2030	Wednesday	1
20300321	21	3	2030	Thursday 	1
20300322	22	3	2030	Friday   	1
20300323	23	3	2030	Saturday 	0
20300324	24	3	2030	Sunday   	0
20300325	25	3	2030	Monday   	1
20300326	26	3	2030	Tuesday  	1
20300327	27	3	2030	Wednesday	1
20300328	28	3	2030	Thursday 	1
20300329	29	3	2030	Friday   	1
20300330	30	3	2030	Saturday 	0
20300331	31	3	2030	Sunday   	0
20300401	1	4	2030	Monday   	1
20300402	2	4	2030	Tuesday  	1
20300403	3	4	2030	Wednesday	1
20300404	4	4	2030	Thursday 	1
20300405	5	4	2030	Friday   	1
20300406	6	4	2030	Saturday 	0
20300407	7	4	2030	Sunday   	0
20300408	8	4	2030	Monday   	1
20300409	9	4	2030	Tuesday  	1
20300410	10	4	2030	Wednesday	1
20300411	11	4	2030	Thursday 	1
20300412	12	4	2030	Friday   	1
20300413	13	4	2030	Saturday 	0
20300414	14	4	2030	Sunday   	0
20300415	15	4	2030	Monday   	1
20300416	16	4	2030	Tuesday  	1
20300417	17	4	2030	Wednesday	1
20300418	18	4	2030	Thursday 	1
20300419	19	4	2030	Friday   	1
20300420	20	4	2030	Saturday 	0
20300421	21	4	2030	Sunday   	0
20300422	22	4	2030	Monday   	1
20300423	23	4	2030	Tuesday  	1
20300424	24	4	2030	Wednesday	1
20300425	25	4	2030	Thursday 	1
20300426	26	4	2030	Friday   	1
20300427	27	4	2030	Saturday 	0
20300428	28	4	2030	Sunday   	0
20300429	29	4	2030	Monday   	1
20300430	30	4	2030	Tuesday  	1
20300501	1	5	2030	Wednesday	1
20300502	2	5	2030	Thursday 	1
20300503	3	5	2030	Friday   	1
20300504	4	5	2030	Saturday 	0
20300505	5	5	2030	Sunday   	0
20300506	6	5	2030	Monday   	1
20300507	7	5	2030	Tuesday  	1
20300508	8	5	2030	Wednesday	1
20300509	9	5	2030	Thursday 	1
20300510	10	5	2030	Friday   	1
20300511	11	5	2030	Saturday 	0
20300512	12	5	2030	Sunday   	0
20300513	13	5	2030	Monday   	1
20300514	14	5	2030	Tuesday  	1
20300515	15	5	2030	Wednesday	1
20300516	16	5	2030	Thursday 	1
20300517	17	5	2030	Friday   	1
20300518	18	5	2030	Saturday 	0
20300519	19	5	2030	Sunday   	0
20300520	20	5	2030	Monday   	1
20300521	21	5	2030	Tuesday  	1
20300522	22	5	2030	Wednesday	1
20300523	23	5	2030	Thursday 	1
20300524	24	5	2030	Friday   	1
20300525	25	5	2030	Saturday 	0
20300526	26	5	2030	Sunday   	0
20300527	27	5	2030	Monday   	1
20300528	28	5	2030	Tuesday  	1
20300529	29	5	2030	Wednesday	1
20300530	30	5	2030	Thursday 	1
20300531	31	5	2030	Friday   	1
20300601	1	6	2030	Saturday 	0
20300602	2	6	2030	Sunday   	0
20300603	3	6	2030	Monday   	1
20300604	4	6	2030	Tuesday  	1
20300605	5	6	2030	Wednesday	1
20300606	6	6	2030	Thursday 	1
20300607	7	6	2030	Friday   	1
20300608	8	6	2030	Saturday 	0
20300609	9	6	2030	Sunday   	0
20300610	10	6	2030	Monday   	1
20300611	11	6	2030	Tuesday  	1
20300612	12	6	2030	Wednesday	1
20300613	13	6	2030	Thursday 	1
20300614	14	6	2030	Friday   	1
20300615	15	6	2030	Saturday 	0
20300616	16	6	2030	Sunday   	0
20300617	17	6	2030	Monday   	1
20300618	18	6	2030	Tuesday  	1
20300619	19	6	2030	Wednesday	1
20300620	20	6	2030	Thursday 	1
20300621	21	6	2030	Friday   	1
20300622	22	6	2030	Saturday 	0
20300623	23	6	2030	Sunday   	0
20300624	24	6	2030	Monday   	1
20300625	25	6	2030	Tuesday  	1
20300626	26	6	2030	Wednesday	1
20300627	27	6	2030	Thursday 	1
20300628	28	6	2030	Friday   	1
20300629	29	6	2030	Saturday 	0
20300630	30	6	2030	Sunday   	0
20300701	1	7	2030	Monday   	1
20300702	2	7	2030	Tuesday  	1
20300703	3	7	2030	Wednesday	1
20300704	4	7	2030	Thursday 	1
20300705	5	7	2030	Friday   	1
20300706	6	7	2030	Saturday 	0
20300707	7	7	2030	Sunday   	0
20300708	8	7	2030	Monday   	1
20300709	9	7	2030	Tuesday  	1
20300710	10	7	2030	Wednesday	1
20300711	11	7	2030	Thursday 	1
20300712	12	7	2030	Friday   	1
20300713	13	7	2030	Saturday 	0
20300714	14	7	2030	Sunday   	0
20300715	15	7	2030	Monday   	1
20300716	16	7	2030	Tuesday  	1
20300717	17	7	2030	Wednesday	1
20300718	18	7	2030	Thursday 	1
20300719	19	7	2030	Friday   	1
20300720	20	7	2030	Saturday 	0
20300721	21	7	2030	Sunday   	0
20300722	22	7	2030	Monday   	1
20300723	23	7	2030	Tuesday  	1
20300724	24	7	2030	Wednesday	1
20300725	25	7	2030	Thursday 	1
20300726	26	7	2030	Friday   	1
20300727	27	7	2030	Saturday 	0
20300728	28	7	2030	Sunday   	0
20300729	29	7	2030	Monday   	1
20300730	30	7	2030	Tuesday  	1
20300731	31	7	2030	Wednesday	1
20300801	1	8	2030	Thursday 	1
20300802	2	8	2030	Friday   	1
20300803	3	8	2030	Saturday 	0
20300804	4	8	2030	Sunday   	0
20300805	5	8	2030	Monday   	1
20300806	6	8	2030	Tuesday  	1
20300807	7	8	2030	Wednesday	1
20300808	8	8	2030	Thursday 	1
20300809	9	8	2030	Friday   	1
20300810	10	8	2030	Saturday 	0
20300811	11	8	2030	Sunday   	0
20300812	12	8	2030	Monday   	1
20300813	13	8	2030	Tuesday  	1
20300814	14	8	2030	Wednesday	1
20300815	15	8	2030	Thursday 	1
20300816	16	8	2030	Friday   	1
20300817	17	8	2030	Saturday 	0
20300818	18	8	2030	Sunday   	0
20300819	19	8	2030	Monday   	1
20300820	20	8	2030	Tuesday  	1
20300821	21	8	2030	Wednesday	1
20300822	22	8	2030	Thursday 	1
20300823	23	8	2030	Friday   	1
20300824	24	8	2030	Saturday 	0
20300825	25	8	2030	Sunday   	0
20300826	26	8	2030	Monday   	1
20300827	27	8	2030	Tuesday  	1
20300828	28	8	2030	Wednesday	1
20300829	29	8	2030	Thursday 	1
20300830	30	8	2030	Friday   	1
20300831	31	8	2030	Saturday 	0
20300901	1	9	2030	Sunday   	0
20300902	2	9	2030	Monday   	1
20300903	3	9	2030	Tuesday  	1
20300904	4	9	2030	Wednesday	1
20300905	5	9	2030	Thursday 	1
20300906	6	9	2030	Friday   	1
20300907	7	9	2030	Saturday 	0
20300908	8	9	2030	Sunday   	0
20300909	9	9	2030	Monday   	1
20300910	10	9	2030	Tuesday  	1
20300911	11	9	2030	Wednesday	1
20300912	12	9	2030	Thursday 	1
20300913	13	9	2030	Friday   	1
20300914	14	9	2030	Saturday 	0
20300915	15	9	2030	Sunday   	0
20300916	16	9	2030	Monday   	1
20300917	17	9	2030	Tuesday  	1
20300918	18	9	2030	Wednesday	1
20300919	19	9	2030	Thursday 	1
20300920	20	9	2030	Friday   	1
20300921	21	9	2030	Saturday 	0
20300922	22	9	2030	Sunday   	0
20300923	23	9	2030	Monday   	1
20300924	24	9	2030	Tuesday  	1
20300925	25	9	2030	Wednesday	1
20300926	26	9	2030	Thursday 	1
20300927	27	9	2030	Friday   	1
20300928	28	9	2030	Saturday 	0
20300929	29	9	2030	Sunday   	0
20300930	30	9	2030	Monday   	1
20301001	1	10	2030	Tuesday  	1
20301002	2	10	2030	Wednesday	1
20301003	3	10	2030	Thursday 	1
20301004	4	10	2030	Friday   	1
20301005	5	10	2030	Saturday 	0
20301006	6	10	2030	Sunday   	0
20301007	7	10	2030	Monday   	1
20301008	8	10	2030	Tuesday  	1
20301009	9	10	2030	Wednesday	1
20301010	10	10	2030	Thursday 	1
20301011	11	10	2030	Friday   	1
20301012	12	10	2030	Saturday 	0
20301013	13	10	2030	Sunday   	0
20301014	14	10	2030	Monday   	1
20301015	15	10	2030	Tuesday  	1
20301016	16	10	2030	Wednesday	1
20301017	17	10	2030	Thursday 	1
20301018	18	10	2030	Friday   	1
20301019	19	10	2030	Saturday 	0
20301020	20	10	2030	Sunday   	0
20301021	21	10	2030	Monday   	1
20301022	22	10	2030	Tuesday  	1
20301023	23	10	2030	Wednesday	1
20301024	24	10	2030	Thursday 	1
20301025	25	10	2030	Friday   	1
20301026	26	10	2030	Saturday 	0
20301027	27	10	2030	Sunday   	0
20301028	28	10	2030	Monday   	1
20301029	29	10	2030	Tuesday  	1
20301030	30	10	2030	Wednesday	1
20301031	31	10	2030	Thursday 	1
20301101	1	11	2030	Friday   	1
20301102	2	11	2030	Saturday 	0
20301103	3	11	2030	Sunday   	0
20301104	4	11	2030	Monday   	1
20301105	5	11	2030	Tuesday  	1
20301106	6	11	2030	Wednesday	1
20301107	7	11	2030	Thursday 	1
20301108	8	11	2030	Friday   	1
20301109	9	11	2030	Saturday 	0
20301110	10	11	2030	Sunday   	0
20301111	11	11	2030	Monday   	1
20301112	12	11	2030	Tuesday  	1
20301113	13	11	2030	Wednesday	1
20301114	14	11	2030	Thursday 	1
20301115	15	11	2030	Friday   	1
20301116	16	11	2030	Saturday 	0
20301117	17	11	2030	Sunday   	0
20301118	18	11	2030	Monday   	1
20301119	19	11	2030	Tuesday  	1
20301120	20	11	2030	Wednesday	1
20301121	21	11	2030	Thursday 	1
20301122	22	11	2030	Friday   	1
20301123	23	11	2030	Saturday 	0
20301124	24	11	2030	Sunday   	0
20301125	25	11	2030	Monday   	1
20301126	26	11	2030	Tuesday  	1
20301127	27	11	2030	Wednesday	1
20301128	28	11	2030	Thursday 	1
20301129	29	11	2030	Friday   	1
20301130	30	11	2030	Saturday 	0
20301201	1	12	2030	Sunday   	0
20301202	2	12	2030	Monday   	1
20301203	3	12	2030	Tuesday  	1
20301204	4	12	2030	Wednesday	1
20301205	5	12	2030	Thursday 	1
20301206	6	12	2030	Friday   	1
20301207	7	12	2030	Saturday 	0
20301208	8	12	2030	Sunday   	0
20301209	9	12	2030	Monday   	1
20301210	10	12	2030	Tuesday  	1
20301211	11	12	2030	Wednesday	1
20301212	12	12	2030	Thursday 	1
20301213	13	12	2030	Friday   	1
20301214	14	12	2030	Saturday 	0
20301215	15	12	2030	Sunday   	0
20301216	16	12	2030	Monday   	1
20301217	17	12	2030	Tuesday  	1
20301218	18	12	2030	Wednesday	1
20301219	19	12	2030	Thursday 	1
20301220	20	12	2030	Friday   	1
20301221	21	12	2030	Saturday 	0
20301222	22	12	2030	Sunday   	0
20301223	23	12	2030	Monday   	1
20301224	24	12	2030	Tuesday  	1
20301225	25	12	2030	Wednesday	1
20301226	26	12	2030	Thursday 	1
20301227	27	12	2030	Friday   	1
20301228	28	12	2030	Saturday 	0
20301229	29	12	2030	Sunday   	0
20301230	30	12	2030	Monday   	1
20301231	31	12	2030	Tuesday  	1
\.


--
-- Data for Name: dim_loja; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dim_loja (chave_loja, numero_filial, categoria, endereco, cidade, estado) FROM stdin;
1	216	mega	Avenida Rebouças	São Paulo	SP
2	214	hiper	Avenida Paulista	São Paulo	SP
\.


--
-- Data for Name: dim_produto; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dim_produto (chave_produto, nome, categoria, preco) FROM stdin;
1	Computador	Informática	2300
2	Impressora	Informática	400
3	Mouse	Informática	50
4	Celular	Eletrônicos	1200
5	Tablet	Eletrônicos	800
6	Smart	Eletrônicos	2200
7	TV	Moveis	350
8	Cadeira de escritório	Moveis	450
9	Mesa de escritório	Moveis	600
10	Armario	Eletrodomésticos	800
11	Fogão	Eletrodomésticos	1200
12	Geladeira	Eletrodomésticos	400
13	Microondas	Eletrodomésticos	250
14	Aspirador de pó	Eletrodomésticos	100
15	Batedeira	Eletrodomésticos	80
16	Ferro de passar 	Utensílios	20
17	Faca	Utensílios	10
18	Colher	Utensílios	15
19	Garfo	Utensílios	5
20	Prato	Utensílios	8
21	Xícara	Utensílios	30
22	Livro	Livros	2
23	Caneta	Material de escritório	1
24	Lápis	Material de escritório	1
25	Borracha	Material de escritório	5
26	Caderno	Material de escritório	15
27	Agenda	Material de escritório	30
28	Mochila	Acessórios	20
29	Carteira	Acessórios	5
30	Chaveiro	Decoração	10
\.


--
-- Data for Name: dim_vendedor; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dim_vendedor (chave_vendedor, nome, cargo, departamento, data_admissao, endereco, tem_filhos, turno) FROM stdin;
1	Maria da Silva	vendedor	vendas	2021-01-01	Rua das Flores	Sim	Manhã
2	João Santos	vendedor	vendas	2020-05-12	Avenida Paulista	Não	Tarde
3	Ana Oliveira	vendedor	vendas	2019-07-21	Rua das Palmeiras	Não	Manhã
4	Pedro Costa	vendedor	vendas	2018-09-30	Avenida Brasil	Não	Tarde
5	Juliana Souza	vendedor	vendas	2021-01-11	Rua dos Pássaros	Sim	Manhã
6	Carlos Rodrigues	vendedor	vendas	2020-06-19	Rua das Orquídeas	Não	Tarde
7	Marcia Almeida	vendedor	vendas	2019-08-02	Avenida Rebouças	Não	Manhã
8	Luiza Fernandes	vendedor	vendas	2018-10-15	Rua dos Jardins	Não	Manhã
9	Bruno Perez	gerente	vendas	2021-01-23	Avenida Nove de Julho	Não	Manhã
10	Beatriz Garcia	gerente	vendas	2020-07-11	Rua das Rosas	Não	Tarde
11	Antonio Smith	gerente	vendas	2019-09-04	Avenida das Américas	Sim	Tarde
12	Sofia Williams	vendedor	vendas	2018-11-08	Rua dos Coqueiros	Sim	Manhã
13	Gabriel Jones	vendedor	vendas	2021-01-30	Avenida Europa	Não	Tarde
14	Juliana Brown	vendedor	vendas	2020-08-20	Rua das Aves	Não	Manhã
15	Lucas Taylor	vendedor	vendas	2019-10-10	Avenida Pacaembu	Não	Tarde
16	Ana Davis	vendedor	vendas	2018-12-01	Rua dos Bicicletas	Não	Tarde
17	Ricardo Rodriguez	vendedor	vendas	2021-02-07	Avenida Ibirapuera	Sim	Tarde
18	Beatriz Martin	vendedor	vendas	2020-09-15	Rua dos Passarinhos	Não	Tarde
19	Gabriel Anderson	vendedor	vendas	2019-11-03	Avenida Interlagos	Não	Tarde
20	Maria Thompson	vendedor	vendas	2018-12-25	Rua das Abelhas	Sim	Manhã
\.


--
-- Data for Name: fato_vendas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.fato_vendas (chave_cliente, chave_produto, chave_data, chave_loja, chave_vendedor, valor_venda, chave_vendas) FROM stdin;
16	1	20230701	1	10	2300	1
12	6	20241112	1	20	2200	2
17	26	20241221	1	15	15	3
14	26	20230128	1	11	15	4
12	21	20231111	1	14	30	5
10	18	20240122	2	12	15	6
9	17	20240409	2	1	10	7
17	3	20231215	2	19	50	8
5	16	20231105	1	5	20	9
14	26	20240416	1	18	15	10
3	16	20231128	1	18	20	11
13	18	20240613	1	13	15	12
11	21	20230925	2	20	30	13
16	10	20231201	2	11	800	14
11	12	20241124	2	5	400	15
19	2	20231207	2	15	400	16
2	23	20231209	1	20	1	17
16	9	20240928	1	3	600	18
14	21	20230902	2	17	30	19
13	29	20230216	2	15	5	20
18	11	20240315	2	14	1200	21
4	29	20231025	1	13	5	22
1	14	20230211	1	11	100	23
2	22	20240406	2	8	2	24
7	10	20230908	1	20	800	25
18	21	20240421	2	2	30	26
13	17	20241003	1	16	10	27
8	29	20241223	1	14	5	28
10	8	20240712	1	3	450	29
10	18	20241110	1	20	15	30
7	28	20230811	1	6	20	31
3	16	20230209	1	7	20	32
14	1	20241202	1	17	2300	33
20	5	20231120	2	8	800	34
15	30	20230326	1	9	10	35
9	24	20240528	2	3	0.5	36
2	4	20230722	1	5	1200	37
7	6	20240316	1	11	2200	38
9	16	20231020	1	15	20	39
17	11	20231107	1	9	1200	40
7	1	20241215	1	19	2300	41
12	16	20230725	2	4	20	42
3	16	20230712	1	9	20	43
20	17	20240126	2	18	10	44
9	2	20240326	2	10	400	45
20	12	20241011	1	18	400	46
8	12	20230809	1	6	400	47
12	6	20230316	1	10	2200	48
17	29	20230806	1	13	5	49
19	2	20241102	1	10	400	50
6	20	20231001	2	4	8	51
19	24	20230905	1	12	0.5	52
7	23	20241024	2	15	1	53
17	9	20241121	1	8	600	54
9	17	20231214	2	9	10	55
20	15	20230423	2	11	80	56
1	12	20230913	2	4	400	57
5	23	20231122	1	18	1	58
2	25	20241111	2	1	5	59
11	16	20230728	1	2	20	60
6	29	20240118	2	5	5	61
3	12	20231103	2	4	400	62
11	13	20240718	2	5	250	63
17	9	20230811	1	6	600	64
18	12	20241102	1	3	400	65
1	20	20231210	2	4	8	66
10	17	20240204	2	20	10	67
3	24	20231017	1	11	0.5	68
3	25	20240322	1	11	5	69
19	7	20231213	1	18	350	70
6	25	20240112	2	7	5	71
14	23	20230220	2	8	1	72
14	3	20230625	2	7	50	73
8	10	20230520	2	4	800	74
4	16	20230110	2	8	20	75
1	8	20240204	1	18	450	76
3	19	20231216	2	19	5	77
7	1	20240224	2	11	2300	78
2	28	20230923	1	8	20	79
20	2	20240110	2	2	400	80
4	26	20240321	2	19	15	81
16	8	20231007	1	17	450	82
19	26	20230502	1	15	15	83
17	5	20230728	2	11	800	84
18	12	20230708	1	15	400	85
4	23	20231109	2	2	1	86
13	22	20231005	2	20	2	87
20	21	20230808	1	11	30	88
18	5	20240921	1	4	800	89
15	30	20230128	2	2	10	90
13	24	20231021	1	9	0.5	91
4	5	20240608	1	1	800	92
20	16	20240701	1	19	20	93
15	9	20241112	1	19	600	94
6	6	20240606	1	7	2200	95
8	9	20240804	1	4	600	96
16	14	20240606	1	10	100	97
9	9	20230314	2	5	600	98
11	13	20230706	1	10	250	99
9	2	20240801	2	6	400	100
\.


--
-- Data for Name: mini_dim; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.mini_dim (id_mini_dim, nome, email, telefone, endereco, data_cadastro, id_cliente_erp, sk_cliente, data_inicio, data_fim) FROM stdin;
1	Maria da Silva	mariazinha123@gmail.com	11911111111	Rua das Flores	2021-01-01	21	1	2026-07-03	2026-07-04
2	Maria da Silva	mariazinha123@gmail.com	11911111111	Rua das Plantas	2021-01-01	21	1	2026-07-03	2026-07-04
\.


--
-- Name: dim_cliente_chave_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dim_cliente_chave_cliente_seq', 24, true);


--
-- Name: dim_loja_chave_loja_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dim_loja_chave_loja_seq', 2, true);


--
-- Name: dim_produto_chave_produto_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dim_produto_chave_produto_seq', 30, true);


--
-- Name: dim_vendedor_chave_vendedor_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dim_vendedor_chave_vendedor_seq', 20, true);


--
-- Name: fato_vendas_chave_vendas_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.fato_vendas_chave_vendas_seq', 100, true);


--
-- Name: dim_cliente dim_cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_cliente
    ADD CONSTRAINT dim_cliente_pkey PRIMARY KEY (sk_cliente);


--
-- Name: dim_data dim_data_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_data
    ADD CONSTRAINT dim_data_pkey PRIMARY KEY (chave_data);


--
-- Name: dim_loja dim_loja_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_loja
    ADD CONSTRAINT dim_loja_pkey PRIMARY KEY (chave_loja);


--
-- Name: dim_produto dim_produto_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_produto
    ADD CONSTRAINT dim_produto_pkey PRIMARY KEY (chave_produto);


--
-- Name: dim_vendedor dim_vendedor_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_vendedor
    ADD CONSTRAINT dim_vendedor_pkey PRIMARY KEY (chave_vendedor);


--
-- Name: fato_vendas fato_vendas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_pkey PRIMARY KEY (chave_vendas);


--
-- Name: fato_vendas fato_vendas_chave_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_chave_cliente_fkey FOREIGN KEY (chave_cliente) REFERENCES public.dim_cliente(sk_cliente);


--
-- Name: fato_vendas fato_vendas_chave_data_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_chave_data_fkey FOREIGN KEY (chave_data) REFERENCES public.dim_data(chave_data);


--
-- Name: fato_vendas fato_vendas_chave_loja_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_chave_loja_fkey FOREIGN KEY (chave_loja) REFERENCES public.dim_loja(chave_loja);


--
-- Name: fato_vendas fato_vendas_chave_produto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_chave_produto_fkey FOREIGN KEY (chave_produto) REFERENCES public.dim_produto(chave_produto);


--
-- Name: fato_vendas fato_vendas_chave_vendedor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fato_vendas
    ADD CONSTRAINT fato_vendas_chave_vendedor_fkey FOREIGN KEY (chave_vendedor) REFERENCES public.dim_vendedor(chave_vendedor);


--
-- Name: mini_dim fk_mini_dim_cliente; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mini_dim
    ADD CONSTRAINT fk_mini_dim_cliente FOREIGN KEY (sk_cliente) REFERENCES public.dim_cliente(sk_cliente);


--
-- PostgreSQL database dump complete
--

\unrestrict kWjg5DXrCRxgfcSGrrnWe5tMQX2VAXFQAMjTNgBAL5oQj898RTOMgx2WdksHQjA

