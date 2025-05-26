--
-- PostgreSQL database dump
--

-- Dumped from database version 16.4 (Debian 16.4-1.pgdg120+2)
-- Dumped by pg_dump version 16.4 (Debian 16.4-1.pgdg120+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: barcarena_sustentavel; Type: SCHEMA; Schema: -; Owner: barcarena_sustentavel
--

CREATE SCHEMA barcarena_sustentavel;


ALTER SCHEMA barcarena_sustentavel OWNER TO barcarena_sustentavel;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Anexo; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."Anexo" (
    path text NOT NULL,
    id integer NOT NULL,
    "fkDimensao_id" integer,
    "fkKml_id" integer,
    "fkIndicador_id" integer,
    "fkContribuicao_id" integer,
    "tipoGrafico" character varying,
    "descricaoGrafico" character varying,
    "tituloGrafico" character varying
);


ALTER TABLE barcarena_sustentavel."Anexo" OWNER TO barcarena_sustentavel;

--
-- Name: Anexo_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."Anexo_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."Anexo_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: Anexo_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."Anexo_id_seq" OWNED BY barcarena_sustentavel."Anexo".id;


--
-- Name: Contribuicao; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."Contribuicao" (
    id integer NOT NULL,
    nome text,
    email text,
    telefone text,
    comentario text NOT NULL,
    "fkDimensao_id" integer NOT NULL,
    path character varying
);


ALTER TABLE barcarena_sustentavel."Contribuicao" OWNER TO barcarena_sustentavel;

--
-- Name: Contribuicao_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."Contribuicao_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."Contribuicao_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: Contribuicao_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."Contribuicao_id_seq" OWNED BY barcarena_sustentavel."Contribuicao".id;


--
-- Name: Dimensao; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."Dimensao" (
    nome text NOT NULL,
    id integer NOT NULL,
    descricao text
);


ALTER TABLE barcarena_sustentavel."Dimensao" OWNER TO barcarena_sustentavel;

--
-- Name: Dimensao_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."Dimensao_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."Dimensao_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: Dimensao_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."Dimensao_id_seq" OWNED BY barcarena_sustentavel."Dimensao".id;


--
-- Name: Indicador; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."Indicador" (
    "fkDimensao_id" integer NOT NULL,
    id integer NOT NULL,
    nome text NOT NULL
);


ALTER TABLE barcarena_sustentavel."Indicador" OWNER TO barcarena_sustentavel;

--
-- Name: Indicador_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."Indicador_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."Indicador_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: Indicador_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."Indicador_id_seq" OWNED BY barcarena_sustentavel."Indicador".id;


--
-- Name: KML; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."KML" (
    id integer NOT NULL,
    name text NOT NULL,
    "fkDimensao_id" integer NOT NULL
);


ALTER TABLE barcarena_sustentavel."KML" OWNER TO barcarena_sustentavel;

--
-- Name: KML_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."KML_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."KML_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: KML_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."KML_id_seq" OWNED BY barcarena_sustentavel."KML".id;


--
-- Name: Referencias; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel."Referencias" (
    id integer NOT NULL,
    nome text NOT NULL,
    link text,
    "fkDimensao_id" integer NOT NULL
);


ALTER TABLE barcarena_sustentavel."Referencias" OWNER TO barcarena_sustentavel;

--
-- Name: Referencias_id_seq; Type: SEQUENCE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE SEQUENCE barcarena_sustentavel."Referencias_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE barcarena_sustentavel."Referencias_id_seq" OWNER TO barcarena_sustentavel;

--
-- Name: Referencias_id_seq; Type: SEQUENCE OWNED BY; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER SEQUENCE barcarena_sustentavel."Referencias_id_seq" OWNED BY barcarena_sustentavel."Referencias".id;


--
-- Name: alembic_version; Type: TABLE; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE TABLE barcarena_sustentavel.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE barcarena_sustentavel.alembic_version OWNER TO barcarena_sustentavel;

--
-- Name: Anexo id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Anexo" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."Anexo_id_seq"'::regclass);


--
-- Name: Contribuicao id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Contribuicao" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."Contribuicao_id_seq"'::regclass);


--
-- Name: Dimensao id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Dimensao" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."Dimensao_id_seq"'::regclass);


--
-- Name: Indicador id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Indicador" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."Indicador_id_seq"'::regclass);


--
-- Name: KML id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."KML" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."KML_id_seq"'::regclass);


--
-- Name: Referencias id; Type: DEFAULT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Referencias" ALTER COLUMN id SET DEFAULT nextval('barcarena_sustentavel."Referencias_id_seq"'::regclass);


--
-- Data for Name: Anexo; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."Anexo" (path, id, "fkDimensao_id", "fkKml_id", "fkIndicador_id", "fkContribuicao_id", "tipoGrafico", "descricaoGrafico", "tituloGrafico") FROM stdin;
Conectividade/Cobertura 5G/dimensão-conectividade_IBC_-_Cobertura_4G5G.csv	9	78	\N	149	\N	column	Grafico demonstrando as coberturas 4G e 5G	Coberturas 4G e 5G
Conectividade/Cobertura 5G/dimensão-conectividade_IBC_-_Cobertura_5G.csv	10	78	\N	149	\N	column	Gráfico mostrando a cobertura 5G 	Cobertura 5G
Conectividade/Coberturas 2G/dimensão-conectividade_IBC_-_Cobertura_2G.csv	11	78	\N	150	\N	column	Gráfico mostrando as coberturas de rede 2G	Coberturas 2G
Conectividade/TV por assinatura de 2019 a 2023/dimensão_conectividade_preview_-_TV_assinatura_2019_2023.csv	12	78	\N	151	\N	line	Demonstração da TV por assinatura entre 2019 e 2024	Acesso à TV por assinatura entre 2019 e 2024
Conectividade/Cobertura 3G/dimensão-conectividade_IBC_-_Cobertura_3G.csv	13	78	\N	152	\N	column	Gráfico mostrando a cobertura entre 2019 e 2024 de conexão 3G	Cobertura de conexão 3G
Conectividade/Conectividade IBC/dimensão-conectividade_IBC_-_IBC-2023.csv	14	78	\N	153	\N	bar	Gráfico com comparações entre os IBCs de Barcarena, Canaã dos Carajás, Parauapebas e Belém entre 2021 e 2023	Comparação entre os IBC de Barcarena, Canaã dos Carajás, Parauapebas e Belém entre 2021 e 2023
Conectividade/Conectividade IBC/dimensão-conectividade_IBC_-_IBC-2021.csv	15	78	\N	153	\N	bar	 Gráfico com comparações entre os IBCs de Barcarena, Canaã dos Carajás, Parauapebas e Belém entre 2021 	 Gráfico com comparações entre os IBCs de Barcarena, Canaã dos Carajás, Parauapebas e Belém entre 2021
Conectividade/Conectividade IBC/dimensão-conectividade_IBC_-_IBC-2022.csv	16	78	\N	153	\N	bar	 Gráfico com comparações entre os IBCs de Barcarena, Canaã dos Carajás, Parauapebas e B22	 Gráfico com comparações entre os IBCs de Barcarena, Canaã do
Conectividade/Cobertura de Banda Larga por Moradores/dimensão_conectividade_preview_-_Evolução_Moradores_Cobertura.csv	17	78	\N	154	\N	line	gŕafico mostrando a cobertura entre 2021 e 2024	Cobertura total em porcentagem de moradores de 2021 a 2024
Conectividade/Banda Larga de 2019 a 2023/dimensão_conectividade_preview_-_Banda_larga_2019_2023.csv	18	78	\N	155	\N	line	Gráfico com número de acessos em Banda Larga 	Acesso à Banda Larga entre 2019 e 2023
Conectividade/Telefonia/dimensão_conectividade_preview_-_Telefonia_fixa_2019_2023.csv	19	78	\N	156	\N	line	Gráfico comparando a tv por assinatura entre 2019 e 2023	Acesso às Telefonias Móvel e Fix entre 2019 e 2023
Conectividade/Telefonia/dimensão_conectividade_preview_-_Telefonia_movel_2019_2023.csv	20	78	\N	156	\N	line	Grafico comparando a Telefonia Móvel por assinatura entre 2019 e 2023	Acesso às Telefonias Móvel e Fixa entre 2019 e 2023
Ordenamento Territorial/Tipos de Domicílios/Graficos_tipos_de_domicilios_2010_-_Planilha1csv.csv	21	79	\N	157	\N	bar	Gráfico mostrando tipos de domicilios desde 2010	Tipos de Domicílios 2010
Ordenamento Territorial/Domicilios conforme espécie/moradia_-_DOMICILIOS_CONFORME_ESPECIE.csv	22	79	\N	158	\N	column	Gráfico comparando os domicilios conforme espécie em 2022	Domicílios Conforme espécie em 2022
Educação/Comparaçã matriculas/educação-Refatorado - 1.2-matr. Brasil.csv	23	80	\N	159	\N	bar	Comparação de matrículas no Brasil, Pará e Barcarena entre 2019 e 2023	Total entre Brasil, Pará e Barcarena entre 2019 e 2023
Educação/Comparaçã matriculas/educação-Refatorado - 1.4-matr. Barcarena.csv	24	80	\N	159	\N	Comparação de matrículas no Brasil, Pará e Ba	Grafico com as matriculas Totais Urbanas e Rurais de Barcarena	Barcarena Total, Rural e Urbana entre 2019 e 2023
Educação/Comparaçã matriculas/educação-Refatorado - 1.5-relação de matriculas.csv	25	80	\N	159	\N	bar	Comparação Brasil, Pará e Barcarena entre 2019 e 2023	Matrículas Brasil, Pará e Barcarena entre 2019 e 2023
Educação/Comparaçã matriculas/educação-Refatorado - 1.3-matr. Pará.csv	26	80	\N	159	\N	bar	Comparação de matriculas no Pará 	Matrícular Pará, Total, Urbana e Rural entre 2019 e 2023
Educação/Aprendizado Matriculas/matriculas_aprendizado_-_matriculas_GSVpflV.csv	27	80	\N	160	\N	line	Total de matrículas entre 2019 e 2023 no meio Rural, Urbano e Total	Total de matriculas entre 2019 e 2023
Educação/Comparação IDEB Pará anos iniciais e anos finais/educação-Refatorado - 2.IDEB Pará anos iniciais.csv	28	80	\N	161	\N	IDEB Pará nos anos iniciais	Gráfico mostrando o IDEB do Pará nos anos iniciais	IDEB Pará Anos Iniciais e Anos finais
Educação/Comparação IDEB Pará anos iniciais e anos finais/educação-Refatorado - 2.IDEB Pará anos finais.csv	29	80	\N	161	\N	line	Gráfico comparando IDEB do pará nos anos finais	Comparação IDEB do Pará anos finais
Educação/Distorção idade série/Distorção_idade-_série_-_Total_2023-2013_cjDV1M8.csv	30	80	\N	162	\N	line	Gráfico comparando idade série em Barcarena, nos anos de 2019 a 2023	Comparação idade e série entre 2019 e 2023 em Barcarena
Educação/Comparação IDEB Brasil/educação-Refatorado - 2.IDEB Brasil.csv	31	80	\N	163	\N	line	Gráfico Comparando Educação no índice IDEB de Barcarena	Comparação IDEB Brasil entre 2005 e 2023
Educação/Comparação IDEB de Barcarena/educação-Refatorado_-_2.IDEB_Barcarena_Ensino_médio.csv	32	80	\N	164	\N	line	Gráfico comparando o IDEB de Barcarena no Ensino Médio	Comparação Barcarena Ensino Médio
Educação/Comparação IDEB de Barcarena/educação-Refatorado_-_2.IDEB_Barcarena_anos_finais.csv	33	80	\N	164	\N	line	Gráfico Mostrando o IDEB de Barcarena nos anos finais	IDEB Barcarena Anos Finais
Educação/Comparação IDEB de Barcarena/educação-Refatorado_-_2.IDEB_Barcarena_anos_iniciais.csv	34	80	\N	164	\N	line	Gráfico comparando o IDEB de Barcarena nos anos iniciais	Comparação IDEB Barcarena anos iniciais
Educação/Comparação IDEB de Barcarena/educação-Refatorado - 2.IDEB Pará Ensino médio.csv	35	80	\N	164	\N	line	IDEB Barcarena Pará Ensino Médio	IDEB Barcarena Pará Ensino Médio
Educação/Comparação IDEB de Barcarena/Comparação_IDEB_BRASIL-PA-_BARCARENA_-_Planilha1.csv	36	80	\N	164	\N	line	Gráfico Comparando o IDEB de Brasil, Pará e Barcarena	Comparação do IDEB Brasil, Pará e Barcarena
Meio Ambiente/Perda total de água/Tabelão_-_Água_-_Perda_Total__.csv	37	81	\N	165	\N	line	Gráfico mostrando a perda total de água em Barcarena	Perda Total de Água
Meio Ambiente/Abastecimento de água/Abastecimento_de_Água_5Pe8vNR_3p3c53X.csv	38	81	\N	166	\N	line	Representação do Abastecimento Total de Água em Barcarena	Abastecimento Total de Água entre os anos de 2010 e 2017
Meio Ambiente/Serviço de esgoto prestado/Prestado_de_Serviço_de_Esgotos_-_Tratamento_de_Esgoto_8FmDvc0.csv	39	81	\N	167	\N	column	Registro da população absoluta de Barcarena que foi atendida pelo tratamento de esgoto entre os anos de 2019 e 2021	Tratamento de Esgoto nos anos de 2019, 2020 e 2021
Meio Ambiente/Economias Hidrometradas/Tabelão_-_Água_-_Economias_Hidrometradas.csv	40	81	\N	168	\N	line	Economias hidrometradas referem-se a propriedades ou unidades que possuem hidrômetros instalados para medir o consumo de água individualmente	Volume total Economizado
Meio Ambiente/Volume Total Produzido/Tabelão_-_Água_-_Volume_Total_Produzido.csv	41	81	\N	169	\N	line	Refere-se ao volume total de água para consumo ou seja captada e tratada	Volume total
Meio Ambiente/Economias Totais/Tabelão_-_Água_-_Economias_Totais.csv	42	81	\N	170	\N	line	Registro do o quanto de água foi economizado de maneira racional entre os anos de 2014 e 2022	Economias totais entre 2014 e 2022
Meio Ambiente/Volume faturado/Tabelão_-_Água_-_Volume_Faturado.csv	43	81	\N	171	\N	line	O volume faturado corresponde à quantidade de água registrada por hidrômetros e efetivamente cobrada dos consumidores	Volume Faturado
Segurança/Ocorrências por distrito/Planilha_dados_barcarena.xlsx_-_Ocorrência_por_distrito_9IBnQ7Z.csv	44	84	\N	172	\N	line	Registro de Ocorrências por distrito entre 2017 e 2021	Ocorrências por distrito entre 2017 e 2021
Segurança/Ocorrências relatadas/Planilha_dados_barcarena.xlsx_-_ocorrencias_relatadas.csv	45	84	\N	173	\N	column	Ocorrências registradas por registro	Número de ocorrências registradas por distrito em 2022
Emprego/Número de Empregados RSC, RSI, RSS/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - RSC.csv	46	86	\N	175	\N	column	Dados sobre número de empregados representados nos gráficos	Dado sobre o Empregados Totais em Barcarena
Emprego/Número de Empregados RSC, RSI, RSS/BARCARENA-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-final_-_RSI_qT10mxj.csv	47	86	\N	175	\N	column	Gráfico representando número de empregado RSI	Número de empregadoss RSI
Emprego/Número de Empregados RSC, RSI, RSS/BARCARENA-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-final_-_RSS_FXJ36s7.csv	48	86	\N	175	\N	column	Gráfico representando dados sobre empregado RS	Número de Empregado RSS
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DEFE-M.csv	49	86	\N	176	\N	column	Gráfico representando número de empregado DEFE macsculino	Número de Empregados DEFE Masculino
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DETR-M.csv	50	86	\N	176	\N	column	Gráfico representando número de empregados DETR masculino	Número de Empregados DETR Masculino
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DETR-F.csv	51	86	\N	176	\N	column	Gráfico representando número de empregados DETR Feminino	Número de empregados DETR-F
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DEGI-F.csv	52	86	\N	176	\N	column	Gráfico representando número de empregados DEGI Feminino	Número de empregados DEGI Feminino
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DEGI-M.csv	53	86	\N	176	\N	column	Gráfico representando número de empregados DEGI Masculino	Número de empregados DEGI Masculino
Emprego/Número de Empregados Defe, Degi, Detr/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DEFE-F.csv	54	86	\N	176	\N	column	Gráfico representando número de empregados DEFE Feminino	Número de empregados DEFE Feminino
Emprego/Pib per Capita e Preços correntes/Dados_barcarena_-_Pib_per_capita.csv	55	86	\N	177	\N	line	O PIB per capita é um indicador econômico que mede a média da produção econômica de um país	Pib Per Capita entre 2010 e 2021
Emprego/Pib per Capita e Preços correntes/Dados_barcarena_-_pib_a_preços_correntes.csv	56	86	\N	177	\N	line	O PIB a preço corrente é o valor total de bens e serviços produzidos em um país ou região	PIB a preço recorrente entre 2010 e 2021
Emprego/Número de Empregados RMB, RSADM, RSA/BARCARENA-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-final_-_RMB_IwmmrwT.csv	57	86	\N	178	\N	column	Gráfico representando número de empregados RMB final 	Número de empregados RMB final
Emprego/Número de Empregados RMB, RSADM, RSA/BARCARENA-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-final_-_RSADM_FGY3lFJ.csv	58	86	\N	178	\N	column	Gráfico representando número de empregados final RSADM	Número de empregados final RSADM
Emprego/Número de Empregados RMB, RSADM, RSA/BARCARENA-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-final_-_RSA_kech5ZN.csv	59	86	\N	178	\N	column	Gráfico representando número de empregados final RSA	Número de empregados RSA
Emprego/Número de Empregados ESI, ESS, ETB/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ETB.csv	60	86	\N	179	\N	column	Gráfico representando número de empregados final ETB	Número de empregados final ETB
Emprego/Número de Empregados ESI, ESS, ETB/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ESS.csv	61	86	\N	179	\N	column	Gráfico representando número de empregados final ESS	Número de empregados final ESSS
Emprego/Número de Empregados ESI, ESS, ETB/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ESI.csv	62	86	\N	179	\N	column	Gráfico represetando o número de empregados final	Número de empregados final ESI
Emprego/Número de Empregados ESA, ESADM, ESC/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ESADM.csv	63	86	\N	180	\N	column	Gráfico com dados sobre Número de empregados ESA, ESADM e ESC	Número de empregados ESA, ESADM e ESC
Emprego/Número de Empregados ESA, ESADM, ESC/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ESA.csv	64	86	\N	180	\N	column	Dados sobre empregados ESA	Empregados ESA Barcarena
Emprego/Número de Empregados ESA, ESADM, ESC/BARCARENA- DADOS SOBRE NÚMERO DE EMPREGADOS-final - ESC.csv	65	86	\N	180	\N	column	Dados sobre empregados ESC	Empregados ESC Barcarena
Emprego/Número de Empregados DTD/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DTD-F.csv	66	86	\N	181	\N	column	Dados sobre empregados DTD Feminino	Número de empregados DTD Feminino
Emprego/Número de Empregados DTD/AJUSTADO-_DADOS_SOBRE_NÚMERO_DE_EMPREGADOS-_BARCARENA.xlsx_-_DTD-M.csv	67	86	\N	181	\N	column	Gráfico com o número de empregados DTD Masculino	Número de Empregados DTD Masculino
Emprego/Valor Adicionado Bruto 2/Dados PIB- Barcarena (2).xlsx - Valor Adicionado Bruto.csv	68	86	\N	184	\N	line	Descrição sobre os valores adicionados brutos	Comparação dos valores adicionados brutos entre Barcarena, Pará e Brasil
Emprego/Valor Bruto Agropecuária/Dados PIB- Barcarena (2).xlsx - VA Bruto Agropecuaria.csv	69	86	\N	185	\N	line	Descrição do Gráfico de Valor Bruto Agropecuária	Gráfico do Valor Bruto Agropecuária
Emprego/Valor Bruto Agropecuária/Dados PIB- Barcarena (2).xlsx - VA bruto Ind.csv	70	86	\N	186	\N	line	Descrição Gráfico de Valor bruto	Valor Bruto
Emprego/Valor Bruto Agropecuária/Dados PIB- Barcarena (2).xlsx - Valor Adicionado Bruto.csv	71	86	\N	186	\N	line	Descrição para o gráfico de valor bruto adicionado	Valor Bruto Adicionado
Segurança/Tipos de Crime em Barcarena nos de 2017 a 2024/TABELA BARCARENA PARA VICTOR.xlsx - Cópia de CRIMES EM DESTAQUE.csv	72	84	\N	187	\N	column	Gráfico comparando o crime de barcarena e o seu crescimento ao longo dos anos	Índice de crimes em barcarena
Segurança/Tipos de crime em Barcarena, nos de 2017 a 2024/TABELA BARCARENA PARA VICTOR.xlsx - Cópia de CRIMES EM DESTAQUE.csv	73	84	\N	188	\N	line	descrição do grafico de crime 1	Tipos de crime 1
Segurança/Tipos de crime em Barcarena, nos de 2017 a 2024/TABELA BARCARENA PARA VICTOR.xlsx - Cópia de CRIMES EM DESTAQUE.csv	74	84	\N	188	\N	column	descrição do grafico de crime 2	Tipos de crime 2
Segurança/Crimes em destaque 2/TABELA BARCARENA PARA VICTOR.xlsx - Cópia de CRIMES EM DESTAQUE.csv	75	84	\N	0	\N	line	Descrição do grafico de crimes em destaque	Crime em destaque 2
Segurança/Matriculas em Educação no Brasil/educação_atualizada - 1.2-matr. Brasil.csv	76	84	\N	189	\N	column	grafico explicando as matriculas	grafico sobre matriculas em educação
\.


--
-- Data for Name: Contribuicao; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."Contribuicao" (id, nome, email, telefone, comentario, "fkDimensao_id", path) FROM stdin;
\.


--
-- Data for Name: Dimensao; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."Dimensao" (nome, id, descricao) FROM stdin;
Conectividade	78	
Ordenamento Territorial	79	
Educação	80	
Meio Ambiente	81	
Segurança	84	
Saúde	85	
Emprego	86	
\.


--
-- Data for Name: Indicador; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."Indicador" ("fkDimensao_id", id, nome) FROM stdin;
78	149	Cobertura 5G
78	150	Coberturas 2G
78	151	TV por assinatura de 2019 a 2023
78	152	Cobertura 3G
78	153	Conectividade IBC
78	154	Cobertura de Banda Larga por Moradores
78	155	Banda Larga de 2019 a 2023
78	156	Telefonia
79	157	Tipos de Domicílios
79	158	Domicilios conforme espécie
80	159	Comparaçã matriculas
80	160	Aprendizado Matriculas
80	161	Comparação IDEB Pará anos iniciais e anos finais
80	162	Distorção idade série
80	163	Comparação IDEB Brasil
80	164	Comparação IDEB de Barcarena
81	165	Perda total de água
81	166	Abastecimento de água
81	167	Serviço de esgoto prestado
81	168	Economias Hidrometradas
81	169	Volume Total Produzido
81	170	Economias Totais
81	171	Volume faturado
84	172	Ocorrências por distrito
84	173	Ocorrências relatadas
86	175	Número de Empregados RSC, RSI, RSS
86	176	Número de Empregados Defe, Degi, Detr
86	177	Pib per Capita e Preços correntes
86	178	Número de Empregados RMB, RSADM, RSA
86	179	Número de Empregados ESI, ESS, ETB
86	180	Número de Empregados ESA, ESADM, ESC
86	181	Número de Empregados DTD
86	182	
86	186	Valor Bruto Agropecuária
84	187	Tipos de Crime em Barcarena nos de 2017 a 2024
84	188	Tipos de crime em Barcarena, nos de 2017 a 2024
84	189	Matriculas em Educação no Brasil
\.


--
-- Data for Name: KML; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."KML" (id, name, "fkDimensao_id") FROM stdin;
\.


--
-- Data for Name: Referencias; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel."Referencias" (id, nome, link, "fkDimensao_id") FROM stdin;
\.


--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

COPY barcarena_sustentavel.alembic_version (version_num) FROM stdin;
171ac2610709
\.


--
-- Name: Anexo_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."Anexo_id_seq"', 76, true);


--
-- Name: Contribuicao_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."Contribuicao_id_seq"', 1, false);


--
-- Name: Dimensao_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."Dimensao_id_seq"', 86, true);


--
-- Name: Indicador_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."Indicador_id_seq"', 189, true);


--
-- Name: KML_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."KML_id_seq"', 1, false);


--
-- Name: Referencias_id_seq; Type: SEQUENCE SET; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

SELECT pg_catalog.setval('barcarena_sustentavel."Referencias_id_seq"', 1, false);


--
-- Name: Anexo Anexo_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Anexo"
    ADD CONSTRAINT "Anexo_pkey" PRIMARY KEY (id);


--
-- Name: Contribuicao Contribuicao_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Contribuicao"
    ADD CONSTRAINT "Contribuicao_pkey" PRIMARY KEY (id);


--
-- Name: Dimensao Dimensao_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Dimensao"
    ADD CONSTRAINT "Dimensao_pkey" PRIMARY KEY (id);


--
-- Name: Indicador Indicador_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Indicador"
    ADD CONSTRAINT "Indicador_pkey" PRIMARY KEY (id);


--
-- Name: KML KML_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."KML"
    ADD CONSTRAINT "KML_pkey" PRIMARY KEY (id);


--
-- Name: Referencias Referencias_pkey; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Referencias"
    ADD CONSTRAINT "Referencias_pkey" PRIMARY KEY (id);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: pk_dimensoes_dimensaomodel; Type: INDEX; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE UNIQUE INDEX pk_dimensoes_dimensaomodel ON barcarena_sustentavel."Dimensao" USING btree (id, nome);


--
-- Name: unq_Anexo_fkKml_id; Type: INDEX; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

CREATE UNIQUE INDEX "unq_Anexo_fkKml_id" ON barcarena_sustentavel."Anexo" USING btree ("fkKml_id");


--
-- Name: Anexo Anexo_fkContribuicao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Anexo"
    ADD CONSTRAINT "Anexo_fkContribuicao_id_fkey" FOREIGN KEY ("fkContribuicao_id") REFERENCES barcarena_sustentavel."Contribuicao"(id);


--
-- Name: Anexo Anexo_fkDimensao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Anexo"
    ADD CONSTRAINT "Anexo_fkDimensao_id_fkey" FOREIGN KEY ("fkDimensao_id") REFERENCES barcarena_sustentavel."Dimensao"(id);


--
-- Name: Anexo Anexo_fkKml_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Anexo"
    ADD CONSTRAINT "Anexo_fkKml_id_fkey" FOREIGN KEY ("fkKml_id") REFERENCES barcarena_sustentavel."KML"(id);


--
-- Name: Contribuicao Contribuicao_fkDimensao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Contribuicao"
    ADD CONSTRAINT "Contribuicao_fkDimensao_id_fkey" FOREIGN KEY ("fkDimensao_id") REFERENCES barcarena_sustentavel."Dimensao"(id);


--
-- Name: Indicador Indicador_fkDimensao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Indicador"
    ADD CONSTRAINT "Indicador_fkDimensao_id_fkey" FOREIGN KEY ("fkDimensao_id") REFERENCES barcarena_sustentavel."Dimensao"(id);


--
-- Name: KML KML_fkDimensao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."KML"
    ADD CONSTRAINT "KML_fkDimensao_id_fkey" FOREIGN KEY ("fkDimensao_id") REFERENCES barcarena_sustentavel."Dimensao"(id);


--
-- Name: Referencias Referencias_fkDimensao_id_fkey; Type: FK CONSTRAINT; Schema: barcarena_sustentavel; Owner: barcarena_sustentavel
--

ALTER TABLE ONLY barcarena_sustentavel."Referencias"
    ADD CONSTRAINT "Referencias_fkDimensao_id_fkey" FOREIGN KEY ("fkDimensao_id") REFERENCES barcarena_sustentavel."Dimensao"(id);


--
-- PostgreSQL database dump complete
--

