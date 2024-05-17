--
-- PostgreSQL database dump
--

-- Dumped from database version 16.1 (Debian 16.1-1.pgdg120+1)
-- Dumped by pg_dump version 16.1 (Debian 16.1-1.pgdg120+1)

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
-- Name: irex_forsah; Type: DATABASE; Schema: -; Owner: forsah
--

CREATE DATABASE irex_forsah WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE irex_forsah OWNER TO forsah;

\connect irex_forsah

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: accreditation_bodies; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.accreditation_bodies (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.accreditation_bodies OWNER TO forsah;

--
-- Name: available_facilities; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.available_facilities (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.available_facilities OWNER TO forsah;

--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE public.databasechangelog OWNER TO forsah;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE public.databasechangeloglock OWNER TO forsah;

--
-- Name: governorates; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.governorates (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    region_id bigint
);


ALTER TABLE public.governorates OWNER TO forsah;

--
-- Name: indicators; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.indicators (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255),
    description character varying(255)
);


ALTER TABLE public.indicators OWNER TO forsah;

--
-- Name: institutions; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.institutions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    comment character varying(255),
    responsible_user_id bigint,
    logo character varying(255),
    address character varying(255),
    other_locations character varying(255),
    focal_point_name character varying(255),
    email character varying(255),
    mobile_phone character varying(10),
    telephone character varying(9),
    year_establishment integer,
    total_surface_area double precision,
    number_programs integer,
    number_full_time_students integer,
    number_part_time_students integer,
    age_groups character varying(255),
    region_id bigint,
    governorate_id bigint,
    accreditation_body_id bigint,
    program_level_id bigint
);


ALTER TABLE public.institutions OWNER TO forsah;

--
-- Name: jhi_authority; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.jhi_authority (
    name character varying(50) NOT NULL
);


ALTER TABLE public.jhi_authority OWNER TO forsah;

--
-- Name: jhi_user; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.jhi_user (
    id bigint NOT NULL,
    login character varying(50) NOT NULL,
    password_hash character varying(60) NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(191),
    image_url character varying(256),
    activated boolean NOT NULL,
    lang_key character varying(10),
    activation_key character varying(20),
    reset_key character varying(20),
    created_by character varying(50) NOT NULL,
    created_date timestamp without time zone,
    reset_date timestamp without time zone,
    last_modified_by character varying(50),
    last_modified_date timestamp without time zone
);


ALTER TABLE public.jhi_user OWNER TO forsah;

--
-- Name: jhi_user_authority; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.jhi_user_authority (
    user_id bigint NOT NULL,
    authority_name character varying(50) NOT NULL
);


ALTER TABLE public.jhi_user_authority OWNER TO forsah;

--
-- Name: programs_level; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.programs_level (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.programs_level OWNER TO forsah;

--
-- Name: question_options; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.question_options (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255) NOT NULL,
    question_id bigint
);


ALTER TABLE public.question_options OWNER TO forsah;

--
-- Name: questions; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.questions (
    id bigint NOT NULL,
    question character varying(255) NOT NULL,
    description character varying(255),
    kobo_x_path character varying(255),
    kobo_name character varying(255),
    survey_id bigint NOT NULL,
    indicator_id bigint
);


ALTER TABLE public.questions OWNER TO forsah;

--
-- Name: COLUMN questions.kobo_x_path; Type: COMMENT; Schema: public; Owner: forsah
--

COMMENT ON COLUMN public.questions.kobo_x_path IS '''koboXPath'' is the unique identifier of the question in KoboToolbox';


--
-- Name: regions; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.regions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.regions OWNER TO forsah;

--
-- Name: rel_institutions__available_facilitie; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.rel_institutions__available_facilitie (
    available_facilitie_id bigint NOT NULL,
    institutions_id bigint NOT NULL
);


ALTER TABLE public.rel_institutions__available_facilitie OWNER TO forsah;

--
-- Name: rel_institutions__training_program_economic_sector; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.rel_institutions__training_program_economic_sector (
    training_program_economic_sector_id bigint NOT NULL,
    institutions_id bigint NOT NULL
);


ALTER TABLE public.rel_institutions__training_program_economic_sector OWNER TO forsah;

--
-- Name: rel_institutions__user; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.rel_institutions__user (
    user_id bigint NOT NULL,
    institutions_id bigint NOT NULL
);


ALTER TABLE public.rel_institutions__user OWNER TO forsah;

--
-- Name: rel_surveys__institution; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.rel_surveys__institution (
    institution_id bigint NOT NULL,
    surveys_id bigint NOT NULL
);


ALTER TABLE public.rel_surveys__institution OWNER TO forsah;

--
-- Name: replies; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.replies (
    id bigint NOT NULL,
    date date NOT NULL,
    review_date date,
    review_comment character varying(255),
    survey_id bigint NOT NULL,
    review_user_id bigint,
    locator_id integer,
    submitter_user_id bigint,
    institution_id bigint,
    kobo_id_response character varying(255) DEFAULT 'default_value'::character varying NOT NULL,
    kobo_id_str_response character varying(255)
);


ALTER TABLE public.replies OWNER TO forsah;

--
-- Name: reply_attachments; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.reply_attachments (
    id bigint NOT NULL,
    file_name character varying(255),
    url character varying(255),
    reply_id bigint,
    question_x_path character varying(255)
);


ALTER TABLE public.reply_attachments OWNER TO forsah;

--
-- Name: reply_details; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.reply_details (
    id bigint NOT NULL,
    reply_txt text,
    question_x_path character varying(255),
    reply_id bigint,
    question_id bigint
);


ALTER TABLE public.reply_details OWNER TO forsah;

--
-- Name: sequence_generator; Type: SEQUENCE; Schema: public; Owner: forsah
--

CREATE SEQUENCE public.sequence_generator
    START WITH 1050
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sequence_generator OWNER TO forsah;

--
-- Name: survey_to_dos; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.survey_to_dos (
    id bigint NOT NULL,
    status character varying(255) NOT NULL,
    survey_id bigint,
    institution_id bigint,
    reply_id bigint,
    link character varying(255),
    locator_id integer NOT NULL,
    comment character varying(255)
);


ALTER TABLE public.survey_to_dos OWNER TO forsah;

--
-- Name: survey_todo_locator_id_seq; Type: SEQUENCE; Schema: public; Owner: forsah
--

CREATE SEQUENCE public.survey_todo_locator_id_seq
    START WITH 100
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.survey_todo_locator_id_seq OWNER TO forsah;

--
-- Name: survey_versions; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.survey_versions (
    id bigint NOT NULL,
    version character varying(255) NOT NULL,
    version_date date,
    survey_id bigint NOT NULL
);


ALTER TABLE public.survey_versions OWNER TO forsah;

--
-- Name: surveys; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.surveys (
    id bigint NOT NULL,
    id_code character varying(255) NOT NULL,
    institution_id bigint,
    public_link character varying(255),
    name character varying(255)
);


ALTER TABLE public.surveys OWNER TO forsah;

--
-- Name: COLUMN surveys.id_code; Type: COMMENT; Schema: public; Owner: forsah
--

COMMENT ON COLUMN public.surveys.id_code IS '''IdCode'' is the unique identifier of the survey in KoboToolbox';


--
-- Name: training_programs_economic_sector; Type: TABLE; Schema: public; Owner: forsah
--

CREATE TABLE public.training_programs_economic_sector (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.training_programs_economic_sector OWNER TO forsah;

--
-- Data for Name: accreditation_bodies; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.accreditation_bodies (id, name) FROM stdin;
1	Ministry of Labor
2	Ministry of Education
\.


--
-- Data for Name: available_facilities; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.available_facilities (id, name) FROM stdin;
1	Classrooms
2	Workshops
3	Computer lab
4	Library
5	Career Development Center
6	Cafeteria
7	Students outdoor open and green spaces
8	Other, specify
\.


--
-- Data for Name: databasechangelog; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) FROM stdin;
00000000000000	jhipster	config/liquibase/changelog/00000000000000_initial_schema.xml	2024-04-16 13:29:41.44451	1	EXECUTED	9:b6b4a3e0d2a6d7f1e5139675af65d7b0	createSequence sequenceName=sequence_generator		\N	4.24.0	\N	\N	3274181142
00000000000001	jhipster	config/liquibase/changelog/00000000000000_initial_schema.xml	2024-04-16 13:29:41.67839	2	EXECUTED	9:19a191c5ecbd12e6ef1984f3d0035a53	createTable tableName=jhi_user; createTable tableName=jhi_authority; createTable tableName=jhi_user_authority; addPrimaryKey tableName=jhi_user_authority; addForeignKeyConstraint baseTableName=jhi_user_authority, constraintName=fk_authority_name, ...		\N	4.24.0	\N	\N	3274181142
20240109191724-1	jhipster	config/liquibase/changelog/20240109191724_added_entity_Survey.xml	2024-04-16 13:29:41.695953	3	EXECUTED	9:a0fcc7b3d1a6fc86b55669b980ead486	createTable tableName=surveys		\N	4.24.0	\N	\N	3274181142
20240109191824-1	jhipster	config/liquibase/changelog/20240109191824_added_entity_Question.xml	2024-04-16 13:29:41.717458	4	EXECUTED	9:f27e25480c8af608ec50d1c4963b5193	createTable tableName=questions		\N	4.24.0	\N	\N	3274181142
20240109192024-1	jhipster	config/liquibase/changelog/20240109192024_added_entity_Reply.xml	2024-04-16 13:29:41.733991	5	EXECUTED	9:ccd0dfe2ec6229346539651914ef439b	createTable tableName=replies		\N	4.24.0	\N	\N	3274181142
20240109192124-1	jhipster	config/liquibase/changelog/20240109192124_added_entity_ReplyDetails.xml	2024-04-16 13:29:41.760926	6	EXECUTED	9:39df33fe78df0b159c6e0679e475f7eb	createTable tableName=reply_details		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_Institution.xml	2024-04-16 13:29:41.783054	7	EXECUTED	9:f93e776dc7c5656e3fa257c9db98bd58	createTable tableName=institutions		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_SurveyVersion.xml	2024-04-16 13:29:41.796674	8	EXECUTED	9:4e928aad1cedf2a548a43f7f70e2b451	createTable tableName=survey_versions		\N	4.24.0	\N	\N	3274181142
20240109191624-1	jhipster	config/liquibase/changelog/20240109191624_added_entity_Indicator.xml	2024-04-16 13:29:41.820147	9	EXECUTED	9:e68010a53732bf38d2e919750c8aa6d0	createTable tableName=indicators		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_ReplyAttachment.xml	2024-04-16 13:29:41.847729	10	EXECUTED	9:75f608caa7cf828680b6ef7541479da0	createTable tableName=reply_attachments		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_QuestionOption.xml	2024-04-16 13:29:41.870423	11	EXECUTED	9:67d0cf9096fd2a08a694d851aee318d9	createTable tableName=question_options		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_SurveyToDo.xml	2024-04-16 13:29:41.886698	12	EXECUTED	9:9ca23ca22f6fad72eb8308a75ba0e87c	createTable tableName=survey_to_dos		\N	4.24.0	\N	\N	3274181142
20240109191824-2	jhipster	config/liquibase/changelog/20240109191824_added_entity_constraints_Question.xml	2024-04-16 13:29:41.907465	13	EXECUTED	9:b26744be9811f145d94147c1c8f78d6f	addForeignKeyConstraint baseTableName=questions, constraintName=fk_questions__survey_id, referencedTableName=surveys; addForeignKeyConstraint baseTableName=questions, constraintName=fk_questions__indicator_id, referencedTableName=indicators		\N	4.24.0	\N	\N	3274181142
20240109192024-2	jhipster	config/liquibase/changelog/20240109192024_added_entity_constraints_Reply.xml	2024-04-16 13:29:41.927144	14	EXECUTED	9:3fe94ab128b0ac099a076b30bf9d86f6	addForeignKeyConstraint baseTableName=replies, constraintName=fk_replies__survey_id, referencedTableName=surveys		\N	4.24.0	\N	\N	3274181142
20240109192124-2	jhipster	config/liquibase/changelog/20240109192124_added_entity_constraints_ReplyDetails.xml	2024-04-16 13:29:41.961988	15	EXECUTED	9:39eca1cb9b6db5d60ddd266b1b21ce5d	addForeignKeyConstraint baseTableName=reply_details, constraintName=fk_reply_details__reply_id, referencedTableName=replies; addForeignKeyConstraint baseTableName=reply_details, constraintName=fk_reply_details__question_id, referencedTableName=que...		\N	4.24.0	\N	\N	3274181142
20240109191724-2	jhipster	config/liquibase/changelog/20240109191724_added_entity_constraints_Survey.xml	2024-04-16 13:29:41.976168	16	EXECUTED	9:18f5a2909ac18a4b69d875dfc6e2f6c6	addForeignKeyConstraint baseTableName=surveys, constraintName=fk_surveys__institution_id, referencedTableName=institutions		\N	4.24.0	\N	\N	3274181142
20240109191524-2	jhipster	config/liquibase/changelog/20240109191524_added_entity_constraints_SurveyVersion.xml	2024-04-16 13:29:41.989236	17	EXECUTED	9:8b7f20895c2980c3ba20806db6f6c858	addForeignKeyConstraint baseTableName=survey_versions, constraintName=fk_survey_versions__survey_id, referencedTableName=surveys		\N	4.24.0	\N	\N	3274181142
20240109191524-2	jhipster	config/liquibase/changelog/20240109191524_added_entity_constraints_ReplyAttachment.xml	2024-04-16 13:29:42.005907	18	EXECUTED	9:ec05cee0a8d3dca22454c9c68701ec75	addForeignKeyConstraint baseTableName=reply_attachments, constraintName=fk_reply_attachments__reply_id, referencedTableName=replies		\N	4.24.0	\N	\N	3274181142
20240109191524-2	jhipster	config/liquibase/changelog/20240109191524_added_entity_constraints_QuestionOption.xml	2024-04-16 13:29:42.021855	19	EXECUTED	9:64184b5d7c1ee3db7018d1121f967146	addForeignKeyConstraint baseTableName=question_options, constraintName=fk_question_options__question_id, referencedTableName=questions		\N	4.24.0	\N	\N	3274181142
20240109191524-2	jhipster	config/liquibase/changelog/20240109191524_added_entity_constraints_SurveyToDo.xml	2024-04-16 13:29:42.048288	20	EXECUTED	9:08beb8533d91e3167c09cfd6d64a8341	addForeignKeyConstraint baseTableName=survey_to_dos, constraintName=fk_survey_to_dos__survey_id, referencedTableName=surveys; addForeignKeyConstraint baseTableName=survey_to_dos, constraintName=fk_survey_to_dos__institution_id, referencedTableName...		\N	4.24.0	\N	\N	3274181142
20240328192124-1	drossi	config/liquibase/changelog/20240328192124_edited_entity_Institution.xml	2024-04-16 13:29:42.076677	21	EXECUTED	9:a854fd5fc07c5b7faacc5570e6bcc774	sql		\N	4.24.0	\N	\N	3274181142
20240328192124-2	drossi	config/liquibase/changelog/20240328192124_edited_entity_Institution.xml	2024-04-16 13:29:42.094842	22	EXECUTED	9:304a5757d2a082e65a1ada4c6d7be1f7	addForeignKeyConstraint baseTableName=institutions, constraintName=fk_institutions_responsible_user, referencedTableName=jhi_user		\N	4.24.0	\N	\N	3274181142
20240329111546-1	drossi	config/liquibase/changelog/20240329111546_edited_entity_Reply.xml	2024-04-16 13:29:42.103856	23	EXECUTED	9:cfccf1d49a51f8a828b002aad2585895	dropColumn columnName=state_id, tableName=replies		\N	4.24.0	\N	\N	3274181142
20240329111546-2	drossi	config/liquibase/changelog/20240329111546_edited_entity_Reply.xml	2024-04-16 13:29:42.119889	24	EXECUTED	9:da1f5927fa6cacb3018878b89236b96a	addColumn tableName=replies		\N	4.24.0	\N	\N	3274181142
20240329111546-3	drossi	config/liquibase/changelog/20240329111546_edited_entity_Reply.xml	2024-04-16 13:29:42.142681	25	EXECUTED	9:1472d802ef8eae5f20813d9d1ac72ef4	addColumn tableName=replies		\N	4.24.0	\N	\N	3274181142
20240329111546-4	drossi	config/liquibase/changelog/20240329111546_edited_entity_Reply.xml	2024-04-16 13:29:42.159072	26	EXECUTED	9:e266d7d942d348a156276dbc26f109c3	addColumn tableName=replies		\N	4.24.0	\N	\N	3274181142
20240329112530-1	drossi	config/liquibase/changelog/20240329112530_edited_constraint_entity_Reply.xml	2024-04-16 13:29:42.212037	27	EXECUTED	9:313c403efb36492eb1dac9b077b2c552	sql		\N	4.24.0	\N	\N	3274181142
20240329112530-2	drossi	config/liquibase/changelog/20240329112530_edited_constraint_entity_Reply.xml	2024-04-16 13:29:42.2733	28	EXECUTED	9:0234db0bba3eb6810979450fc1f68b70	addForeignKeyConstraint baseTableName=replies, constraintName=fk_replies__author_user_id, referencedTableName=jhi_user; addForeignKeyConstraint baseTableName=replies, constraintName=fk_replies__review_user_id, referencedTableName=jhi_user; addFore...		\N	4.24.0	\N	\N	3274181142
20240329120509-1	drossi	config/liquibase/changelog/20240329120509_edited_entity_Survey.xml	2024-04-16 13:29:42.29509	29	EXECUTED	9:f02b8a2f4f25d9431bd42b9994e61ba9	addColumn tableName=surveys		\N	4.24.0	\N	\N	3274181142
20240329150910-1-relations	drossi	config/liquibase/changelog/20240329150910_edited_relations_entity_Institution.xml	2024-04-16 13:29:42.317737	30	EXECUTED	9:3b11b7ab6cd30e0706d9ffd03f575953	sql		\N	4.24.0	\N	\N	3274181142
20240329150910-2-relations	drossi	config/liquibase/changelog/20240329150910_edited_relations_entity_Institution.xml	2024-04-16 13:29:42.344015	31	EXECUTED	9:5d5cfa667ea501f834b7c12da2fb7421	createTable tableName=rel_institutions__user; addPrimaryKey tableName=rel_institutions__user		\N	4.24.0	\N	\N	3274181142
20240329150910-3-relations	drossi	config/liquibase/changelog/20240329150910_edited_relations_entity_Institution.xml	2024-04-16 13:29:42.360997	32	EXECUTED	9:5b5cc240f70cc49c42bc521f4577a546	addForeignKeyConstraint baseTableName=rel_institutions__user, constraintName=fk_rel_institutions__user__institutions_id, referencedTableName=institutions; addForeignKeyConstraint baseTableName=rel_institutions__user, constraintName=fk_rel_institut...		\N	4.24.0	\N	\N	3274181142
20240329152732-1-relations	drossi	config/liquibase/changelog/20240329152732_edited_relations_entity_Survey.xml	2024-04-16 13:29:42.374101	33	EXECUTED	9:f8321519d8f2a3ad17bd50c1c050af6a	sql		\N	4.24.0	\N	\N	3274181142
20240329152732-2-relations	drossi	config/liquibase/changelog/20240329152732_edited_relations_entity_Survey.xml	2024-04-16 13:29:42.397598	34	EXECUTED	9:f6a74136288a3487280590146e214744	createTable tableName=rel_surveys__institution; addPrimaryKey tableName=rel_surveys__institution		\N	4.24.0	\N	\N	3274181142
20240329152732-3-relations	drossi	config/liquibase/changelog/20240329152732_edited_relations_entity_Survey.xml	2024-04-16 13:29:42.419321	35	EXECUTED	9:a15a3fff166b86734e4989e948799df1	addForeignKeyConstraint baseTableName=rel_surveys__institution, constraintName=fk_rel_surveys__institution__surveys_id, referencedTableName=surveys; addForeignKeyConstraint baseTableName=rel_surveys__institution, constraintName=fk_rel_surveys__ins...		\N	4.24.0	\N	\N	3274181142
20240401124532	drossi	config/liquibase/changelog/20240401124532_delete_old_entities.xml	2024-04-16 13:29:42.443367	36	EXECUTED	9:123cd11d3179d490ab3d17be5c150079	sql		\N	4.24.0	\N	\N	3274181142
20240402151917-1	drossi	config/liquibase/changelog/20240402151917_edited_entity_Survey.xml	2024-04-16 13:29:42.454379	37	EXECUTED	9:da7ce7fdf8090920b22dcb2e3373b1d7	addColumn tableName=surveys		\N	4.24.0	\N	\N	3274181142
20240403182645-1	drossi	config/liquibase/changelog/20240403182645_edited_entity_SurveyToDo.xml	2024-04-16 13:29:42.471047	38	EXECUTED	9:1b1359168f328281cc0825edc6b91785	addColumn tableName=survey_to_dos		\N	4.24.0	\N	\N	3274181142
20240404102513	drossi	config/liquibase/changelog/20240404102513_add_SurveyTodo_locator_id_sequence.xml	2024-04-16 13:29:42.495565	39	EXECUTED	9:0484134d5981d9f6d00d1ec8b07920db	sql		\N	4.24.0	\N	\N	3274181142
20240109191524-1	jhipster	config/liquibase/changelog/20240109191524_added_entity_Region.xml	2024-04-25 23:51:30.20503	40	EXECUTED	9:057ea0d11d4ea712e5dd82dfadf394ea	createTable tableName=regions		\N	4.24.0	\N	\N	4089089986
20240109191624-1	jhipster	config/liquibase/changelog/20240109191624_added_entity_Governorate.xml	2024-04-25 23:51:30.229363	41	EXECUTED	9:5cbc512f107012e637950c83d9e28d87	createTable tableName=governorates		\N	4.24.0	\N	\N	4089089986
20240109191724-1	jhipster	config/liquibase/changelog/20240109191724_added_entity_AvailableFacilitie.xml	2024-04-25 23:51:30.256769	42	EXECUTED	9:ded588b7c9f31844b8641310e7bb9b23	createTable tableName=available_facilities		\N	4.24.0	\N	\N	4089089986
20240109191824-1	jhipster	config/liquibase/changelog/20240109191824_added_entity_AccreditationBody.xml	2024-04-25 23:51:30.273668	43	EXECUTED	9:1fcaa7a41847a0969458d21191d4e677	createTable tableName=accreditation_bodies		\N	4.24.0	\N	\N	4089089986
20240109191924-1	jhipster	config/liquibase/changelog/20240109191924_added_entity_ProgramLevel.xml	2024-04-25 23:51:30.29079	44	EXECUTED	9:41ce805f994d11cbf390d4343359336f	createTable tableName=programs_level		\N	4.24.0	\N	\N	4089089986
20240109192024-1	jhipster	config/liquibase/changelog/20240109192024_added_entity_TrainingProgramEconomicSector.xml	2024-04-25 23:51:30.314644	45	EXECUTED	9:c956c7df9bed200b5a9e89ef21af1957	createTable tableName=training_programs_economic_sector		\N	4.24.0	\N	\N	4089089986
20240109191624-2	jhipster	config/liquibase/changelog/20240109191624_added_entity_constraints_Governorate.xml	2024-04-25 23:51:30.338883	46	EXECUTED	9:8fca187beec67e188f6d717c626ba43d	addForeignKeyConstraint baseTableName=governorates, constraintName=fk_governorates__region_id, referencedTableName=regions		\N	4.24.0	\N	\N	4089089986
20240419180305-1	drossi	config/liquibase/changelog/20240419180305_edited_entity_Institution.xml	2024-04-25 23:51:30.444086	47	EXECUTED	9:32f9745fd44ef438a449b1378d9473a6	addColumn tableName=institutions; addColumn tableName=institutions; addColumn tableName=institutions; addColumn tableName=institutions; addColumn tableName=institutions; addColumn tableName=institutions; addColumn tableName=institutions; addColumn...		\N	4.24.0	\N	\N	4089089986
20240419180305-2-relations	drossi	config/liquibase/changelog/20240419180305_edited_entity_Institution.xml	2024-04-25 23:51:30.482908	48	EXECUTED	9:c641895063bdaf20aa3816b6fa3b1c71	createTable tableName=rel_institutions__available_facilitie; addPrimaryKey tableName=rel_institutions__available_facilitie; createTable tableName=rel_institutions__training_program_economic_sector; addPrimaryKey tableName=rel_institutions__trainin...		\N	4.24.0	\N	\N	4089089986
20240419180305-3-constraints	drossi	config/liquibase/changelog/20240419180305_edited_entity_Institution.xml	2024-04-25 23:51:30.541674	49	EXECUTED	9:1f8965d4af371353a7aeace592cc5461	addForeignKeyConstraint baseTableName=institutions, constraintName=fk_institutions__region_id, referencedTableName=regions; addForeignKeyConstraint baseTableName=institutions, constraintName=fk_institutions__governorate_id, referencedTableName=gov...		\N	4.24.0	\N	\N	4089089986
20240422104418-1	drossi	config/liquibase/changelog/20240422104418_add_values_to_tables_related_with_institution.xml	2024-04-25 23:51:30.577378	50	EXECUTED	9:e5acfcf04e72dfea3b9b236563796f33	sql		\N	4.24.0	\N	\N	4089089986
20240422104418-2	drossi	config/liquibase/changelog/20240422104418_add_values_to_tables_related_with_institution.xml	2024-04-25 23:51:30.595399	51	EXECUTED	9:678909a53b5c2fff061dcf0a3a53d63f	sql		\N	4.24.0	\N	\N	4089089986
20240422104418-3	drossi	config/liquibase/changelog/20240422104418_add_values_to_tables_related_with_institution.xml	2024-04-25 23:51:30.611539	52	EXECUTED	9:d88c11c9f15762c5bb6f194c14a7dbd1	sql		\N	4.24.0	\N	\N	4089089986
20240503154523-1	drossi	config/liquibase/changelog/20240503154523_edited_entity_Reply.xml	2024-05-06 22:38:46.98199	53	EXECUTED	9:642daf97a49e6aa7b62b65298a79ab1a	dropColumn columnName=author_user_id, tableName=replies		\N	4.24.0	\N	\N	5035126873
20240503154523-2	drossi	config/liquibase/changelog/20240503154523_edited_entity_Reply.xml	2024-05-06 22:54:02.838421	54	EXECUTED	9:87a8289f20b1069b46edcd5d13f85a85	addColumn tableName=replies		\N	4.24.0	\N	\N	5036042654
20240506171631	drossi	config/liquibase/changelog/20240506171631_edited_entity_Reply.xml	2024-05-08 12:48:42.430162	55	EXECUTED	9:c12a68ce1cf81114b5e753f6178cd176	addColumn tableName=replies		\N	4.24.0	\N	\N	5172522234
20240507165621	drossi	config/liquibase/changelog/20240507165621_edited_entity_Reply.xml	2024-05-08 12:48:42.465831	56	EXECUTED	9:8e6f27f901e06fdc8ea90faba3cdac96	modifyDataType columnName=reply_txt, tableName=reply_details		\N	4.24.0	\N	\N	5172522234
20240513100642-1	drossi	config/liquibase/changelog/20240513100642_edited_entity_ReplyAttachments.xml	2024-05-14 15:16:34.485459	57	EXECUTED	9:075e9186c8271eacc263fc6987b0efb6	addColumn tableName=reply_attachments		\N	4.24.0	\N	\N	5699794289
20240513100642-2	drossi	config/liquibase/changelog/20240513100642_edited_entity_ReplyAttachments.xml	2024-05-14 15:16:34.544043	58	EXECUTED	9:d8efd08ab0e5470ed9848a19f175d173	sql		\N	4.24.0	\N	\N	5699794289
20240513100642-3	drossi	config/liquibase/changelog/20240513100642_edited_entity_ReplyAttachments.xml	2024-05-14 15:16:34.560158	59	EXECUTED	9:9647cedf84507711e39b2625374a7a77	sql		\N	4.24.0	\N	\N	5699794289
\.


--
-- Data for Name: databasechangeloglock; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.databasechangeloglock (id, locked, lockgranted, lockedby) FROM stdin;
1	f	\N	\N
\.


--
-- Data for Name: governorates; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.governorates (id, name, region_id) FROM stdin;
1	Nablus	1
2	Tubas	1
3	Qalqilya	1
4	Salfit	1
5	Tulkarm	1
6	Jenin	1
7	Jericho and the Jordan Valley	1
8	Ramallah and al-Bireh	1
9	Bethlehem	1
10	Hebron	1
11	Jerusalem	1
12	North Gaza	2
13	Gaza	2
14	Deir al-Balah	2
15	Khan Yunis	2
16	Rafah	2
\.


--
-- Data for Name: indicators; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.indicators (id, name, code, description) FROM stdin;
\.


--
-- Data for Name: institutions; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.institutions (id, name, comment, responsible_user_id, logo, address, other_locations, focal_point_name, email, mobile_phone, telephone, year_establishment, total_surface_area, number_programs, number_full_time_students, number_part_time_students, age_groups, region_id, governorate_id, accreditation_body_id, program_level_id) FROM stdin;
4751	inst-test1	This institutions for test purposes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	1	1
3452	HHTC	Gaza Institution	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2	12	1	2
3451	NECC	West Bank Institution	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2	16	2	2
4754	inst-test2	This institutions for test purposes	\N	\N	Test Road 200 EST	lkmlklkmlkmk	Romi	rtest@test.com	123456789	051234567	\N	\N	\N	\N	\N	\N	2	14	1	1
4753	inst-test2	This institutions for test purposes	\N	\N	\N	\N	\N	\N	0511111111	051234512	\N	\N	\N	\N	\N	10-19;20-29;30-39;40-49	1	6	2	1
3952	TestingInstitution	for testing purposes	\N	\N	\N	\N	\N	\N			\N	\N	\N	\N	\N	\N	1	4	1	3
3951	IREX	A new institution in West Bank	\N	\N	Test Road 200 EST	\N	Romi	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	4	1	4
8951	DG 22		\N		Test Road 200 EST	\N	Romi	rtest@test.com	0512345678	058768768	1900	12000	4	80	10	20-29	1	1	1	1
\.


--
-- Data for Name: jhi_authority; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.jhi_authority (name) FROM stdin;
ROLE_ADMIN
ROLE_USER
ROLE_TVET_USER
ROLE_TVET_ADMIN
ROLE_IREX_USER
ROLE_IREX_ADMIN
\.


--
-- Data for Name: jhi_user; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.jhi_user (id, login, password_hash, first_name, last_name, email, image_url, activated, lang_key, activation_key, reset_key, created_by, created_date, reset_date, last_modified_by, last_modified_date) FROM stdin;
7951	hhct_test	$2a$10$Nfr0oN9VQyehgQLueFs5iu6j3/rly8AIemETegVYp78d5Tr8AM9pq	HHCT	Test	leby@developmentgateway.org	\N	t	en	\N	\N	admin	2024-04-30 16:00:00.023558	\N	admin	2024-05-10 16:54:57.150332
1	admin	$2a$10$gSAhZrxMllrbgj/kkK9UceBPpChGWJA7SYIb1Mqo.n5aNLq1/oRrC	Administrator	Administrator	admin@localhost		t	en	\N	BwggueZSctEOnHlvgxe1	system	\N	2024-04-30 15:24:52.164346	admin	2024-05-10 16:54:58.315892
3904	aida	$2a$10$HUDpN8HizgM//4X/vv9gaegAeSisBXPkNFNyCT3p9MN08SiE8BM6G	Aida	Aida	ncisse@developmentgateway.org	\N	t	en	t5SvMTwUEdwuC4bFyOoz	NrSxqCIgqWUQ6fkjlNIo	anonymousUser	2024-04-17 12:44:26.759078	2024-05-02 14:22:14.480823	admin	2024-05-10 16:55:00.687573
2	user	$2a$10$VEjxo0jq2YG9Rbk2HmX9S.k1uZBGYUHdUcid3g/vfiEl7lwWgOH/K	User	User	user@localhost.org		t	en	\N	\N	system	\N	\N	admin	2024-05-10 16:55:01.305026
5263	ddimunzio	$2a$10$LHw4PwAI1ksynB5oKScmOexxeB1M1E.48J9l6cyz0WW5n2/qA6vt2	Diego	Dimunzio	ddimunzio@gmail.com	\N	t	en	\N	ciejxfEuKIswQrzWb2HT	admin	2024-04-24 17:39:30.323025	2024-05-08 11:55:02.29457	admin	2024-05-10 16:55:02.23232
8201	test2	$2a$10$f2WwfdKfwqQALGu2/pRyQu7t9B08ig3VPdWy7mAzJRcxr64UG5/.2	R	Test	rsayago+1@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-06 14:12:20.449144	\N	admin	2024-05-10 12:34:40.585402
8202	rollercoaster	$2a$10$94f9jwZAh//0S7f40OjVfeXg6lELKI536YJP9g3oiaFfwLldPPFcC	Romi	Test	rsayago+2@developmentgateway.org	\N	f	en	\N	vQpxT4dTdNybSLXt01mJ	test2	2024-05-06 16:26:53.419063	2024-05-06 16:26:53.414774	admin	2024-05-10 16:05:35.263433
9051	dctest	$2a$10$qRBa7FqK8Xh2lfLtOjSuQOwLwFrliYjRXsyWi98Z7XlAVy/LNKfBW	DC	Test	rsayago+6@developmentgateway.org	\N	t	en	\N	Cl2W4B45iOM7SFTfIf2W	admin	2024-05-08 18:33:44.138798	2024-05-09 14:23:48.989075	admin	2024-05-10 16:07:07.710707
9101	test5	$2a$10$VTjrUht.yUKJtMHiLVeRZ.6RdXW1qN2r8Y9IgnIpt4hvGJ2oxk7hG	R	Test	rsayago+7@developmentgateway.org	\N	t	en	\N	qesAitYQ5Lx16iBXzK4Q	admin	2024-05-10 16:14:07.26347	2024-05-10 16:14:07.226846	admin	2024-05-10 16:14:07.26347
8203	ollie	$2a$10$BSP.R5eXPPlJPC1vuh3E7.nho.WFS1JMAuh9hQHCMptNteM9dNnx6	Ollie	Test	rsayago+5@developmentgateway.org	\N	t	en	\N	1EieiltAZcKUNlABxJdU	test2	2024-05-06 16:30:28.866858	2024-05-06 16:30:28.862109	admin	2024-05-10 16:54:56.080295
\.


--
-- Data for Name: jhi_user_authority; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.jhi_user_authority (user_id, authority_name) FROM stdin;
1	ROLE_ADMIN
2	ROLE_USER
5263	ROLE_ADMIN
7951	ROLE_TVET_USER
3904	ROLE_USER
8201	ROLE_ADMIN
8202	ROLE_TVET_USER
8203	ROLE_IREX_ADMIN
9051	ROLE_IREX_USER
9101	ROLE_TVET_USER
\.


--
-- Data for Name: programs_level; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.programs_level (id, name) FROM stdin;
1	Level 1 - Short Training Programs
2	Level 2 - Vocational Diploma
3	Level 3 - Vocational Education
4	Level 4 - Technical Education
\.


--
-- Data for Name: question_options; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.question_options (id, name, value, question_id) FROM stdin;
8151	No or very limited available unfractured to accommodate new programmes and learners	1	6258
8152	Some infrastructure availability to accommodate new programmes and learners	2	6258
8153	Evidence of established plans to develop infrastructure to accommodate new programme requirements, enrol additional learners and introduce new digital technology	3	6258
8154	Strategic approach to developing infrastructure to ensure programme offer is relevant to current industry skills demand and technological needs, and supports the enrolment of additional learners	4	6258
8155	No or very limited use of green spaces, communal eating areas, natural lighting and decoration	1	6266
8156	Some examples of  green spaces, communal eating areas, natural lighting and decoration	2	6266
8157	Evidence of an attractive campus environment through green spaces, communal eating areas, natural lighting and decoration	3	6266
8158	Established green spaces, communal eating areas, natural lighting and decoration that are maintained and monitored through a campus development plan/strategy	4	6266
8159	No or very limited use of health and safety policies and checks	1	6274
8160	Some health and safety policies and application of  procedures	2	6274
8161	Evidence of the use of health and safety policies and application of procedures  in the majority of workshop and training environments	3	6274
8162	Extensive use of health and safety policies and application of procedures in all workshop and training environments	4	6274
8163	No or very limited maintenance planning with only ad-hoc activities being conducted as and when required	1	6282
8164	Some examples of maintenance planning with checks being conducted alongside ad hoc activities	2	6282
8165	Evidence of a defined approach to maintenance planning with a schedule of maintenance activities being conducted through a resourced and expert operational team	3	6282
8166	Established maintenance planning approach, developed in consultation with internal and external stakeholders, with a schedule of maintenance activities being conducted through a resourced and expert operational team	4	6282
8167	No or very limited availability of ICT equipment and resources	1	6290
8168	Some examples of ICT equipment and resources	2	6290
8169	Evidence of ICT available ICT equipment and resources	3	6290
8170	Established ICT resource that is regularly reviewed and modernised to reflect industry practice and needs	4	6290
8171	No or very limited available unfractured to accommodate new programmes and learners	1	6258
8172	Some infrastructure availability to accommodate new programmes and learners	2	6258
8173	Evidence of established plans to develop infrastructure to accommodate new programme requirements, enrol additional learners and introduce new digital technology	3	6258
8174	Strategic approach to developing infrastructure to ensure programme offer is relevant to current industry skills demand and technological needs, and supports the enrolment of additional learners	4	6258
8175	No or very limited use of green spaces, communal eating areas, natural lighting and decoration	1	6266
8176	Some examples of  green spaces, communal eating areas, natural lighting and decoration	2	6266
8177	Evidence of an attractive campus environment through green spaces, communal eating areas, natural lighting and decoration	3	6266
8178	Established green spaces, communal eating areas, natural lighting and decoration that are maintained and monitored through a campus development plan/strategy	4	6266
8179	No or very limited use of health and safety policies and checks	1	6274
8180	Some health and safety policies and application of  procedures	2	6274
8181	Evidence of the use of health and safety policies and application of procedures  in the majority of workshop and training environments	3	6274
8182	Extensive use of health and safety policies and application of procedures in all workshop and training environments	4	6274
8183	No or very limited maintenance planning with only ad-hoc activities being conducted as and when required	1	6282
8184	Some examples of maintenance planning with checks being conducted alongside ad hoc activities	2	6282
8185	Evidence of a defined approach to maintenance planning with a schedule of maintenance activities being conducted through a resourced and expert operational team	3	6282
8186	Established maintenance planning approach, developed in consultation with internal and external stakeholders, with a schedule of maintenance activities being conducted through a resourced and expert operational team	4	6282
8187	No or very limited availability of ICT equipment and resources	1	6290
8188	Some examples of ICT equipment and resources	2	6290
8189	Evidence of ICT available ICT equipment and resources	3	6290
8190	Established ICT resource that is regularly reviewed and modernised to reflect industry practice and needs	4	6290
8651	Yes	yes	8620
8652	No	no	8620
8653	Yes	yes	8620
8654	No	no	8620
8851	No or limited evidence of institution employer engagement 	1	6950
8852	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6950
8853	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6950
8854	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6950
8855	No or limited evidence of institution employer engagement 	1	6958
8856	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6958
8857	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6958
8858	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6958
8859	No or limited evidence of institution employer engagement 	1	6966
8860	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6966
8861	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6966
8862	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6966
8863	No or limited evidence of institution employer engagement 	1	6974
8864	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6974
8865	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6974
8866	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6974
8867	No or limited evidence of institution employer engagement 	1	6982
8868	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6982
8869	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6982
8870	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6982
8871	No or limited evidence of institution employer engagement 	1	6992
8872	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	6992
8873	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	6992
8874	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	6992
8875	No or limited evidence of institution employer engagement 	1	7000
8876	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7000
8877	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7000
8878	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7000
8879	No or limited evidence of institution employer engagement 	1	7008
8880	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7008
8881	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7008
8882	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7008
8883	No or limited evidence of institution employer engagement 	1	7016
8884	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7016
8885	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7016
8886	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7016
8887	No or limited evidence of institution employer engagement 	1	7024
8888	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7024
8889	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7024
8890	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7024
8891	No or limited evidence of institution employer engagement 	1	7034
8892	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7034
8893	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7034
8894	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7034
8895	No or limited evidence of institution employer engagement 	1	7042
8896	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7042
8897	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7042
8898	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7042
8899	No or limited evidence of institution employer engagement 	1	7050
8900	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7050
8901	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7050
8902	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7050
8903	No or limited evidence of institution employer engagement 	1	7058
8904	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7058
8905	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7058
8906	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7058
8907	No or limited evidence of institution employer engagement 	1	7066
8908	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	7066
8909	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	7066
8910	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	7066
9301	No or limited evidence of institution employer engagement 	1	9279
9302	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9279
9303	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9279
9304	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9279
9305	No or limited evidence of institution employer engagement 	1	9286
9306	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9286
9307	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9286
9308	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9286
9309	No or limited evidence of institution employer engagement 	1	9293
9310	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9293
9311	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9293
9312	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9293
9313	No or limited evidence of institution employer engagement 	1	9300
9314	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9300
9315	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9300
9316	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9300
9317	No or limited evidence of institution employer engagement 	1	9359
9318	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9359
9319	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9359
9320	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9359
9321	No or limited evidence of institution employer engagement 	1	9366
9322	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9366
9323	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9366
9324	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9366
9325	No or limited evidence of institution employer engagement 	1	9373
9326	Some examples of  institution employer contacts and communication, some examples of simple data base but incomprehensive and some data gaps	2	9373
9327	Evidence of an established employer network document in a comprehensive database, according to sector and/or TVET program, regularly updated and monitored by designated staff, and used for different TVET activities across the institution. 	3	9373
9328	Strategic approach to establish local and national employer network. Employers network database is comprehensive, updated and management by designated staff, and used across the institution. The network includes established industry advisory boards and...	4	9373
9501	No or limited employer representation in institution's planning and governance forums	1	6699
9502	Some employer representation in institution's planning and governance forums	2	6699
9503	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6699
9504	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6699
9505	No or limited employer representation in institution's planning and governance forums	1	6707
9506	Some employer representation in institution's planning and governance forums	2	6707
9507	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6707
9508	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6707
9509	No or limited employer representation in institution's planning and governance forums	1	6715
9510	Some employer representation in institution's planning and governance forums	2	6715
9511	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6715
9512	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6715
9513	No or limited employer representation in institution's planning and governance forums	1	6723
9514	Some employer representation in institution's planning and governance forums	2	6723
9515	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6723
9516	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6723
9517	No or limited employer representation in institution's planning and governance forums	1	6731
9518	Some employer representation in institution's planning and governance forums	2	6731
9519	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6731
9520	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6731
9521	No or limited employer representation in institution's planning and governance forums	1	6741
9522	Some employer representation in institution's planning and governance forums	2	6741
9523	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6741
9524	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6741
9525	No or limited employer representation in institution's planning and governance forums	1	6749
9526	Some employer representation in institution's planning and governance forums	2	6749
9527	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6749
9528	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6749
9529	No or limited employer representation in institution's planning and governance forums	1	6757
9530	Some employer representation in institution's planning and governance forums	2	6757
9531	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6757
9532	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6757
9533	No or limited employer representation in institution's planning and governance forums	1	6765
9534	Some employer representation in institution's planning and governance forums	2	6765
9535	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6765
9536	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6765
9537	No or limited employer representation in institution's planning and governance forums	1	6773
9538	Some employer representation in institution's planning and governance forums	2	6773
9539	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6773
9540	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6773
9541	No or very limited examples of sustainable practices and resources being applied on campus and in training spaces 	1	6320
9542	Some examples of sustainable practices and resources being applied on campus and in training spaces  	2	6320
9543	Evidence of a developed Green campus strategy, policies and resources being applied on campus and in training spaces, including through the use of digital resources 	3	6320
9544	Established Green campus strategy, policies and resources that are promoted through institutional documents, tutorials and training, and widely applied on campus and in training spaces, including through the use of digital resources 	4	6320
9545	No or very limited references to green skills in curriculum and training 	1	6328
9546	Some identification of green skills, required for local and national jobs, included in training programme curriculums and training 	2	6328
9547	Evidence of green skills, required for local and national jobs, included in training programme  curriculum and training  	3	6328
9548	Established process for the identification of local and national jobs with green skills embedded into curriculum and training and delivery included through green experts and masterclasses	4	6328
9549	No or very limited discussion of green issues and the promotion of green activities  and behaviours 	1	6336
9550	Some discussion of green issues and the promotion of green activities and behaviours 	2	6336
9551	Evidence of regular discussion of green issues embedded into tutorials and programmes, accompanied by green public information campaigns 	3	6336
9552	Established model of discussion of green issues embedded into tutorials and programme, supported by green public information campaigns developed in consultation with partners and 'green champions'	4	6336
9553	No or very limited communication of green issues to internal and external stakeholders	1	6344
9554	Some identification of key green messages to be communicated to internal and external stakeholders	2	6344
9555	Evidence of defined green priorities that are communicated to internal and external stakeholders 	3	6344
9556	Established green priorities with an associated communication plan,  that promotes the dissemination of green messages to internal and external stakeholders   	4	6344
9557	No or very limited green strategy and aligned activities	1	6352
9558	Some defined green priorities and aligned activities 	2	6352
9559	Evidence of a developed green institutional strategy and aligned activities 	3	6352
9560	Established green strategy which is regularly monitored, via key indicators, supported by linkages to wider green local, national and international initiatives 	4	6352
9561	No or limited employer representation in institution's planning and governance forums	1	6458
9562	Some employer representation in institution's planning and governance forums	2	6458
9563	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6458
9564	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6458
9565	No or limited employer representation in institution's planning and governance forums	1	6466
9566	Some employer representation in institution's planning and governance forums	2	6466
9567	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6466
9568	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6466
9569	No or limited employer representation in institution's planning and governance forums	1	6474
9570	Some employer representation in institution's planning and governance forums	2	6474
9571	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6474
9572	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6474
9573	No or limited employer representation in institution's planning and governance forums	1	6482
9574	Some employer representation in institution's planning and governance forums	2	6482
9575	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6482
9576	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6482
9577	No or limited employer representation in institution's planning and governance forums	1	6490
9578	Some employer representation in institution's planning and governance forums	2	6490
9579	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6490
9580	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6490
9581	No or limited employer representation in institution's planning and governance forums	1	6500
9582	Some employer representation in institution's planning and governance forums	2	6500
9583	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6500
9584	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6500
9585	No or limited employer representation in institution's planning and governance forums	1	6508
9586	Some employer representation in institution's planning and governance forums	2	6508
9587	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6508
9588	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6508
9589	No or limited employer representation in institution's planning and governance forums	1	6516
9590	Some employer representation in institution's planning and governance forums	2	6516
9591	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6516
9592	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6516
9593	No or limited employer representation in institution's planning and governance forums	1	6524
9594	Some employer representation in institution's planning and governance forums	2	6524
9595	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6524
9596	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6524
9597	No or limited employer representation in institution's planning and governance forums	1	6532
9598	Some employer representation in institution's planning and governance forums	2	6532
9599	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	6532
9600	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	6532
9601	West Bank	west-bank	6165
9602	Gaza	gaza	6165
9603	East Jerusalem	east-jerusalem	6165
9604	North Gaza	north-gaza	6166
9605	Gaza	gaza	6166
9606	Deir al-Balah	deir-al-balah	6166
9607	Khan Yunis	khan-yunis	6166
9608	Rafah	rafah	6166
9609	Nablus	nablus	6166
9610	Tubas	tubas	6166
9611	Qalqilya	qalqilya	6166
9612	Salfit	salfit	6166
9613	Tulkarm	tulkarm	6166
9614	Jenin	jenin	6166
9615	Jericho and the Jordan Valley	jericho-jordan-valley	6166
9616	Ramallah and al-Bireh	ramallah-al-bireh	6166
9617	Bethlehem	bethlehem	6166
9618	Hebron and Jerusalem	hebron-jerusalem	6166
9619	Classrooms	classrooms	6175
9620	Workshops	workshops	6175
9621	Computer lab	computer_lab	6175
9622	Library	library	6175
9623	Career Development Center	career_development_center	6175
9624	Cafeteria	cafeteria	6175
9625	Students outdoor open and green spaces	students_outdoor_open_and_green_spaces	6175
9626	Other, specify	other__specify	6175
9627	Ministry of Labor	ministry_of_labor	6176
9628	Ministry of Education	ministry_of_education	6176
9629	Level 1 - Short Training Programs	level_1___short_training_programs	6177
9630	Level 2 - Vocational Diploma	level_2___vocational_diploma	6177
9631	Level 3 - Vocational Education	level_3___vocational_education	6177
9632	Level 4 - Technical Education	level_4___technical_education	6177
9633	Industry	industry	6179
9634	Construction	construction	6179
9635	Services	services	6179
9636	Internal Trade	internal_trade	6179
9637	Transportation and Storage	transportation_and_storage	6179
9638	Information and Communications	information_and_communications	6179
9639	Finance and Insurance	finance_and_insurance	6179
9640	10-19	10_19	6182
9641	20-29	20_29	6182
9642	30-39	30_39	6182
9643	40-49	40_49	6182
9644	50-59	50_59	6182
9645	60+	60	6182
9646	Collecting evidence/conducting interviews	interview_in_progress	7210
9647	Ready for scoring	ready_for_scoring	7210
9648	Scoring in progress	scoring_in_progress	7210
9649	Ready for final review	ready_for_final_review	7210
9650	Final review completed	final_review_completed	7210
9651	Approved	approved	7211
9652	Pending	pending	7211
9653	Rejected	rejected	7211
9654	4.1.1 - Green Campus (test versioning)	4_1_1___green_campus	7215
9655	4.1.2 - Green Curriculum  (test versioning)	4_1_2___green_curriculum	7215
9656	4.1.3 - Green Culture  (test versioning)	4_1_3___green_culture	7215
9657	4.1.4 - Green community (test versioning)	4_1_4___green_community	7215
9658	4.1.5 - Green Strategy	4_1_5___green_strategy	7215
9659	4.1.6 - Test versioning with new option	4_1_6___test_versioning_with_new_option	7215
9660	1. No Green Campus policy/strategy; No examples of sustainable practices being applied on campus and training spaces (test versioning)	1	7226
9661	2. Some examples of green campus policies; Some examples of sustainable practices being applied on campus and training spaces (test versioning)	2	7226
9662	3. Developed Green Campus strategy and policies that are widely understood and followed by learners and stakeholders; Extensive examples of sustainable practices being applied on campus and training space (test versioning)	3	7226
9663	4. Developed Green Campus strategy and policies that are widely understood and fand stakeholders that are clearly promoted through institutional documents,tutorials and training; Extensive examples of sustainable practices being applied on campus and t...	4	7226
9664	1. No identification of green skills and green jobs; No reference to green skills in curriculum and training	1	7230
9665	2. Some identification of green skills required for local jobs; Some examples of green skills in curriculum and training	2	7230
9666	3. Identification of local green jobs and required skills; Green skills embedded into curriculum and training	3	7230
9667	4. Strategic and defined process for the identification of local green jobs and required skills through LMI; \nGreen skills embedded into curriculum and training and delivery included through green experts and masterclasses	4	7230
9668	1. No discussion of green issues; No promotion of green issues; No shared green understanding	1	7234
9669	2. Some discussion of green issues; Some green advocacy activities; Some common understanding of green issues	2	7234
9670	3. Regular discussion of green issues embedded into tutorials and programmes	3	7234
9671	4. Formal requirement to include discussion of green issues in tutorials, programmes and meetings; \nRunning of green public information activities and campaigns to college developed in \nconsultation with partners and as part of wider green activities;\n...	4	7234
9672	1. No identification of key green messages; No communication of green issues to stakeholders; \nNo discussion of green issues in governance meetings	1	7238
9673	2. Some identification of key green messages; Some examples of green issues being communicated to stakeholders; \nSome discussion of green issues in governance meetings	2	7238
9674	3. Defined green messages and priorities; Regular discussion with stakeholders on green issues; \nRegular discussion of green issues in governance meetings	3	7238
9675	4. Defined green messages and priorities with an associated communication plan;\n Regular discussion and campaigns with stakeholders on green issues which have an impact on programmes, \nstrategy and/or policies; \nRegular discussion of green issues in go...	4	7238
9676	1. No green institution strategy; No linkages or understanding of wider green initiatives	1	7242
9677	2. Some defined green priorities; Some understanding and linkages to wider green initiatives	2	7242
9678	3. Developed and published green institution strategy included in college strategy document;\n Good understanding and linkages to wider green initiatives	3	7242
9679	4. Developed and published green strategy which is regularly monitored and discussed in governance meetings; \nGood understanding and linkages to wider green initiatives and contributing to their development as an expert green provider	4	7242
9680	5. Option 5 in 4.1.5 point	5	7242
9681	No or limited employer representation in institution's planning and governance forums	1	7279
9682	Some employer representation in institution's planning and governance forums	2	7279
9683	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7279
9684	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7279
9685	No or limited employer representation in institution's planning and governance forums	1	7288
9686	Some employer representation in institution's planning and governance forums	2	7288
9687	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7288
9688	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7288
9689	No or limited employer representation in institution's planning and governance forums	1	7297
9690	Some employer representation in institution's planning and governance forums	2	7297
9691	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7297
9692	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7297
9693	No or limited employer representation in institution's planning and governance forums	1	7306
9694	Some employer representation in institution's planning and governance forums	2	7306
9695	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7306
9696	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7306
9697	No or limited employer representation in institution's planning and governance forums	1	7315
9698	Some employer representation in institution's planning and governance forums	2	7315
9699	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7315
9700	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7315
9701	No or limited employer representation in institution's planning and governance forums	1	7325
9702	Some employer representation in institution's planning and governance forums	2	7325
9703	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7325
9704	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7325
9705	No or limited employer representation in institution's planning and governance forums	1	7334
9706	Some employer representation in institution's planning and governance forums	2	7334
9707	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7334
9708	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7334
9709	No or limited employer representation in institution's planning and governance forums	1	7343
9710	Some employer representation in institution's planning and governance forums	2	7343
9711	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7343
9712	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7343
9713	No or limited employer representation in institution's planning and governance forums	1	7352
9714	Some employer representation in institution's planning and governance forums	2	7352
9715	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7352
9716	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7352
9717	No or limited employer representation in institution's planning and governance forums	1	7361
9718	Some employer representation in institution's planning and governance forums	2	7361
9719	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7361
9720	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7361
9721	No or limited employer representation in institution's planning and governance forums	1	7371
9722	Some employer representation in institution's planning and governance forums	2	7371
9723	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7371
9724	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7371
9725	No or limited employer representation in institution's planning and governance forums	1	7380
9726	Some employer representation in institution's planning and governance forums	2	7380
9727	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7380
9728	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7380
9729	No or limited employer representation in institution's planning and governance forums	1	7389
9730	Some employer representation in institution's planning and governance forums	2	7389
9731	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7389
9732	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7389
9733	No or limited employer representation in institution's planning and governance forums	1	7398
9734	Some employer representation in institution's planning and governance forums	2	7398
9735	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7398
9736	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7398
9737	No or limited employer representation in institution's planning and governance forums	1	7407
9738	Some employer representation in institution's planning and governance forums	2	7407
9739	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7407
9740	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7407
9741	No or limited employer representation in institution's planning and governance forums	1	7418
9742	Some employer representation in institution's planning and governance forums	2	7418
9743	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7418
9744	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7418
9745	No or limited employer representation in institution's planning and governance forums	1	7427
9746	Some employer representation in institution's planning and governance forums	2	7427
9747	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7427
9748	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7427
9749	No or limited employer representation in institution's planning and governance forums	1	7436
9750	Some employer representation in institution's planning and governance forums	2	7436
9751	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7436
9752	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7436
9753	No or limited employer representation in institution's planning and governance forums	1	7445
9754	Some employer representation in institution's planning and governance forums	2	7445
9755	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7445
9756	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7445
9757	No or limited employer representation in institution's planning and governance forums	1	7454
9758	Some employer representation in institution's planning and governance forums	2	7454
9759	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7454
9760	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7454
9761	No or limited employer representation in institution's planning and governance forums	1	7464
9762	Some employer representation in institution's planning and governance forums	2	7464
9763	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7464
9764	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7464
9765	No or limited employer representation in institution's planning and governance forums	1	7473
9766	Some employer representation in institution's planning and governance forums	2	7473
9767	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7473
9768	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7473
9769	No or limited employer representation in institution's planning and governance forums	1	7482
9770	Some employer representation in institution's planning and governance forums	2	7482
9771	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7482
9772	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7482
9773	No or limited employer representation in institution's planning and governance forums	1	7491
9774	Some employer representation in institution's planning and governance forums	2	7491
9775	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7491
9776	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7491
9777	No or limited employer representation in institution's planning and governance forums	1	7500
9778	Some employer representation in institution's planning and governance forums	2	7500
9779	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7500
9780	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7500
9781	No or limited employer representation in institution's planning and governance forums	1	7511
9782	Some employer representation in institution's planning and governance forums	2	7511
9783	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7511
9784	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7511
9785	No or limited employer representation in institution's planning and governance forums	1	7520
9786	Some employer representation in institution's planning and governance forums	2	7520
9787	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7520
9788	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7520
9789	No or limited employer representation in institution's planning and governance forums	1	7529
9790	Some employer representation in institution's planning and governance forums	2	7529
9791	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7529
9792	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7529
9793	No or limited employer representation in institution's planning and governance forums	1	7538
9794	Some employer representation in institution's planning and governance forums	2	7538
9795	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7538
9796	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7538
9797	No or limited employer representation in institution's planning and governance forums	1	7547
9798	Some employer representation in institution's planning and governance forums	2	7547
9799	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7547
9800	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7547
9801	No or limited employer representation in institution's planning and governance forums	1	7557
9802	Some employer representation in institution's planning and governance forums	2	7557
9803	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7557
9804	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7557
9805	No or limited employer representation in institution's planning and governance forums	1	7566
9806	Some employer representation in institution's planning and governance forums	2	7566
9807	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7566
9808	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7566
9809	No or limited employer representation in institution's planning and governance forums	1	7575
9810	Some employer representation in institution's planning and governance forums	2	7575
9811	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7575
9812	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7575
9813	No or limited employer representation in institution's planning and governance forums	1	7584
9814	Some employer representation in institution's planning and governance forums	2	7584
9815	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7584
9816	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7584
9817	No or limited employer representation in institution's planning and governance forums	1	7593
9818	Some employer representation in institution's planning and governance forums	2	7593
9819	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7593
9820	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7593
9821	No or limited employer representation in institution's planning and governance forums	1	7604
9822	Some employer representation in institution's planning and governance forums	2	7604
9823	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7604
9824	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7604
9825	No or limited employer representation in institution's planning and governance forums	1	7613
9826	Some employer representation in institution's planning and governance forums	2	7613
9827	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7613
9828	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7613
9829	No or limited employer representation in institution's planning and governance forums	1	7622
9830	Some employer representation in institution's planning and governance forums	2	7622
9831	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7622
9832	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7622
9833	No or limited employer representation in institution's planning and governance forums	1	7631
9834	Some employer representation in institution's planning and governance forums	2	7631
9835	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7631
9836	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7631
9837	No or limited employer representation in institution's planning and governance forums	1	7640
9838	Some employer representation in institution's planning and governance forums	2	7640
9839	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7640
9840	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7640
9841	No or limited employer representation in institution's planning and governance forums	1	7651
9842	Some employer representation in institution's planning and governance forums	2	7651
9843	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7651
9844	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7651
9845	No or limited employer representation in institution's planning and governance forums	1	7660
9846	Some employer representation in institution's planning and governance forums	2	7660
9847	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7660
9848	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7660
9849	No or limited employer representation in institution's planning and governance forums	1	7669
9850	Some employer representation in institution's planning and governance forums	2	7669
9851	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7669
9852	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7669
9853	No or limited employer representation in institution's planning and governance forums	1	7678
9854	Some employer representation in institution's planning and governance forums	2	7678
9855	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7678
9856	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7678
9857	No or limited employer representation in institution's planning and governance forums	1	7687
9858	Some employer representation in institution's planning and governance forums	2	7687
9859	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7687
9860	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7687
9861	No or limited employer representation in institution's planning and governance forums	1	7792
9862	Some employer representation in institution's planning and governance forums	2	7792
9863	Evidence of agreed roles and responsibilities for employers in institution's governance and planning forums	3	7792
9864	Employers have defined strategic roles and responsibilities in institution's governance and planning forums	4	7792
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.questions (id, question, description, kobo_x_path, kobo_name, survey_id, indicator_id) FROM stdin;
5901	This note can be read out loud	\N	banner	banner	1005	\N
5902	Hidden Locator ID	\N	_locatorId	_locatorId	1005	\N
5903	Hidden TodoID	\N	_todoId	_todoId	1005	\N
5904	Hidden User application	\N	_appUser	_appUser	1005	\N
5905	Please add your review comment	\N	Please_add_your_review_comment	Please_add_your_review_comment	1005	\N
5906	Section 5: Infrastructure	\N	section_5	section_5	1005	\N
5907	5.1. Managing campus infrastructure	\N	section_5/section_5_1	section_5_1	1005	\N
5908	5.1.1. Infrastructure capacity to accommodate new programmes and learners	\N	section_5/section_5_1/section_5_1_1	section_5_1_1	1005	\N
5909	Objective	\N	section_5/section_5_1/section_5_1_1/objective_5_1_1	objective_5_1_1	1005	\N
5910	Review Questions	\N	section_5/section_5_1/section_5_1_1/review_questions_5_1_1	review_questions_5_1_1	1005	\N
5911	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_1/evidence_5_1_1	evidence_5_1_1	1005	\N
5912	Quantifiable data	\N	section_5/section_5_1/section_5_1_1/quantifiable_data_5_1_1	quantifiable_data_5_1_1	1005	\N
5913	Recommended stakeholders for consultation	\N	section_5/section_5_1/section_5_1_1/stakeholders_5_1_1	stakeholders_5_1_1	1005	\N
5914	Recommended Documentation	\N	section_5/section_5_1/section_5_1_1/documentation_5_1_1	documentation_5_1_1	1005	\N
5915	Stakeholder responses	\N	section_5/section_5_1/section_5_1_1/answers_5_1_1	answers_5_1_1	1005	\N
5916	Evidence available?	\N	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	evidence_available_5_1_1	1005	\N
5917	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_1/evidence_collected_5_1_1	evidence_collected_5_1_1	1005	\N
5918		\N	section_5/section_5_1/section_5_1_1/group_in9zq40	group_in9zq40	1005	\N
5919	Upload evidences	\N	section_5/section_5_1/section_5_1_1/group_in9zq40/Upload_evidences	Upload_evidences	1005	\N
5920	Continue	\N	section_5/section_5_1/section_5_1_1/continue_1	continue_1	1005	\N
5921	5.1.2. Providing an attractive learning and training environment	\N	section_5/section_5_1/section_5_1_2	section_5_1_2	1005	\N
5922	Objective	\N	section_5/section_5_1/section_5_1_2/objective_5_1_2	objective_5_1_2	1005	\N
5923	Review Questions	\N	section_5/section_5_1/section_5_1_2/review_questions_5_1_2	review_questions_5_1_2	1005	\N
5924	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_2/evidence_5_1_2	evidence_5_1_2	1005	\N
5925	Quantifiable data	\N	section_5/section_5_1/section_5_1_2/quantifiable_data_5_1_2	quantifiable_data_5_1_2	1005	\N
5926	Recommended stakeholders for consultation	\N	section_5/section_5_1/section_5_1_2/stakeholders_5_1_2	stakeholders_5_1_2	1005	\N
5927	Recommended Documentation	\N	section_5/section_5_1/section_5_1_2/documentation_5_1_2	documentation_5_1_2	1005	\N
5928	Stakeholder responses	\N	section_5/section_5_1/section_5_1_2/answers_5_1_2	answers_5_1_2	1005	\N
5929	Evidence available?	\N	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	evidence_available_5_1_2	1005	\N
5930	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_2/evidence_collected_5_1_2	evidence_collected_5_1_2	1005	\N
5931		\N	section_5/section_5_1/section_5_1_2/group_in9zq40_001	group_in9zq40_001	1005	\N
5932	Upload evidences	\N	section_5/section_5_1/section_5_1_2/group_in9zq40_001/Upload_evidences_001	Upload_evidences_001	1005	\N
5933	Continue	\N	section_5/section_5_1/section_5_1_2/continue_2	continue_2	1005	\N
5934	5.1.3. Ensuring a safe training environment	\N	section_5/section_5_1/section_5_1_3	section_5_1_3	1005	\N
5935	Objective	\N	section_5/section_5_1/section_5_1_3/objective_5_1_3	objective_5_1_3	1005	\N
5936	Review Questions	\N	section_5/section_5_1/section_5_1_3/review_questions_5_1_3	review_questions_5_1_3	1005	\N
5937	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_3/evidence_5_1_3	evidence_5_1_3	1005	\N
5938	Quantifiable data	\N	section_5/section_5_1/section_5_1_3/quantifiable_data_5_1_3	quantifiable_data_5_1_3	1005	\N
5939	Recommended stakeholders for consultation	\N	section_5/section_5_1/section_5_1_3/stakeholders_5_1_3	stakeholders_5_1_3	1005	\N
5940	Recommended Documentation	\N	section_5/section_5_1/section_5_1_3/documentation_5_1_3	documentation_5_1_3	1005	\N
5941	Stakeholder answers	\N	section_5/section_5_1/section_5_1_3/answers_5_1_3	answers_5_1_3	1005	\N
5942	Evidence available?	\N	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	evidence_available_5_1_3	1005	\N
5943	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_3/evidence_collected_5_1_3	evidence_collected_5_1_3	1005	\N
5944		\N	section_5/section_5_1/section_5_1_3/group_in9zq40_002	group_in9zq40_002	1005	\N
5945	Upload evidences	\N	section_5/section_5_1/section_5_1_3/group_in9zq40_002/Upload_evidences_002	Upload_evidences_002	1005	\N
5946	Continue	\N	section_5/section_5_1/section_5_1_3/continue_3	continue_3	1005	\N
5947	5.1.4 Maintenance planning	\N	section_5/section_5_1/section_5_1_4	section_5_1_4	1005	\N
5948	Objective	\N	section_5/section_5_1/section_5_1_4/objective_5_1_4	objective_5_1_4	1005	\N
5949	Review Questions	\N	section_5/section_5_1/section_5_1_4/review_questions_5_1_4	review_questions_5_1_4	1005	\N
5950	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_4/evidence_5_1_4	evidence_5_1_4	1005	\N
5951	Quantifiable data	\N	section_5/section_5_1/section_5_1_4/quantifiable_data_5_1_4	quantifiable_data_5_1_4	1005	\N
5952	Recommended stakeholders for consultation	\N	section_5/section_5_1/section_5_1_4/stakeholders_5_1_4	stakeholders_5_1_4	1005	\N
5953	Recommended Documentation	\N	section_5/section_5_1/section_5_1_4/documentation_5_1_4	documentation_5_1_4	1005	\N
5954	Stakeholder answers	\N	section_5/section_5_1/section_5_1_4/answers_5_1_4	answers_5_1_4	1005	\N
5955	Evidence available?	\N	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	evidence_available_5_1_4	1005	\N
5956	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_4/evidence_collected_5_1_4	evidence_collected_5_1_4	1005	\N
5957		\N	section_5/section_5_1/section_5_1_4/group_in9zq40_003	group_in9zq40_003	1005	\N
5958	Upload evidences	\N	section_5/section_5_1/section_5_1_4/group_in9zq40_003/Upload_evidences_003	Upload_evidences_003	1005	\N
6309		\N	answers_4_1_5	answers_4_1_5	1006	\N
5959	Continue	\N	section_5/section_5_1/section_5_1_4/continue_4	continue_4	1005	\N
5960	5.1.5. Digital Resources	\N	section_5/section_5_1/section_5_1_5	section_5_1_5	1005	\N
5961	Objective	\N	section_5/section_5_1/section_5_1_5/objective_5_1_5	objective_5_1_5	1005	\N
5962	Review Questions	\N	section_5/section_5_1/section_5_1_5/review_questions_5_1_5	review_questions_5_1_5	1005	\N
5963	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_5/evidence_5_1_5	evidence_5_1_5	1005	\N
5964	Quantifiable data	\N	section_5/section_5_1/section_5_1_5/quantifiable_data_5_1_5	quantifiable_data_5_1_5	1005	\N
5965	Recommended stakeholders for consultation	\N	section_5/section_5_1/section_5_1_5/stakeholders_5_1_5	stakeholders_5_1_5	1005	\N
5966	Recommended Documentation	\N	section_5/section_5_1/section_5_1_5/documentation_5_1_5	documentation_5_1_5	1005	\N
5967	Stakeholder answers	\N	section_5/section_5_1/section_5_1_5/answers_5_1_5	answers_5_1_5	1005	\N
5968	Evidence available?	\N	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	evidence_available_5_1_5	1005	\N
5969	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_5/evidence_collected_5_1_5	evidence_collected_5_1_5	1005	\N
5970		\N	section_5/section_5_1/section_5_1_5/group_in9zq40_004	group_in9zq40_004	1005	\N
5971	Upload evidences	\N	section_5/section_5_1/section_5_1_5/group_in9zq40_004/Upload_evidences_004	Upload_evidences_004	1005	\N
5972		\N	banner	banner	1002	\N
5973	Hidden Locator ID	\N	_locatorId	_locatorId	1002	\N
5974	Hidden TodoID	\N	_todoId	_todoId	1002	\N
5975	Hidden User application	\N	_appUser	_appUser	1002	\N
5976	Section 1: Relevance	\N	section_1	section_1	1002	\N
5977	1.1. Employer engagement in institutional governance and leadership	\N	section_1/section_1_1	section_1_1	1002	\N
5978	1.1.1. Established employer network	\N	section_1/section_1_1/section_1_1_1	section_1_1_1	1002	\N
5979	Objective	\N	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1002	\N
5980	Review Questions	\N	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1002	\N
5981	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1002	\N
5982	Quantifiable data	\N	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1002	\N
5983	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1002	\N
5984	Recommended Documentation	\N	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1002	\N
5985	Stakeholder responses	\N	section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1002	\N
5986	Evidence available?	\N	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1002	\N
5987		\N	section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1002	\N
5988	Evidence name	\N	section_1/section_1_1/section_1_1_1/group_in9zq40/evidence_collected_1_1_1	evidence_collected_1_1_1	1002	\N
5990	1.1.2. Employers embedded in VET institution planning and governance	\N	section_1/section_1_1/section_1_1_2	section_1_1_2	1002	\N
5991	Objective	\N	section_1/section_1_1/section_1_1_2/objective_1_1_2	objective_1_1_2	1002	\N
5992	Review Questions	\N	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1002	\N
5993	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1002	\N
5994	Quantifiable data	\N	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1002	\N
5995	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1002	\N
5996	Recommended Documentation	\N	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1002	\N
5997	Stakeholder responses	\N	section_1/section_1_1/section_1_1_2/answers_1_1_2	answers_1_1_2	1002	\N
5998	Evidence available?	\N	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	evidence_available_1_1_2	1002	\N
5999		\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001	group_in9zq40_001	1002	\N
6000	Evidence name	\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001/evidence_collected_1_1_2	evidence_collected_1_1_2	1002	\N
6002	1.1.3. Institutional leadership capacity to engage with industry	\N	section_1/section_1_1/section_1_1_3	section_1_1_3	1002	\N
6003	Objective	\N	section_1/section_1_1/section_1_1_3/objective_1_1_3	objective_1_1_3	1002	\N
6004	Review Questions	\N	section_1/section_1_1/section_1_1_3/review_questions_1_1_3	review_questions_1_1_3	1002	\N
6005	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_3/evidence_1_1_3	evidence_1_1_3	1002	\N
6006	Quantifiable data	\N	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_3	quantifiable_data_1_1_3	1002	\N
6007	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_3/stakeholders_1_1_3	stakeholders_1_1_3	1002	\N
6008	Recommended Documentation	\N	section_1/section_1_1/section_1_1_3/documentation_1_1_3	documentation_1_1_3	1002	\N
6009	Stakeholder answers	\N	section_1/section_1_1/section_1_1_3/answers_1_1_3	answers_1_1_3	1002	\N
6010	Evidence available?	\N	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	evidence_available_1_1_3	1002	\N
6011		\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002	group_in9zq40_002	1002	\N
6012	Evidence name	\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002/evidence_collected_1_1_3	evidence_collected_1_1_3	1002	\N
6014	1.1.4. Mission, vision and goals aligned with employer needs	\N	section_1/section_1_1/section_1_1_4	section_1_1_4	1002	\N
6015	Objective	\N	section_1/section_1_1/section_1_1_4/objective_1_1_4	objective_1_1_4	1002	\N
6016	Review Questions	\N	section_1/section_1_1/section_1_1_4/review_questions_1_1_4	review_questions_1_1_4	1002	\N
6001	1.1.2. Employers embedded in VET institution planning and governance | Evidences	\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001/Upload_evidences_001		1002	\N
6017	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_4/evidence_1_1_4	evidence_1_1_4	1002	\N
6018	Quantifiable data	\N	section_1/section_1_1/section_1_1_4/quantifiable_data_1_1_4	quantifiable_data_1_1_4	1002	\N
6019	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_4/stakeholders_1_1_4	stakeholders_1_1_4	1002	\N
6020	Recommended Documentation	\N	section_1/section_1_1/section_1_1_4/documentation_1_1_4	documentation_1_1_4	1002	\N
6021	Stakeholder answers	\N	section_1/section_1_1/section_1_1_4/answers_1_1_4	answers_1_1_4	1002	\N
6022	Evidence available?	\N	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	evidence_available_1_1_4	1002	\N
6023		\N	section_1/section_1_1/section_1_1_4/group_in9zq40_003	group_in9zq40_003	1002	\N
6024	Evidence name	\N	section_1/section_1_1/section_1_1_4/group_in9zq40_003/evidence_collected_1_1_4	evidence_collected_1_1_4	1002	\N
6026	1.1.5. Strategic planning linked to identified skills needs	\N	section_1/section_1_1/section_1_1_5	section_1_1_5	1002	\N
6027	Objective	\N	section_1/section_1_1/section_1_1_5/objective_1_1_5	objective_1_1_5	1002	\N
6028	Review Questions	\N	section_1/section_1_1/section_1_1_5/review_questions_1_1_5	review_questions_1_1_5	1002	\N
6029	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_5/evidence_1_1_5	evidence_1_1_5	1002	\N
6030	Quantifiable data	\N	section_1/section_1_1/section_1_1_5/quantifiable_data_1_1_5	quantifiable_data_1_1_5	1002	\N
6031	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_5/stakeholders_1_1_5	stakeholders_1_1_5	1002	\N
6032	Recommended Documentation	\N	section_1/section_1_1/section_1_1_5/documentation_1_1_5	documentation_1_1_5	1002	\N
6033	Stakeholder answers	\N	section_1/section_1_1/section_1_1_5/answers_1_1_5	answers_1_1_5	1002	\N
6034	Evidence available?	\N	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	evidence_available_1_1_5	1002	\N
6035		\N	section_1/section_1_1/section_1_1_5/group_in9zq40_004	group_in9zq40_004	1002	\N
6036	Evidence name	\N	section_1/section_1_1/section_1_1_5/group_in9zq40_004/evidence_collected_1_1_5	evidence_collected_1_1_5	1002	\N
6038	1.2.	\N	section_1/section_1_2	section_1_2	1002	\N
6039	1.2.1.	\N	section_1/section_1_2/section_1_2_1	section_1_2_1	1002	\N
6040	Objective	\N	section_1/section_1_2/section_1_2_1/objective_1_2_1	objective_1_2_1	1002	\N
6041	Review Questions	\N	section_1/section_1_2/section_1_2_1/review_questions_1_2_1	review_questions_1_2_1	1002	\N
6042	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_1/evidence_1_2_1	evidence_1_2_1	1002	\N
6043	Quantifiable data	\N	section_1/section_1_2/section_1_2_1/quantifiable_data_1_2_1	quantifiable_data_1_2_1	1002	\N
6044	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_1/stakeholders_1_2_1	stakeholders_1_2_1	1002	\N
6045	Recommended Documentation	\N	section_1/section_1_2/section_1_2_1/documentation_1_2_1	documentation_1_2_1	1002	\N
6046	Stakeholder answers	\N	section_1/section_1_2/section_1_2_1/answers_1_2_1	answers_1_2_1	1002	\N
6047	Evidence available?	\N	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	evidence_available_1_2_1	1002	\N
6048		\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005	group_in9zq40_005	1002	\N
6049	Evidence name	\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005/evidence_collected_1_2_1	evidence_collected_1_2_1	1002	\N
6051	1.2.2.	\N	section_1/section_1_2/section_1_2_2	section_1_2_2	1002	\N
6052	Objective	\N	section_1/section_1_2/section_1_2_2/objective_1_2_2	objective_1_2_2	1002	\N
6053	Review Questions	\N	section_1/section_1_2/section_1_2_2/review_questions_1_2_2	review_questions_1_2_2	1002	\N
6054	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_2/evidence_1_2_2	evidence_1_2_2	1002	\N
6055	Quantifiable data	\N	section_1/section_1_2/section_1_2_2/quantifiable_data_1_2_2	quantifiable_data_1_2_2	1002	\N
6056	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_2/stakeholders_1_2_2	stakeholders_1_2_2	1002	\N
6057	Recommended Documentation	\N	section_1/section_1_2/section_1_2_2/documentation_1_2_2	documentation_1_2_2	1002	\N
6058	Stakeholder answers	\N	section_1/section_1_2/section_1_2_2/answers_1_2_2	answers_1_2_2	1002	\N
6059	Evidence available?	\N	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	evidence_available_1_2_2	1002	\N
6060		\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006	group_in9zq40_006	1002	\N
6061	Evidence name	\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006/evidence_collected_1_2_2	evidence_collected_1_2_2	1002	\N
6063	1.2.3.	\N	section_1/section_1_2/section_1_2_3	section_1_2_3	1002	\N
6064	Objective	\N	section_1/section_1_2/section_1_2_3/objective_1_2_3	objective_1_2_3	1002	\N
6065	Review Questions	\N	section_1/section_1_2/section_1_2_3/review_questions_1_2_3	review_questions_1_2_3	1002	\N
6066	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_3/evidence_1_2_3	evidence_1_2_3	1002	\N
6067	Quantifiable data	\N	section_1/section_1_2/section_1_2_3/quantifiable_data_1_2_3	quantifiable_data_1_2_3	1002	\N
6068	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_3/stakeholders_1_2_3	stakeholders_1_2_3	1002	\N
6069	Recommended Documentation	\N	section_1/section_1_2/section_1_2_3/documentation_1_2_3	documentation_1_2_3	1002	\N
6070	Stakeholder answers	\N	section_1/section_1_2/section_1_2_3/answers_1_2_3	answers_1_2_3	1002	\N
6071	Evidence available?	\N	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	evidence_available_1_2_3	1002	\N
6072		\N	section_1/section_1_2/section_1_2_3/group_in9zq40_007	group_in9zq40_007	1002	\N
6073	Evidence name	\N	section_1/section_1_2/section_1_2_3/group_in9zq40_007/evidence_collected_1_2_3	evidence_collected_1_2_3	1002	\N
6050	1.2.1. Programme offer aligned with industry demand | Evidences	\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005/Upload_evidences_005		1002	\N
6062	1.2.2. Work-based learning (WBL) programmes | Evidences	\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006/Upload_evidences_006		1002	\N
6075	1.2.4.	\N	section_1/section_1_2/section_1_2_4	section_1_2_4	1002	\N
6076	Objective	\N	section_1/section_1_2/section_1_2_4/objective_1_2_4	objective_1_2_4	1002	\N
6077	Review Questions	\N	section_1/section_1_2/section_1_2_4/review_questions_1_2_4	review_questions_1_2_4	1002	\N
6078	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_4/evidence_1_2_4	evidence_1_2_4	1002	\N
6079	Quantifiable data	\N	section_1/section_1_2/section_1_2_4/quantifiable_data_1_2_4	quantifiable_data_1_2_4	1002	\N
6080	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_4/stakeholders_1_2_4	stakeholders_1_2_4	1002	\N
6081	Recommended Documentation	\N	section_1/section_1_2/section_1_2_4/documentation_1_2_4	documentation_1_2_4	1002	\N
6082	Stakeholder answers	\N	section_1/section_1_2/section_1_2_4/answers_1_2_4	answers_1_2_4	1002	\N
6083	Evidence available?	\N	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	evidence_available_1_2_4	1002	\N
6084		\N	section_1/section_1_2/section_1_2_4/group_in9zq40_008	group_in9zq40_008	1002	\N
6085	Evidence name	\N	section_1/section_1_2/section_1_2_4/group_in9zq40_008/evidence_collected_1_2_4	evidence_collected_1_2_4	1002	\N
6087	1.2.5.	\N	section_1/section_1_2/section_1_2_5	section_1_2_5	1002	\N
6088	Objective	\N	section_1/section_1_2/section_1_2_5/objective_1_2_5	objective_1_2_5	1002	\N
6089	Review Questions	\N	section_1/section_1_2/section_1_2_5/review_questions_1_2_5	review_questions_1_2_5	1002	\N
6090	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_5/evidence_1_2_5	evidence_1_2_5	1002	\N
6091	Quantifiable data	\N	section_1/section_1_2/section_1_2_5/quantifiable_data_1_2_5	quantifiable_data_1_2_5	1002	\N
6092	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_5/stakeholders_1_2_5	stakeholders_1_2_5	1002	\N
6093	Recommended Documentation	\N	section_1/section_1_2/section_1_2_5/documentation_1_2_5	documentation_1_2_5	1002	\N
6094	Stakeholder answers	\N	section_1/section_1_2/section_1_2_5/answers_1_2_5	answers_1_2_5	1002	\N
6095	Evidence available?	\N	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	evidence_available_1_2_5	1002	\N
6096		\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009	group_in9zq40_009	1002	\N
6097	Evidence name	\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009/evidence_collected_1_2_5	evidence_collected_1_2_5	1002	\N
6099	1.3.	\N	section_1/section_1_3	section_1_3	1002	\N
6100	1.3.1.	\N	section_1/section_1_3/section_1_3_1	section_1_3_1	1002	\N
6101	Objective	\N	section_1/section_1_3/section_1_3_1/objective_1_3_1	objective_1_3_1	1002	\N
6102	Review Questions	\N	section_1/section_1_3/section_1_3_1/review_questions__1_3_1	review_questions__1_3_1	1002	\N
6103	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_1/evidence_1_3_1	evidence_1_3_1	1002	\N
6104	Quantifiable data	\N	section_1/section_1_3/section_1_3_1/quantifiable_data_1_3_1	quantifiable_data_1_3_1	1002	\N
6105	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_1/stakeholders_1_3_1	stakeholders_1_3_1	1002	\N
6106	Recommended Documentation	\N	section_1/section_1_3/section_1_3_1/documentation_1_3_1	documentation_1_3_1	1002	\N
6107	Stakeholder answers	\N	section_1/section_1_3/section_1_3_1/answers_1_3_1	answers_1_3_1	1002	\N
6108	Evidence available?	\N	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	evidence_available_1_3_1	1002	\N
6109		\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010	group_in9zq40_010	1002	\N
6110	Evidence name	\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010/evidence_collected_1_3_1	evidence_collected_1_3_1	1002	\N
6112	1.3.2.	\N	section_1/section_1_3/section_1_3_2	section_1_3_2	1002	\N
6113	Objective	\N	section_1/section_1_3/section_1_3_2/objective_1_3_2	objective_1_3_2	1002	\N
6114	Review Questions	\N	section_1/section_1_3/section_1_3_2/review_questions_1_3_2	review_questions_1_3_2	1002	\N
6115	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_2/evidence_1_3_2	evidence_1_3_2	1002	\N
6116	Quantifiable data	\N	section_1/section_1_3/section_1_3_2/quantifiable_data_1_3_2	quantifiable_data_1_3_2	1002	\N
6117	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_2/stakeholders_1_3_2	stakeholders_1_3_2	1002	\N
6118	Recommended Documentation	\N	section_1/section_1_3/section_1_3_2/documentation_1_3_2	documentation_1_3_2	1002	\N
6119	Stakeholder answers	\N	section_1/section_1_3/section_1_3_2/answers_1_3_2	answers_1_3_2	1002	\N
6120	Evidence available?	\N	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	evidence_available_1_3_2	1002	\N
6121		\N	section_1/section_1_3/section_1_3_2/group_in9zq40_011	group_in9zq40_011	1002	\N
6122	Evidence name	\N	section_1/section_1_3/section_1_3_2/group_in9zq40_011/evidence_collected_1_3_2	evidence_collected_1_3_2	1002	\N
6124	1.3.3.	\N	section_1/section_1_3/section_1_3_3	section_1_3_3	1002	\N
6125	Objective	\N	section_1/section_1_3/section_1_3_3/objective_1_3_3	objective_1_3_3	1002	\N
6126	Review Questions	\N	section_1/section_1_3/section_1_3_3/review_questions_1_3_3	review_questions_1_3_3	1002	\N
6127	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_3/evidence_1_3_3	evidence_1_3_3	1002	\N
6128	Quantifiable data	\N	section_1/section_1_3/section_1_3_3/quantifiable_data_1_3_3	quantifiable_data_1_3_3	1002	\N
6129	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_3/stakeholders_1_3_3	stakeholders_1_3_3	1002	\N
6130	Recommended Documentation	\N	section_1/section_1_3/section_1_3_3/documentation_1_3_3	documentation_1_3_3	1002	\N
6310		\N	evidence_collected_4_1_5	evidence_collected_4_1_5	1006	\N
6098	1.2.5. Resources to deliver WBL and industry aligned programmes | Evidences	\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009/Upload_evidences_009		1002	\N
6111	1.3.1. Careers advice and guidance (CAG) with capacity to introduce Career Development Centre (CDC) structures | Evidences	\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010/Upload_evidences_010		1002	\N
6131	Stakeholder answers	\N	section_1/section_1_3/section_1_3_3/answers_1_3_3	answers_1_3_3	1002	\N
6132	Evidence available?	\N	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	evidence_available_1_3_3	1002	\N
6133		\N	section_1/section_1_3/section_1_3_3/group_in9zq40_012	group_in9zq40_012	1002	\N
6134	Evidence name	\N	section_1/section_1_3/section_1_3_3/group_in9zq40_012/evidence_collected_1_3_3	evidence_collected_1_3_3	1002	\N
6136	1.3.4.	\N	section_1/section_1_3/section_1_3_4	section_1_3_4	1002	\N
6137	Objective	\N	section_1/section_1_3/section_1_3_4/objective_1_3_4	objective_1_3_4	1002	\N
6138	Review Questions	\N	section_1/section_1_3/section_1_3_4/review_questions_1_3_4	review_questions_1_3_4	1002	\N
6139	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_4/evidence_1_3_4	evidence_1_3_4	1002	\N
6140	Quantifiable data	\N	section_1/section_1_3/section_1_3_4/quantifiable_data_1_3_4	quantifiable_data_1_3_4	1002	\N
6141	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_4/stakeholders_1_3_4	stakeholders_1_3_4	1002	\N
6142	Recommended Documentation	\N	section_1/section_1_3/section_1_3_4/documentation_1_3_4	documentation_1_3_4	1002	\N
6143	Stakeholder answers	\N	section_1/section_1_3/section_1_3_4/answers_1_3_4	answers_1_3_4	1002	\N
6144	Evidence available?	\N	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	evidence_available_1_3_4	1002	\N
6145		\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013	group_in9zq40_013	1002	\N
6146	Evidence name	\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013/evidence_collected_1_3_4	evidence_collected_1_3_4	1002	\N
6148	1.3.5.	\N	section_1/section_1_3/section_1_3_5	section_1_3_5	1002	\N
6149	Objective	\N	section_1/section_1_3/section_1_3_5/objective_1_3_5	objective_1_3_5	1002	\N
6150	Review Questions	\N	section_1/section_1_3/section_1_3_5/review_questions_1_3_5	review_questions_1_3_5	1002	\N
6151	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_5/evidence_1_3_5	evidence_1_3_5	1002	\N
6152	Quantifiable data	\N	section_1/section_1_3/section_1_3_5/quantifiable_data_1_3_5	quantifiable_data_1_3_5	1002	\N
6153	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_5/stakeholders_1_3_5	stakeholders_1_3_5	1002	\N
6154	Recommended Documentation	\N	section_1/section_1_3/section_1_3_5/documentation_1_3_5	documentation_1_3_5	1002	\N
6155	Stakeholder answers	\N	section_1/section_1_3/section_1_3_5/answers_1_3_5	answers_1_3_5	1002	\N
6156	Evidence available?	\N	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	evidence_available_1_3_5	1002	\N
6157		\N	section_1/section_1_3/section_1_3_5/group_in9zq40_014	group_in9zq40_014	1002	\N
6158	Evidence name	\N	section_1/section_1_3/section_1_3_5/group_in9zq40_014/evidence_collected_1_3_5	evidence_collected_1_3_5	1002	\N
6160	hidden	\N	hidden	\N	4251	\N
6161	Institution Name	\N	Institution_Name	\N	4251	\N
6162	Institution Logo	\N	Institution_Logo	\N	4251	\N
6163	Primary Location	\N	group_uz3tz41	group_uz3tz41	4251	\N
6164	Address	\N	group_uz3tz41/Address	\N	4251	\N
6165	region	\N	group_uz3tz41/region	\N	4251	\N
6166	governorate	\N	group_uz3tz41/governorate	\N	4251	\N
6167	Other Locations	\N	Other_Locations	\N	4251	\N
6168	Contact Information	\N	group_qq8ao31	group_qq8ao31	4251	\N
6169	Focal Point Name	\N	group_qq8ao31/Focal_Point_Name	\N	4251	\N
6170	Email	\N	group_qq8ao31/Email	\N	4251	\N
6171	Mobile phone	\N	group_qq8ao31/Mobile_phone	\N	4251	\N
6172	Telephone	\N	group_qq8ao31/Telephone	\N	4251	\N
6173	Year of Establishment	\N	Year_of_Establishment	Year_of_Establishment	4251	\N
6174	Total Surface Area (m2)	\N	Total_Surface_Area_m2	\N	4251	\N
6175	Available facilities	\N	Available_facilities	\N	4251	\N
6176	Accreditation body	\N	Accreditation_body	\N	4251	\N
6177	TVET Programs Level	\N	TVET_Programs_Level	\N	4251	\N
6178	Number of Programs	\N	Number_of_Programs	\N	4251	\N
6179	Training Programs Economic Sectors	\N	Training_Programs_Economic_Sectors	\N	4251	\N
6180	Number of full-time students	\N	Number_of_full_time_students	\N	4251	\N
6181	Number of part-time students	\N	Number_of_part_time_students	\N	4251	\N
6182	Age group of students trained	\N	Age_group_of_students_trained	\N	4251	\N
6183	Any other relevant background information	\N	Any_other_relevant_b_ckground_information	\N	4251	\N
6184	File_name	\N	section5_step1	section5_step1	1004	\N
6185		\N	banner	banner	1004	\N
6186	Hidden Locator ID	\N	_locatorId	_locatorId	1004	\N
6187	Hidden TodoID	\N	_todoId	_todoId	1004	\N
6188	Hidden User application	\N	_appUser	_appUser	1004	\N
6189		\N	answers_5_1_1	answers_5_1_1	1004	\N
6190		\N	evidence_collected_5_1_1	evidence_collected_5_1_1	1004	\N
6191		\N	answers_5_1_2	answers_5_1_2	1004	\N
6192		\N	evidence_collected_5_1_2	evidence_collected_5_1_2	1004	\N
6193		\N	answers_5_1_3	answers_5_1_3	1004	\N
6194		\N	evidence_collected_5_1_3	evidence_collected_5_1_3	1004	\N
6195		\N	answers_5_1_4	answers_5_1_4	1004	\N
6196		\N	evidence_collected_5_1_4	evidence_collected_5_1_4	1004	\N
6197		\N	answers_5_1_5	answers_5_1_5	1004	\N
6198		\N	evidence_collected_5_1_5	evidence_collected_5_1_5	1004	\N
6199	Section 5: Infrastructure	\N	fup_section_5	fup_section_5	1004	\N
6200	5.1. Managing campus infrastructure	\N	fup_section_5/fup_section_5_1	fup_section_5_1	1004	\N
6251	5.1.1. Infrastructure capacity to accommodate new programmes and learners	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1	fup_section_5_1_1	1004	\N
6311	Section 4: Greening of TVET	\N	fup_section_4	fup_section_4	1006	\N
6147	1.3.4. Employability (soft) Skills | Evidences	\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013/Upload_evidences_013		1002	\N
6252	Objective	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_objective_5_1_1	fup_objective_5_1_1	1004	\N
6253	Stakeholder responses	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	fup_answers_5_1_1	1004	\N
6254	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_evidence_collected_5_1_1	fup_evidence_collected_5_1_1	1004	\N
6255	Score category	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	fup_Score_category_5_1_1	1004	\N
6256	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements1_5_1_1	fup_capacity_building_requirements1_5_1_1	1004	\N
6257	Facilitator Comments	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	fup_facilitator_comments_5_1_1	1004	\N
6258	Score	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	fup_score_5_1_1	1004	\N
6259	5.1.2. Providing an attractive learning and training environment	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2	fup_section_5_1_2	1004	\N
6260	Objective	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_objective_5_1_2	fup_objective_5_1_2	1004	\N
6261	Stakeholder responses	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	fup_answers_5_1_2	1004	\N
6262	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_evidence_collected_5_1_2	fup_evidence_collected_5_1_2	1004	\N
6263	Score category	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	fup_Score_category_5_1_2	1004	\N
6264	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	fup_capacity_building_requirements_5_1_2	1004	\N
6265	Facilitator Comments	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	fup_facilitator_comments_5_1_2	1004	\N
6266	Score	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	fup_score_5_1_2	1004	\N
6267	5.1.3. Ensuring a safe training environment	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3	fup_section_5_1_3	1004	\N
6268	Objective	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_objective_5_1_3	fup_objective_5_1_3	1004	\N
6269	Stakeholder answers	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	fup_answers_5_1_3	1004	\N
6270	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_evidence_collected_5_1_3	fup_evidence_collected_5_1_3	1004	\N
6271	Score category	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	fup_Score_category_5_1_3	1004	\N
6272	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	fup_capacity_building_requirements_5_1_3	1004	\N
6273	Facilitator Comments	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	fup_facilitator_comments_5_1_3	1004	\N
6274	Score	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	fup_score_5_1_3	1004	\N
6275	5.1.4 Maintenance planning	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4	fup_section_5_1_4	1004	\N
6276	Objective	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_objective_5_1_4	fup_objective_5_1_4	1004	\N
6277	Stakeholder answers	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	fup_answers_5_1_4	1004	\N
6278	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_evidence_collected_5_1_4	fup_evidence_collected_5_1_4	1004	\N
6279	Score category	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	fup_Score_category_5_1_4	1004	\N
6280	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	fup_capacity_building_requirements_5_1_4	1004	\N
6281	Facilitator Comments	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	fup_facilitator_comments_5_1_4	1004	\N
6282	Score	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	fup_score_5_1_4	1004	\N
6283	5.1.5. Digital Resources	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5	fup_section_5_1_5	1004	\N
6284	Objective	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_objective_5_1_5	fup_objective_5_1_5	1004	\N
6285	Stakeholder answers	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	fup_answers_5_1_5	1004	\N
6286	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_evidence_collected_5_1_5	fup_evidence_collected_5_1_5	1004	\N
6287	Score category	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	fup_Score_category_5_1_5	1004	\N
6288	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	fup_capacity_building_requirements_5_1_5	1004	\N
6289	Facilitator Comments	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	fup_facilitator_comments_5_1_5	1004	\N
6290	Score	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	fup_score_5_1_5	1004	\N
6291		\N	fup_section_5/fup_section_5_1/fup_score_5_1	fup_score_5_1	1004	\N
6292	Section status	\N	fup_status	fup_status	1004	\N
6293	Status	\N	fup_status/fup_status_select	fup_status_select	1004	\N
6294	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1004	\N
6295	Validator comment	\N	fup_status/fup_comment	fup_comment	1004	\N
6296	File_name	\N	section4_step1	section4_step1	1006	\N
6297		\N	banner	banner	1006	\N
6298	Hidden Locator ID	\N	_locatorId	_locatorId	1006	\N
6299	Hidden TodoID	\N	_todoId	_todoId	1006	\N
6300	Hidden User application	\N	_appUser	_appUser	1006	\N
6301		\N	answers_4_1_1	answers_4_1_1	1006	\N
6302		\N	evidence_collected_4_1_1	evidence_collected_4_1_1	1006	\N
6303		\N	answers_4_1_2	answers_4_1_2	1006	\N
6304		\N	evidence_collected_4_1_2	evidence_collected_4_1_2	1006	\N
6305		\N	answers_4_1_3	answers_4_1_3	1006	\N
6306		\N	evidence_collected_4_1_3	evidence_collected_4_1_3	1006	\N
6307		\N	answers_4_1_4	answers_4_1_4	1006	\N
6308		\N	evidence_collected_4_1_4	evidence_collected_4_1_4	1006	\N
6312	4.1. Introduction of Green skills, resources, and practices	\N	fup_section_4/fup_section_4_1	fup_section_4_1	1006	\N
6313	4.1.1. Green Campus	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1	fup_section_4_1_1	1006	\N
6314	Objective	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_objective_4_1_1	fup_objective_4_1_1	1006	\N
6315	Stakeholder responses	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	fup_answers_4_1_1	1006	\N
6316	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_evidence_collected_4_1_1	fup_evidence_collected_4_1_1	1006	\N
6317	Score category	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	fup_Score_category_4_1_1	1006	\N
6318	Identified Capacity Building Requirements	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	fup_capacity_building_requirements1_4_1_1	1006	\N
6319	Facilitator Comments	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	fup_facilitator_comments_4_1_1	1006	\N
6320	Score	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	fup_score_4_1_1	1006	\N
6321	4.1.2. Green Curriculum and Training	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2	fup_section_4_1_2	1006	\N
6322	Objective	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_objective_4_1_2	fup_objective_4_1_2	1006	\N
6323	Stakeholder responses	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	fup_answers_4_1_2	1006	\N
6324	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_evidence_collected_4_1_2	fup_evidence_collected_4_1_2	1006	\N
6325	Score category	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	fup_Score_category_4_1_2	1006	\N
6326	Identified Capacity Building Requirements	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	fup_capacity_building_requirements_4_1_2	1006	\N
6327	Facilitator Comments	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	fup_facilitator_comments_4_1_2	1006	\N
6328	Score	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	fup_score_4_1_2	1006	\N
6329	4.1.3. Green Culture	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3	fup_section_4_1_3	1006	\N
6330	Objective	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_objective_4_1_3	fup_objective_4_1_3	1006	\N
6331	Stakeholder answers	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	fup_answers_4_1_3	1006	\N
6332	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_evidence_collected_4_1_3	fup_evidence_collected_4_1_3	1006	\N
6333	Score category	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	fup_Score_category_4_1_3	1006	\N
6334	Identified Capacity Building Requirements	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	fup_capacity_building_requirements_4_1_3	1006	\N
6335	Facilitator Comments	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	fup_facilitator_comments_4_1_3	1006	\N
6336	Score	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	fup_score_4_1_3	1006	\N
6337	4.1.4. Green Community	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4	fup_section_4_1_4	1006	\N
6338	Objective	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_objective_4_1_4	fup_objective_4_1_4	1006	\N
6339	Stakeholder answers	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	fup_answers_4_1_4	1006	\N
6340	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_evidence_collected_4_1_4	fup_evidence_collected_4_1_4	1006	\N
6341	Score category	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	fup_Score_category_4_1_4	1006	\N
6342	Identified Capacity Building Requirements	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	fup_capacity_building_requirements_4_1_4	1006	\N
6343	Facilitator Comments	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	fup_facilitator_comments_4_1_4	1006	\N
6344	Score	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	fup_score_4_1_4	1006	\N
6345	4.1.5. Green Strategy/Policy	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5	fup_section_4_1_5	1006	\N
6346	Objective	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_objective_4_1_5	fup_objective_4_1_5	1006	\N
6347	Stakeholder answers	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	fup_answers_4_1_5	1006	\N
6348	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_evidence_collected_4_1_5	fup_evidence_collected_4_1_5	1006	\N
6349	Score category	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	fup_Score_category_4_1_5	1006	\N
6350	Identified Capacity Building Requirements	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	fup_capacity_building_requirements_4_1_5	1006	\N
6351	Facilitator Comments	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	fup_facilitator_comments_4_1_5	1006	\N
6352	Score	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	fup_score_4_1_5	1006	\N
6353		\N	fup_section_4/fup_section_4_1/fup_score_4_1	fup_score_4_1	1006	\N
6354	Section status	\N	fup_status	fup_status	1006	\N
6355	Status	\N	fup_status/fup_status_select	fup_status_select	1006	\N
6356	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1006	\N
6357	Validator comment	\N	fup_status/fup_comment	fup_comment	1006	\N
6358		\N	banner	banner	1007	\N
6359	Hidden Locator ID	\N	_locatorId	_locatorId	1007	\N
6360	Hidden TodoID	\N	_todoId	_todoId	1007	\N
6361	Hidden User application	\N	_appUser	_appUser	1007	\N
6362	Section 4: Greening of TVET	\N	section_4	section_4	1007	\N
6363	4.1. Introduction of Green skills, resources, and practices	\N	section_4/section_4_1	section_4_1	1007	\N
6364	4.1.1. Green Campus	\N	section_4/section_4_1/section_4_1_1	section_4_1_1	1007	\N
6365	Objective	\N	section_4/section_4_1/section_4_1_1/objective_4_1_1	objective_4_1_1	1007	\N
6422		\N	section_4/section_4_1/section_4_1_5/group_in9zq40_004	group_in9zq40_004	1007	\N
6366	Review Questions	\N	section_4/section_4_1/section_4_1_1/review_questions_4_1_1	review_questions_4_1_1	1007	\N
6367	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_1/evidence_4_1_1	evidence_4_1_1	1007	\N
6368	Quantifiable data	\N	section_4/section_4_1/section_4_1_1/quantifiable_data_4_1_1	quantifiable_data_4_1_1	1007	\N
6369	Recommended stakeholders for consultation	\N	section_4/section_4_1/section_4_1_1/stakeholders_4_1_1	stakeholders_4_1_1	1007	\N
6370	Recommended Documentation	\N	section_4/section_4_1/section_4_1_1/documentation_4_1_1	documentation_4_1_1	1007	\N
6371	Stakeholder responses	\N	section_4/section_4_1/section_4_1_1/answers_4_1_1	answers_4_1_1	1007	\N
6372	Evidence available?	\N	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	evidence_available_4_1_1	1007	\N
6373	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_1/evidence_collected_4_1_1	evidence_collected_4_1_1	1007	\N
6374		\N	section_4/section_4_1/section_4_1_1/group_in9zq40	group_in9zq40	1007	\N
6376	4.1.2. Green Curriculum and Training	\N	section_4/section_4_1/section_4_1_2	section_4_1_2	1007	\N
6377	Objective	\N	section_4/section_4_1/section_4_1_2/objective_4_1_2	objective_4_1_2	1007	\N
6378	Review Questions	\N	section_4/section_4_1/section_4_1_2/review_questions_4_1_2	review_questions_4_1_2	1007	\N
6379	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_2/evidence_4_1_2	evidence_4_1_2	1007	\N
6380	Quantifiable data	\N	section_4/section_4_1/section_4_1_2/quantifiable_data_4_1_2	quantifiable_data_4_1_2	1007	\N
6381	Recommended stakeholders for consultation	\N	section_4/section_4_1/section_4_1_2/stakeholders_4_1_2	stakeholders_4_1_2	1007	\N
6382	Recommended Documentation	\N	section_4/section_4_1/section_4_1_2/documentation_4_1_2	documentation_4_1_2	1007	\N
6383	Stakeholder responses	\N	section_4/section_4_1/section_4_1_2/answers_4_1_2	answers_4_1_2	1007	\N
6384	Evidence available?	\N	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	evidence_available_4_1_2	1007	\N
6385	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_2/evidence_collected_4_1_2	evidence_collected_4_1_2	1007	\N
6386		\N	section_4/section_4_1/section_4_1_2/group_in9zq40_001	group_in9zq40_001	1007	\N
6388	4.1.3. Green Culture	\N	section_4/section_4_1/section_4_1_3	section_4_1_3	1007	\N
6389	Objective	\N	section_4/section_4_1/section_4_1_3/objective_4_1_3	objective_4_1_3	1007	\N
6390	Review Questions	\N	section_4/section_4_1/section_4_1_3/review_questions_4_1_3	review_questions_4_1_3	1007	\N
6391	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_3/evidence_4_1_3	evidence_4_1_3	1007	\N
6392	Quantifiable data	\N	section_4/section_4_1/section_4_1_3/quantifiable_data_4_1_3	quantifiable_data_4_1_3	1007	\N
6393	Recommended stakeholders for consultation	\N	section_4/section_4_1/section_4_1_3/stakeholders_4_1_3	stakeholders_4_1_3	1007	\N
6394	Recommended Documentation	\N	section_4/section_4_1/section_4_1_3/documentation_4_1_3	documentation_4_1_3	1007	\N
6395	Stakeholder answers	\N	section_4/section_4_1/section_4_1_3/answers_4_1_3	answers_4_1_3	1007	\N
6396	Evidence available?	\N	section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	evidence_available_4_1_3	1007	\N
6397	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_3/evidence_collected_4_1_3	evidence_collected_4_1_3	1007	\N
6398		\N	section_4/section_4_1/section_4_1_3/group_in9zq40_002	group_in9zq40_002	1007	\N
6400	4.1.4. Green Community	\N	section_4/section_4_1/section_4_1_4	section_4_1_4	1007	\N
6401	Objective	\N	section_4/section_4_1/section_4_1_4/objective_4_1_4	objective_4_1_4	1007	\N
6402	Review Questions	\N	section_4/section_4_1/section_4_1_4/review_questions_4_1_4	review_questions_4_1_4	1007	\N
6403	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_4/evidence_4_1_4	evidence_4_1_4	1007	\N
6404	Quantifiable data	\N	section_4/section_4_1/section_4_1_4/quantifiable_data_4_1_4	quantifiable_data_4_1_4	1007	\N
6405	Recommended stakeholders for consultation	\N	section_4/section_4_1/section_4_1_4/stakeholders_4_1_4	stakeholders_4_1_4	1007	\N
6406	Recommended Documentation	\N	section_4/section_4_1/section_4_1_4/documentation_4_1_4	documentation_4_1_4	1007	\N
6407	Stakeholder answers	\N	section_4/section_4_1/section_4_1_4/answers_4_1_4	answers_4_1_4	1007	\N
6408	Evidence available?	\N	section_4/section_4_1/section_4_1_4/evidence_available_4_1_4	evidence_available_4_1_4	1007	\N
6409	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_4/evidence_collected_4_1_4	evidence_collected_4_1_4	1007	\N
6410		\N	section_4/section_4_1/section_4_1_4/group_in9zq40_003	group_in9zq40_003	1007	\N
6412	4.1.5. Green Strategy/Policy	\N	section_4/section_4_1/section_4_1_5	section_4_1_5	1007	\N
6413	Objective	\N	section_4/section_4_1/section_4_1_5/objective_4_1_5	objective_4_1_5	1007	\N
6414	Review Questions	\N	section_4/section_4_1/section_4_1_5/review_questions_4_1_5	review_questions_4_1_5	1007	\N
6415	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_5/evidence_4_1_5	evidence_4_1_5	1007	\N
6416	Quantifiable data	\N	section_4/section_4_1/section_4_1_5/quantifiable_data_4_1_5	quantifiable_data_4_1_5	1007	\N
6417	Recommended stakeholders for consultation	\N	section_4/section_4_1/section_4_1_5/stakeholders_4_1_5	stakeholders_4_1_5	1007	\N
6418	Recommended Documentation	\N	section_4/section_4_1/section_4_1_5/documentation_4_1_5	documentation_4_1_5	1007	\N
6419	Stakeholder answers	\N	section_4/section_4_1/section_4_1_5/answers_4_1_5	answers_4_1_5	1007	\N
6420	Evidence available?	\N	section_4/section_4_1/section_4_1_5/evidence_available_4_1_5	evidence_available_4_1_5	1007	\N
6421	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_5/evidence_collected_4_1_5	evidence_collected_4_1_5	1007	\N
6387	4.1.2. Green Curriculum and Training | Evidences	\N	section_4/section_4_1/section_4_1_2/group_in9zq40_001/Upload_evidences_001		1007	\N
6399	4.1.3. Green Culture | Evidences	\N	section_4/section_4_1/section_4_1_3/group_in9zq40_002/Upload_evidences_002		1007	\N
6411	4.1.4. Green Community | Evidences	\N	section_4/section_4_1/section_4_1_4/group_in9zq40_003/Upload_evidences_003		1007	\N
6424	File_name	\N	section3_step1	section3_step1	1008	\N
6425		\N	banner	banner	1008	\N
6426	Hidden Locator ID	\N	_locatorId	_locatorId	1008	\N
6427	Hidden TodoID	\N	_todoId	_todoId	1008	\N
6428	Hidden User application	\N	_appUser	_appUser	1008	\N
6429		\N	answers_3_1_1	answers_3_1_1	1008	\N
6430		\N	evidence_collected_3_1_1	evidence_collected_3_1_1	1008	\N
6431		\N	answers_3_1_2	answers_3_1_2	1008	\N
6432		\N	evidence_collected_3_1_2	evidence_collected_3_1_2	1008	\N
6433		\N	answers_3_1_3	answers_3_1_3	1008	\N
6434		\N	evidence_collected_3_1_3	evidence_collected_3_1_3	1008	\N
6435		\N	answers_3_1_4	answers_3_1_4	1008	\N
6436		\N	evidence_collected_3_1_4	evidence_collected_3_1_4	1008	\N
6437		\N	answers_3_1_5	answers_3_1_5	1008	\N
6438		\N	evidence_collected_3_1_5	evidence_collected_3_1_5	1008	\N
6439		\N	answers_3_2_1	answers_3_2_1	1008	\N
6440		\N	evidence_collected_3_2_1	evidence_collected_3_2_1	1008	\N
6441		\N	answers_3_2_2	answers_3_2_2	1008	\N
6442		\N	evidence_collected_3_2_2	evidence_collected_3_2_2	1008	\N
6443		\N	answers_3_2_3	answers_3_2_3	1008	\N
6444		\N	evidence_collected_3_2_3	evidence_collected_3_2_3	1008	\N
6445		\N	answers_3_2_4	answers_3_2_4	1008	\N
6446		\N	evidence_collected_3_2_4	evidence_collected_3_2_4	1008	\N
6447		\N	answers_3_2_5	answers_3_2_5	1008	\N
6448		\N	evidence_collected_3_2_5	evidence_collected_3_2_5	1008	\N
6449	Section 3: Access and Inclusion	\N	fup_section_3	fup_section_3	1008	\N
6450	3.1. Promoting Access and Inclusion	\N	fup_section_3/fup_section_3_1	fup_section_3_1	1008	\N
6451	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI)	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1	fup_section_3_1_1	1008	\N
6452	Objective	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_objective_3_1_1	fup_objective_3_1_1	1008	\N
6453	Stakeholder responses	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_answers_3_1_1	fup_answers_3_1_1	1008	\N
6454	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_evidence_collected_3_1_1	fup_evidence_collected_3_1_1	1008	\N
6455	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_Score_category_3_1_1	fup_Score_category_3_1_1	1008	\N
6456	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements1_3_1_1	fup_capacity_building_requirements1_3_1_1	1008	\N
6457	Facilitator Comments	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	fup_facilitator_comments_3_1_1	1008	\N
6458	Score	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	fup_score_3_1_1	1008	\N
6459	3.1.2. Inclusive Leadership and Staff	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2	fup_section_3_1_2	1008	\N
6460	Objective	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_objective_3_1_2	fup_objective_3_1_2	1008	\N
6461	Stakeholder responses	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_answers_3_1_2	fup_answers_3_1_2	1008	\N
6462	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_evidence_collected_3_1_2	fup_evidence_collected_3_1_2	1008	\N
6463	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_Score_category_3_1_2	fup_Score_category_3_1_2	1008	\N
6464	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	fup_capacity_building_requirements_3_1_2	1008	\N
6465	Facilitator Comments	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	fup_facilitator_comments_3_1_2	1008	\N
6466	Score	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	fup_score_3_1_2	1008	\N
6467	3.1.3 Design and delivery of inclusive training programmes	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3	fup_section_3_1_3	1008	\N
6468	Objective	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_objective_3_1_3	fup_objective_3_1_3	1008	\N
6469	Stakeholder answers	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_answers_3_1_3	fup_answers_3_1_3	1008	\N
6470	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_evidence_collected_3_1_3	fup_evidence_collected_3_1_3	1008	\N
6471	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_Score_category_3_1_3	fup_Score_category_3_1_3	1008	\N
6472	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	fup_capacity_building_requirements_3_1_3	1008	\N
6473	Facilitator Comments	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	fup_facilitator_comments_3_1_3	1008	\N
6474	Score	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	fup_score_3_1_3	1008	\N
6475	3.1.4. Campus Accessibility	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4	fup_section_3_1_4	1008	\N
6476	Objective	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_objective_3_1_4	fup_objective_3_1_4	1008	\N
6477	Stakeholder answers	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_answers_3_1_4	fup_answers_3_1_4	1008	\N
6478	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_evidence_collected_3_1_4	fup_evidence_collected_3_1_4	1008	\N
6479	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_Score_category_3_1_4	fup_Score_category_3_1_4	1008	\N
6480	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	fup_capacity_building_requirements_3_1_4	1008	\N
6481	Facilitator Comments	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	fup_facilitator_comments_3_1_4	1008	\N
6482	Score	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	fup_score_3_1_4	1008	\N
6483	3.1.5. Learner Voice	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5	fup_section_3_1_5	1008	\N
6534	Section status	\N	fup_status	fup_status	1008	\N
6484	Objective	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_objective_3_1_5	fup_objective_3_1_5	1008	\N
6485	Stakeholder answers	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_answers_3_1_5	fup_answers_3_1_5	1008	\N
6486	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_evidence_collected_3_1_5	fup_evidence_collected_3_1_5	1008	\N
6487	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_Score_category_3_1_5	fup_Score_category_3_1_5	1008	\N
6488	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	fup_capacity_building_requirements_3_1_5	1008	\N
6489	Facilitator Comments	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	fup_facilitator_comments_3_1_5	1008	\N
6490	Score	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	fup_score_3_1_5	1008	\N
6491		\N	fup_section_3/fup_section_3_1/fup_score_3_1	fup_score_3_1	1008	\N
6492	3.2. Marketing and Student Support	\N	fup_section_3/fup_section_3_2	fup_section_3_2	1008	\N
6493	3.2.1. Marketing of training opportunities	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1	fup_section_3_2_1	1008	\N
6494	Objective	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_objective_3_2_1	fup_objective_3_2_1	1008	\N
6495	Stakeholder answers	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_answers_3_2_1	fup_answers_3_2_1	1008	\N
6496	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_evidence_collected_3_2_1	fup_evidence_collected_3_2_1	1008	\N
6497	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_Score_category_3_2_1	fup_Score_category_3_2_1	1008	\N
6498	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	fup_capacity_building_requirements_3_2_1	1008	\N
6499	Facilitator Comments	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	fup_facilitator_comments_3_2_1	1008	\N
6500	Score	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	fup_score_3_2_1	1008	\N
6501	3.2.2. Scholarship management to promote access and inclusion	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2	fup_section_3_2_2	1008	\N
6502	Objective	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_objective_3_2_2	fup_objective_3_2_2	1008	\N
6503	Stakeholder answers	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_answers_3_2_2	fup_answers_3_2_2	1008	\N
6504	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_evidence_collected_3_2_2	fup_evidence_collected_3_2_2	1008	\N
6505	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_Score_category_3_2_2	fup_Score_category_3_2_2	1008	\N
6506	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	fup_capacity_building_requirements_3_2_2	1008	\N
6507	Facilitator Comments	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	fup_facilitator_comments_3_2_2	1008	\N
6508	Score	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	fup_score_3_2_2	1008	\N
6509	3.2.3. Student Services and Pastoral Care	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3	fup_section_3_2_3	1008	\N
6510	Objective	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_objective_3_2_3	fup_objective_3_2_3	1008	\N
6511	Stakeholder answers	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_answers_3_2_3	fup_answers_3_2_3	1008	\N
6512	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_evidence_collected_3_2_3	fup_evidence_collected_3_2_3	1008	\N
6513	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_Score_category_3_2_3	fup_Score_category_3_2_3	1008	\N
6514	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	fup_capacity_building_requirements_3_2_3	1008	\N
6515	Facilitator Comments	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	fup_facilitator_comments_3_2_3	1008	\N
6516	Score	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	fup_score_3_2_3	1008	\N
6517	3.2.4. Alumni	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4	fup_section_3_2_4	1008	\N
6518	Objective	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_objective_3_2_4	fup_objective_3_2_4	1008	\N
6519	Stakeholder answers	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_answers_3_2_4	fup_answers_3_2_4	1008	\N
6520	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_evidence_collected_3_2_4	fup_evidence_collected_3_2_4	1008	\N
6521	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_Score_category_3_2_4	fup_Score_category_3_2_4	1008	\N
6522	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	fup_capacity_building_requirements_3_2_4	1008	\N
6523	Facilitator Comments	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	fup_facilitator_comments_3_2_4	1008	\N
6524	Score	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	fup_score_3_2_4	1008	\N
6525	3.2.5 Linking learners to wider initiatives and exchange programmes	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5	fup_section_3_2_5	1008	\N
6526	Objective	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_objective_3_2_5	fup_objective_3_2_5	1008	\N
6527	Stakeholder answers	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_answers_3_2_5	fup_answers_3_2_5	1008	\N
6528	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_evidence_collected_3_2_5	fup_evidence_collected_3_2_5	1008	\N
6529	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_Score_category_3_2_5	fup_Score_category_3_2_5	1008	\N
6530	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	fup_capacity_building_requirements_3_2_5	1008	\N
6531	Facilitator Comments	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	fup_facilitator_comments_3_2_5	1008	\N
6532	Score	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	fup_score_3_2_5	1008	\N
6533		\N	fup_section_3/fup_section_3_2/fup_score_3_2	fup_score_3_2	1008	\N
6535	Status	\N	fup_status/fup_status_select	fup_status_select	1008	\N
6536	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1008	\N
6537	Validator comment	\N	fup_status/fup_comment	fup_comment	1008	\N
6538		\N	banner	banner	1009	\N
6539	Hidden Locator ID	\N	_locatorId	_locatorId	1009	\N
6540	Hidden TodoID	\N	_todoId	_todoId	1009	\N
6541	Hidden User application	\N	_appUser	_appUser	1009	\N
6542	Section 3: Access and Inclusion	\N	section_3	section_3	1009	\N
6543	3.1. Promoting Access and Inclusion	\N	section_3/section_3_1	section_3_1	1009	\N
6544	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI)	\N	section_3/section_3_1/section_3_1_1	section_3_1_1	1009	\N
6545	Objective	\N	section_3/section_3_1/section_3_1_1/objective_3_1_1	objective_3_1_1	1009	\N
6546	Review Questions	\N	section_3/section_3_1/section_3_1_1/review_questions_3_1_1	review_questions_3_1_1	1009	\N
6547	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_1/evidence_3_1_1	evidence_3_1_1	1009	\N
6548	Quantifiable data	\N	section_3/section_3_1/section_3_1_1/quantifiable_data_3_1_1	quantifiable_data_3_1_1	1009	\N
6549	Recommended stakeholders for consultation	\N	section_3/section_3_1/section_3_1_1/stakeholders_3_1_1	stakeholders_3_1_1	1009	\N
6550	Recommended Documentation	\N	section_3/section_3_1/section_3_1_1/documentation_3_1_1	documentation_3_1_1	1009	\N
6551	Stakeholder responses	\N	section_3/section_3_1/section_3_1_1/answers_3_1_1	answers_3_1_1	1009	\N
6552	Evidence available?	\N	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	evidence_available_3_1_1	1009	\N
6553	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_1/evidence_collected_3_1_1	evidence_collected_3_1_1	1009	\N
6554		\N	section_3/section_3_1/section_3_1_1/group_in9zq40	group_in9zq40	1009	\N
6556	3.1.2. Inclusive Leadership and Staff	\N	section_3/section_3_1/section_3_1_2	section_3_1_2	1009	\N
6557	Objective	\N	section_3/section_3_1/section_3_1_2/objective_3_1_2	objective_3_1_2	1009	\N
6558	Review Questions	\N	section_3/section_3_1/section_3_1_2/review_questions_3_1_2	review_questions_3_1_2	1009	\N
6559	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_2/evidence_3_1_2	evidence_3_1_2	1009	\N
6560	Quantifiable data	\N	section_3/section_3_1/section_3_1_2/quantifiable_data_3_1_2	quantifiable_data_3_1_2	1009	\N
6561	Recommended stakeholders for consultation	\N	section_3/section_3_1/section_3_1_2/stakeholders_3_1_2	stakeholders_3_1_2	1009	\N
6562	Recommended Documentation	\N	section_3/section_3_1/section_3_1_2/documentation_3_1_2	documentation_3_1_2	1009	\N
6563	Stakeholder responses	\N	section_3/section_3_1/section_3_1_2/answers_3_1_2	answers_3_1_2	1009	\N
6564	Evidence available?	\N	section_3/section_3_1/section_3_1_2/evidence_available_3_1_2	evidence_available_3_1_2	1009	\N
6565	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_2/evidence_collected_3_1_2	evidence_collected_3_1_2	1009	\N
6566		\N	section_3/section_3_1/section_3_1_2/group_in9zq40_001	group_in9zq40_001	1009	\N
6568	3.1.3 Design and delivery of inclusive training programmes	\N	section_3/section_3_1/section_3_1_3	section_3_1_3	1009	\N
6569	Objective	\N	section_3/section_3_1/section_3_1_3/objective_3_1_3	objective_3_1_3	1009	\N
6570	Review Questions	\N	section_3/section_3_1/section_3_1_3/review_questions_3_1_3	review_questions_3_1_3	1009	\N
6571	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_3/evidence_3_1_3	evidence_3_1_3	1009	\N
6572	Quantifiable data	\N	section_3/section_3_1/section_3_1_3/quantifiable_data_3_1_3	quantifiable_data_3_1_3	1009	\N
6573	Recommended stakeholders for consultation	\N	section_3/section_3_1/section_3_1_3/stakeholders_3_1_3	stakeholders_3_1_3	1009	\N
6574	Recommended Documentation	\N	section_3/section_3_1/section_3_1_3/documentation_3_1_3	documentation_3_1_3	1009	\N
6575	Stakeholder answers	\N	section_3/section_3_1/section_3_1_3/answers_3_1_3	answers_3_1_3	1009	\N
6576	Evidence available?	\N	section_3/section_3_1/section_3_1_3/evidence_available_3_1_3	evidence_available_3_1_3	1009	\N
6577	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_3/evidence_collected_3_1_3	evidence_collected_3_1_3	1009	\N
6578		\N	section_3/section_3_1/section_3_1_3/group_in9zq40_002	group_in9zq40_002	1009	\N
6580	3.1.4. Campus Accessibility	\N	section_3/section_3_1/section_3_1_4	section_3_1_4	1009	\N
6581	Objective	\N	section_3/section_3_1/section_3_1_4/objective_3_1_4	objective_3_1_4	1009	\N
6582	Review Questions	\N	section_3/section_3_1/section_3_1_4/review_questions_3_1_4	review_questions_3_1_4	1009	\N
6583	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_4/evidence_3_1_4	evidence_3_1_4	1009	\N
6584	Quantifiable data	\N	section_3/section_3_1/section_3_1_4/quantifiable_data_3_1_4	quantifiable_data_3_1_4	1009	\N
6585	Recommended stakeholders for consultation	\N	section_3/section_3_1/section_3_1_4/stakeholders_3_1_4	stakeholders_3_1_4	1009	\N
6586	Recommended Documentation	\N	section_3/section_3_1/section_3_1_4/documentation_3_1_4	documentation_3_1_4	1009	\N
6587	Stakeholder answers	\N	section_3/section_3_1/section_3_1_4/answers_3_1_4	answers_3_1_4	1009	\N
6588	Evidence available?	\N	section_3/section_3_1/section_3_1_4/evidence_available_3_1_4	evidence_available_3_1_4	1009	\N
6589	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_4/evidence_collected_3_1_4	evidence_collected_3_1_4	1009	\N
6590		\N	section_3/section_3_1/section_3_1_4/group_in9zq40_003	group_in9zq40_003	1009	\N
6592	3.1.5. Learner Voice	\N	section_3/section_3_1/section_3_1_5	section_3_1_5	1009	\N
6593	Objective	\N	section_3/section_3_1/section_3_1_5/objective_3_1_5	objective_3_1_5	1009	\N
6567	3.1.2. Inclusive Leadership and Staff | Evidences	\N	section_3/section_3_1/section_3_1_2/group_in9zq40_001/Upload_evidences_001		1009	\N
6579	3.1.3 Design and delivery of inclusive training programmes | Evidences	\N	section_3/section_3_1/section_3_1_3/group_in9zq40_002/Upload_evidences_002		1009	\N
6591	3.1.4. Campus Accessibility | Evidences	\N	section_3/section_3_1/section_3_1_4/group_in9zq40_003/Upload_evidences_003		1009	\N
6594	Review Questions	\N	section_3/section_3_1/section_3_1_5/review_questions_3_1_5	review_questions_3_1_5	1009	\N
6595	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_5/evidence_3_1_5	evidence_3_1_5	1009	\N
6596	Quantifiable data	\N	section_3/section_3_1/section_3_1_5/quantifiable_data_3_1_5	quantifiable_data_3_1_5	1009	\N
6597	Recommended stakeholders for consultation	\N	section_3/section_3_1/section_3_1_5/stakeholders_3_1_5	stakeholders_3_1_5	1009	\N
6598	Recommended Documentation	\N	section_3/section_3_1/section_3_1_5/documentation_3_1_5	documentation_3_1_5	1009	\N
6599	Stakeholder answers	\N	section_3/section_3_1/section_3_1_5/answers_3_1_5	answers_3_1_5	1009	\N
6600	Evidence available?	\N	section_3/section_3_1/section_3_1_5/evidence_available_3_1_5	evidence_available_3_1_5	1009	\N
6601	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_5/evidence_collected_3_1_5	evidence_collected_3_1_5	1009	\N
6602		\N	section_3/section_3_1/section_3_1_5/group_in9zq40_004	group_in9zq40_004	1009	\N
6604	3.2. Marketing and Student Support	\N	section_3/section_3_2	section_3_2	1009	\N
6605	3.2.1. Marketing of training opportunities	\N	section_3/section_3_2/section_3_2_1	section_3_2_1	1009	\N
6606	Objective	\N	section_3/section_3_2/section_3_2_1/objective_3_2_1	objective_3_2_1	1009	\N
6607	Review Questions	\N	section_3/section_3_2/section_3_2_1/review_questions_3_2_1	review_questions_3_2_1	1009	\N
6608	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_1/evidence_3_2_1	evidence_3_2_1	1009	\N
6609	Quantifiable data	\N	section_3/section_3_2/section_3_2_1/quantifiable_data_3_2_1	quantifiable_data_3_2_1	1009	\N
6610	Recommended stakeholders for consultation	\N	section_3/section_3_2/section_3_2_1/stakeholders_3_2_1	stakeholders_3_2_1	1009	\N
6611	Recommended Documentation	\N	section_3/section_3_2/section_3_2_1/documentation_3_2_1	documentation_3_2_1	1009	\N
6612	Stakeholder answers	\N	section_3/section_3_2/section_3_2_1/answers_3_2_1	answers_3_2_1	1009	\N
6613	Evidence available?	\N	section_3/section_3_2/section_3_2_1/evidence_available_3_2_1	evidence_available_3_2_1	1009	\N
6614	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_1/evidence_collected_3_2_1	evidence_collected_3_2_1	1009	\N
6615		\N	section_3/section_3_2/section_3_2_1/group_in9zq40_005	group_in9zq40_005	1009	\N
6617	3.2.2. Scholarship management to promote access and inclusion	\N	section_3/section_3_2/section_3_2_2	section_3_2_2	1009	\N
6618	Objective	\N	section_3/section_3_2/section_3_2_2/objective_3_2_2	objective_3_2_2	1009	\N
6619	Review Questions	\N	section_3/section_3_2/section_3_2_2/review_questions_3_2_2	review_questions_3_2_2	1009	\N
6620	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_2/evidence_3_2_2	evidence_3_2_2	1009	\N
6621	Quantifiable data	\N	section_3/section_3_2/section_3_2_2/quantifiable_data_3_2_2	quantifiable_data_3_2_2	1009	\N
6622	Recommended stakeholders for consultation	\N	section_3/section_3_2/section_3_2_2/stakeholders_3_2_2	stakeholders_3_2_2	1009	\N
6623	Recommended Documentation	\N	section_3/section_3_2/section_3_2_2/documentation_3_2_2	documentation_3_2_2	1009	\N
6624	Stakeholder answers	\N	section_3/section_3_2/section_3_2_2/answers_3_2_2	answers_3_2_2	1009	\N
6625	Evidence available?	\N	section_3/section_3_2/section_3_2_2/evidence_available_3_2_2	evidence_available_3_2_2	1009	\N
6626	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_2/evidence_collected_3_2_2	evidence_collected_3_2_2	1009	\N
6627		\N	section_3/section_3_2/section_3_2_2/group_in9zq40_006	group_in9zq40_006	1009	\N
6629	3.2.3. Student Services and Pastoral Care	\N	section_3/section_3_2/section_3_2_3	section_3_2_3	1009	\N
6630	Objective	\N	section_3/section_3_2/section_3_2_3/objective_3_2_3	objective_3_2_3	1009	\N
6631	Review Questions	\N	section_3/section_3_2/section_3_2_3/review_questions_3_2_3	review_questions_3_2_3	1009	\N
6632	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_3/evidence_3_2_3	evidence_3_2_3	1009	\N
6633	Quantifiable data	\N	section_3/section_3_2/section_3_2_3/quantifiable_data_3_2_3	quantifiable_data_3_2_3	1009	\N
6634	Recommended stakeholders for consultation	\N	section_3/section_3_2/section_3_2_3/stakeholders_3_2_3	stakeholders_3_2_3	1009	\N
6635	Recommended Documentation	\N	section_3/section_3_2/section_3_2_3/documentation_3_2_3	documentation_3_2_3	1009	\N
6636	Stakeholder answers	\N	section_3/section_3_2/section_3_2_3/answers_3_2_3	answers_3_2_3	1009	\N
6637	Evidence available?	\N	section_3/section_3_2/section_3_2_3/evidence_available_3_2_3	evidence_available_3_2_3	1009	\N
6638	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_3/evidence_collected_3_2_3	evidence_collected_3_2_3	1009	\N
6639		\N	section_3/section_3_2/section_3_2_3/group_in9zq40_007	group_in9zq40_007	1009	\N
6641	3.2.4. Alumni	\N	section_3/section_3_2/section_3_2_4	section_3_2_4	1009	\N
6642	Objective	\N	section_3/section_3_2/section_3_2_4/objective_3_2_4	objective_3_2_4	1009	\N
6643	Review Questions	\N	section_3/section_3_2/section_3_2_4/review_questions_3_2_4	review_questions_3_2_4	1009	\N
6644	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_4/evidence_3_2_4	evidence_3_2_4	1009	\N
6645	Quantifiable data	\N	section_3/section_3_2/section_3_2_4/quantifiable_data_3_2_4	quantifiable_data_3_2_4	1009	\N
6646	Recommended stakeholders for consultation	\N	section_3/section_3_2/section_3_2_4/stakeholders_3_2_4	stakeholders_3_2_4	1009	\N
6647	Recommended Documentation	\N	section_3/section_3_2/section_3_2_4/documentation_3_2_4	documentation_3_2_4	1009	\N
6648	Stakeholder answers	\N	section_3/section_3_2/section_3_2_4/answers_3_2_4	answers_3_2_4	1009	\N
6649	Evidence available?	\N	section_3/section_3_2/section_3_2_4/evidence_available_3_2_4	evidence_available_3_2_4	1009	\N
6616	3.2.1. Marketing of training opportunities | Evidences	\N	section_3/section_3_2/section_3_2_1/group_in9zq40_005/Upload_evidences_005		1009	\N
6640	3.2.3. Student Services and Pastoral Care | Evidences	\N	section_3/section_3_2/section_3_2_3/group_in9zq40_007/Upload_evidences_007		1009	\N
6650	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_4/evidence_collected_3_2_4	evidence_collected_3_2_4	1009	\N
6651		\N	section_3/section_3_2/section_3_2_4/group_in9zq40_008	group_in9zq40_008	1009	\N
6653	3.2.5 Linking learners to wider initiatives and exchange programmes	\N	section_3/section_3_2/section_3_2_5	section_3_2_5	1009	\N
6654	Objective	\N	section_3/section_3_2/section_3_2_5/objective_3_2_5	objective_3_2_5	1009	\N
6655	Review Questions	\N	section_3/section_3_2/section_3_2_5/review_questions_3_2_5	review_questions_3_2_5	1009	\N
6656	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_5/evidence_3_2_5	evidence_3_2_5	1009	\N
6657	Quantifiable data	\N	section_3/section_3_2/section_3_2_5/quantifiable_data_3_2_5	quantifiable_data_3_2_5	1009	\N
6658	Recommended stakeholders for consultation	\N	section_3/section_3_2/section_3_2_5/stakeholders_3_2_5	stakeholders_3_2_5	1009	\N
6659	Recommended Documentation	\N	section_3/section_3_2/section_3_2_5/documentation_3_2_5	documentation_3_2_5	1009	\N
6660	Stakeholder answers	\N	section_3/section_3_2/section_3_2_5/answers_3_2_5	answers_3_2_5	1009	\N
6661	Evidence available?	\N	section_3/section_3_2/section_3_2_5/evidence_available_3_2_5	evidence_available_3_2_5	1009	\N
6662	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_5/evidence_collected_3_2_5	evidence_collected_3_2_5	1009	\N
6663		\N	section_3/section_3_2/section_3_2_5/group_in9zq40_009	group_in9zq40_009	1009	\N
6665	File_name	\N	section2_step1	section2_step1	1010	\N
6666		\N	banner	banner	1010	\N
6667	Hidden Locator ID	\N	_locatorId	_locatorId	1010	\N
6668	Hidden TodoID	\N	_todoId	_todoId	1010	\N
6669	Hidden User application	\N	_appUser	_appUser	1010	\N
6670		\N	answers_2_1_1	answers_2_1_1	1010	\N
6671		\N	evidence_collected_2_1_1	evidence_collected_2_1_1	1010	\N
6672		\N	answers_2_1_2	answers_2_1_2	1010	\N
6673		\N	evidence_collected_2_1_2	evidence_collected_2_1_2	1010	\N
6674		\N	answers_2_1_3	answers_2_1_3	1010	\N
6675		\N	evidence_collected_2_1_3	evidence_collected_2_1_3	1010	\N
6676		\N	answers_2_1_4	answers_2_1_4	1010	\N
6677		\N	evidence_collected_2_1_4	evidence_collected_2_1_4	1010	\N
6678		\N	answers_2_1_5	answers_2_1_5	1010	\N
6679		\N	evidence_collected_2_1_5	evidence_collected_2_1_5	1010	\N
6680		\N	answers_2_2_1	answers_2_2_1	1010	\N
6681		\N	evidence_collected_2_2_1	evidence_collected_2_2_1	1010	\N
6682		\N	answers_2_2_2	answers_2_2_2	1010	\N
6683		\N	evidence_collected_2_2_2	evidence_collected_2_2_2	1010	\N
6684		\N	answers_2_2_3	answers_2_2_3	1010	\N
6685		\N	evidence_collected_2_2_3	evidence_collected_2_2_3	1010	\N
6686		\N	answers_2_2_4	answers_2_2_4	1010	\N
6687		\N	evidence_collected_2_2_4	evidence_collected_2_2_4	1010	\N
6688		\N	answers_2_2_5	answers_2_2_5	1010	\N
6689		\N	evidence_collected_2_2_5	evidence_collected_2_2_5	1010	\N
6690	Section 2: Quality	\N	fup_section_2	fup_section_2	1010	\N
6691	2.1.\tManaging the Quality of Training	\N	fup_section_2/fup_section_2_1	fup_section_2_1	1010	\N
6692	2.1.1. Management of training resources	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1	fup_section_2_1_1	1010	\N
6693	Objective	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_objective_2_1_1	fup_objective_2_1_1	1010	\N
6694	Stakeholder responses	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	fup_answers_2_1_1	1010	\N
6695	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_evidence_collected_2_1_1	fup_evidence_collected_2_1_1	1010	\N
6696	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_Score_category_2_1_1	fup_Score_category_2_1_1	1010	\N
6697	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	fup_capacity_building_requirements1_2_1_1	1010	\N
6698	Facilitator Comments	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	fup_facilitator_comments_2_1_1	1010	\N
6699	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	fup_score_2_1_1	1010	\N
6700	2.1.2. Training Programme Budgeting	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2	fup_section_2_1_2	1010	\N
6701	Objective	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_objective_2_1_2	fup_objective_2_1_2	1010	\N
6702	Stakeholder responses	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	fup_answers_2_1_2	1010	\N
6703	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_evidence_collected_2_1_2	fup_evidence_collected_2_1_2	1010	\N
6704	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_Score_category_2_1_2	fup_Score_category_2_1_2	1010	\N
6705	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	fup_capacity_building_requirements_2_1_2	1010	\N
6706	Facilitator Comments	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	fup_facilitator_comments_2_1_2	1010	\N
6707	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_2_2	fup_score_2_2_2	1010	\N
6708	2.1.3. Monitoring and Evaluation of teaching and learning	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3	fup_section_2_1_3	1010	\N
6709	Objective	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_objective_2_1_3	fup_objective_2_1_3	1010	\N
6710	Stakeholder answers	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	fup_answers_2_1_3	1010	\N
6711	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_evidence_collected_2_1_3	fup_evidence_collected_2_1_3	1010	\N
6712	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_Score_category_2_1_3	fup_Score_category_2_1_3	1010	\N
6664	3.2.5 Linking learners to wider initiatives and exchange programmes | Evidences	\N	section_3/section_3_2/section_3_2_5/group_in9zq40_009/Upload_evidences_009		1009	\N
6713	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	fup_capacity_building_requirements_2_1_3	1010	\N
6714	Facilitator Comments	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	fup_facilitator_comments_2_1_3	1010	\N
6715	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	fup_score_2_1_3	1010	\N
6716	2.1.4. Instructor Quality	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4	fup_section_2_1_4	1010	\N
6717	Objective	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_objective_2_1_4	fup_objective_2_1_4	1010	\N
6718	Stakeholder answers	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	fup_answers_2_1_4	1010	\N
6719	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_evidence_collected_2_1_4	fup_evidence_collected_2_1_4	1010	\N
6720	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_Score_category_2_1_4	fup_Score_category_2_1_4	1010	\N
6721	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	fup_capacity_building_requirements_2_1_4	1010	\N
6722	Facilitator Comments	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	fup_facilitator_comments_2_1_4	1010	\N
6723	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	fup_score_2_1_4	1010	\N
6724	2.1.5. Institutional Management Capacity	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5	fup_section_2_1_5	1010	\N
6725	Objective	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_objective_2_1_5	fup_objective_2_1_5	1010	\N
6726	Stakeholder answers	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	fup_answers_2_1_5	1010	\N
6727	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_evidence_collected_2_1_5	fup_evidence_collected_2_1_5	1010	\N
6728	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_Score_category_2_1_5	fup_Score_category_2_1_5	1010	\N
6729	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	fup_capacity_building_requirements_2_1_5	1010	\N
6730	Facilitator Comments	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	fup_facilitator_comments_2_1_5	1010	\N
6731	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	fup_score_2_1_5	1010	\N
6732		\N	fup_section_2/fup_section_2_1/fup_score_2_1	fup_score_2_1	1010	\N
6733	2.2. Quality Polices and Processes	\N	fup_section_2/fup_section_2_2	fup_section_2_2	1010	\N
6734	2.2.1. Procedures for Training programme development and approval	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1	fup_section_2_2_1	1010	\N
6735	Objective	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_objective_2_2_1	fup_objective_2_2_1	1010	\N
6736	Stakeholder answers	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	fup_answers_2_2_1	1010	\N
6737	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_evidence_collected_2_2_1	fup_evidence_collected_2_2_1	1010	\N
6738	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_Score_category_2_2_1	fup_Score_category_2_2_1	1010	\N
6739	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	fup_capacity_building_requirements_2_2_1	1010	\N
6740	Facilitator Comments	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	fup_facilitator_comments_2_2_1	1010	\N
6741	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	fup_score_2_2_1	1010	\N
6742	2.2.2. Procedures for awarding credit and assessing learning	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2	fup_section_2_2_2	1010	\N
6743	Objective	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_objective_2_2_2	fup_objective_2_2_2	1010	\N
6744	Stakeholder answers	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	fup_answers_2_2_2	1010	\N
6745	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_evidence_collected_2_2_2	fup_evidence_collected_2_2_2	1010	\N
6746	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_Score_category_2_2_2	fup_Score_category_2_2_2	1010	\N
6747	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	fup_capacity_building_requirements_2_2_2	1010	\N
6748	Facilitator Comments	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	fup_facilitator_comments_2_2_2	1010	\N
6749	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2_001	fup_score_2_2_2_001	1010	\N
6750	2.2.3. Internal Quality Assurance (QA) processes	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3	fup_section_2_2_3	1010	\N
6751	Objective	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_objective_2_2_3	fup_objective_2_2_3	1010	\N
6752	Stakeholder answers	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	fup_answers_2_2_3	1010	\N
6753	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_evidence_collected_2_2_3	fup_evidence_collected_2_2_3	1010	\N
6754	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_Score_category_2_2_3	fup_Score_category_2_2_3	1010	\N
6755	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	fup_capacity_building_requirements_2_2_3	1010	\N
6756	Facilitator Comments	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	fup_facilitator_comments_2_2_3	1010	\N
6757	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	fup_score_2_2_3	1010	\N
6758	2.2.4. Implementation of policies/ procedures related to the management of training programmes	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4	fup_section_2_2_4	1010	\N
6759	Objective	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_objective_2_2_4	fup_objective_2_2_4	1010	\N
6760	Stakeholder answers	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	fup_answers_2_2_4	1010	\N
6761	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_evidence_collected_2_2_4	fup_evidence_collected_2_2_4	1010	\N
6762	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_Score_category_2_2_4	fup_Score_category_2_2_4	1010	\N
6763	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	fup_capacity_building_requirements_2_2_4	1010	\N
6764	Facilitator Comments	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	fup_facilitator_comments_2_2_4	1010	\N
6765	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	fup_score_2_2_4	1010	\N
6766	2.2.5. Entry Requirements Policy	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5	fup_section_2_2_5	1010	\N
6767	Objective	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_objective_2_2_5	fup_objective_2_2_5	1010	\N
6768	Stakeholder answers	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	fup_answers_2_2_5	1010	\N
6769	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_evidence_collected_2_2_5	fup_evidence_collected_2_2_5	1010	\N
6770	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_Score_category_2_2_5	fup_Score_category_2_2_5	1010	\N
6771	Identified Capacity Building Requirements	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	fup_capacity_building_requirements_2_2_5	1010	\N
6772	Facilitator Comments	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	fup_facilitator_comments_2_2_5	1010	\N
6773	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	fup_score_2_2_5	1010	\N
6774		\N	fup_section_2/fup_section_2_2/fup_score_2_2	fup_score_2_2	1010	\N
6775	Section status	\N	fup_status	fup_status	1010	\N
6776	Status	\N	fup_status/fup_status_select	fup_status_select	1010	\N
6777	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1010	\N
6778	Validator comment	\N	fup_status/fup_comment	fup_comment	1010	\N
6779		\N	banner	banner	1011	\N
6780	Hidden Locator ID	\N	_locatorId	_locatorId	1011	\N
6781	Hidden TodoID	\N	_todoId	_todoId	1011	\N
6782	Hidden User application	\N	_appUser	_appUser	1011	\N
6783	Section 2: Relevance	\N	section_2	section_2	1011	\N
6784	2.1. Managing the Quality of Training	\N	section_2/section_2_1	section_2_1	1011	\N
6785	2.1.1. Management of training resources	\N	section_2/section_2_1/section_2_1_1	section_2_1_1	1011	\N
6786	Objective	\N	section_2/section_2_1/section_2_1_1/objective_2_1_1	objective_2_1_1	1011	\N
6787	Review Questions	\N	section_2/section_2_1/section_2_1_1/review_questions_2_1_1	review_questions_2_1_1	1011	\N
6788	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_1/evidence_2_1_1	evidence_2_1_1	1011	\N
6789	Quantifiable data	\N	section_2/section_2_1/section_2_1_1/quantifiable_data_2_1_1	quantifiable_data_2_1_1	1011	\N
6790	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_1/stakeholders_2_1_1	stakeholders_2_1_1	1011	\N
6791	Recommended Documentation	\N	section_2/section_2_1/section_2_1_1/documentation_2_1_1	documentation_2_1_1	1011	\N
6792	Stakeholder responses	\N	section_2/section_2_1/section_2_1_1/answers_2_1_1	answers_2_1_1	1011	\N
6793	Evidence available?	\N	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	evidence_available_2_1_1	1011	\N
6794	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_1/evidence_collected_2_1_1	evidence_collected_2_1_1	1011	\N
6795		\N	section_2/section_2_1/section_2_1_1/group_in9zq40	group_in9zq40	1011	\N
6797	2.1.2. Employers embedded in VET institution planning and governance	\N	section_2/section_2_1/section_2_1_2	section_2_1_2	1011	\N
6798	Objective	\N	section_2/section_2_1/section_2_1_2/objective_2_1_2	objective_2_1_2	1011	\N
6799	Review Questions	\N	section_2/section_2_1/section_2_1_2/review_questions_2_1_2	review_questions_2_1_2	1011	\N
6800	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_2/evidence_2_1_2	evidence_2_1_2	1011	\N
6801	Quantifiable data	\N	section_2/section_2_1/section_2_1_2/quantifiable_data_2_1_2	quantifiable_data_2_1_2	1011	\N
6802	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_2/stakeholders_2_1_2	stakeholders_2_1_2	1011	\N
6803	Recommended Documentation	\N	section_2/section_2_1/section_2_1_2/documentation_2_1_2	documentation_2_1_2	1011	\N
6804	Stakeholder responses	\N	section_2/section_2_1/section_2_1_2/answers_2_1_2	answers_2_1_2	1011	\N
6805	Evidence available?	\N	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	evidence_available_2_1_2	1011	\N
6806	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_2/evidence_collected_2_1_2	evidence_collected_2_1_2	1011	\N
6807		\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001	group_in9zq40_001	1011	\N
6809	2.1.3. Institutional leadership capacity to engage with industry	\N	section_2/section_2_1/section_2_1_3	section_2_1_3	1011	\N
6810	Objective	\N	section_2/section_2_1/section_2_1_3/objective_2_1_3	objective_2_1_3	1011	\N
6811	Review Questions	\N	section_2/section_2_1/section_2_1_3/review_questions_2_1_3	review_questions_2_1_3	1011	\N
6812	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_3/evidence_2_1_3	evidence_2_1_3	1011	\N
6813	Quantifiable data	\N	section_2/section_2_1/section_2_1_3/quantifiable_data_2_1_3	quantifiable_data_2_1_3	1011	\N
6814	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_3/stakeholders_2_1_3	stakeholders_2_1_3	1011	\N
6815	Recommended Documentation	\N	section_2/section_2_1/section_2_1_3/documentation_2_1_3	documentation_2_1_3	1011	\N
6816	Stakeholder answers	\N	section_2/section_2_1/section_2_1_3/answers_2_1_3	answers_2_1_3	1011	\N
6817	Evidence available?	\N	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	evidence_available_2_1_3	1011	\N
6818	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_3/evidence_collected_2_1_3	evidence_collected_2_1_3	1011	\N
6819		\N	section_2/section_2_1/section_2_1_3/group_in9zq40_002	group_in9zq40_002	1011	\N
6821	2.1.4. Mission, vision and goals aligned with employer needs	\N	section_2/section_2_1/section_2_1_4	section_2_1_4	1011	\N
6822	Objective	\N	section_2/section_2_1/section_2_1_4/objective_2_1_4	objective_2_1_4	1011	\N
6823	Review Questions	\N	section_2/section_2_1/section_2_1_4/review_questions_2_1_4	review_questions_2_1_4	1011	\N
6824	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_4/evidence_2_1_4	evidence_2_1_4	1011	\N
6825	Quantifiable data	\N	section_2/section_2_1/section_2_1_4/quantifiable_data_2_1_4	quantifiable_data_2_1_4	1011	\N
6826	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_4/stakeholders_2_1_4	stakeholders_2_1_4	1011	\N
6827	Recommended Documentation	\N	section_2/section_2_1/section_2_1_4/documentation_2_1_4	documentation_2_1_4	1011	\N
6828	Stakeholder answers	\N	section_2/section_2_1/section_2_1_4/answers_2_1_4	answers_2_1_4	1011	\N
6829	Evidence available?	\N	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	evidence_available_2_1_4	1011	\N
6830	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_4/evidence_collected_2_1_4	evidence_collected_2_1_4	1011	\N
6831		\N	section_2/section_2_1/section_2_1_4/group_in9zq40_003	group_in9zq40_003	1011	\N
6833	2.1.5. Strategic planning linked to identified skills needs	\N	section_2/section_2_1/section_2_1_5	section_2_1_5	1011	\N
6834	Objective	\N	section_2/section_2_1/section_2_1_5/objective_2_1_5	objective_2_1_5	1011	\N
6835	Review Questions	\N	section_2/section_2_1/section_2_1_5/review_questions_2_1_5	review_questions_2_1_5	1011	\N
6836	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_5/evidence_2_1_5	evidence_2_1_5	1011	\N
6837	Quantifiable data	\N	section_2/section_2_1/section_2_1_5/quantifiable_data_2_1_5	quantifiable_data_2_1_5	1011	\N
6838	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_5/stakeholders_2_1_5	stakeholders_2_1_5	1011	\N
6839	Recommended Documentation	\N	section_2/section_2_1/section_2_1_5/documentation_2_1_5	documentation_2_1_5	1011	\N
6840	Stakeholder answers	\N	section_2/section_2_1/section_2_1_5/answers_2_1_5	answers_2_1_5	1011	\N
6841	Evidence available?	\N	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	evidence_available_2_1_5	1011	\N
6842	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_5/evidence_collected_2_1_5	evidence_collected_2_1_5	1011	\N
6843		\N	section_2/section_2_1/section_2_1_5/group_in9zq40_004	group_in9zq40_004	1011	\N
6845	2.2	\N	section_2/section_2_2	section_2_2	1011	\N
6846	2.2.1	\N	section_2/section_2_2/section_2_2_1	section_2_2_1	1011	\N
6847	Objective	\N	section_2/section_2_2/section_2_2_1/objective_2_2_1	objective_2_2_1	1011	\N
6848	Review Questions	\N	section_2/section_2_2/section_2_2_1/review_questions_2_2_1	review_questions_2_2_1	1011	\N
6849	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_1/evidence_2_2_1	evidence_2_2_1	1011	\N
6850	Quantifiable data	\N	section_2/section_2_2/section_2_2_1/quantifiable_data_2_2_1	quantifiable_data_2_2_1	1011	\N
6851	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_1/stakeholders_2_2_1	stakeholders_2_2_1	1011	\N
6852	Recommended Documentation	\N	section_2/section_2_2/section_2_2_1/documentation_2_2_1	documentation_2_2_1	1011	\N
6853	Stakeholder answers	\N	section_2/section_2_2/section_2_2_1/answers_2_2_1	answers_2_2_1	1011	\N
6854	Evidence available?	\N	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	evidence_available_2_2_1	1011	\N
6855	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_1/evidence_collected_2_2_1	evidence_collected_2_2_1	1011	\N
6856		\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005	group_in9zq40_005	1011	\N
6858	2.2.2.	\N	section_2/section_2_2/section_2_2_2	section_2_2_2	1011	\N
6859	Objective	\N	section_2/section_2_2/section_2_2_2/objective_2_2_2	objective_2_2_2	1011	\N
6860	Review Questions	\N	section_2/section_2_2/section_2_2_2/review_questions_2_2_2	review_questions_2_2_2	1011	\N
6861	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_2/evidence_2_2_2	evidence_2_2_2	1011	\N
6862	Quantifiable data	\N	section_2/section_2_2/section_2_2_2/quantifiable_data_2_2_2	quantifiable_data_2_2_2	1011	\N
6863	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_2/stakeholders_2_2_2	stakeholders_2_2_2	1011	\N
6864	Recommended Documentation	\N	section_2/section_2_2/section_2_2_2/documentation_2_2_2	documentation_2_2_2	1011	\N
6865	Stakeholder answers	\N	section_2/section_2_2/section_2_2_2/answers_2_2_2	answers_2_2_2	1011	\N
6866	Evidence available?	\N	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	evidence_available_2_2_2	1011	\N
6867	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_2/evidence_collected_2_2_2	evidence_collected_2_2_2	1011	\N
6868		\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006	group_in9zq40_006	1011	\N
6870	2.2.3.	\N	section_2/section_2_2/section_2_2_3	section_2_2_3	1011	\N
6871	Objective	\N	section_2/section_2_2/section_2_2_3/objective_2_2_3	objective_2_2_3	1011	\N
6872	Review Questions	\N	section_2/section_2_2/section_2_2_3/review_questions_2_2_3	review_questions_2_2_3	1011	\N
6873	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_3/evidence_2_2_3	evidence_2_2_3	1011	\N
6874	Quantifiable data	\N	section_2/section_2_2/section_2_2_3/quantifiable_data_2_2_3	quantifiable_data_2_2_3	1011	\N
6875	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_3/stakeholders_2_2_3	stakeholders_2_2_3	1011	\N
7163	WBL	\N	group/group_jk5ka38_005/WBL	WBL	1012	\N
6832	2.1.4. Mission, vision and goals aligned with employer needs | Evidences	\N	section_2/section_2_1/section_2_1_4/group_in9zq40_003/Upload_evidences_003		1011	\N
6857	2.2.1. Procedures for training programme development and approval | Evidences	\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005/Upload_evidences_005		1011	\N
6869	2.2.2. Procedures for awarding credit and assessing learning | Evidences	\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006/Upload_evidences_006		1011	\N
6876	Recommended Documentation	\N	section_2/section_2_2/section_2_2_3/documentation_2_2_3	documentation_2_2_3	1011	\N
6877	Stakeholder answers	\N	section_2/section_2_2/section_2_2_3/answers_2_2_3	answers_2_2_3	1011	\N
6878	Evidence available?	\N	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	evidence_available_2_2_3	1011	\N
6879	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_3/evidence_collected_2_2_3	evidence_collected_2_2_3	1011	\N
6880		\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007	group_in9zq40_007	1011	\N
6882	2.2.4.	\N	section_2/section_2_2/section_2_2_4	section_2_2_4	1011	\N
6883	Objective	\N	section_2/section_2_2/section_2_2_4/objective_2_2_4	objective_2_2_4	1011	\N
6884	Review Questions	\N	section_2/section_2_2/section_2_2_4/review_questions_2_2_4	review_questions_2_2_4	1011	\N
6885	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_4/evidence_2_2_4	evidence_2_2_4	1011	\N
6886	Quantifiable data	\N	section_2/section_2_2/section_2_2_4/quantifiable_data_2_2_4	quantifiable_data_2_2_4	1011	\N
6887	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_4/stakeholders_2_2_4	stakeholders_2_2_4	1011	\N
6888	Recommended Documentation	\N	section_2/section_2_2/section_2_2_4/documentation_2_2_4	documentation_2_2_4	1011	\N
6889	Stakeholder answers	\N	section_2/section_2_2/section_2_2_4/answers_2_2_4	answers_2_2_4	1011	\N
6890	Evidence available?	\N	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	evidence_available_2_2_4	1011	\N
6891	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_4/evidence_collected_2_2_4	evidence_collected_2_2_4	1011	\N
6892		\N	section_2/section_2_2/section_2_2_4/group_in9zq40_008	group_in9zq40_008	1011	\N
6894	2.2.5.	\N	section_2/section_2_2/section_2_2_5	section_2_2_5	1011	\N
6895	Objective	\N	section_2/section_2_2/section_2_2_5/objective_2_2_5	objective_2_2_5	1011	\N
6896	Review Questions	\N	section_2/section_2_2/section_2_2_5/review_questions_2_2_5	review_questions_2_2_5	1011	\N
6897	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_5/evidence_2_2_5	evidence_2_2_5	1011	\N
6898	Quantifiable data	\N	section_2/section_2_2/section_2_2_5/quantifiable_data_2_2_5	quantifiable_data_2_2_5	1011	\N
6899	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_5/stakeholders_2_2_5	stakeholders_2_2_5	1011	\N
6900	Recommended Documentation	\N	section_2/section_2_2/section_2_2_5/documentation_2_2_5	documentation_2_2_5	1011	\N
6901	Stakeholder answers	\N	section_2/section_2_2/section_2_2_5/answers_2_2_5	answers_2_2_5	1011	\N
6902	Evidence available?	\N	section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	evidence_available_2_2_5	1011	\N
6903	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_5/evidence_collected_2_2_5	evidence_collected_2_2_5	1011	\N
6904		\N	section_2/section_2_2/section_2_2_5/group_in9zq40_009	group_in9zq40_009	1011	\N
6906	File_name	\N	section1_step1	section1_step1	1003	\N
6907		\N	banner	banner	1003	\N
6908	Hidden Locator ID	\N	_locatorId	_locatorId	1003	\N
6909	Hidden TodoID	\N	_todoId	_todoId	1003	\N
6910	Hidden User application	\N	_appUser	_appUser	1003	\N
6911		\N	answers_1_1_1	answers_1_1_1	1003	\N
6912		\N	evidence_collected_1_1_1	evidence_collected_1_1_1	1003	\N
6913		\N	answers_1_1_2	answers_1_1_2	1003	\N
6914		\N	evidence_collected_1_1_2	evidence_collected_1_1_2	1003	\N
6915		\N	answers_1_1_3	answers_1_1_3	1003	\N
6916		\N	evidence_collected_1_1_3	evidence_collected_1_1_3	1003	\N
6917		\N	answers_1_1_4	answers_1_1_4	1003	\N
6918		\N	evidence_collected_1_1_4	evidence_collected_1_1_4	1003	\N
6919		\N	answers_1_1_5	answers_1_1_5	1003	\N
6920		\N	evidence_collected_1_1_5	evidence_collected_1_1_5	1003	\N
6921		\N	answers_1_2_1	answers_1_2_1	1003	\N
6922		\N	evidence_collected_1_2_1	evidence_collected_1_2_1	1003	\N
6923		\N	answers_1_2_2	answers_1_2_2	1003	\N
6924		\N	evidence_collected_1_2_2	evidence_collected_1_2_2	1003	\N
6925		\N	answers_1_2_3	answers_1_2_3	1003	\N
6926		\N	evidence_collected_1_2_3	evidence_collected_1_2_3	1003	\N
6927		\N	answers_1_2_4	answers_1_2_4	1003	\N
6928		\N	evidence_collected_1_2_4	evidence_collected_1_2_4	1003	\N
6929		\N	answers_1_2_5	answers_1_2_5	1003	\N
6930		\N	evidence_collected_1_2_5	evidence_collected_1_2_5	1003	\N
6931		\N	answers_1_3_1	answers_1_3_1	1003	\N
6932		\N	evidence_collected_1_3_1	evidence_collected_1_3_1	1003	\N
6933		\N	answers_1_3_2	answers_1_3_2	1003	\N
6934		\N	evidence_collected_1_3_2	evidence_collected_1_3_2	1003	\N
6935		\N	answers_1_3_3	answers_1_3_3	1003	\N
6936		\N	evidence_collected_1_3_3	evidence_collected_1_3_3	1003	\N
6937		\N	answers_1_3_4	answers_1_3_4	1003	\N
6938		\N	evidence_collected_1_3_4	evidence_collected_1_3_4	1003	\N
6939		\N	answers_1_3_5	answers_1_3_5	1003	\N
6940		\N	evidence_collected_1_3_5	evidence_collected_1_3_5	1003	\N
6941	Section 1: Relevance	\N	fup_section_1	fup_section_1	1003	\N
6942	1.1. Employer engagement in institutional governance and leadership	\N	fup_section_1/fup_section_1_1	fup_section_1_1	1003	\N
6943	1.1.1. Established employer network	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1	fup_section_1_1_1	1003	\N
6944	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_objective_1_1_1	fup_objective_1_1_1	1003	\N
6945	Stakeholder responses	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	fup_answers_1_1_1	1003	\N
6893	2.2.4. Implementation of policies/ procedures related to the management of training programmes | Evidences	\N	section_2/section_2_2/section_2_2_4/group_in9zq40_008/Upload_evidences_008		1011	\N
6905	2.2.5. Entry Requirement policy | Evidences	\N	section_2/section_2_2/section_2_2_5/group_in9zq40_009/Upload_evidences_009		1011	\N
6946	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_collected_1_1_1	fup_evidence_collected_1_1_1	1003	\N
6947	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_Score_category_1_1_1	fup_Score_category_1_1_1	1003	\N
6948	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	fup_capacity_building_requirements1_1_1_1	1003	\N
6949	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	fup_facilitator_comments_1_1_1	1003	\N
6950	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	fup_score_1_1_1	1003	\N
6951	1.1.2. Employers embedded in VET institution planning and governance	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2	fup_section_1_1_2	1003	\N
6952	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_objective_1_1_2	fup_objective_1_1_2	1003	\N
6953	Stakeholder responses	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	fup_answers_1_1_2	1003	\N
6954	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_evidence_collected_1_1_2	fup_evidence_collected_1_1_2	1003	\N
6955	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_Score_category_1_1_2	fup_Score_category_1_1_2	1003	\N
6956	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	fup_capacity_building_requirements_1_1_2	1003	\N
6957	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	fup_facilitator_comments_1_1_2	1003	\N
6958	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	fup_score_1_1_2	1003	\N
6959	1.1.3. Institutional leadership capacity to engage with industry	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3	fup_section_1_1_3	1003	\N
6960	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_objective_1_1_3	fup_objective_1_1_3	1003	\N
6961	Stakeholder answers	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	fup_answers_1_1_3	1003	\N
6962	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_evidence_collected_1_1_3	fup_evidence_collected_1_1_3	1003	\N
6963	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_Score_category_1_1_3	fup_Score_category_1_1_3	1003	\N
6964	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	fup_capacity_building_requirements_1_1_3	1003	\N
6965	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	fup_facilitator_comments_1_1_3	1003	\N
6966	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	fup_score_1_1_3	1003	\N
6967	1.1.4. Mission, vision and goals aligned with employer needs	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4	fup_section_1_1_4	1003	\N
6968	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_objective_1_1_4	fup_objective_1_1_4	1003	\N
6969	Stakeholder answers	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	fup_answers_1_1_4	1003	\N
6970	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_evidence_collected_1_1_4	fup_evidence_collected_1_1_4	1003	\N
6971	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_Score_category_1_1_4	fup_Score_category_1_1_4	1003	\N
6972	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	fup_capacity_building_requirements_1_1_4	1003	\N
6973	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	fup_facilitator_comments_1_1_4	1003	\N
6974	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	fup_score_1_1_4	1003	\N
6975	1.1.5. Strategic planning linked to identified skills needs	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5	fup_section_1_1_5	1003	\N
6976	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_objective_1_1_5	fup_objective_1_1_5	1003	\N
6977	Stakeholder answers	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	fup_answers_1_1_5	1003	\N
6978	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_evidence_collected_1_1_5	fup_evidence_collected_1_1_5	1003	\N
6979	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_Score_category_1_1_5	fup_Score_category_1_1_5	1003	\N
6980	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	fup_capacity_building_requirements_1_1_5	1003	\N
6981	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	fup_facilitator_comments_1_1_5	1003	\N
6982	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	fup_score_1_1_5	1003	\N
6983		\N	fup_section_1/fup_section_1_1/fup_score_1_1	fup_score_1_1	1003	\N
6984	1.2.	\N	fup_section_1/fup_section_1_2	fup_section_1_2	1003	\N
6985	1.2.1.	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1	fup_section_1_2_1	1003	\N
6986	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_objective_1_2_1	fup_objective_1_2_1	1003	\N
6987	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	fup_answers_1_2_1	1003	\N
6988	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_evidence_collected_1_2_1	fup_evidence_collected_1_2_1	1003	\N
6989	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_Score_category_1_2_1	fup_Score_category_1_2_1	1003	\N
6990	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	fup_capacity_building_requirements_1_2_1	1003	\N
6991	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	fup_facilitator_comments_1_2_1	1003	\N
6992	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	fup_score_1_2_1	1003	\N
6993	1.2.2.	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2	fup_section_1_2_2	1003	\N
6994	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_objective_1_2_2	fup_objective_1_2_2	1003	\N
7164	Partnerships	\N	group/group_jk5ka38_006	group_jk5ka38_006	1012	\N
6995	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	fup_answers_1_2_2	1003	\N
6996	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_evidence_collected_1_2_2	fup_evidence_collected_1_2_2	1003	\N
6997	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_Score_category_1_2_2	fup_Score_category_1_2_2	1003	\N
6998	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	fup_capacity_building_requirements_1_2_2	1003	\N
6999	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	fup_facilitator_comments_1_2_2	1003	\N
7000	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	fup_score_1_2_2	1003	\N
7001	1.2.3.	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3	fup_section_1_2_3	1003	\N
7002	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_objective_1_2_3	fup_objective_1_2_3	1003	\N
7003	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	fup_answers_1_2_3	1003	\N
7004	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_evidence_collected_1_2_3	fup_evidence_collected_1_2_3	1003	\N
7005	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_Score_category_1_2_3	fup_Score_category_1_2_3	1003	\N
7006	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	fup_capacity_building_requirements_1_2_3	1003	\N
7007	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	fup_facilitator_comments_1_2_3	1003	\N
7008	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	fup_score_1_2_3	1003	\N
7009	1.2.4.	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4	fup_section_1_2_4	1003	\N
7010	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_objective_1_2_4	fup_objective_1_2_4	1003	\N
7011	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	fup_answers_1_2_4	1003	\N
7012	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_evidence_collected_1_2_4	fup_evidence_collected_1_2_4	1003	\N
7013	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_Score_category_1_2_4	fup_Score_category_1_2_4	1003	\N
7014	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	fup_capacity_building_requirements_1_2_4	1003	\N
7015	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	fup_facilitator_comments_1_2_4	1003	\N
7016	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	fup_score_1_2_4	1003	\N
7017	1.2.5.	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5	fup_section_1_2_5	1003	\N
7018	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_objective_1_2_5	fup_objective_1_2_5	1003	\N
7019	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	fup_answers_1_2_5	1003	\N
7020	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_evidence_collected_1_2_5	fup_evidence_collected_1_2_5	1003	\N
7021	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_Score_category_1_2_5	fup_Score_category_1_2_5	1003	\N
7022	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	fup_capacity_building_requirements_1_2_5	1003	\N
7023	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	fup_facilitator_comments_1_2_5	1003	\N
7024	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	fup_score_1_2_5	1003	\N
7025		\N	fup_section_1/fup_section_1_2/calculation	calculation	1003	\N
7026	1.3.	\N	fup_section_1/fup_section_1_3	fup_section_1_3	1003	\N
7027	1.3.1.	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1	fup_section_1_3_1	1003	\N
7028	Objective	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_objective_1_3_1	fup_objective_1_3_1	1003	\N
7029	Stakeholder answers	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	fup_answers_1_3_1	1003	\N
7030	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_evidence_collected_1_3_1	fup_evidence_collected_1_3_1	1003	\N
7031	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_Score_category_1_3_1	fup_Score_category_1_3_1	1003	\N
7032	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	fup_capacity_building_requirements_1_3_1	1003	\N
7033	Facilitator Comments	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	fup_facilitator_comments_1_3_1	1003	\N
7034	Score	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	fup_score_1_3_1	1003	\N
7035	1.3.2.	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2	fup_section_1_3_2	1003	\N
7036	Objective	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_objective_1_3_2	fup_objective_1_3_2	1003	\N
7037	Stakeholder answers	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	fup_answers_1_3_2	1003	\N
7038	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_evidence_collected_1_3_2	fup_evidence_collected_1_3_2	1003	\N
7039	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_Score_category_1_3_2	fup_Score_category_1_3_2	1003	\N
7040	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	fup_capacity_building_requirements_1_3_2	1003	\N
7041	Facilitator Comments	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	fup_facilitator_comments_1_3_2	1003	\N
7042	Score	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	fup_score_1_3_2	1003	\N
7043	1.3.3.	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3	fup_section_1_3_3	1003	\N
7044	Objective	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_objective_1_3_3	fup_objective_1_3_3	1003	\N
7045	Stakeholder answers	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	fup_answers_1_3_3	1003	\N
7046	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_evidence_collected_1_3_3	fup_evidence_collected_1_3_3	1003	\N
7047	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_Score_category_1_3_3	fup_Score_category_1_3_3	1003	\N
7048	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	fup_capacity_building_requirements_1_3_3	1003	\N
7049	Facilitator Comments	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	fup_facilitator_comments_1_3_3	1003	\N
7050	Score	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	fup_score_1_3_3	1003	\N
7051	1.3.4.	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4	fup_section_1_3_4	1003	\N
7052	Objective	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_objective_1_3_4	fup_objective_1_3_4	1003	\N
7053	Stakeholder answers	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	fup_answers_1_3_4	1003	\N
7054	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_evidence_collected_1_3_4	fup_evidence_collected_1_3_4	1003	\N
7055	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_Score_category_1_3_4	fup_Score_category_1_3_4	1003	\N
7056	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	fup_capacity_building_requirements_1_3_4	1003	\N
7057	Facilitator Comments	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	fup_facilitator_comments_1_3_4	1003	\N
7058	Score	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	fup_score_1_3_4	1003	\N
7059	1.3.5.	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5	fup_section_1_3_5	1003	\N
7060	Objective	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_objective_1_3_5	fup_objective_1_3_5	1003	\N
7061	Stakeholder answers	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	fup_answers_1_3_5	1003	\N
7062	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_evidence_collected_1_3_5	fup_evidence_collected_1_3_5	1003	\N
7063	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_Score_category_1_3_5	fup_Score_category_1_3_5	1003	\N
7064	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	fup_capacity_building_requirements_1_3_5	1003	\N
7065	Facilitator Comments	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	fup_facilitator_comments_1_3_5	1003	\N
7066	Score	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	fup_score_1_3_5	1003	\N
7067		\N	fup_section_1/fup_section_1_3/fup_score_1_3	fup_score_1_3	1003	\N
7068	Section status	\N	fup_status	fup_status	1003	\N
7069	Status	\N	fup_status/fup_status_select	fup_status_select	1003	\N
7070	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1003	\N
7071	Validator comment	\N	fup_status/fup_comment	fup_comment	1003	\N
7072	This note can be read out loud	\N	banner	banner	1001	\N
7073	Hidden Locator ID	\N	_locatorId	_locatorId	1001	\N
7074	Hidden TodoID	\N	_todoId	_todoId	1001	\N
7075	Hidden User application	\N	_appUser	_appUser	1001	\N
7076	Section 1: Relevance	\N	section_1	section_1	1001	\N
7077	1.1. Employer engagement in institutional governance and leadership	\N	section_1/section_1_1	section_1_1	1001	\N
7078	1.1.1. Established employer network	\N	section_1/section_1_1/section_1_1_1	section_1_1_1	1001	\N
7079	Objective	\N	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1001	\N
7080	Review Questions	\N	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1001	\N
7081	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1001	\N
7082	Quantifiable data	\N	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1001	\N
7083	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1001	\N
7084	Recommended Documentation	\N	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1001	\N
7085	Stakeholder responses	\N	section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1001	\N
7086	Evidence available?	\N	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1001	\N
7087	List of evidence(s) collected	\N	section_1/section_1_1/section_1_1_1/evidence_collected_1_1_1	evidence_collected_1_1_1	1001	\N
7088		\N	section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1001	\N
7090	1.1.2. Employers embedded in VET institution planning and governance	\N	section_1/section_1_1/section_1_1_2	section_1_1_2	1001	\N
7091	Objective	\N	section_1/section_1_1/section_1_1_2/objective_1_1_2	objective_1_1_2	1001	\N
7092	Review Questions	\N	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1001	\N
7093	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1001	\N
7094	Quantifiable data	\N	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1001	\N
7095	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1001	\N
7096	Recommended Documentation	\N	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1001	\N
7097	Stakeholder responses	\N	section_1/section_1_1/section_1_1_2/answers_1_1_2	answers_1_1_2	1001	\N
7098	Evidence available?	\N	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	evidence_available_1_1_2	1001	\N
7099	List of evidence(s) collected	\N	section_1/section_1_1/section_1_1_2/evidence_collected_1_1_2	evidence_collected_1_1_2	1001	\N
7100		\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001	group_in9zq40_001	1001	\N
7268	Section 1: Relevance	\N	section_1	section_1	1014	\N
7102	1.1.3. Institutional leadership capacity to engage with industry	\N	section_1/section_1_1/section_1_1_3	section_1_1_3	1001	\N
7103	Objective	\N	section_1/section_1_1/section_1_1_3/objective_1_1_3	objective_1_1_3	1001	\N
7104	Review Questions	\N	section_1/section_1_1/section_1_1_3/review_questions_1_1_3	review_questions_1_1_3	1001	\N
7105	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_3/evidence_1_1_3	evidence_1_1_3	1001	\N
7106	Quantifiable data	\N	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_3	quantifiable_data_1_1_3	1001	\N
7107	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_3/stakeholders_1_1_3	stakeholders_1_1_3	1001	\N
7108	Recommended Documentation	\N	section_1/section_1_1/section_1_1_3/documentation_1_1_3	documentation_1_1_3	1001	\N
7109	Stakeholder answers	\N	section_1/section_1_1/section_1_1_3/answers_1_1_3	answers_1_1_3	1001	\N
7110	Evidence available?	\N	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	evidence_available_1_1_3	1001	\N
7111	List of evidence(s) collected	\N	section_1/section_1_1/section_1_1_3/evidence_collected_1_1_3	evidence_collected_1_1_3	1001	\N
7112		\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002	group_in9zq40_002	1001	\N
7114		\N	group	group	1012	\N
7115	Infrastructure	\N	group/group_jk5ka38	group_jk5ka38	1012	\N
7116	Infrastructure capacity	\N	group/group_jk5ka38/Infrastructure_capacity	Infrastructure_capacity	1012	\N
7117	Female facilities	\N	group/group_jk5ka38/Female_facilities	Female_facilities	1012	\N
7118	Well-equipped classroom	\N	group/group_jk5ka38/Well_equipped_classroom	Well_equipped_classroom	1012	\N
7119	PWD accessibility	\N	group/group_jk5ka38/PWD_accessibility	PWD_accessibility	1012	\N
7120	Safe training environment	\N	group/group_jk5ka38/Safe_training_environment	Safe_training_environment	1012	\N
7121	Attractive learning and training environment	\N	group/group_jk5ka38/Attractive_learning_training	Attractive_learning_training	1012	\N
7122	Equipment	\N	group/group_jk5ka38_001	group_jk5ka38_001	1012	\N
7123	Teaching/training equipment availability	\N	group/group_jk5ka38_001/Teaching_training_equipment	Teaching_training_equipment	1012	\N
7124	Digitized equipment	\N	group/group_jk5ka38_001/Digitized_equipment	Digitized_equipment	1012	\N
7125	Green equipment	\N	group/group_jk5ka38_001/Green_equipment	Green_equipment	1012	\N
7126	Greening	\N	group/group_jk5ka38_002	group_jk5ka38_002	1012	\N
7127	Greening policy	\N	group/group_jk5ka38_002/Greening_policy	Greening_policy	1012	\N
7128	Green building	\N	group/group_jk5ka38_002/Green_building	Green_building	1012	\N
7129	Green strategy	\N	group/group_jk5ka38_002/Green_strategy	Green_strategy	1012	\N
7130	Solar energy	\N	group/group_jk5ka38_002/Solar_energy	Solar_energy	1012	\N
7131	Renewable energy	\N	group/group_jk5ka38_002/Renewable_energy	Renewable_energy	1012	\N
7132	Water conservation plan	\N	group/group_jk5ka38_002/Water_conservation_plan	Water_conservation_plan	1012	\N
7133	Recycling Program	\N	group/group_jk5ka38_002/Recycling_Program	Recycling_Program	1012	\N
7134	Green Equipment	\N	group/group_jk5ka38_002/Green_Equipment_001	Green_Equipment_001	1012	\N
7135	Zero emission economy	\N	group/group_jk5ka38_002/Zero_emission_economy	Zero_emission_economy	1012	\N
7136	Greenhouse emissions	\N	group/group_jk5ka38_002/Greenhouse_emissions	Greenhouse_emissions	1012	\N
7137	Green Roof	\N	group/group_jk5ka38_002/Green_Roof	Green_Roof	1012	\N
7138	Green campus	\N	group/group_jk5ka38_002/Green_campus	Green_campus	1012	\N
7139	Green Space	\N	group/group_jk5ka38_002/Green_Space	Green_Space	1012	\N
7140	Carbon off-set reduction	\N	group/group_jk5ka38_002/Carbon_offset_reduction	Carbon_offset_reduction	1012	\N
7141	Inclusion	\N	group/group_jk5ka38_003	group_jk5ka38_003	1012	\N
7142	How many female board members?	\N	group/group_jk5ka38_003/Female_board_members	Female_board_members	1012	\N
7143	How many women in adminstration (Dis: Mid/Senior levels)?	\N	group/group_jk5ka38_003/Women_in_adminstration	Women_in_adminstration	1012	\N
7144	How many Female Faculty (Dis: Mid/Senior levels)?	\N	group/group_jk5ka38_003/Female_Faculty	Female_Faculty	1012	\N
7145	Admission policy (Dis by Gender, PWD, marginalized, poor)	\N	group/group_jk5ka38_003/Admission_policy	Admission_policy	1012	\N
7146	Inclusion practices	\N	group/group_jk5ka38_003/Inclusion_practices	Inclusion_practices	1012	\N
7147	Inclusion procedures	\N	group/group_jk5ka38_003/Inclusion_procedures	Inclusion_procedures	1012	\N
7148	PWD accessibility	\N	group/group_jk5ka38_003/PWD_accessibility_001	PWD_accessibility_001	1012	\N
7149	Learners voice in programming	\N	group/group_jk5ka38_003/Learners_voice_in_programming	Learners_voice_in_programming	1012	\N
7150	Inclusion Policies (Dis by types)	\N	group/group_jk5ka38_003/Inclusion_Policies	Inclusion_Policies	1012	\N
7151	Relevancy	\N	group/group_jk5ka38_004	group_jk5ka38_004	1012	\N
7152	Labour market needs	\N	group/group_jk5ka38_004/Labour_market_needs	Labour_market_needs	1012	\N
7153	TVET-PSEs WBL models	\N	group/group_jk5ka38_004/TVET_PSEs_WBL_models	TVET_PSEs_WBL_models	1012	\N
7154	Employability skills	\N	group/group_jk5ka38_004/Employability_skills	Employability_skills	1012	\N
7155	Demand-driven programs	\N	group/group_jk5ka38_004/Demand_driven_programs	Demand_driven_programs	1012	\N
7156	Digitization	\N	group/group_jk5ka38_005	group_jk5ka38_005	1012	\N
7157	Registry	\N	group/group_jk5ka38_005/Registry	Registry	1012	\N
7158	Monitoring and evaluation system	\N	group/group_jk5ka38_005/Monitoring_evaluation_system	Monitoring_evaluation_system	1012	\N
7159	Campus platform for teachers	\N	group/group_jk5ka38_005/Campus_platform_teachers	Campus_platform_teachers	1012	\N
7160	Capacity assessment	\N	group/group_jk5ka38_005/Capacity_assessment	Capacity_assessment	1012	\N
7161	Simulation programs	\N	group/group_jk5ka38_005/Simulation_programs	Simulation_programs	1012	\N
7162	On-line training modules	\N	group/group_jk5ka38_005/Online_training_modules	Online_training_modules	1012	\N
7165	How many partnerships?	\N	group/group_jk5ka38_006/Partnerships	Partnerships	1012	\N
7166	Financial	\N	group/group_jk5ka38_006/Financial	Financial	1012	\N
7167	Strategic	\N	group/group_jk5ka38_006/Strategic	Strategic	1012	\N
7168	Data exchange	\N	group/group_jk5ka38_006/Data_exchange	Data_exchange	1012	\N
7169	Technical	\N	group/group_jk5ka38_006/Technical	Technical	1012	\N
7170	Employment	\N	group/group_jk5ka38_006/Employment	Employment	1012	\N
7171	On Job training	\N	group/group_jk5ka38_006/On_Job_training	On_Job_training	1012	\N
7172	Training	\N	group/group_jk5ka38_007	group_jk5ka38_007	1012	\N
7173	Accredited training (Levels, i.e., entry, intermediate, advanced)	\N	group/group_jk5ka38_007/Accredited_training	Accredited_training	1012	\N
7174	Modernized training	\N	group/group_jk5ka38_007/Modernized_training	Modernized_training	1012	\N
7175	Relevant training	\N	group/group_jk5ka38_007/Relevant_training	Relevant_training	1012	\N
7176	Learning assessment	\N	group/group_jk5ka38_007/Learning_assessment	Learning_assessment	1012	\N
7177	Training assessment	\N	group/group_jk5ka38_007/Training_assessment	Training_assessment	1012	\N
7178	DACUM Model	\N	group/group_jk5ka38_007/DACUM_Model	DACUM_Model	1012	\N
7179	Inclusive training	\N	group/group_jk5ka38_007/Inclusive_training	Inclusive_training	1012	\N
7180	Safe training	\N	group/group_jk5ka38_007/Safe_training	Safe_training	1012	\N
7181	Greening training	\N	group/group_jk5ka38_007/Greening_training	Greening_training	1012	\N
7182	Curriculum	\N	group/group_jk5ka38_008	group_jk5ka38_008	1012	\N
7183	Accredited curriculum	\N	group/group_jk5ka38_008/Accredited_curriculum	Accredited_curriculum	1012	\N
7184	Modernized curriculum	\N	group/group_jk5ka38_008/Modernized_curriculum	Modernized_curriculum	1012	\N
7185	Relevant curriculum (Levels, i.e., entry, intermediate, advanced)	\N	group/group_jk5ka38_008/Relevant_curriculum	Relevant_curriculum	1012	\N
7186	Teaching assessment	\N	group/group_jk5ka38_008/Teaching_assessment	Teaching_assessment	1012	\N
7187	Inclusive curriculum	\N	group/group_jk5ka38_008/Inclusive_curriculum	Inclusive_curriculum	1012	\N
7188	Greening curriculum	\N	group/group_jk5ka38_008/Greening_curriculum	Greening_curriculum	1012	\N
7189	Enrollment, Graduation, and Employment	\N	group/group_jk5ka38_009	group_jk5ka38_009	1012	\N
7190	Outreach procedures	\N	group/group_jk5ka38_009/Outreach_procedures	Outreach_procedures	1012	\N
7191	Youth-led awareness campaigns	\N	group/group_jk5ka38_009/Youth_awareness_campaigns	Youth_awareness_campaigns	1012	\N
7192	Facility-led awareness campaigns	\N	group/group_jk5ka38_009/Facility_awareness_campaigns	Facility_awareness_campaigns	1012	\N
7193	What is the enrollment rate?	\N	group/group_jk5ka38_009/Enrollment_rate	Enrollment_rate	1012	\N
7194	What is the graduation rate?	\N	group/group_jk5ka38_009/Graduation_rate	Graduation_rate	1012	\N
7195	What is the employment rate?	\N	group/group_jk5ka38_009/Employment_rate	Employment_rate	1012	\N
7196	Scholarships	\N	group/group_jk5ka38_010	group_jk5ka38_010	1012	\N
7197	Scholarship policy	\N	group/group_jk5ka38_010/Scholarship_policy	Scholarship_policy	1012	\N
7198	Scholarship program	\N	group/group_jk5ka38_010/Scholarship_program	Scholarship_program	1012	\N
7199	Funds allocated	\N	group/group_jk5ka38_010/Funds_allocated	Funds_allocated	1012	\N
7200	How many Scholarships are accessible (Dis by Gender, PWD, marginalized, poor)?	\N	group/group_jk5ka38_010/Scholarships_accessibility	Scholarships_accessibility	1012	\N
7201	Career advice and guidance	\N	group/group_jk5ka38_011	group_jk5ka38_011	1012	\N
7202	Career Counselling	\N	group/group_jk5ka38_011/Career_Counselling	Career_Counselling	1012	\N
7203	Networking	\N	group/group_jk5ka38_011/Networking	Networking	1012	\N
7204	Mentorship	\N	group/group_jk5ka38_011/Mentorship	Mentorship	1012	\N
7205	Self-employment support	\N	group/group_jk5ka38_011/Self_employment_support	Self_employment_support	1012	\N
7206	Apprenticeship arrangement	\N	group/group_jk5ka38_011/Apprenticeship_arrangement	Apprenticeship_arrangement	1012	\N
7207	Employability training	\N	group/group_jk5ka38_011/Employability_training	Employability_training	1012	\N
7208	Job fair	\N	group/group_jk5ka38_011/Job_fair	Job_fair	1012	\N
7209	Section status	\N	fup_status	fup_status	1012	\N
7210	Status	\N	fup_status/fup_status_select	fup_status_select	1012	\N
7211	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1012	\N
7212	Validator comment	\N	fup_status/fup_comment	fup_comment	1012	\N
7213	4.1. Introduction of Green skills and practices	\N	group_ey53t25	group_ey53t25	1013	\N
7215	Please select the category/categories associated with this evidence (test versioning)	\N	group_ey53t25/Please_select_the_ca_d_with_this_evidence	Please_select_the_ca_d_with_this_evidence	1013	\N
7216	This is a new Question	\N	group_ey53t25/This_is_a_new_Question	\N	1013	\N
7217	4.1.1 - Green Campus	\N	group_ey53t25/group_cs0xw85	group_cs0xw85	1013	\N
7218	Review Template	\N	group_ey53t25/group_cs0xw85/group_dk1cp80	group_dk1cp80	1013	\N
7219	Review Questions: Are there available green campus resources (recycling bins, use of renewable materials, energy etc.)? Do campus buildings integrate environmental design elements, such as; solar panels, smart lighting systems?  (test versioning)	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/Review_Questions_Ar_art_lighting_systems	Review_Questions_Ar_art_lighting_systems	1013	\N
7220	Recommended evidence sources: Evidence of green campus resources for recycling and carbon off-set reduction; Evidence of green building (e.g. green roof, smart lighting); Evidence of green energy sources (solar etc.), water conservation  (test versioning)	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_evidence_water_conservation	Recommended_evidence_water_conservation	1013	\N
7221	Quantifiable data: Quantity of green campus resources (recycling bins, use of renewable materials etc.); Data on emissions, recycling, renewable energy generation and water conservation  (test versioning)	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/Quantifiable_data_Q_d_water_conservation	Quantifiable_data_Q_d_water_conservation	1013	\N
7222	Recommended stakeholders for consultation: Assigned Green lead(s)/champions; Institution leadership team (test versioning)	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_stakehol_tion_leadership_team	Recommended_stakehol_tion_leadership_team	1013	\N
7223	Recommended Documentation: Green campus policies and procedures/Recycling Program; List of Green building and energy resources; Water conservation plan (test versioning)	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_Document_er_conservation_plan	Recommended_Document_er_conservation_plan	1013	\N
7224	This is another new question	\N	group_ey53t25/group_cs0xw85/group_dk1cp80/This_is_another_new_question	\N	1013	\N
7225	Scoring	\N	group_ey53t25/group_cs0xw85/group_ff3wc70	group_ff3wc70	1013	\N
7226	Please score the TVET according to the following criteria:	\N	group_ey53t25/group_cs0xw85/group_ff3wc70/Q1	Q1	1013	\N
7227	Please provide a narrative justification and comment on the category status  (test versioning)	\N	group_ey53t25/group_cs0xw85/group_ff3wc70/text_narrative_justification-0	text_narrative_justification-0	1013	\N
7228	Please provide description of the identified Capacity Building Requirements (test versioning)	\N	group_ey53t25/group_cs0xw85/group_ff3wc70/text_capacity_building_0	text_capacity_building_0	1013	\N
7229	4.1.2 - Green Curriculum	\N	group_ey53t25/group_ft9wv00	group_ft9wv00	1013	\N
7230	4.1.2 - Please score the TVET according to the following criteria:	\N	group_ey53t25/group_ft9wv00/Q2	Q2	1013	\N
7231	Please provide a narrative justification and comment on the category status	\N	group_ey53t25/group_ft9wv00/text_narrative_justification-1	text_narrative_justification-1	1013	\N
7232	Please provide description of the identified Capacity Building Requirements	\N	group_ey53t25/group_ft9wv00/text_capacity_building_1	text_capacity_building_1	1013	\N
7233	4.1.3 - Green Culture	\N	group_ey53t25/group_nd6gq57	group_nd6gq57	1013	\N
7234	4.1.3 - Please score the TVET according to the following criteria:	\N	group_ey53t25/group_nd6gq57/Q3	Q3	1013	\N
7235	Please provide a narrative justification and comment on the category status	\N	group_ey53t25/group_nd6gq57/text_narrative_justification-2	text_narrative_justification-2	1013	\N
7236	Please provide description of the identified Capacity Building Requirements	\N	group_ey53t25/group_nd6gq57/text_capacity_building_2	text_capacity_building_2	1013	\N
7237	4.1.4 - Green community	\N	group_ey53t25/group_zi3wn61	group_zi3wn61	1013	\N
7238	4.1.4 - Please score the TVET according to the following criteria:	\N	group_ey53t25/group_zi3wn61/Q4	Q4	1013	\N
7239	Please provide a narrative justification and comment on the category status	\N	group_ey53t25/group_zi3wn61/text_narrative_justification_2	text_narrative_justification_2	1013	\N
7240	Please provide description of the identified Capacity Building Requirements	\N	group_ey53t25/group_zi3wn61/text_capacity_building_3	text_capacity_building_3	1013	\N
7241	4.1.5 - Green Strategy	\N	group_ey53t25/group_fs5hp55	group_fs5hp55	1013	\N
7242	4.1.5 Please score the TVET according to the following criteria:	\N	group_ey53t25/group_fs5hp55/Q5	Q5	1013	\N
7243	Please provide a narrative justification and comment on the category status	\N	group_ey53t25/group_fs5hp55/text_narrative_justification-3	text_narrative_justification-3	1013	\N
7244	Please provide description of the identified Capacity Building Requirements	\N	group_ey53t25/group_fs5hp55/text_capacity_building_4	text_capacity_building_4	1013	\N
7245		\N	C1	C1	1013	\N
7246		\N	C2	C2	1013	\N
7247		\N	C3	C3	1013	\N
7248		\N	C4	C4	1013	\N
7249		\N	C5	C5	1013	\N
7250		\N	C6	C6	1013	\N
7251		\N	C7	C7	1013	\N
7252		\N	C8	C8	1013	\N
7253		\N	C9	C9	1013	\N
7254		\N	C10	C10	1013	\N
7255		\N	C11	C11	1013	\N
7256		\N	C12	C12	1013	\N
7257		\N	C13	C13	1013	\N
7258		\N	C14	C14	1013	\N
7259		\N	C15	C15	1013	\N
7260		\N	C16	C16	1013	\N
7261		\N	C17	C17	1013	\N
7262		\N	C18	C18	1013	\N
7263		\N	C19	C19	1013	\N
7264		\N	C20	C20	1013	\N
7265		\N	T1	T1	1013	\N
7266	Score	\N	group_eg8qf61	group_eg8qf61	1013	\N
7267	Total Score for Introduction  Green skills and practices : ${T1}	\N	group_eg8qf61/Total_Score_T1	Total_Score_T1	1013	\N
7269	1.1. Employer engagement in institutional governance and leadership	\N	section_1/section_1_1	section_1_1	1014	\N
7270	1.1.1. Established employer network	\N	section_1/section_1_1/section_1_1_1	section_1_1_1	1014	\N
7271	Evidence [here] (https://drive.google.com/drive/folders/1cl8Y1_Jdi3kQqwnoqx0uTH9ep8lkOzQI?usp=sharing)	\N	section_1/section_1_1/section_1_1_1/Evidence_here_htt_p8lkOzQI_usp_sharing	\N	1014	\N
7272	Review Questions	\N	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1014	\N
7273	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1014	\N
7274	Quantifiable data	\N	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1014	\N
7275	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1014	\N
7276	Recommended Documentation	\N	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1014	\N
7277	Identified Capacity Building Requirements	\N	section_1/section_1_1/section_1_1_1/capacity_building_requirements_1_1_1	capacity_building_requirements_1_1_1	1014	\N
7278	Facilitator Comments	\N	section_1/section_1_1/section_1_1_1/facilitator_comments_1_1_1	facilitator_comments_1_1_1	1014	\N
7279	Score	\N	section_1/section_1_1/section_1_1_1/score_1_1_1	score_1_1_1	1014	\N
7280	1.1.2. Employers embedded in VET institution planning and governance	\N	section_1/section_1_1/section_1_1_2	section_1_1_2	1014	\N
7281	Review Questions	\N	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1014	\N
7282	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1014	\N
7283	Quantifiable data	\N	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1014	\N
7284	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1014	\N
7285	Recommended Documentation	\N	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1014	\N
7286	Identified Capacity Building Requirements	\N	section_1/section_1_1/section_1_1_2/capacity_building_requirements_1_1_2	capacity_building_requirements_1_1_2	1014	\N
7287	Facilitator Comments	\N	section_1/section_1_1/section_1_1_2/facilitator_comments_1_1_2	facilitator_comments_1_1_2	1014	\N
7288	Score	\N	section_1/section_1_1/section_1_1_2/score_1_1_2	score_1_1_2	1014	\N
7289	1.1.3. Institutional leadership capacity to engage with industry	\N	section_1/section_1_1/section_1_1_3	section_1_1_3	1014	\N
7290	Review Questions	\N	section_1/section_1_1/section_1_1_3/review_questions_1_1_1_001	review_questions_1_1_1_001	1014	\N
7291	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_3/evidence_1_1_1_001	evidence_1_1_1_001	1014	\N
7292	Quantifiable data	\N	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_1_001	quantifiable_data_1_1_1_001	1014	\N
7293	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_3/stakeholders_1_1_1_001	stakeholders_1_1_1_001	1014	\N
7294	Recommended Documentation	\N	section_1/section_1_1/section_1_1_3/documentation_1_1_1_001	documentation_1_1_1_001	1014	\N
7295	Identified Capacity Building Requirements	\N	section_1/section_1_1/section_1_1_3/capacity_building_requirements_1_1_1_001	capacity_building_requirements_1_1_1_001	1014	\N
7296	Facilitator Comments	\N	section_1/section_1_1/section_1_1_3/facilitator_comments_1_1_1_001	facilitator_comments_1_1_1_001	1014	\N
7297	Score	\N	section_1/section_1_1/section_1_1_3/score_1_1_1_001	score_1_1_1_001	1014	\N
7298	1.1.4. Mission, vision and goals aligned with employer needs	\N	section_1/section_1_1/section_1_1_4	section_1_1_4	1014	\N
7299	Review Questions	\N	section_1/section_1_1/section_1_1_4/review_questions_1_1_1_002	review_questions_1_1_1_002	1014	\N
7300	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_4/evidence_1_1_1_002	evidence_1_1_1_002	1014	\N
7301	Quantifiable data	\N	section_1/section_1_1/section_1_1_4/quantifiable_data_1_1_1_002	quantifiable_data_1_1_1_002	1014	\N
7302	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_4/stakeholders_1_1_1_002	stakeholders_1_1_1_002	1014	\N
7303	Recommended Documentation	\N	section_1/section_1_1/section_1_1_4/documentation_1_1_1_002	documentation_1_1_1_002	1014	\N
7304	Identified Capacity Building Requirements	\N	section_1/section_1_1/section_1_1_4/capacity_building_requirements_1_1_1_002	capacity_building_requirements_1_1_1_002	1014	\N
7305	Facilitator Comments	\N	section_1/section_1_1/section_1_1_4/facilitator_comments_1_1_1_002	facilitator_comments_1_1_1_002	1014	\N
7306	Score	\N	section_1/section_1_1/section_1_1_4/score_1_1_1_002	score_1_1_1_002	1014	\N
7307	1.1.5. Strategic planning linked to identified skills needs	\N	section_1/section_1_1/section_1_1_5	section_1_1_5	1014	\N
7308	Review Questions	\N	section_1/section_1_1/section_1_1_5/review_questions_1_1_1_003	review_questions_1_1_1_003	1014	\N
7309	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_5/evidence_1_1_1_003	evidence_1_1_1_003	1014	\N
7310	Quantifiable data	\N	section_1/section_1_1/section_1_1_5/quantifiable_data_1_1_1_003	quantifiable_data_1_1_1_003	1014	\N
7311	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_5/stakeholders_1_1_1_003	stakeholders_1_1_1_003	1014	\N
7312	Recommended Documentation	\N	section_1/section_1_1/section_1_1_5/documentation_1_1_1_003	documentation_1_1_1_003	1014	\N
7313	Identified Capacity Building Requirements	\N	section_1/section_1_1/section_1_1_5/capacity_building_requirements_1_1_1_003	capacity_building_requirements_1_1_1_003	1014	\N
7314	Facilitator Comments	\N	section_1/section_1_1/section_1_1_5/facilitator_comments_1_1_1_003	facilitator_comments_1_1_1_003	1014	\N
7315	Score	\N	section_1/section_1_1/section_1_1_5/score_1_1_1_003	score_1_1_1_003	1014	\N
7316	1.2.	\N	section_1/section_1_2	section_1_2	1014	\N
7317	1.2.1.	\N	section_1/section_1_2/section_1_2_1	section_1_2_1	1014	\N
7318	Review Questions	\N	section_1/section_1_2/section_1_2_1/review_questions_1_1_1_004	review_questions_1_1_1_004	1014	\N
7319	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_1/evidence_1_1_1_004	evidence_1_1_1_004	1014	\N
7320	Quantifiable data	\N	section_1/section_1_2/section_1_2_1/quantifiable_data_1_1_1_004	quantifiable_data_1_1_1_004	1014	\N
7321	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_1/stakeholders_1_1_1_004	stakeholders_1_1_1_004	1014	\N
7322	Recommended Documentation	\N	section_1/section_1_2/section_1_2_1/documentation_1_1_1_004	documentation_1_1_1_004	1014	\N
7323	Identified Capacity Building Requirements	\N	section_1/section_1_2/section_1_2_1/capacity_building_requirements_1_1_1_004	capacity_building_requirements_1_1_1_004	1014	\N
7324	Facilitator Comments	\N	section_1/section_1_2/section_1_2_1/facilitator_comments_1_1_1_004	facilitator_comments_1_1_1_004	1014	\N
7325	Score	\N	section_1/section_1_2/section_1_2_1/score_1_1_1_004	score_1_1_1_004	1014	\N
7326	1.2.2.	\N	section_1/section_1_2/section_1_2_2	section_1_2_2	1014	\N
7327	Review Questions	\N	section_1/section_1_2/section_1_2_2/review_questions_1_1_1_005	review_questions_1_1_1_005	1014	\N
7328	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_2/evidence_1_1_1_005	evidence_1_1_1_005	1014	\N
7329	Quantifiable data	\N	section_1/section_1_2/section_1_2_2/quantifiable_data_1_1_1_005	quantifiable_data_1_1_1_005	1014	\N
7330	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_2/stakeholders_1_1_1_005	stakeholders_1_1_1_005	1014	\N
7331	Recommended Documentation	\N	section_1/section_1_2/section_1_2_2/documentation_1_1_1_005	documentation_1_1_1_005	1014	\N
7332	Identified Capacity Building Requirements	\N	section_1/section_1_2/section_1_2_2/capacity_building_requirements_1_1_1_005	capacity_building_requirements_1_1_1_005	1014	\N
7333	Facilitator Comments	\N	section_1/section_1_2/section_1_2_2/facilitator_comments_1_1_1_005	facilitator_comments_1_1_1_005	1014	\N
7334	Score	\N	section_1/section_1_2/section_1_2_2/score_1_1_1_005	score_1_1_1_005	1014	\N
7335	1.2.3.	\N	section_1/section_1_2/section_1_2_3	section_1_2_3	1014	\N
7336	Review Questions	\N	section_1/section_1_2/section_1_2_3/review_questions_1_1_1_006	review_questions_1_1_1_006	1014	\N
8601	File_name	\N	section5_step3	section5_step3	1004	\N
7337	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_3/evidence_1_1_1_006	evidence_1_1_1_006	1014	\N
7338	Quantifiable data	\N	section_1/section_1_2/section_1_2_3/quantifiable_data_1_1_1_006	quantifiable_data_1_1_1_006	1014	\N
7339	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_3/stakeholders_1_1_1_006	stakeholders_1_1_1_006	1014	\N
7340	Recommended Documentation	\N	section_1/section_1_2/section_1_2_3/documentation_1_1_1_006	documentation_1_1_1_006	1014	\N
7341	Identified Capacity Building Requirements	\N	section_1/section_1_2/section_1_2_3/capacity_building_requirements_1_1_1_006	capacity_building_requirements_1_1_1_006	1014	\N
7342	Facilitator Comments	\N	section_1/section_1_2/section_1_2_3/facilitator_comments_1_1_1_006	facilitator_comments_1_1_1_006	1014	\N
7343	Score	\N	section_1/section_1_2/section_1_2_3/score_1_1_1_006	score_1_1_1_006	1014	\N
7344	1.2.4.	\N	section_1/section_1_2/section_1_2_4	section_1_2_4	1014	\N
7345	Review Questions	\N	section_1/section_1_2/section_1_2_4/review_questions_1_1_1_007	review_questions_1_1_1_007	1014	\N
7346	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_4/evidence_1_1_1_007	evidence_1_1_1_007	1014	\N
7347	Quantifiable data	\N	section_1/section_1_2/section_1_2_4/quantifiable_data_1_1_1_007	quantifiable_data_1_1_1_007	1014	\N
7348	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_4/stakeholders_1_1_1_007	stakeholders_1_1_1_007	1014	\N
7349	Recommended Documentation	\N	section_1/section_1_2/section_1_2_4/documentation_1_1_1_007	documentation_1_1_1_007	1014	\N
7350	Identified Capacity Building Requirements	\N	section_1/section_1_2/section_1_2_4/capacity_building_requirements_1_1_1_007	capacity_building_requirements_1_1_1_007	1014	\N
7351	Facilitator Comments	\N	section_1/section_1_2/section_1_2_4/facilitator_comments_1_1_1_007	facilitator_comments_1_1_1_007	1014	\N
7352	Score	\N	section_1/section_1_2/section_1_2_4/score_1_1_1_007	score_1_1_1_007	1014	\N
7353	1.2.5.	\N	section_1/section_1_2/section_1_2_5	section_1_2_5	1014	\N
7354	Review Questions	\N	section_1/section_1_2/section_1_2_5/review_questions_1_1_1_008	review_questions_1_1_1_008	1014	\N
7355	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_5/evidence_1_1_1_008	evidence_1_1_1_008	1014	\N
7356	Quantifiable data	\N	section_1/section_1_2/section_1_2_5/quantifiable_data_1_1_1_008	quantifiable_data_1_1_1_008	1014	\N
7357	Recommended stakeholders for consultation	\N	section_1/section_1_2/section_1_2_5/stakeholders_1_1_1_008	stakeholders_1_1_1_008	1014	\N
7358	Recommended Documentation	\N	section_1/section_1_2/section_1_2_5/documentation_1_1_1_008	documentation_1_1_1_008	1014	\N
7359	Identified Capacity Building Requirements	\N	section_1/section_1_2/section_1_2_5/capacity_building_requirements_1_1_1_008	capacity_building_requirements_1_1_1_008	1014	\N
7360	Facilitator Comments	\N	section_1/section_1_2/section_1_2_5/facilitator_comments_1_1_1_008	facilitator_comments_1_1_1_008	1014	\N
7361	Score	\N	section_1/section_1_2/section_1_2_5/score_1_1_1_008	score_1_1_1_008	1014	\N
7362	1.3.	\N	section_1/section_1_3	section_1_3	1014	\N
7363	1.3.1.	\N	section_1/section_1_3/section_1_3_1	section_1_3_1	1014	\N
7364	Review Questions	\N	section_1/section_1_3/section_1_3_1/review_questions_1_1_1_009	review_questions_1_1_1_009	1014	\N
7365	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_1/evidence_1_1_1_009	evidence_1_1_1_009	1014	\N
7366	Quantifiable data	\N	section_1/section_1_3/section_1_3_1/quantifiable_data_1_1_1_009	quantifiable_data_1_1_1_009	1014	\N
7367	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_1/stakeholders_1_1_1_009	stakeholders_1_1_1_009	1014	\N
7368	Recommended Documentation	\N	section_1/section_1_3/section_1_3_1/documentation_1_1_1_009	documentation_1_1_1_009	1014	\N
7369	Identified Capacity Building Requirements	\N	section_1/section_1_3/section_1_3_1/capacity_building_requirements_1_1_1_009	capacity_building_requirements_1_1_1_009	1014	\N
7370	Facilitator Comments	\N	section_1/section_1_3/section_1_3_1/facilitator_comments_1_1_1_009	facilitator_comments_1_1_1_009	1014	\N
7371	Score	\N	section_1/section_1_3/section_1_3_1/score_1_1_1_009	score_1_1_1_009	1014	\N
7372	1.3.2.	\N	section_1/section_1_3/section_1_3_2	section_1_3_2	1014	\N
7373	Review Questions	\N	section_1/section_1_3/section_1_3_2/review_questions_1_1_1_010	review_questions_1_1_1_010	1014	\N
7374	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_2/evidence_1_1_1_010	evidence_1_1_1_010	1014	\N
7375	Quantifiable data	\N	section_1/section_1_3/section_1_3_2/quantifiable_data_1_1_1_010	quantifiable_data_1_1_1_010	1014	\N
7376	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_2/stakeholders_1_1_1_010	stakeholders_1_1_1_010	1014	\N
7377	Recommended Documentation	\N	section_1/section_1_3/section_1_3_2/documentation_1_1_1_010	documentation_1_1_1_010	1014	\N
7378	Identified Capacity Building Requirements	\N	section_1/section_1_3/section_1_3_2/capacity_building_requirements_1_1_1_010	capacity_building_requirements_1_1_1_010	1014	\N
7379	Facilitator Comments	\N	section_1/section_1_3/section_1_3_2/facilitator_comments_1_1_1_010	facilitator_comments_1_1_1_010	1014	\N
7380	Score	\N	section_1/section_1_3/section_1_3_2/score_1_1_1_010	score_1_1_1_010	1014	\N
7381	1.3.3.	\N	section_1/section_1_3/section_1_3_3	section_1_3_3	1014	\N
7382	Review Questions	\N	section_1/section_1_3/section_1_3_3/review_questions_1_1_1_011	review_questions_1_1_1_011	1014	\N
7383	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_3/evidence_1_1_1_011	evidence_1_1_1_011	1014	\N
7384	Quantifiable data	\N	section_1/section_1_3/section_1_3_3/quantifiable_data_1_1_1_011	quantifiable_data_1_1_1_011	1014	\N
7385	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_3/stakeholders_1_1_1_011	stakeholders_1_1_1_011	1014	\N
7386	Recommended Documentation	\N	section_1/section_1_3/section_1_3_3/documentation_1_1_1_011	documentation_1_1_1_011	1014	\N
7387	Identified Capacity Building Requirements	\N	section_1/section_1_3/section_1_3_3/capacity_building_requirements_1_1_1_011	capacity_building_requirements_1_1_1_011	1014	\N
7388	Facilitator Comments	\N	section_1/section_1_3/section_1_3_3/facilitator_comments_1_1_1_011	facilitator_comments_1_1_1_011	1014	\N
7389	Score	\N	section_1/section_1_3/section_1_3_3/score_1_1_1_011	score_1_1_1_011	1014	\N
7390	1.3.4.	\N	section_1/section_1_3/section_1_3_4	section_1_3_4	1014	\N
7391	Review Questions	\N	section_1/section_1_3/section_1_3_4/review_questions_1_1_1_012	review_questions_1_1_1_012	1014	\N
7392	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_4/evidence_1_1_1_012	evidence_1_1_1_012	1014	\N
7393	Quantifiable data	\N	section_1/section_1_3/section_1_3_4/quantifiable_data_1_1_1_012	quantifiable_data_1_1_1_012	1014	\N
7394	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_4/stakeholders_1_1_1_012	stakeholders_1_1_1_012	1014	\N
7395	Recommended Documentation	\N	section_1/section_1_3/section_1_3_4/documentation_1_1_1_012	documentation_1_1_1_012	1014	\N
7396	Identified Capacity Building Requirements	\N	section_1/section_1_3/section_1_3_4/capacity_building_requirements_1_1_1_012	capacity_building_requirements_1_1_1_012	1014	\N
7397	Facilitator Comments	\N	section_1/section_1_3/section_1_3_4/facilitator_comments_1_1_1_012	facilitator_comments_1_1_1_012	1014	\N
7398	Score	\N	section_1/section_1_3/section_1_3_4/score_1_1_1_012	score_1_1_1_012	1014	\N
7399	1.3.5.	\N	section_1/section_1_3/section_1_3_5	section_1_3_5	1014	\N
7400	Review Questions	\N	section_1/section_1_3/section_1_3_5/review_questions_1_1_1_013	review_questions_1_1_1_013	1014	\N
7401	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_5/evidence_1_1_1_013	evidence_1_1_1_013	1014	\N
7402	Quantifiable data	\N	section_1/section_1_3/section_1_3_5/quantifiable_data_1_1_1_013	quantifiable_data_1_1_1_013	1014	\N
7403	Recommended stakeholders for consultation	\N	section_1/section_1_3/section_1_3_5/stakeholders_1_1_1_013	stakeholders_1_1_1_013	1014	\N
7404	Recommended Documentation	\N	section_1/section_1_3/section_1_3_5/documentation_1_1_1_013	documentation_1_1_1_013	1014	\N
7405	Identified Capacity Building Requirements	\N	section_1/section_1_3/section_1_3_5/capacity_building_requirements_1_1_1_013	capacity_building_requirements_1_1_1_013	1014	\N
7406	Facilitator Comments	\N	section_1/section_1_3/section_1_3_5/facilitator_comments_1_1_1_013	facilitator_comments_1_1_1_013	1014	\N
7407	Score	\N	section_1/section_1_3/section_1_3_5/score_1_1_1_013	score_1_1_1_013	1014	\N
7408	Section 2: Quality	\N	group_ug9qu88	group_ug9qu88	1014	\N
7409	2.1.	\N	group_ug9qu88/group_pp6aq05	group_pp6aq05	1014	\N
7410	2.1.1.	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001	section_1_1_1_001	1014	\N
7411	Review Questions	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/review_questions_1_1_1_014	review_questions_1_1_1_014	1014	\N
7412	Recommended evidence sources	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/evidence_1_1_1_014	evidence_1_1_1_014	1014	\N
7413	Quantifiable data	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/quantifiable_data_1_1_1_014	quantifiable_data_1_1_1_014	1014	\N
7414	Recommended stakeholders for consultation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/stakeholders_1_1_1_014	stakeholders_1_1_1_014	1014	\N
7415	Recommended Documentation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/documentation_1_1_1_014	documentation_1_1_1_014	1014	\N
7416	Identified Capacity Building Requirements	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/capacity_building_requirements_1_1_1_014	capacity_building_requirements_1_1_1_014	1014	\N
7417	Facilitator Comments	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/facilitator_comments_1_1_1_014	facilitator_comments_1_1_1_014	1014	\N
7418	Score	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_001/score_1_1_1_014	score_1_1_1_014	1014	\N
7419	2.1.2.	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002	section_1_1_1_002	1014	\N
7420	Review Questions	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/review_questions_1_1_1_015	review_questions_1_1_1_015	1014	\N
7421	Recommended evidence sources	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/evidence_1_1_1_015	evidence_1_1_1_015	1014	\N
7422	Quantifiable data	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/quantifiable_data_1_1_1_015	quantifiable_data_1_1_1_015	1014	\N
7423	Recommended stakeholders for consultation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/stakeholders_1_1_1_015	stakeholders_1_1_1_015	1014	\N
7424	Recommended Documentation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/documentation_1_1_1_015	documentation_1_1_1_015	1014	\N
7425	Identified Capacity Building Requirements	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/capacity_building_requirements_1_1_1_015	capacity_building_requirements_1_1_1_015	1014	\N
7426	Facilitator Comments	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/facilitator_comments_1_1_1_015	facilitator_comments_1_1_1_015	1014	\N
7427	Score	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_002/score_1_1_1_015	score_1_1_1_015	1014	\N
7428	2.1.3.	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003	section_1_1_1_003	1014	\N
7429	Review Questions	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/review_questions_1_1_1_016	review_questions_1_1_1_016	1014	\N
7430	Recommended evidence sources	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/evidence_1_1_1_016	evidence_1_1_1_016	1014	\N
7431	Quantifiable data	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/quantifiable_data_1_1_1_016	quantifiable_data_1_1_1_016	1014	\N
7432	Recommended stakeholders for consultation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/stakeholders_1_1_1_016	stakeholders_1_1_1_016	1014	\N
7433	Recommended Documentation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/documentation_1_1_1_016	documentation_1_1_1_016	1014	\N
7434	Identified Capacity Building Requirements	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/capacity_building_requirements_1_1_1_016	capacity_building_requirements_1_1_1_016	1014	\N
7435	Facilitator Comments	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/facilitator_comments_1_1_1_016	facilitator_comments_1_1_1_016	1014	\N
7436	Score	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_003/score_1_1_1_016	score_1_1_1_016	1014	\N
7437	2.1.4.	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004	section_1_1_1_004	1014	\N
7438	Review Questions	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/review_questions_1_1_1_017	review_questions_1_1_1_017	1014	\N
7439	Recommended evidence sources	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/evidence_1_1_1_017	evidence_1_1_1_017	1014	\N
7440	Quantifiable data	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/quantifiable_data_1_1_1_017	quantifiable_data_1_1_1_017	1014	\N
8602		\N	val_capacity_building_requirements_5_1_1	val_capacity_building_requirements_5_1_1	1004	\N
7441	Recommended stakeholders for consultation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/stakeholders_1_1_1_017	stakeholders_1_1_1_017	1014	\N
7442	Recommended Documentation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/documentation_1_1_1_017	documentation_1_1_1_017	1014	\N
7443	Identified Capacity Building Requirements	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/capacity_building_requirements_1_1_1_017	capacity_building_requirements_1_1_1_017	1014	\N
7444	Facilitator Comments	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/facilitator_comments_1_1_1_017	facilitator_comments_1_1_1_017	1014	\N
7445	Score	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_004/score_1_1_1_017	score_1_1_1_017	1014	\N
7446	2.1.5.	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005	section_1_1_1_005	1014	\N
7447	Review Questions	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/review_questions_1_1_1_018	review_questions_1_1_1_018	1014	\N
7448	Recommended evidence sources	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/evidence_1_1_1_018	evidence_1_1_1_018	1014	\N
7449	Quantifiable data	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/quantifiable_data_1_1_1_018	quantifiable_data_1_1_1_018	1014	\N
7450	Recommended stakeholders for consultation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/stakeholders_1_1_1_018	stakeholders_1_1_1_018	1014	\N
7451	Recommended Documentation	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/documentation_1_1_1_018	documentation_1_1_1_018	1014	\N
7452	Identified Capacity Building Requirements	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/capacity_building_requirements_1_1_1_018	capacity_building_requirements_1_1_1_018	1014	\N
7453	Facilitator Comments	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/facilitator_comments_1_1_1_018	facilitator_comments_1_1_1_018	1014	\N
7454	Score	\N	group_ug9qu88/group_pp6aq05/section_1_1_1_005/score_1_1_1_018	score_1_1_1_018	1014	\N
7455	2.2.	\N	group_ug9qu88/group_gz9xr49	group_gz9xr49	1014	\N
7456	2.2.1.	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006	section_1_1_1_006	1014	\N
7457	Review Questions	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/review_questions_1_1_1_019	review_questions_1_1_1_019	1014	\N
7458	Recommended evidence sources	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/evidence_1_1_1_019	evidence_1_1_1_019	1014	\N
7459	Quantifiable data	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/quantifiable_data_1_1_1_019	quantifiable_data_1_1_1_019	1014	\N
7460	Recommended stakeholders for consultation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/stakeholders_1_1_1_019	stakeholders_1_1_1_019	1014	\N
7461	Recommended Documentation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/documentation_1_1_1_019	documentation_1_1_1_019	1014	\N
7462	Identified Capacity Building Requirements	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/capacity_building_requirements_1_1_1_019	capacity_building_requirements_1_1_1_019	1014	\N
7463	Facilitator Comments	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/facilitator_comments_1_1_1_019	facilitator_comments_1_1_1_019	1014	\N
7464	Score	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_006/score_1_1_1_019	score_1_1_1_019	1014	\N
7465	2.2.2.	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007	section_1_1_1_007	1014	\N
7466	Review Questions	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/review_questions_1_1_1_020	review_questions_1_1_1_020	1014	\N
7467	Recommended evidence sources	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/evidence_1_1_1_020	evidence_1_1_1_020	1014	\N
7468	Quantifiable data	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/quantifiable_data_1_1_1_020	quantifiable_data_1_1_1_020	1014	\N
7469	Recommended stakeholders for consultation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/stakeholders_1_1_1_020	stakeholders_1_1_1_020	1014	\N
7470	Recommended Documentation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/documentation_1_1_1_020	documentation_1_1_1_020	1014	\N
7471	Identified Capacity Building Requirements	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/capacity_building_requirements_1_1_1_020	capacity_building_requirements_1_1_1_020	1014	\N
7472	Facilitator Comments	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/facilitator_comments_1_1_1_020	facilitator_comments_1_1_1_020	1014	\N
7473	Score	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_007/score_1_1_1_020	score_1_1_1_020	1014	\N
7474	2.2.3.	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008	section_1_1_1_008	1014	\N
7475	Review Questions	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/review_questions_1_1_1_021	review_questions_1_1_1_021	1014	\N
7476	Recommended evidence sources	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/evidence_1_1_1_021	evidence_1_1_1_021	1014	\N
7477	Quantifiable data	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/quantifiable_data_1_1_1_021	quantifiable_data_1_1_1_021	1014	\N
7478	Recommended stakeholders for consultation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/stakeholders_1_1_1_021	stakeholders_1_1_1_021	1014	\N
7479	Recommended Documentation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/documentation_1_1_1_021	documentation_1_1_1_021	1014	\N
7480	Identified Capacity Building Requirements	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/capacity_building_requirements_1_1_1_021	capacity_building_requirements_1_1_1_021	1014	\N
7481	Facilitator Comments	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/facilitator_comments_1_1_1_021	facilitator_comments_1_1_1_021	1014	\N
7482	Score	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_008/score_1_1_1_021	score_1_1_1_021	1014	\N
7483	2.2.4.	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009	section_1_1_1_009	1014	\N
7484	Review Questions	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/review_questions_1_1_1_022	review_questions_1_1_1_022	1014	\N
7485	Recommended evidence sources	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/evidence_1_1_1_022	evidence_1_1_1_022	1014	\N
7486	Quantifiable data	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/quantifiable_data_1_1_1_022	quantifiable_data_1_1_1_022	1014	\N
7487	Recommended stakeholders for consultation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/stakeholders_1_1_1_022	stakeholders_1_1_1_022	1014	\N
7488	Recommended Documentation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/documentation_1_1_1_022	documentation_1_1_1_022	1014	\N
7489	Identified Capacity Building Requirements	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/capacity_building_requirements_1_1_1_022	capacity_building_requirements_1_1_1_022	1014	\N
7490	Facilitator Comments	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/facilitator_comments_1_1_1_022	facilitator_comments_1_1_1_022	1014	\N
7491	Score	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_009/score_1_1_1_022	score_1_1_1_022	1014	\N
7492	2.2.5.	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010	section_1_1_1_010	1014	\N
7493	Review Questions	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/review_questions_1_1_1_023	review_questions_1_1_1_023	1014	\N
7494	Recommended evidence sources	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/evidence_1_1_1_023	evidence_1_1_1_023	1014	\N
7495	Quantifiable data	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/quantifiable_data_1_1_1_023	quantifiable_data_1_1_1_023	1014	\N
7496	Recommended stakeholders for consultation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/stakeholders_1_1_1_023	stakeholders_1_1_1_023	1014	\N
7497	Recommended Documentation	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/documentation_1_1_1_023	documentation_1_1_1_023	1014	\N
7498	Identified Capacity Building Requirements	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/capacity_building_requirements_1_1_1_023	capacity_building_requirements_1_1_1_023	1014	\N
7499	Facilitator Comments	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/facilitator_comments_1_1_1_023	facilitator_comments_1_1_1_023	1014	\N
7500	Score	\N	group_ug9qu88/group_gz9xr49/section_1_1_1_010/score_1_1_1_023	score_1_1_1_023	1014	\N
7501	Section 3: Access and Inclusion	\N	group_lz2hy52	group_lz2hy52	1014	\N
7502	3.1.	\N	group_lz2hy52/group_ve8if21	group_ve8if21	1014	\N
7503	3.1.1.	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011	section_1_1_1_011	1014	\N
7504	Review Questions	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/review_questions_1_1_1_024	review_questions_1_1_1_024	1014	\N
7505	Recommended evidence sources	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/evidence_1_1_1_024	evidence_1_1_1_024	1014	\N
7506	Quantifiable data	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/quantifiable_data_1_1_1_024	quantifiable_data_1_1_1_024	1014	\N
7507	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/stakeholders_1_1_1_024	stakeholders_1_1_1_024	1014	\N
7508	Recommended Documentation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/documentation_1_1_1_024	documentation_1_1_1_024	1014	\N
7509	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/capacity_building_requirements_1_1_1_024	capacity_building_requirements_1_1_1_024	1014	\N
7510	Facilitator Comments	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/facilitator_comments_1_1_1_024	facilitator_comments_1_1_1_024	1014	\N
7511	Score	\N	group_lz2hy52/group_ve8if21/section_1_1_1_011/score_1_1_1_024	score_1_1_1_024	1014	\N
7512	3.1.2.	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012	section_1_1_1_012	1014	\N
7513	Review Questions	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/review_questions_1_1_1_025	review_questions_1_1_1_025	1014	\N
7514	Recommended evidence sources	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/evidence_1_1_1_025	evidence_1_1_1_025	1014	\N
7515	Quantifiable data	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/quantifiable_data_1_1_1_025	quantifiable_data_1_1_1_025	1014	\N
7516	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/stakeholders_1_1_1_025	stakeholders_1_1_1_025	1014	\N
7517	Recommended Documentation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/documentation_1_1_1_025	documentation_1_1_1_025	1014	\N
7518	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/capacity_building_requirements_1_1_1_025	capacity_building_requirements_1_1_1_025	1014	\N
7519	Facilitator Comments	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/facilitator_comments_1_1_1_025	facilitator_comments_1_1_1_025	1014	\N
7520	Score	\N	group_lz2hy52/group_ve8if21/section_1_1_1_012/score_1_1_1_025	score_1_1_1_025	1014	\N
7521	3.1.3.	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013	section_1_1_1_013	1014	\N
7522	Review Questions	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/review_questions_1_1_1_026	review_questions_1_1_1_026	1014	\N
7523	Recommended evidence sources	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/evidence_1_1_1_026	evidence_1_1_1_026	1014	\N
7524	Quantifiable data	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/quantifiable_data_1_1_1_026	quantifiable_data_1_1_1_026	1014	\N
7525	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/stakeholders_1_1_1_026	stakeholders_1_1_1_026	1014	\N
7526	Recommended Documentation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/documentation_1_1_1_026	documentation_1_1_1_026	1014	\N
7527	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/capacity_building_requirements_1_1_1_026	capacity_building_requirements_1_1_1_026	1014	\N
7528	Facilitator Comments	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/facilitator_comments_1_1_1_026	facilitator_comments_1_1_1_026	1014	\N
7529	Score	\N	group_lz2hy52/group_ve8if21/section_1_1_1_013/score_1_1_1_026	score_1_1_1_026	1014	\N
7530	3.1.4.	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014	section_1_1_1_014	1014	\N
7531	Review Questions	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/review_questions_1_1_1_027	review_questions_1_1_1_027	1014	\N
7532	Recommended evidence sources	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/evidence_1_1_1_027	evidence_1_1_1_027	1014	\N
7533	Quantifiable data	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/quantifiable_data_1_1_1_027	quantifiable_data_1_1_1_027	1014	\N
7534	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/stakeholders_1_1_1_027	stakeholders_1_1_1_027	1014	\N
7535	Recommended Documentation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/documentation_1_1_1_027	documentation_1_1_1_027	1014	\N
7536	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/capacity_building_requirements_1_1_1_027	capacity_building_requirements_1_1_1_027	1014	\N
7537	Facilitator Comments	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/facilitator_comments_1_1_1_027	facilitator_comments_1_1_1_027	1014	\N
7538	Score	\N	group_lz2hy52/group_ve8if21/section_1_1_1_014/score_1_1_1_027	score_1_1_1_027	1014	\N
7539	3.1.5.	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015	section_1_1_1_015	1014	\N
9252	This note can be read out loud	\N	banner	banner	9151	\N
7540	Review Questions	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/review_questions_1_1_1_028	review_questions_1_1_1_028	1014	\N
7541	Recommended evidence sources	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/evidence_1_1_1_028	evidence_1_1_1_028	1014	\N
7542	Quantifiable data	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/quantifiable_data_1_1_1_028	quantifiable_data_1_1_1_028	1014	\N
7543	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/stakeholders_1_1_1_028	stakeholders_1_1_1_028	1014	\N
7544	Recommended Documentation	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/documentation_1_1_1_028	documentation_1_1_1_028	1014	\N
7545	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/capacity_building_requirements_1_1_1_028	capacity_building_requirements_1_1_1_028	1014	\N
7546	Facilitator Comments	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/facilitator_comments_1_1_1_028	facilitator_comments_1_1_1_028	1014	\N
7547	Score	\N	group_lz2hy52/group_ve8if21/section_1_1_1_015/score_1_1_1_028	score_1_1_1_028	1014	\N
7548	3.2.	\N	group_lz2hy52/group_ou2pa33	group_ou2pa33	1014	\N
7549	3.2.1.	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016	section_1_1_1_016	1014	\N
7550	Review Questions	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/review_questions_1_1_1_029	review_questions_1_1_1_029	1014	\N
7551	Recommended evidence sources	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/evidence_1_1_1_029	evidence_1_1_1_029	1014	\N
7552	Quantifiable data	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/quantifiable_data_1_1_1_029	quantifiable_data_1_1_1_029	1014	\N
7553	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/stakeholders_1_1_1_029	stakeholders_1_1_1_029	1014	\N
7554	Recommended Documentation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/documentation_1_1_1_029	documentation_1_1_1_029	1014	\N
7555	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/capacity_building_requirements_1_1_1_029	capacity_building_requirements_1_1_1_029	1014	\N
7556	Facilitator Comments	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/facilitator_comments_1_1_1_029	facilitator_comments_1_1_1_029	1014	\N
7557	Score	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_016/score_1_1_1_029	score_1_1_1_029	1014	\N
7558	3.2.2.	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017	section_1_1_1_017	1014	\N
7559	Review Questions	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/review_questions_1_1_1_030	review_questions_1_1_1_030	1014	\N
7560	Recommended evidence sources	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/evidence_1_1_1_030	evidence_1_1_1_030	1014	\N
7561	Quantifiable data	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/quantifiable_data_1_1_1_030	quantifiable_data_1_1_1_030	1014	\N
7562	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/stakeholders_1_1_1_030	stakeholders_1_1_1_030	1014	\N
7563	Recommended Documentation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/documentation_1_1_1_030	documentation_1_1_1_030	1014	\N
7564	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/capacity_building_requirements_1_1_1_030	capacity_building_requirements_1_1_1_030	1014	\N
7565	Facilitator Comments	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/facilitator_comments_1_1_1_030	facilitator_comments_1_1_1_030	1014	\N
7566	Score	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_017/score_1_1_1_030	score_1_1_1_030	1014	\N
7567	3.2.3.	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018	section_1_1_1_018	1014	\N
7568	Review Questions	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/review_questions_1_1_1_031	review_questions_1_1_1_031	1014	\N
7569	Recommended evidence sources	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/evidence_1_1_1_031	evidence_1_1_1_031	1014	\N
7570	Quantifiable data	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/quantifiable_data_1_1_1_031	quantifiable_data_1_1_1_031	1014	\N
7571	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/stakeholders_1_1_1_031	stakeholders_1_1_1_031	1014	\N
7572	Recommended Documentation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/documentation_1_1_1_031	documentation_1_1_1_031	1014	\N
7573	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/capacity_building_requirements_1_1_1_031	capacity_building_requirements_1_1_1_031	1014	\N
7574	Facilitator Comments	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/facilitator_comments_1_1_1_031	facilitator_comments_1_1_1_031	1014	\N
7575	Score	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_018/score_1_1_1_031	score_1_1_1_031	1014	\N
7576	3.2.4.	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019	section_1_1_1_019	1014	\N
7577	Review Questions	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/review_questions_1_1_1_032	review_questions_1_1_1_032	1014	\N
7578	Recommended evidence sources	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/evidence_1_1_1_032	evidence_1_1_1_032	1014	\N
7579	Quantifiable data	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/quantifiable_data_1_1_1_032	quantifiable_data_1_1_1_032	1014	\N
7580	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/stakeholders_1_1_1_032	stakeholders_1_1_1_032	1014	\N
7581	Recommended Documentation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/documentation_1_1_1_032	documentation_1_1_1_032	1014	\N
7582	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/capacity_building_requirements_1_1_1_032	capacity_building_requirements_1_1_1_032	1014	\N
7583	Facilitator Comments	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/facilitator_comments_1_1_1_032	facilitator_comments_1_1_1_032	1014	\N
7584	Score	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_019/score_1_1_1_032	score_1_1_1_032	1014	\N
7585	3.2.5.	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020	section_1_1_1_020	1014	\N
7586	Review Questions	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/review_questions_1_1_1_033	review_questions_1_1_1_033	1014	\N
7587	Recommended evidence sources	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/evidence_1_1_1_033	evidence_1_1_1_033	1014	\N
7588	Quantifiable data	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/quantifiable_data_1_1_1_033	quantifiable_data_1_1_1_033	1014	\N
8603		\N	val_capacity_building_requirements_5_1_2	val_capacity_building_requirements_5_1_2	1004	\N
7589	Recommended stakeholders for consultation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/stakeholders_1_1_1_033	stakeholders_1_1_1_033	1014	\N
7590	Recommended Documentation	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/documentation_1_1_1_033	documentation_1_1_1_033	1014	\N
7591	Identified Capacity Building Requirements	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/capacity_building_requirements_1_1_1_033	capacity_building_requirements_1_1_1_033	1014	\N
7592	Facilitator Comments	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/facilitator_comments_1_1_1_033	facilitator_comments_1_1_1_033	1014	\N
7593	Score	\N	group_lz2hy52/group_ou2pa33/section_1_1_1_020/score_1_1_1_033	score_1_1_1_033	1014	\N
7594	Section 4: Green TVET	\N	group_jn5ez98	group_jn5ez98	1014	\N
7595	4.1.	\N	group_jn5ez98/group_xy1am99	group_xy1am99	1014	\N
7596	4.1.1.	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021	section_1_1_1_021	1014	\N
7597	Review Questions	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/review_questions_1_1_1_034	review_questions_1_1_1_034	1014	\N
7598	Recommended evidence sources	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/evidence_1_1_1_034	evidence_1_1_1_034	1014	\N
7599	Quantifiable data	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/quantifiable_data_1_1_1_034	quantifiable_data_1_1_1_034	1014	\N
7600	Recommended stakeholders for consultation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/stakeholders_1_1_1_034	stakeholders_1_1_1_034	1014	\N
7601	Recommended Documentation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/documentation_1_1_1_034	documentation_1_1_1_034	1014	\N
7602	Identified Capacity Building Requirements	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/capacity_building_requirements_1_1_1_034	capacity_building_requirements_1_1_1_034	1014	\N
7603	Facilitator Comments	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/facilitator_comments_1_1_1_034	facilitator_comments_1_1_1_034	1014	\N
7604	Score	\N	group_jn5ez98/group_xy1am99/section_1_1_1_021/score_1_1_1_034	score_1_1_1_034	1014	\N
7605	4.1.2.	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022	section_1_1_1_022	1014	\N
7606	Review Questions	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/review_questions_1_1_1_035	review_questions_1_1_1_035	1014	\N
7607	Recommended evidence sources	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/evidence_1_1_1_035	evidence_1_1_1_035	1014	\N
7608	Quantifiable data	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/quantifiable_data_1_1_1_035	quantifiable_data_1_1_1_035	1014	\N
7609	Recommended stakeholders for consultation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/stakeholders_1_1_1_035	stakeholders_1_1_1_035	1014	\N
7610	Recommended Documentation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/documentation_1_1_1_035	documentation_1_1_1_035	1014	\N
7611	Identified Capacity Building Requirements	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/capacity_building_requirements_1_1_1_035	capacity_building_requirements_1_1_1_035	1014	\N
7612	Facilitator Comments	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/facilitator_comments_1_1_1_035	facilitator_comments_1_1_1_035	1014	\N
7613	Score	\N	group_jn5ez98/group_xy1am99/section_1_1_1_022/score_1_1_1_035	score_1_1_1_035	1014	\N
7614	4.1.3.	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023	section_1_1_1_023	1014	\N
7615	Review Questions	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/review_questions_1_1_1_036	review_questions_1_1_1_036	1014	\N
7616	Recommended evidence sources	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/evidence_1_1_1_036	evidence_1_1_1_036	1014	\N
7617	Quantifiable data	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/quantifiable_data_1_1_1_036	quantifiable_data_1_1_1_036	1014	\N
7618	Recommended stakeholders for consultation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/stakeholders_1_1_1_036	stakeholders_1_1_1_036	1014	\N
7619	Recommended Documentation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/documentation_1_1_1_036	documentation_1_1_1_036	1014	\N
7620	Identified Capacity Building Requirements	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/capacity_building_requirements_1_1_1_036	capacity_building_requirements_1_1_1_036	1014	\N
7621	Facilitator Comments	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/facilitator_comments_1_1_1_036	facilitator_comments_1_1_1_036	1014	\N
7622	Score	\N	group_jn5ez98/group_xy1am99/section_1_1_1_023/score_1_1_1_036	score_1_1_1_036	1014	\N
7623	4.1.4.	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024	section_1_1_1_024	1014	\N
7624	Review Questions	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/review_questions_1_1_1_037	review_questions_1_1_1_037	1014	\N
7688	Introduction	\N	group_vv9ip22	group_vv9ip22	1015	\N
7625	Recommended evidence sources	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/evidence_1_1_1_037	evidence_1_1_1_037	1014	\N
7626	Quantifiable data	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/quantifiable_data_1_1_1_037	quantifiable_data_1_1_1_037	1014	\N
7627	Recommended stakeholders for consultation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/stakeholders_1_1_1_037	stakeholders_1_1_1_037	1014	\N
7628	Recommended Documentation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/documentation_1_1_1_037	documentation_1_1_1_037	1014	\N
7629	Identified Capacity Building Requirements	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/capacity_building_requirements_1_1_1_037	capacity_building_requirements_1_1_1_037	1014	\N
7630	Facilitator Comments	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/facilitator_comments_1_1_1_037	facilitator_comments_1_1_1_037	1014	\N
7631	Score	\N	group_jn5ez98/group_xy1am99/section_1_1_1_024/score_1_1_1_037	score_1_1_1_037	1014	\N
7632	4.1.5.	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025	section_1_1_1_025	1014	\N
7633	Review Questions	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/review_questions_1_1_1_038	review_questions_1_1_1_038	1014	\N
7634	Recommended evidence sources	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/evidence_1_1_1_038	evidence_1_1_1_038	1014	\N
7635	Quantifiable data	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/quantifiable_data_1_1_1_038	quantifiable_data_1_1_1_038	1014	\N
7636	Recommended stakeholders for consultation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/stakeholders_1_1_1_038	stakeholders_1_1_1_038	1014	\N
7637	Recommended Documentation	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/documentation_1_1_1_038	documentation_1_1_1_038	1014	\N
9251	File_name	\N	section1_step1	section1_step1	9151	\N
7638	Identified Capacity Building Requirements	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/capacity_building_requirements_1_1_1_038	capacity_building_requirements_1_1_1_038	1014	\N
7639	Facilitator Comments	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/facilitator_comments_1_1_1_038	facilitator_comments_1_1_1_038	1014	\N
7640	Score	\N	group_jn5ez98/group_xy1am99/section_1_1_1_025/score_1_1_1_038	score_1_1_1_038	1014	\N
7641	Section 5: Infrastructure	\N	group_jj4hy11	group_jj4hy11	1014	\N
7642	5.1.	\N	group_jj4hy11/group_bs6pr45	group_bs6pr45	1014	\N
7643	5.1.1.	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026	section_1_1_1_026	1014	\N
7644	Review Questions	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/review_questions_1_1_1_039	review_questions_1_1_1_039	1014	\N
7645	Recommended evidence sources	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/evidence_1_1_1_039	evidence_1_1_1_039	1014	\N
7646	Quantifiable data	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/quantifiable_data_1_1_1_039	quantifiable_data_1_1_1_039	1014	\N
7647	Recommended stakeholders for consultation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/stakeholders_1_1_1_039	stakeholders_1_1_1_039	1014	\N
7648	Recommended Documentation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/documentation_1_1_1_039	documentation_1_1_1_039	1014	\N
7649	Identified Capacity Building Requirements	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/capacity_building_requirements_1_1_1_039	capacity_building_requirements_1_1_1_039	1014	\N
7650	Facilitator Comments	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/facilitator_comments_1_1_1_039	facilitator_comments_1_1_1_039	1014	\N
7651	Score	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_026/score_1_1_1_039	score_1_1_1_039	1014	\N
7652	5.1.2.	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027	section_1_1_1_027	1014	\N
7653	Review Questions	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/review_questions_1_1_1_040	review_questions_1_1_1_040	1014	\N
7654	Recommended evidence sources	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/evidence_1_1_1_040	evidence_1_1_1_040	1014	\N
7655	Quantifiable data	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/quantifiable_data_1_1_1_040	quantifiable_data_1_1_1_040	1014	\N
7656	Recommended stakeholders for consultation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/stakeholders_1_1_1_040	stakeholders_1_1_1_040	1014	\N
7657	Recommended Documentation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/documentation_1_1_1_040	documentation_1_1_1_040	1014	\N
7658	Identified Capacity Building Requirements	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/capacity_building_requirements_1_1_1_040	capacity_building_requirements_1_1_1_040	1014	\N
7659	Facilitator Comments	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/facilitator_comments_1_1_1_040	facilitator_comments_1_1_1_040	1014	\N
7660	Score	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_027/score_1_1_1_040	score_1_1_1_040	1014	\N
7661	5.1.3.	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028	section_1_1_1_028	1014	\N
7662	Review Questions	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/review_questions_1_1_1_041	review_questions_1_1_1_041	1014	\N
7663	Recommended evidence sources	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/evidence_1_1_1_041	evidence_1_1_1_041	1014	\N
7664	Quantifiable data	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/quantifiable_data_1_1_1_041	quantifiable_data_1_1_1_041	1014	\N
7665	Recommended stakeholders for consultation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/stakeholders_1_1_1_041	stakeholders_1_1_1_041	1014	\N
7666	Recommended Documentation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/documentation_1_1_1_041	documentation_1_1_1_041	1014	\N
7667	Identified Capacity Building Requirements	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/capacity_building_requirements_1_1_1_041	capacity_building_requirements_1_1_1_041	1014	\N
7668	Facilitator Comments	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/facilitator_comments_1_1_1_041	facilitator_comments_1_1_1_041	1014	\N
7669	Score	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_028/score_1_1_1_041	score_1_1_1_041	1014	\N
7670	5.1.4.	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029	section_1_1_1_029	1014	\N
7671	Review Questions	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/review_questions_1_1_1_042	review_questions_1_1_1_042	1014	\N
7672	Recommended evidence sources	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/evidence_1_1_1_042	evidence_1_1_1_042	1014	\N
7673	Quantifiable data	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/quantifiable_data_1_1_1_042	quantifiable_data_1_1_1_042	1014	\N
7674	Recommended stakeholders for consultation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/stakeholders_1_1_1_042	stakeholders_1_1_1_042	1014	\N
7675	Recommended Documentation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/documentation_1_1_1_042	documentation_1_1_1_042	1014	\N
7676	Identified Capacity Building Requirements	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/capacity_building_requirements_1_1_1_042	capacity_building_requirements_1_1_1_042	1014	\N
7677	Facilitator Comments	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/facilitator_comments_1_1_1_042	facilitator_comments_1_1_1_042	1014	\N
7678	Score	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_029/score_1_1_1_042	score_1_1_1_042	1014	\N
7679	5.1.5.	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030	section_1_1_1_030	1014	\N
7680	Review Questions	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/review_questions_1_1_1_043	review_questions_1_1_1_043	1014	\N
7681	Recommended evidence sources	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/evidence_1_1_1_043	evidence_1_1_1_043	1014	\N
7682	Quantifiable data	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/quantifiable_data_1_1_1_043	quantifiable_data_1_1_1_043	1014	\N
7683	Recommended stakeholders for consultation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/stakeholders_1_1_1_043	stakeholders_1_1_1_043	1014	\N
7684	Recommended Documentation	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/documentation_1_1_1_043	documentation_1_1_1_043	1014	\N
7685	Identified Capacity Building Requirements	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/capacity_building_requirements_1_1_1_043	capacity_building_requirements_1_1_1_043	1014	\N
7686	Facilitator Comments	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/facilitator_comments_1_1_1_043	facilitator_comments_1_1_1_043	1014	\N
7687	Score	\N	group_jj4hy11/group_bs6pr45/section_1_1_1_030/score_1_1_1_043	score_1_1_1_043	1014	\N
7689	The Technical and Vocational Capacity Assessment Tool (TVCAT) plays a key role in meeting the Forsah TVET project's objective to improve the quality and relevance of TVET provision by building a culture of continuous enhancement amongst the project’s p...	\N	group_vv9ip22/The_Technical_and_Vo_t_Action_Plans_PIAP	\N	1015	\N
7690	Purpose	\N	group_ap9jt05	group_ap9jt05	1015	\N
7691	TVCAT, adapted from IREX’s, Higher Education Institutional Capacity Assessment Tool (HEICAT), has been designed to facilitate an assessment of TVET institutional needs and capacity. This will provide the Forsah TVET project, and more widely; TVET secto...	\N	group_ap9jt05/TVCAT_adapted_from_Forsah_TVET_project	\N	1015	\N
7692	The purpose of TVCAT is to enable participating TVET institutions to:	\N	group_ap9jt05/The_purpose_of_TVCAT_TVET_institutions_to	\N	1015	\N
7693	• Benchmark current performance against expected good practice to identify and build on strengths, whilst highlighting gaps that could be addressed through technical assistance	\N	group_ap9jt05/_Benchmark_current_technical_assistance	\N	1015	\N
7694	• Identify existing and required faculty, financial, technological, and material resources for the delivery of relevant, quality and inclusive TVET	\N	group_ap9jt05/_Identify_existing_y_and_inclusive_TVET	\N	1015	\N
7695	• Identify capacity to support inclusive sustainable economic growth driven through improved employment rates and the productivity of beneficiaries, including learners from underserved groups (including women and people with disabilities (PWD))	\N	group_ap9jt05/_Identify_capacity_th_disabilities_PWD	\N	1015	\N
7696	• Act as a sustainable tool empowering TVET leaders, instructors, and learners to assess capacity and prioritize needs at systems, organisational, process and human resources levels	\N	group_ap9jt05/_Act_as_a_sustainab_man_resources_levels	\N	1015	\N
7697	• Refresh analysis several times during the Forsah TVET delivery period to measure progress in key performance areas and to promote independent adaptation and use	\N	group_ap9jt05/_Refresh_analysis_s_t_adaptation_and_use	\N	1015	\N
7698	• Enable TVET institutions to create a shared understanding across a range of internal  and external stakeholders of an institution's performance across key criteria	\N	group_ap9jt05/_Enable_TVET_instit_across_key_criteria	\N	1015	\N
7699	• Link capacity building activities initiated through the TVCAT to Forsah's project indicators	\N	group_ap9jt05/_Link_capacity_buil_s_project_indicators	\N	1015	\N
7700	Principles of Use	\N	group_db54o49	group_db54o49	1015	\N
7701	TVCAT highlights key areas of good practice across a range of pillars and criteria which allow TVET institutions to align with their own institutional mission, goals, and circumstances. The tool is designed to facilitate evidence-based decision-making ...	\N	group_db54o49/TVCAT_highlights_key_raining_environments	\N	1015	\N
7702	The tool seeks to promote a culture of continuous institutional improvement through building institutional autonomy, leadership, self-reliance, and ownership. This requires the development of a culture in which internal and external stakeholders from a...	\N	group_db54o49/The_tool_seeks_to_pr_ntinuous_improvement	\N	1015	\N
7703	TVCAT will promote this shared commitment through generating a holistic understanding of institutional performance across a key activity areas (sections) and activities (categories), which is developed through the application of both quantitative and q...	\N	group_db54o49/TVCAT_will_promote_t_need_to_be_included	\N	1015	\N
7704	Understanding the TVCAT fields and tabs	\N	group_qh1oz46	group_qh1oz46	1015	\N
7705	The TVCAT has the following fields:	\N	group_qh1oz46/The_TVCAT_has_the_following_fields	\N	1015	\N
7706	 Scoring Matrix	\N	group_qh1oz46/group_um0ct63	group_um0ct63	1015	\N
7707	The tool’s scoring matrix provides a framework for quantifying performance across the reviewed categories used to structure an institutional review. Using the evidence from interviews, observation and documentation, facilitators will assess and score t...	\N	group_qh1oz46/group_um0ct63/The_tool_s_scoring_m_ssociated_categories	\N	1015	\N
7708	• Section 1: Relevance of TVET to the skill sets needed by industry and commerce in areas key to national and local economic development (3 sub-sections, 15 categories)	\N	group_qh1oz46/group_um0ct63/_Section_1_Relevan_tions_15_categories	\N	1015	\N
7709	• Section 2: Quality of TVET to promote improved level of learning outcomes and learner progression (2 sub-sections, 10 categories)	\N	group_qh1oz46/group_um0ct63/_Section_2_Quality_tions_10_categories	\N	1015	\N
7710	• Section 3: Promoting Access and Inclusion through models that promote inclusion and the expansion of learning opportunities for underserved groups (2 sub-sections, 10 categories)	\N	group_qh1oz46/group_um0ct63/_Section_3_Promoti_tions_10_categories	\N	1015	\N
7711	• Section 4: Green Skills Promoting the transition to a greener, climate resilient, low-emission economy through the introduction of green skills and practices (1 sub-section, 5 categories)	\N	group_qh1oz46/group_um0ct63/_Section_4_Green_S_ection_5_categories	\N	1015	\N
7712	• Section 5: Infrastructure promoting the resourcing of safe, attractive and quality learning environments (1 sub-section, 5 categories)	\N	group_qh1oz46/group_um0ct63/_Section_5_Infrast_ection_5_categories	\N	1015	\N
7713	The Scoring Matrix tab is a cover sheet on which facilitators can record their assessment and recommendations. This includes adding scores 1 to 4 for each applicable criteria (1 - Fledgling, 2 - Emerging, 3 - Consolidating, 4 - Sustaining), please see ...	\N	group_qh1oz46/group_um0ct63/The_Scoring_Matrix_t_tutional_performance	\N	1015	\N
7714	The final three columns of the TVCAT Scoring Matrix 'Identified Capacity Building Requirements', 'Facilitator Comments' and 'Evidence 'provide an opportunity for facilitators to record recommended capacity activities aligned to each category, qualitati...	\N	group_qh1oz46/group_um0ct63/The_final_three_colu_nd_quantifiable_data	\N	1015	\N
7715	Banding Criteria	\N	group_qh1oz46/group_lh2rh48	group_lh2rh48	1015	\N
7716	The banding criteria tab provides a band statement for each TVCAT category at the four different performance levels (1 - Fledgling, 2 - Emerging, 3 - Consolidating, 4 - Sustaining). The reviewers will have to align these statements with their assessmen...	\N	group_qh1oz46/group_lh2rh48/The_banding_criteria_nsistent_assessments	\N	1015	\N
7717	• Fledgling - defined by no or very limited evidence of the reviewed criteria. This would typically include a lack of understanding (across different stakeholders) of the category, and none or very few examples of the category's behaviours/activities b...	\N	group_qh1oz46/group_lh2rh48/_Fledgling_define_the_TVET_institution	\N	1015	\N
7746	Section 1: Relevance	\N	group_jc7rd70/group_vl1od41	group_vl1od41	1015	\N
7718	• Emerging - defined by some evidence of the reviewed criteria. This would typically include some understanding (across different stakeholders) of the criteria, and some examples of the category's behaviours/activities being applied at the TVET institu...	\N	group_qh1oz46/group_lh2rh48/_Emerging_defined_the_TVET_institution	\N	1015	\N
7719	• Consolidating - defined by evidence of the reviewed criteria being consistently applied. This would typically apply a shared understanding amongst different stakeholders of the criteria and multiple examples of the category's behaviours/activities be...	\N	group_qh1oz46/group_lh2rh48/_Consolidating_de_the_TVET_institution	\N	1015	\N
7720	• Sustaining - defined by extensive evidence of the review criteria being consistently and confidently applied. This would include a shared understanding and commitment amongst the different stakeholders towards applying the criteria and multiple examp...	\N	group_qh1oz46/group_lh2rh48/_Sustaining_defin_ic_planning_levels	\N	1015	\N
7721	Review Template	\N	group_qh1oz46/group_xi3xr20	group_xi3xr20	1015	\N
7722	The review template provides examples of evidence sources for each category which reviewers can apply in making their TVCAT assessments. It provides a framework from which reviews can be conducted, including through the following sources:	\N	group_qh1oz46/group_xi3xr20/The_review_template_he_following_sources	\N	1015	\N
7723	•  List of recommended questions that reviewers can apply in stakeholder meetings to test the extent to which the reviewed categories are being applied. It is important that the same questions are asked to different stakeholders to ensure that there is...	\N	group_qh1oz46/group_xi3xr20/_List_of_recommend_ing_used_in_practice	\N	1015	\N
7724	• Recommended evidence sources provides an overview of the type of evidence that the reviewers should be looking to identify as they conduct a TVCAT review to help understand institutional performance in each category	\N	group_qh1oz46/group_xi3xr20/_Recommended_eviden_nce_in_each_category	\N	1015	\N
7725	• Quantifiable data includes questions on key data (number, percentage, how often etc.) that will help to inform overall qualitative assessment. It will also allow reviewers to compare assessments between institutions to help ensure that TVCAT scoring ...	\N	group_qh1oz46/group_xi3xr20/_Quantifiable_data_applied_consistently	\N	1015	\N
7726	• Recommended stakeholders for consultation provides a list of recommended stakeholders for each category. Reviewers should not feel limited by this list and should endeavour to consult with as wide range as stakeholders as possible. It is important th...	\N	group_qh1oz46/group_xi3xr20/_Recommended_stakeh_ops_and_focus_groups	\N	1015	\N
7727	•  Recommended documentation provides a list of documented evidence sources that reviewers could access (if available) to test institutions' activities in each category. If institutions do not have the list documents then this could indicate fledgling ...	\N	group_qh1oz46/group_xi3xr20/_Recommended_docum_ta_should_be_applied	\N	1015	\N
7728	Document Checklist	\N	group_qh1oz46/group_ti3uv15	group_ti3uv15	1015	\N
7729	The document checklist tab summarises key documents that reviewers are recommended to use as part of a review. It is recommended that this list is shared with institutions before a review to allow them time to compile necessary information and to share...	\N	group_qh1oz46/group_ti3uv15/The_document_checkli_to_their_assessments	\N	1015	\N
7730	Dashboard	\N	group_qh1oz46/group_wl1kr13	group_wl1kr13	1015	\N
7731	The dashboard provides an infographic depiction of the reviewed institution's performance based on the scores allocated in the Scoring Matrix. This will allow participating institutions and the project to access a clear picture of strengths and areas t...	\N	group_qh1oz46/group_wl1kr13/The_dashboard_provid_ng_follow_up_reviews	\N	1015	\N
7732	Baseline Data Checklist	\N	group_qh1oz46/group_wm1hp10	group_wm1hp10	1015	\N
7733	The Baseline Data Checklist tab contains a list of Forsah's variable indicators. This will allow TVCAT facilitators to reference if there is evidence of the indicator within the reviewed institute (Yes/No) and to record any quantitative or qualitative ...	\N	group_qh1oz46/group_wm1hp10/The_Baseline_Data_Ch_o_project_indicators	\N	1015	\N
7734	Forsah Indicator Summary	\N	group_qh1oz46/group_ny4zz58	group_ny4zz58	1015	\N
7735	The Forsah Indicator Summary tab acts as a reference to the indicators for TVCAT facilitators 	\N	group_qh1oz46/group_ny4zz58/The_Forsah_Indicator_r_TVCAT_facilitators	\N	1015	\N
7736	Forsah TVET links and Benchmarked criteria	\N	group_qh1oz46/group_tj9pm86	group_tj9pm86	1015	\N
7737	This tab references the TVCAT to Forsah TVET activities and benchmarks to two TVET institutional self-assessment tools.	\N	group_qh1oz46/group_tj9pm86/This_tab_references_elf_assessment_tools	\N	1015	\N
7738	• Linking to Forsah TVET activities: This tab maps TVCAT categories to Forsah TVET activity areas and can be used as reference for the development of follow up development of technical assistance interventions	\N	group_qh1oz46/group_tj9pm86/_Linking_to_Forsah_stance_interventions	\N	1015	\N
7739	The TVCAT is further  informed through benchmarking to international good practice and has been designed with references including to: 	\N	group_qh1oz46/group_tj9pm86/The_TVCAT_is_further_erences_including_to	\N	1015	\N
7740	• Creative’s Organisational Capacity Assessment Tool (OCAT), which supports TVET institutions to self-assess performance across a range of core pillars linked to: governance, management, HR, Finances, organisation, technical resources, programmes, perf...	\N	group_qh1oz46/group_tj9pm86/_Creative_s_Organis_t_and_communication	\N	1015	\N
7741	• The VET Toolbox’s Self-Assessment Toolkit for Training Institutions, which allows TVET institutions to self-assess performance across criteria linked to core pillars, including; leadership and management, learning, teaching and assessment, personal d...	\N	group_qh1oz46/group_tj9pm86/_The_VET_Toolbox_s_ng_learner_outcomes	\N	1015	\N
7742	Each of the TVCAT’s criteria have been mapped to OCAT and the Self-Assessment Toolkit on the Branding criteria tab (‘Explanation of Benchmarking Criteria’)	\N	group_qh1oz46/group_tj9pm86/Each_of_the_TVCAT_s_enchmarking_Criteria	\N	1015	\N
7743	It is important that TVCAT application is conducted flexibly with an awareness of local delivery context, with a strong understanding of the tested criteria and the realities of delivering TVET in West Bank and Gaza. This approach will ensure that the ...	\N	group_qh1oz46/group_tj9pm86/It_is_important_that_d_sustainable_impact	\N	1015	\N
7744	The TVCAT's  four pillars look to cover the spectrum of TVET institutional practice but they could be applied separately, or in combination, depending on an intervention’s priorities. This will allow projects to address identified needs, to maximize in...	\N	group_qh1oz46/group_tj9pm86/The_TVCAT_s_four_pi_learner_development	\N	1015	\N
7745	TVCAT sections (Overview)	\N	group_jc7rd70	group_jc7rd70	1015	\N
7747	This section is the highest weighted with 15 assigned criteria. This is to reflect TVET institutions’ core role in delivering industry aligned skills, in consultation with employers, to promote their learners’ successful transition to employment and en...	\N	group_jc7rd70/group_vl1od41/This_section_is_the_o_three_sub_sections	\N	1015	\N
7748	1.1. Strategic alignment with industry	\N	group_jc7rd70/group_vl1od41/group_xp2fm93	group_xp2fm93	1015	\N
7749	Aligning with industry explores different aspects of institutional capacity to engage with local and national level employers to embed their input into strategic direction and programme development. This includes criteria on establishing stakeholder ne...	\N	group_jc7rd70/group_vl1od41/group_xp2fm93/Aligning_with_indust_d_strategic_planning	\N	1015	\N
7750	1.2. Industry aligned training	\N	group_jc7rd70/group_vl1od41/group_pd8lu96	group_pd8lu96	1015	\N
7751	Industry aligned training   explores the relevance of institutional training programmes aligned with workplace practice and industry demanded skills. This includes criteria on the utilisation of Labour Market Assessments (LMA) and data to inform instit...	\N	group_jc7rd70/group_vl1od41/group_pd8lu96/Industry_aligned_tra_y_relevant_resources	\N	1015	\N
7752	1.3. Successful transition from training to employment/self-employment	\N	group_jc7rd70/group_vl1od41/group_pl2gp16	group_pl2gp16	1015	\N
7753	Promoting successful transition from training to employment/self-employment explores how the institution promotes the key outcome of learner (self-) employment. This includes criteria on the provision of careers, advice and guidance (CAG), access to ap...	\N	group_jc7rd70/group_vl1od41/group_pl2gp16/Promoting_successful_eurial_opportunities	\N	1015	\N
7754	Section 2: Quality	\N	group_jc7rd70/group_cl48m69	group_cl48m69	1015	\N
7755	This section measures institutions’ capacity to provide and assure quality driven training that meets with employers’ expectations and supports learners to develop the skills and competencies they need to transition to employment.  The Quality section ...	\N	group_jc7rd70/group_cl48m69/This_section_measure_oss_two_sub_sections	\N	1015	\N
7756	2.1. Managing the Quality of Training	\N	group_jc7rd70/group_cl48m69/group_sf4ma06	group_sf4ma06	1015	\N
7757	Managing the quality of training explores the institution's capacity to manage its teaching and learning resources. This includes a focus on the management of resources, budgets, learner progression and instructor quality. 	\N	group_jc7rd70/group_cl48m69/group_sf4ma06/Managing_the_quality_d_instructor_quality	\N	1015	\N
7758	2.2. Quality Policies and Processes	\N	group_jc7rd70/group_cl48m69/group_ge8ti27	group_ge8ti27	1015	\N
7759	Quality Polices and Processes measures the institution's capacity to implement effective polices and processes. This includes a focus on polices and procedures for training programmes approval and management, introduction of new programmes, assessment,...	\N	group_jc7rd70/group_cl48m69/group_ge8ti27/Quality_Polices_and_d_entry_requirements	\N	1015	\N
7760	Section 3: Access and Inclusion	\N	group_jc7rd70/group_ob62t61	group_ob62t61	1015	\N
7761	This section measures institutions’ commitment to and activities promoting an inclusive approach to ensuring learners’ access to TVET. The Access and Inclusion section of the TVCAT is also measured through 10 criteria applied across two sub-sections:	\N	group_jc7rd70/group_ob62t61/This_section_measure_oss_two_sub_sections_001	\N	1015	\N
7762	3.1. Promoting Access and Inclusion 	\N	group_jc7rd70/group_ob62t61/group_gf4in99	group_gf4in99	1015	\N
7763	Promoting Inclusion explores effective practice is embedding strong Gender Equality and Social Inclusion (GESI) values in the institution. This includes a focus on the institution's GESI strategy, inclusive recruitment of staff and leadership teams, de...	\N	group_jc7rd70/group_ob62t61/group_gf4in99/Promoting_Inclusion_ng_the_learner_voice	\N	1015	\N
7764	3.2. Marketing and Student Support	\N	group_jc7rd70/group_ob62t61/group_lb42q76	group_lb42q76	1015	\N
7765	Marketing and Student Support concentrates on how the institution markets itself to learners and supports them during their programmes. This includes a focus on marketing activities, the use of scholarships, student support and pastoral care resources,...	\N	group_jc7rd70/group_ob62t61/group_lb42q76/Marketing_and_Studen_of_wider_programmes	\N	1015	\N
7766	Section 4: Green Skills	\N	group_jc7rd70/group_ts6dl32	group_ts6dl32	1015	\N
7767	This section measures the effectiveness of the institution in contributing to the transition to more sustainable, low-emission economy through the introduction of green skills and practices. The Green Skills section is measured through four criteria, i...	\N	group_jc7rd70/group_ts6dl32/This_section_measure_of_a_green_strategy	\N	1015	\N
7768	Section 5: Infrastructure	\N	group_jc7rd70/group_ou49e23	group_ou49e23	1015	\N
7769	This section measures the effectiveness of the institution in managing its campus infrastructure and resources. This includes the capacity of the institution to run new programmes, its effectiveness in ensuring a safe, modern, maintained and attractive...	\N	group_jc7rd70/group_ou49e23/This_section_measure_staff_and_partners	\N	1015	\N
7770	File_name	\N	registration	registration	1016	\N
7771	 	\N	fup_banner	fup_banner	1016	\N
7772	Please enter the institution ID	\N	fup_id	fup_id	1016	\N
7773		\N	answers_1_1_1	answers_1_1_1	1016	\N
7774		\N	evidence_available_1_1_1	evidence_available_1_1_1	1016	\N
7775		\N	evidence_collected_1_1_1	evidence_collected_1_1_1	1016	\N
7776		\N	Score_category_1_1_1	Score_category_1_1_1	1016	\N
7777		\N	capacity_building_requirements_1_1_1	capacity_building_requirements_1_1_1	1016	\N
7778		\N	facilitator_comments_1_1_1	facilitator_comments_1_1_1	1016	\N
7779		\N	score_1_1_1	score_1_1_1	1016	\N
7780	Section 1: Relevance	\N	fup_section_1	fup_section_1	1016	\N
7781	1.1. Employer engagement in institutional governance and leadership	\N	fup_section_1/fup_section_1_1	fup_section_1_1	1016	\N
7782	1.1.1. Established employer network	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1	fup_section_1_1_1	1016	\N
7783	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_objective_1_1_1	fup_objective_1_1_1	1016	\N
7784	Stakeholder responses	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	fup_answers_1_1_1	1016	\N
7785	Evidence available?	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_available_1_1_1	fup_evidence_available_1_1_1	1016	\N
7786	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_collected_1_1_1	fup_evidence_collected_1_1_1	1016	\N
7787		\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_group_in9zq40	fup_group_in9zq40	1016	\N
7789	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_Score_category_1_1_1	fup_Score_category_1_1_1	1016	\N
7790	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements_1_1_1	fup_capacity_building_requirements_1_1_1	1016	\N
7791	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	fup_facilitator_comments_1_1_1	1016	\N
7792	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	fup_score_1_1_1	1016	\N
7793	This note can be read out loud	\N	banner	banner	1017	\N
7794	userDG	\N	userDG	\N	1017	\N
7795	Please enter the institution ID	\N	id	id	1017	\N
7796	Section 1: Relevance	\N	section_1	section_1	1017	\N
7797	1.1. Employer engagement in institutional governance and leadership	\N	section_1/section_1_1	section_1_1	1017	\N
7798	1.1.1. Established employer network	\N	section_1/section_1_1/section_1_1_1	section_1_1_1	1017	\N
7799	Objective	\N	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1017	\N
7800	Review Questions	\N	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1017	\N
7801	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1017	\N
7802	Quantifiable data	\N	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1017	\N
7803	Recommended stakeholders for consultation	\N	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1017	\N
7804	Recommended Documentation	\N	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1017	\N
7805	Stakeholder responses	\N	section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1017	\N
7806	Evidence available?	\N	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1017	\N
7807	List of evidence(s) collected	\N	section_1/section_1_1/section_1_1_1/evidence_collected_1_1_1	evidence_collected_1_1_1	1017	\N
7808		\N	section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1017	\N
7901	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_1/group_in9zq40/evidence_collected_2_1_1	evidence_collected_2_1_1	1011	\N
7902	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001/evidence_collected_2_1_2	evidence_collected_2_1_2	1011	\N
7903	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_3/group_in9zq40_002/evidence_collected_2_1_3	evidence_collected_2_1_3	1011	\N
7904	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_4/group_in9zq40_003/evidence_collected_2_1_4	evidence_collected_2_1_4	1011	\N
7905	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_5/group_in9zq40_004/evidence_collected_2_1_5	evidence_collected_2_1_5	1011	\N
7906	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005/evidence_collected_2_2_1	evidence_collected_2_2_1	1011	\N
7907	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006/evidence_collected_2_2_2	evidence_collected_2_2_2	1011	\N
7908	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007/evidence_collected_2_2_3	evidence_collected_2_2_3	1011	\N
7909	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_4/group_in9zq40_008/evidence_collected_2_2_4	evidence_collected_2_2_4	1011	\N
7910	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_5/group_in9zq40_009/evidence_collected_2_2_5	evidence_collected_2_2_5	1011	\N
7911	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_1/group_in9zq40/evidence_collected_3_1_1	evidence_collected_3_1_1	1009	\N
7912	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_2/group_in9zq40_001/evidence_collected_3_1_2	evidence_collected_3_1_2	1009	\N
7913	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_3/group_in9zq40_002/evidence_collected_3_1_3	evidence_collected_3_1_3	1009	\N
7914	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_4/group_in9zq40_003/evidence_collected_3_1_4	evidence_collected_3_1_4	1009	\N
7915	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_5/group_in9zq40_004/evidence_collected_3_1_5	evidence_collected_3_1_5	1009	\N
7916	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_1/group_in9zq40_005/evidence_collected_3_2_1	evidence_collected_3_2_1	1009	\N
7917	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_2/group_in9zq40_006/evidence_collected_3_2_2	evidence_collected_3_2_2	1009	\N
7918	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_3/group_in9zq40_007/evidence_collected_3_2_3	evidence_collected_3_2_3	1009	\N
7919	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_4/group_in9zq40_008/evidence_collected_3_2_4	evidence_collected_3_2_4	1009	\N
7920	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_5/group_in9zq40_009/evidence_collected_3_2_5	evidence_collected_3_2_5	1009	\N
7921	Evidence name	\N	section_4/section_4_1/section_4_1_1/group_in9zq40/evidence_collected_4_1_1	evidence_collected_4_1_1	1007	\N
7922	Evidence name	\N	section_4/section_4_1/section_4_1_2/group_in9zq40_001/evidence_collected_4_1_2	evidence_collected_4_1_2	1007	\N
7923	Evidence name	\N	section_4/section_4_1/section_4_1_3/group_in9zq40_002/evidence_collected_4_1_3	evidence_collected_4_1_3	1007	\N
7924	Evidence name	\N	section_4/section_4_1/section_4_1_4/group_in9zq40_003/evidence_collected_4_1_4	evidence_collected_4_1_4	1007	\N
7925	Evidence name	\N	section_4/section_4_1/section_4_1_5/group_in9zq40_004/evidence_collected_4_1_5	evidence_collected_4_1_5	1007	\N
7926	Evidence name	\N	section_5/section_5_1/section_5_1_1/group_in9zq40/evidence_collected_5_1_1	evidence_collected_5_1_1	1005	\N
7927	Evidence name	\N	section_5/section_5_1/section_5_1_2/group_in9zq40_001/evidence_collected_5_1_2	evidence_collected_5_1_2	1005	\N
7928	Evidence name	\N	section_5/section_5_1/section_5_1_3/group_in9zq40_002/evidence_collected_5_1_3	evidence_collected_5_1_3	1005	\N
7929	Evidence name	\N	section_5/section_5_1/section_5_1_4/group_in9zq40_003/evidence_collected_5_1_4	evidence_collected_5_1_4	1005	\N
7930	Evidence name	\N	section_5/section_5_1/section_5_1_5/group_in9zq40_004/evidence_collected_5_1_5	evidence_collected_5_1_5	1005	\N
7931	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirem	fup_capacity_building_requirem	1004	\N
8101	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	fup_capacity_building_requirements_5_1_1	1004	\N
8604		\N	val_capacity_building_requirements_5_1_3	val_capacity_building_requirements_5_1_3	1004	\N
8605		\N	val_capacity_building_requirements_5_1_4	val_capacity_building_requirements_5_1_4	1004	\N
8606		\N	val_capacity_building_requirements_5_1_5	val_capacity_building_requirements_5_1_5	1004	\N
8607		\N	val_facilitator_comments_5_1_1	val_facilitator_comments_5_1_1	1004	\N
8608		\N	val_facilitator_comments_5_1_2	val_facilitator_comments_5_1_2	1004	\N
8609		\N	val_facilitator_comments_5_1_3	val_facilitator_comments_5_1_3	1004	\N
8610		\N	val_facilitator_comments_5_1_4	val_facilitator_comments_5_1_4	1004	\N
8611		\N	val_facilitator_comments_5_1_5	val_facilitator_comments_5_1_5	1004	\N
8612		\N	val_score_5_1_1	val_score_5_1_1	1004	\N
8613		\N	val_score_5_1_2	val_score_5_1_2	1004	\N
8614		\N	val_score_5_1_3	val_score_5_1_3	1004	\N
8615		\N	val_score_5_1_4	val_score_5_1_4	1004	\N
8616		\N	val_score_5_1_5	val_score_5_1_5	1004	\N
8617		\N	val_decision	val_decision	1004	\N
8618		\N	val_comment	val_comment	1004	\N
8619	Validation and comment	\N	val_validation	val_validation	1004	\N
8620	Does the form meet all the specified criteria for acceptance?	\N	val_validation/val_decision	val_decision	1004	\N
8621	Please provide comments and feedback on why the form is being rejected or any areas that require improvement.	\N	val_validation/val_comment	val_comment	1004	\N
9253	Hidden Locator ID	\N	_locatorId	_locatorId	9151	\N
9254	Hidden TodoID	\N	_todoId	_todoId	9151	\N
9255	Hidden User application	\N	_appUser	_appUser	9151	\N
9256		\N	answers_1_1_1	answers_1_1_1	9151	\N
9257		\N	answers_1_1_2	answers_1_1_2	9151	\N
9258		\N	answers_1_1_3	answers_1_1_3	9151	\N
9259		\N	answers_1_1_4	answers_1_1_4	9151	\N
9260		\N	answers_1_1_5	answers_1_1_5	9151	\N
9261		\N	answers_1_2_1	answers_1_2_1	9151	\N
9262		\N	answers_1_2_2	answers_1_2_2	9151	\N
9263		\N	answers_1_2_3	answers_1_2_3	9151	\N
9264		\N	answers_1_2_4	answers_1_2_4	9151	\N
9265		\N	answers_1_2_5	answers_1_2_5	9151	\N
9266		\N	answers_1_3_1	answers_1_3_1	9151	\N
9267		\N	answers_1_3_2	answers_1_3_2	9151	\N
9268		\N	answers_1_3_3	answers_1_3_3	9151	\N
9269		\N	answers_1_3_4	answers_1_3_4	9151	\N
9270		\N	answers_1_3_5	answers_1_3_5	9151	\N
9271	Section 1: Relevance	\N	fup_section_1	fup_section_1	9151	\N
9272	1.1. Strategic alignment with industry 	\N	fup_section_1/fup_section_1_1	fup_section_1_1	9151	\N
9273	1.1.1. Established employer network 	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1	fup_section_1_1_1	9151	\N
9274	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_objective_1_1_1	fup_objective_1_1_1	9151	\N
9275	Stakeholder responses	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	fup_answers_1_1_1	9151	\N
9276	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_Score_category_1_1_1	fup_Score_category_1_1_1	9151	\N
9277	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	fup_capacity_building_requirements1_1_1_1	9151	\N
9278	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	fup_facilitator_comments_1_1_1	9151	\N
9279	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	fup_score_1_1_1	9151	\N
9280	1.1.2. Employers embedded in VET institution planning and governance 	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2	fup_section_1_1_2	9151	\N
9281	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_objective_1_1_2	fup_objective_1_1_2	9151	\N
9282	Stakeholder responses	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	fup_answers_1_1_2	9151	\N
9283	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_Score_category_1_1_2	fup_Score_category_1_1_2	9151	\N
9284	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	fup_capacity_building_requirements_1_1_2	9151	\N
9285	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	fup_facilitator_comments_1_1_2	9151	\N
9286	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	fup_score_1_1_2	9151	\N
9287	1.1.3. Institutional leadership capacity to engage with industry	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3	fup_section_1_1_3	9151	\N
9288	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_objective_1_1_3	fup_objective_1_1_3	9151	\N
9289	Stakeholder answers	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	fup_answers_1_1_3	9151	\N
9290	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_Score_category_1_1_3	fup_Score_category_1_1_3	9151	\N
9291	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	fup_capacity_building_requirements_1_1_3	9151	\N
9292	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	fup_facilitator_comments_1_1_3	9151	\N
9293	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	fup_score_1_1_3	9151	\N
9294	1.1.4.  Industry Engagement in TVET Processes	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4	fup_section_1_1_4	9151	\N
9295	Objective	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_objective_1_1_4	fup_objective_1_1_4	9151	\N
9296	Stakeholder answers	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	fup_answers_1_1_4	9151	\N
9297	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_Score_category_1_1_4	fup_Score_category_1_1_4	9151	\N
9298	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	fup_capacity_building_requirements_1_1_4	9151	\N
9299	Facilitator Comments	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	fup_facilitator_comments_1_1_4	9151	\N
9300	Score	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	fup_score_1_1_4	9151	\N
9351		\N	fup_section_1/fup_section_1_1/fup_score_1_1	fup_score_1_1	9151	\N
9352	1.2. Industry aligned training 	\N	fup_section_1/fup_section_1_2	fup_section_1_2	9151	\N
9353	1.2.1. Training programme offer aligned with industry demand 	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1	fup_section_1_2_1	9151	\N
9354	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_objective_1_2_1	fup_objective_1_2_1	9151	\N
9355	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	fup_answers_1_2_1	9151	\N
9356	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_Score_category_1_2_1	fup_Score_category_1_2_1	9151	\N
9357	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	fup_capacity_building_requirements_1_2_1	9151	\N
9358	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	fup_facilitator_comments_1_2_1	9151	\N
9359	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	fup_score_1_2_1	9151	\N
9360	1.2.2.  Work-based learning (WBL) programmes	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2	fup_section_1_2_2	9151	\N
9361	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_objective_1_2_2	fup_objective_1_2_2	9151	\N
9362	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	fup_answers_1_2_2	9151	\N
9363	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_Score_category_1_2_2	fup_Score_category_1_2_2	9151	\N
9364	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	fup_capacity_building_requirements_1_2_2	9151	\N
9365	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	fup_facilitator_comments_1_2_2	9151	\N
9366	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	fup_score_1_2_2	9151	\N
9367	1.2.3. Defined WBL processes and operating procedures	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3	fup_section_1_2_3	9151	\N
9368	Objective	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_objective_1_2_3	fup_objective_1_2_3	9151	\N
9369	Stakeholder answers	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	fup_answers_1_2_3	9151	\N
9370	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_Score_category_1_2_3	fup_Score_category_1_2_3	9151	\N
9371	Identified Capacity Building Requirements	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	fup_capacity_building_requirements_1_2_3	9151	\N
9372	Facilitator Comments	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	fup_facilitator_comments_1_2_3	9151	\N
9373	Score	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	fup_score_1_2_3	9151	\N
9374		\N	fup_section_1/fup_section_1_2/calculation	calculation	9151	\N
9375	This note can be read out loud	\N	banner	banner	9152	\N
9376	Hidden Locator ID	\N	_locatorId	_locatorId	9152	\N
9377	Hidden TodoID	\N	_todoId	_todoId	9152	\N
9378	Hidden User application	\N	_appUser	_appUser	9152	\N
9379	Section 2:Quality	\N	section_2	section_2	9152	\N
9380	2.1. Managing the Quality of Training	\N	section_2/section_2_1	section_2_1	9152	\N
9381	2.1.1 Management of Training Resources	\N	section_2/section_2_1/section_2_1_1	section_2_1_1	9152	\N
9382	Objective	\N	section_2/section_2_1/section_2_1_1/objective_2_1_1	objective_2_1_1	9152	\N
9383	Review Questions	\N	section_2/section_2_1/section_2_1_1/review_questions_2_1_1	review_questions_2_1_1	9152	\N
9384	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_1/evidence_2_1_1	evidence_2_1_1	9152	\N
9385	Quantifiable data	\N	section_2/section_2_1/section_2_1_1/quantifiable_data_2_1_1	quantifiable_data_2_1_1	9152	\N
9386	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_1/stakeholders_2_1_1	stakeholders_2_1_1	9152	\N
9387	Recommended Documentation	\N	section_2/section_2_1/section_2_1_1/documentation_2_1_1	documentation_2_1_1	9152	\N
9388	Stakeholder responses	\N	section_2/section_2_1/section_2_1_1/answers_2_1_1	answers_2_1_1	9152	\N
9389	Evidence available?	\N	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	evidence_available_2_1_1	9152	\N
9390		\N	section_2/section_2_1/section_2_1_1/group_in9zq40	group_in9zq40	9152	\N
9391	Evidence name	\N	section_2/section_2_1/section_2_1_1/group_in9zq40/evidence_collected_2_1_1	evidence_collected_2_1_1	9152	\N
9393	2.1.2 Training programme budgeting	\N	section_2/section_2_1/section_2_1_2	section_2_1_2	9152	\N
9394	Objective	\N	section_2/section_2_1/section_2_1_2/objective_2_1_2	objective_2_1_2	9152	\N
9395	Review Questions	\N	section_2/section_2_1/section_2_1_2/review_questions_2_1_2	review_questions_2_1_2	9152	\N
9396	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_2/evidence_2_1_2	evidence_2_1_2	9152	\N
9397	Quantifiable data	\N	section_2/section_2_1/section_2_1_2/quantifiable_data_2_1_2	quantifiable_data_2_1_2	9152	\N
9398	Recommended stakeholders for consultation	\N	section_2/section_2_1/section_2_1_2/stakeholders_2_1_2	stakeholders_2_1_2	9152	\N
9399	Recommended Documentation	\N	section_2/section_2_1/section_2_1_2/documentation_2_1_2	documentation_2_1_2	9152	\N
9400	Stakeholder responses	\N	section_2/section_2_1/section_2_1_2/answers_2_1_2	answers_2_1_2	9152	\N
9401	Evidence available?	\N	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	evidence_available_2_1_2	9152	\N
9402		\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001	group_in9zq40_001	9152	\N
9403	Evidence name	\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001/evidence_collected_2_1_2	evidence_collected_2_1_2	9152	\N
9405	2.2. Quality Policies and Processes	\N	section_2/section_2_2	section_2_2	9152	\N
9406	2.2.1. Procedures for training programme development and approval	\N	section_2/section_2_2/section_2_2_1	section_2_2_1	9152	\N
9407	Objective	\N	section_2/section_2_2/section_2_2_1/objective_2_2_1	objective_2_2_1	9152	\N
9408	Review Questions	\N	section_2/section_2_2/section_2_2_1/review_questions_2_2_1	review_questions_2_2_1	9152	\N
9409	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_1/evidence_2_2_1	evidence_2_2_1	9152	\N
9410	Quantifiable data	\N	section_2/section_2_2/section_2_2_1/quantifiable_data_2_2_1	quantifiable_data_2_2_1	9152	\N
9411	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_1/stakeholders_2_2_1	stakeholders_2_2_1	9152	\N
9412	Recommended Documentation	\N	section_2/section_2_2/section_2_2_1/documentation_2_2_1	documentation_2_2_1	9152	\N
9413	Stakeholder answers	\N	section_2/section_2_2/section_2_2_1/answers_2_2_1	answers_2_2_1	9152	\N
9414	Evidence available?	\N	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	evidence_available_2_2_1	9152	\N
9415		\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005	group_in9zq40_005	9152	\N
9416	Evidence name	\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005/evidence_collected_2_2_1	evidence_collected_2_2_1	9152	\N
9418	2.2.2. Procedures for awarding credit and assessing learning	\N	section_2/section_2_2/section_2_2_2	section_2_2_2	9152	\N
9419	Objective	\N	section_2/section_2_2/section_2_2_2/objective_2_2_2	objective_2_2_2	9152	\N
9404	2.1.2 Training programme budgeting | Evidences	\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001/Upload_evidences_001		9152	\N
9420	Review Questions	\N	section_2/section_2_2/section_2_2_2/review_questions_2_2_2	review_questions_2_2_2	9152	\N
9421	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_2/evidence_2_2_2	evidence_2_2_2	9152	\N
9422	Quantifiable data	\N	section_2/section_2_2/section_2_2_2/quantifiable_data_2_2_2	quantifiable_data_2_2_2	9152	\N
9423	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_2/stakeholders_2_2_2	stakeholders_2_2_2	9152	\N
9424	Recommended Documentation	\N	section_2/section_2_2/section_2_2_2/documentation_2_2_2	documentation_2_2_2	9152	\N
9425	Stakeholder answers	\N	section_2/section_2_2/section_2_2_2/answers_2_2_2	answers_2_2_2	9152	\N
9426	Evidence available?	\N	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	evidence_available_2_2_2	9152	\N
9427		\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006	group_in9zq40_006	9152	\N
9428	Evidence name	\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006/evidence_collected_2_2_2	evidence_collected_2_2_2	9152	\N
9430	2.2.3. Internal Quality Assurance (QA) processes	\N	section_2/section_2_2/section_2_2_3	section_2_2_3	9152	\N
9431	Objective	\N	section_2/section_2_2/section_2_2_3/objective_2_2_3	objective_2_2_3	9152	\N
9432	Review Questions	\N	section_2/section_2_2/section_2_2_3/review_questions_2_2_3	review_questions_2_2_3	9152	\N
9433	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_3/evidence_2_2_3	evidence_2_2_3	9152	\N
9434	Quantifiable data	\N	section_2/section_2_2/section_2_2_3/quantifiable_data_2_2_3	quantifiable_data_2_2_3	9152	\N
9435	Recommended stakeholders for consultation	\N	section_2/section_2_2/section_2_2_3/stakeholders_2_2_3	stakeholders_2_2_3	9152	\N
9436	Recommended Documentation	\N	section_2/section_2_2/section_2_2_3/documentation_2_2_3	documentation_2_2_3	9152	\N
9437	Stakeholder answers	\N	section_2/section_2_2/section_2_2_3/answers_2_2_3	answers_2_2_3	9152	\N
9438	Evidence available?	\N	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	evidence_available_2_2_3	9152	\N
9439		\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007	group_in9zq40_007	9152	\N
9440	Evidence name	\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007/evidence_collected_2_2_3	evidence_collected_2_2_3	9152	\N
9392	2.1.1 Management of Training Resources | Evidences	\N	section_2/section_2_1/section_2_1_1/group_in9zq40/Upload_evidences		9152	\N
9417	2.2.1. Procedures for training programme development and approval | Evidences	\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005/Upload_evidences_005		9152	\N
9429	2.2.2. Procedures for awarding credit and assessing learning | Evidences	\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006/Upload_evidences_006		9152	\N
9441	2.2.3. Internal Quality Assurance (QA) processes | Evidences	\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007/Upload_evidences_007		9152	\N
5989	1.1.1. Established employer network | Evidences	\N	section_1/section_1_1/section_1_1_1/group_in9zq40/Upload_evidences		1002	\N
6013	1.1.3. Institutional leadership capacity to engage with industry | Evidences	\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002/Upload_evidences_002		1002	\N
6025	1.1.4. Industry engagement in TVET Processes | Evidences	\N	section_1/section_1_1/section_1_1_4/group_in9zq40_003/Upload_evidences_003		1002	\N
6037	1.1.5. Strategic planning aligned with industry needs and skills demand | Evidences	\N	section_1/section_1_1/section_1_1_5/group_in9zq40_004/Upload_evidences_004		1002	\N
6074	1.2.3. Defined WBL processes | Evidences	\N	section_1/section_1_2/section_1_2_3/group_in9zq40_007/Upload_evidences_007		1002	\N
6086	1.2.4. Instructor industry expertise | Evidences	\N	section_1/section_1_2/section_1_2_4/group_in9zq40_008/Upload_evidences_008		1002	\N
6123	1.3.2. Enrolment and Orientation | Evidences	\N	section_1/section_1_3/section_1_3_2/group_in9zq40_011/Upload_evidences_011		1002	\N
6135	1.3.3. Mentorship | Evidences	\N	section_1/section_1_3/section_1_3_3/group_in9zq40_012/Upload_evidences_012		1002	\N
6159	1.3.5. Business start-up support | Evidences	\N	section_1/section_1_3/section_1_3_5/group_in9zq40_014/Upload_evidences_014		1002	\N
6555	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI) | Evidences	\N	section_3/section_3_1/section_3_1_1/group_in9zq40/Upload_evidences		1009	\N
6603	3.1.5. Learner Voice | Evidences	\N	section_3/section_3_1/section_3_1_5/group_in9zq40_004/Upload_evidences_004		1009	\N
6628	3.2.2. Scholarship management to promote access and inclusion | Evidences	\N	section_3/section_3_2/section_3_2_2/group_in9zq40_006/Upload_evidences_006		1009	\N
6652	3.2.4. Alumni | Evidences	\N	section_3/section_3_2/section_3_2_4/group_in9zq40_008/Upload_evidences_008		1009	\N
6796	2.1.1 Management of Training Resources | Evidences	\N	section_2/section_2_1/section_2_1_1/group_in9zq40/Upload_evidences		1011	\N
6808	2.1.2 Training programme budgeting | Evidences	\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001/Upload_evidences_001		1011	\N
6820	2.1.3. Institutional leadership capacity to engage with industry | Evidences	\N	section_2/section_2_1/section_2_1_3/group_in9zq40_002/Upload_evidences_002		1011	\N
6844	2.1.5. Strategic planning linked to identified skills needs | Evidences	\N	section_2/section_2_1/section_2_1_5/group_in9zq40_004/Upload_evidences_004		1011	\N
6881	2.2.3. Internal Quality Assurance (QA) processes | Evidences	\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007/Upload_evidences_007		1011	\N
6375	4.1.1. Green Campus | Evidences	\N	section_4/section_4_1/section_4_1_1/group_in9zq40/Upload_evidences		1007	\N
6423	4.1.5. Green Strategy/Policy | Evidences	\N	section_4/section_4_1/section_4_1_5/group_in9zq40_004/Upload_evidences_004		1007	\N
7089	1.1.1. Established employer network | Evidences	\N	section_1/section_1_1/section_1_1_1/group_in9zq40/Upload_evidences		1001	\N
7101	1.1.2. Employers embedded in VET institution planning and governance | Evidences	\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001/Upload_evidences_001		1001	\N
7113	1.1.3. Institutional leadership capacity to engage with industry | Evidences	\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002/Upload_evidences_002		1001	\N
7214	Please upload supporting documentation	\N	group_ey53t25/text-documentation-1		1013	\N
7788	1.1.1. Established employer network | Evidences	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_group_in9zq40/fup_Upload_evidences		1016	\N
7809	1.1.1. Established employer network | Evidences	\N	section_1/section_1_1/section_1_1_1/group_in9zq40/Upload_evidences		1017	\N
\.


--
-- Data for Name: regions; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.regions (id, name) FROM stdin;
1	West Bank
2	Gaza
3	East Jerusalem
\.


--
-- Data for Name: rel_institutions__available_facilitie; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_institutions__available_facilitie (available_facilitie_id, institutions_id) FROM stdin;
3	3952
2	4753
1	4753
4	4753
5	4753
6	4753
2	8951
\.


--
-- Data for Name: rel_institutions__training_program_economic_sector; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_institutions__training_program_economic_sector (training_program_economic_sector_id, institutions_id) FROM stdin;
2	3952
2	4753
1	4753
3	8951
1	8951
2	8951
\.


--
-- Data for Name: rel_institutions__user; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_institutions__user (user_id, institutions_id) FROM stdin;
1	3451
1	3452
3904	3951
1	4751
7951	3452
3904	4753
3904	4754
2	4751
2	3451
2	3951
8201	4751
8202	4751
8202	3951
8202	3952
8203	4751
8203	4753
8203	4754
8203	3951
8203	3952
9051	4751
9051	3951
9101	4751
9101	3451
\.


--
-- Data for Name: rel_surveys__institution; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_surveys__institution (institution_id, surveys_id) FROM stdin;
3952	1015
4751	1003
4751	1011
4751	1010
4751	1009
4751	1008
4751	1006
4751	1004
3951	1007
3452	1012
3452	1002
3451	1002
4754	1002
3452	1005
3452	1007
3452	1009
3452	1011
3452	1003
\.


--
-- Data for Name: replies; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.replies (id, date, review_date, review_comment, survey_id, review_user_id, locator_id, submitter_user_id, institution_id, kobo_id_response, kobo_id_str_response) FROM stdin;
8251	2024-05-06	\N	\N	1002	\N	120	1	4751	default_value	\N
8401	2024-05-06	\N	\N	1004	\N	125	3904	4754	113	\N
8402	2024-05-06	\N	\N	1005	\N	125	3904	4754	112	\N
8403	2024-05-07	\N	\N	1005	\N	124	1	4751	126	\N
8751	2024-05-07	\N	\N	1005	\N	130	1	3452	128	\N
8752	2024-05-07	\N	\N	1004	\N	130	1	3452	129	\N
\.


--
-- Data for Name: reply_attachments; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.reply_attachments (id, file_name, url, reply_id, question_x_path) FROM stdin;
8501	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/b4ccc970-85ab-48ce-94aa-a22e41dc750e/s5s2new-12_38_46.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/39/	8402	\N
8502	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/b4ccc970-85ab-48ce-94aa-a22e41dc750e/a7EGcgJd6XfJMWaNhEvxcz-6-12_38_58.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/40/	8402	\N
8503	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/b4ccc970-85ab-48ce-94aa-a22e41dc750e/s5s2-12_39_9.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/41/	8402	\N
8504	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/b4ccc970-85ab-48ce-94aa-a22e41dc750e/s3s2-12_39_20.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/42/	8402	\N
8505	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/b4ccc970-85ab-48ce-94aa-a22e41dc750e/s2s1new-12_39_33.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/43/	8402	\N
8506	nafissatousn/attachments/8b3569d7e1984640bdb64dc9c8868557/64d91abd-4d42-48c2-a50b-577267ef6d91/s5s2newnew-6_45_47.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/126/attachments/44/	8403	\N
\.


--
-- Data for Name: reply_details; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.reply_details (id, reply_txt, question_x_path, reply_id, question_id) FROM stdin;
8301	zxxx	section_1/section_1_1/section_1_1_1/answers_1_1_1	8251	5985
8302	xxxx	section_1/section_1_1/section_1_1_2/answers_1_1_2	8251	5997
8303	xxx	section_1/section_1_1/section_1_1_3/answers_1_1_3	8251	6009
8304	xx	section_1/section_1_1/section_1_1_4/answers_1_1_4	8251	6021
8305	zzz	section_1/section_1_1/section_1_1_5/answers_1_1_5	8251	6033
8306	zzzz	section_1/section_1_2/section_1_2_1/answers_1_2_1	8251	6046
8307	zzz	section_1/section_1_2/section_1_2_2/answers_1_2_2	8251	6058
8308	zzz	section_1/section_1_2/section_1_2_3/answers_1_2_3	8251	6070
8309	zzzz	section_1/section_1_2/section_1_2_4/answers_1_2_4	8251	6082
8310	zzzz	section_1/section_1_2/section_1_2_5/answers_1_2_5	8251	6094
8311	zz	section_1/section_1_3/section_1_3_1/answers_1_3_1	8251	6107
8312	zzz	section_1/section_1_3/section_1_3_2/answers_1_3_2	8251	6119
8313	zzzz	section_1/section_1_3/section_1_3_3/answers_1_3_3	8251	6131
8314	zzzzz	section_1/section_1_3/section_1_3_4/answers_1_3_4	8251	6143
8315	zzz	section_1/section_1_3/section_1_3_5/answers_1_3_5	8251	6155
8451	test1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	8401	6253
8452	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	8401	6255
8453	training 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements1_5_1_1	8401	6256
8454	comment 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	8401	6257
8455	1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	8401	6258
8456	test 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	8401	6261
8457	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	8401	6263
8458	training 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	8401	6264
8459	comment 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	8401	6265
8460	2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	8401	6266
8461	test 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	8401	6269
8462	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	8401	6271
8463	training 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	8401	6272
8464	comment 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	8401	6273
8465	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	8401	6274
8466	test 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	8401	6277
8467	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	8401	6279
8468	training 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	8401	6280
8469	comment 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	8401	6281
8470	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	8401	6282
8471	test 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	8401	6285
8472	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	8401	6287
8473	training 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	8401	6288
8474	comment 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	8401	6289
8475	1	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	8401	6290
8476	11	fup_section_5/fup_section_5_1/fup_score_5_1	8401	6291
8477	test1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8402	5915
8478	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	8402	5916
8479	test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8402	5928
8480	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	8402	5929
8481	test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8402	5941
8482	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	8402	5942
8483	test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8402	5954
8484	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	8402	5955
8485	test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8402	5967
8486	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	8402	5968
8487	test 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8403	5915
8488	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	8403	5916
8489	test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8403	5928
8490	test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8403	5941
8491	test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8403	5954
8492	test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8403	5967
8801	last save test 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8751	5915
8802	last save test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8751	5928
8803	last save test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8751	5941
8804	last save test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8751	5954
8805	last save test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8751	5967
8806	last save test 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	8752	6253
8807	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	8752	6255
8808	last save req 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	8752	8101
8809	last save comment 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	8752	6257
8810	1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	8752	6258
8811	last save test 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	8752	6261
8812	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	8752	6263
8813	last save req 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	8752	6264
8814	last save comment 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	8752	6265
8815	2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	8752	6266
8816	last save test 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	8752	6269
8817	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	8752	6271
8818	last save req 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	8752	6272
8819	last save comment 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	8752	6273
8820	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	8752	6274
8821	last save test 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	8752	6277
8822	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	8752	6279
8823	last save req 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	8752	6280
8824	last save comment 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	8752	6281
8825	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	8752	6282
8826	last save test 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	8752	6285
8827	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	8752	6287
8828	last save req 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	8752	6288
8829	last save comment 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	8752	6289
8830	1	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	8752	6290
8831	11	fup_section_5/fup_section_5_1/fup_score_5_1	8752	6291
\.


--
-- Data for Name: survey_to_dos; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.survey_to_dos (id, status, survey_id, institution_id, reply_id, link, locator_id, comment) FROM stdin;
6202	pending	1007	3951	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=122&d[_todoId]=6202	122	
6204	pending	1004	4751	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=123&d[_todoId]=6204	123	
8002	pending	1003	4751	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=124&d[_todoId]=8002	124	
8004	pending	1003	4754	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=125&d[_todoId]=8004	125	
8005	pending	1002	3452	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=126&d[_todoId]=8005	126	
8006	pending	1011	3452	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=127&d[_todoId]=8006	127	
8007	pending	1009	3452	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=128&d[_todoId]=8007	128	
8008	pending	1007	3452	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=129&d[_todoId]=8008	129	
6201	answered	1002	4751	8251	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=120&d[_todoId]=6201	120	
6203	pending	1003	4751	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=123&d[_todoId]=6203	123	for testing purposes
8351	pending	1003	4751	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=131&d[_todoId]=8351	131	
8003	answered	1002	4754	8402	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=125&d[_todoId]=8003	125	
8001	answered	1005	4751	8403	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=124&d[_todoId]=8001	124	
8009	answered	1005	3452	8752	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=130&d[_todoId]=8009	130	
\.


--
-- Data for Name: survey_versions; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.survey_versions (id, version, version_date, survey_id) FROM stdin;
5851	v9kZkFMwG3YJiRU3LRxoTT	2024-04-26	1005
5852	v3yVcqkApRQNr5jaWtgcfy	2024-04-26	1002
5854	v6JpDHeHrtPgz4ZqEddC9o	2024-04-26	1004
5855	vPGZ2XZsBEi47ZRpqNRPBc	2024-04-26	1006
5856	vJwhUADk2oj83GCr9q3eWn	2024-04-26	1007
5857	vLnfNYz76xmXMfKRLwCid2	2024-04-26	1008
5858	v9LqG4mfGmpTT8JpQSLWPQ	2024-04-26	1009
5859	vMBiB8N4cakuEaERUACaxd	2024-04-26	1010
5860	vFZZjYfYCiNzdMgXLQbVgL	2024-04-26	1011
5861	vHJ8TE3DqMaM8hdynphj4K	2024-04-26	1003
7851	v4qU33yua9mcMCtU6xqQoJ	2024-04-30	1011
7852	v9Bvs5eQrdb9uiTQTzYzG2	2024-04-30	1002
7853	vBaJ37onexXGsvoiU8n9zM	2024-04-30	1002
7854	vNhWGiAuSJniN7Gep3vLGF	2024-04-30	1003
7855	vSBZDMZUJFG9wvFGXjsp7f	2024-04-30	1002
7856	vSaHWzo9MVbRGeDxWRBBYo	2024-04-30	1010
7857	v8AakoxfWvCVyDkxTuVEHT	2024-04-30	1011
7858	vAzLFTN7jRhfhPEcetcjHK	2024-04-30	1008
7859	vSZSW5CT47wG3bZe6FijNL	2024-04-30	1006
7860	vLjnoJ3YDqp7SkXjTNKCtr	2024-04-30	1004
7861	vRsvXxn3Q3aGbcModWTxzK	2024-04-30	1005
7862	vQE9GwviuytD7sXAoUmsMf	2024-04-30	1007
7863	vLQktD49AUwmsKR9Fd4AQj	2024-04-30	1009
7864	vFcbudoFmzNCEwEZCpJqXF	2024-04-30	1011
7865	vHN493pZKDqZPUgfn9JnUv	2024-04-30	1009
7866	vRFRzLktKWd6C3AbmWKyVp	2024-04-30	1009
7868	vQwJvBimGrRm3Xc5jKxQMz	2024-04-30	1005
7869	vJvbytkU4tT9o6rKjCu24g	2024-04-30	1002
7870	vCiepTN4MMUzkEoQg3qPKK	2024-04-30	1002
7873	vFqsazSBEyDtTX6Lr32oRe	2024-04-30	1005
7874	vRhUowaWg5hDue8GvDh8PC	2024-05-01	1003
7875	vNXw2MAcDucqw99cKWnx6Y	2024-05-01	1008
7876	vRoJYCFWf6HChM3WmdnbHc	2024-05-01	1004
7877	vESQDvgeWU8oDxetNEHbbv	2024-05-01	1006
7878	v8YrdepaAWN3dMJWCp6S9Y	2024-05-01	1010
7879	vLKnsUi4Df4yeyruFfa4kb	2024-05-01	1003
7880	vRuqCJCQMW9YEKq69ptNAq	2024-05-01	1010
7882	vTFTb7APHsDYphvTwYhH7V	2024-05-01	1004
7883	v5UF6vmCz7FcMN4fLGX8rS	2024-05-01	1003
7884	v4m9FuPjkwic69S9v5tULZ	2024-05-01	1004
7885	vMsQgqRRu2D9ViwTfa2MiM	2024-05-01	1006
7887	v725eU9DU2H5PCCRZCDqWt	2024-05-02	1003
7889	vBSyufUKijh8H5TuC8CXnQ	2024-05-03	1004
7891	vD5Mppn3L4fokRB6yPXtyj	2024-05-03	1004
7892	vHHUXZmWGRSdEUYn36PeVV	2024-05-03	1004
8051	v6h7eZLKjJFP2yw9LAZgsP	2024-05-03	1004
8052	v8KoUbTkeBao5UCpQsWprM	2024-05-03	1004
8551	vCKnb7XGBoJjQYFQpj84Zq	2024-05-07	1004
8552	v65JJyuHmNY7oiK9NTRqrp	2024-05-07	1004
8553	vX8PNS4iyz3V8EFNXzjMwE	2024-05-07	1005
8702	v8fz2A5LTfDkfC8ZHFxssP	2024-05-07	1003
9001	v4PGXC4dUAZP6V8fnXb6vs	2024-05-08	1003
5853	vRXyZgZgecFkJwhASQK2Rf-edited	2024-04-26	4251
5862	vLoyP74sQpiMEhMjytBmjJ-edited	2024-04-26	1001
5863	v8XrSBptZ5sjWDDpqi8A3S-edited	2024-04-26	1012
5864	vGA4SUT5ery3xiYZqCPMUE-edited	2024-04-26	1013
5865	vPRBVJ4nG6QukHeQoUjHZd-edited	2024-04-26	1014
5866	v9b8kqQPEhYiTGoBLkUdyV-edited	2024-04-26	1015
5867	vTZGX5MWixYoGEstqqGLJY-edited	2024-04-26	1016
5868	vGyXNeYJjK3s4f9HqQecqX-edited	2024-04-26	1017
7867	vEUEBsjyGVtK8Q9HruA3Xg-edited	2024-04-30	1007
7871	vyML56sX6QT6E58VLKJHvj-edited	2024-04-30	1011
7872	vRQs4yX6dBnDvJt77WJC7V-edited	2024-04-30	1009
7881	vD5RNYqn7VRsz7HUW4tkxU-edited	2024-05-01	1008
7886	vG6r8dM7fpgkqi5gAZEjcx-edited	2024-05-01	1006
7888	veo7C7PSkQ7iv8a9qDaCNn-edited	2024-05-02	1002
7890	v8XqMaTxGvHy5PdyyYoG4v-edited	2024-05-03	1010
8554	vJ8CURrZ9DruhkbrqfA7QY-edited	2024-05-07	1005
8701	v7smWeq6YMdsPNwFWbeRCE-edited	2024-05-07	1004
9002	vxWpa5ZN8jspjHMz6hUAaX-edited	2024-05-08	1003
9201	vGTMJaFpBFxb3qCykJxnzv-edited	2024-05-13	9151
9202	vBW7bsPdztQag74FiHXg4B-edited	2024-05-13	9152
9451	vBW7bsPdztQag74FiHXg4B	2024-05-14	9152
9452	vxWpa5ZN8jspjHMz6hUAaX	2024-05-14	1003
9453	v7smWeq6YMdsPNwFWbeRCE	2024-05-14	1004
9454	v8XqMaTxGvHy5PdyyYoG4v	2024-05-14	1010
9455	veo7C7PSkQ7iv8a9qDaCNn	2024-05-14	1002
9456	vG6r8dM7fpgkqi5gAZEjcx	2024-05-14	1006
9457	vD5RNYqn7VRsz7HUW4tkxU	2024-05-14	1008
9458	vRQs4yX6dBnDvJt77WJC7V	2024-05-14	1009
9459	vyML56sX6QT6E58VLKJHvj	2024-05-14	1011
9460	vEUEBsjyGVtK8Q9HruA3Xg	2024-05-14	1007
9461	vRXyZgZgecFkJwhASQK2Rf	2024-05-14	4251
9462	vLoyP74sQpiMEhMjytBmjJ	2024-05-14	1001
9463	v8XrSBptZ5sjWDDpqi8A3S	2024-05-14	1012
9464	vGA4SUT5ery3xiYZqCPMUE	2024-05-14	1013
9465	vPRBVJ4nG6QukHeQoUjHZd	2024-05-14	1014
9466	v9b8kqQPEhYiTGoBLkUdyV	2024-05-14	1015
9467	vTZGX5MWixYoGEstqqGLJY	2024-05-14	1016
9468	vGyXNeYJjK3s4f9HqQecqX	2024-05-14	1017
\.


--
-- Data for Name: surveys; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.surveys (id, id_code, institution_id, public_link, name) FROM stdin;
1001	aQvntmhzcsbkB59oykQnqw	\N	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT	TEST Survey - Section 1 - Step 1
1002	aB5vKoYH7WdeRzMTrJqNzf	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i	Section 1 - Step 1
1003	aAdeWjSSzjuRVHwuCsq6AU	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX	Section 1 - Step 2
1004	aHYB3wmeQ777Dnie9VvB8H	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU	Section 5 - Step 2
1005	aRA2ABVJArY5cbpr3F9nVv	\N	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH	Section 5 - Step 1
1006	a7EGcgJd6XfJMWaNhEvxcz	\N	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv	Section 4 - Step 2
1007	aF45ycmosBf5waiQtd9E4J	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ	Section 4 - Step 1
1008	a9sY7JXDbh3QSDcjiLhAvP	\N	https://ee.forsah-stg.dgstg.org/x/OvGArTnv	Section 3 - Step 2
1009	a7PAXgzRuuVvhSg6cvmQXB	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf	Section 3 - Step 1
1010	aJamNTx8ZzZzqTzez9w46k	\N	https://ee.forsah-stg.dgstg.org/x/w5hioQAr	Section 2 - Step 2
1011	aGfGamCJPMxieiybR9jWNJ	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG	Section 2 - Step 1
1012	aR5KY9qGhBH3LFrvoBThTZ	\N	https://ee.forsah-stg.dgstg.org/x/QQleEyM6	Baseline Data Checklist
1013	aL3FKEVFyn7GFWivjXftNg	\N	https://ee.forsah-stg.dgstg.org/x/9vYxdWgl	TVCAT
1014	aKov9anKEqp5bBktK32gBX	\N	https://ee.forsah-stg.dgstg.org/x/2PV8EMUc	TVCAT - all sections
1015	aPBQueJrVLeu3siS7T8W4j	\N	https://ee.forsah-stg.dgstg.org/x/Ow2aJeTo	Guidance Form
1016	a3VXx5oe7ouqnJPiryvHjV	\N	https://ee.forsah-stg.dgstg.org/x/gktqErFI	TVCAT - section 1 follow-up
1017	aQ3M8anubMK5nJ5mRQtsGR	\N	\N	\N
4251	aFEKjGWbGe2eQTd6Gw95Zf	\N	https://ee.forsah-stg.dgstg.org/x/kJ9RmfkL	\N
9151	aNgwiqavQCYxbp8C8PirVe	\N	\N	\N
9152	a8rfUAvFNfPTrU4Tb9HQZw	\N	https://ee.forsah-stg.dgstg.org/x/FXonUKWl	TEST |  Section 2 - Data Collection | TEST
\.


--
-- Data for Name: training_programs_economic_sector; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.training_programs_economic_sector (id, name) FROM stdin;
1	Industry
2	Construction
3	Services
4	Internal Trade
5	Transportation and Storage
6	Information and Communications
7	Finance and Insurance
\.


--
-- Name: sequence_generator; Type: SEQUENCE SET; Schema: public; Owner: forsah
--

SELECT pg_catalog.setval('public.sequence_generator', 9900, true);


--
-- Name: survey_todo_locator_id_seq; Type: SEQUENCE SET; Schema: public; Owner: forsah
--

SELECT pg_catalog.setval('public.survey_todo_locator_id_seq', 131, true);


--
-- Name: accreditation_bodies accreditation_bodies_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.accreditation_bodies
    ADD CONSTRAINT accreditation_bodies_pkey PRIMARY KEY (id);


--
-- Name: available_facilities available_facilities_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.available_facilities
    ADD CONSTRAINT available_facilities_pkey PRIMARY KEY (id);


--
-- Name: databasechangeloglock databasechangeloglock_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.databasechangeloglock
    ADD CONSTRAINT databasechangeloglock_pkey PRIMARY KEY (id);


--
-- Name: governorates governorates_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.governorates
    ADD CONSTRAINT governorates_pkey PRIMARY KEY (id);


--
-- Name: indicators indicators_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.indicators
    ADD CONSTRAINT indicators_pkey PRIMARY KEY (id);


--
-- Name: institutions institutions_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.institutions
    ADD CONSTRAINT institutions_pkey PRIMARY KEY (id);


--
-- Name: jhi_authority jhi_authority_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_authority
    ADD CONSTRAINT jhi_authority_pkey PRIMARY KEY (name);


--
-- Name: jhi_user_authority jhi_user_authority_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user_authority
    ADD CONSTRAINT jhi_user_authority_pkey PRIMARY KEY (user_id, authority_name);


--
-- Name: jhi_user jhi_user_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user
    ADD CONSTRAINT jhi_user_pkey PRIMARY KEY (id);


--
-- Name: programs_level programs_level_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.programs_level
    ADD CONSTRAINT programs_level_pkey PRIMARY KEY (id);


--
-- Name: question_options question_options_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.question_options
    ADD CONSTRAINT question_options_pkey PRIMARY KEY (id);


--
-- Name: questions questions_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_pkey PRIMARY KEY (id);


--
-- Name: regions regions_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.regions
    ADD CONSTRAINT regions_pkey PRIMARY KEY (id);


--
-- Name: rel_institutions__available_facilitie rel_institutions__available_facilitie_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__available_facilitie
    ADD CONSTRAINT rel_institutions__available_facilitie_pkey PRIMARY KEY (institutions_id, available_facilitie_id);


--
-- Name: rel_institutions__training_program_economic_sector rel_institutions__training_program_economic_sector_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__training_program_economic_sector
    ADD CONSTRAINT rel_institutions__training_program_economic_sector_pkey PRIMARY KEY (institutions_id, training_program_economic_sector_id);


--
-- Name: rel_institutions__user rel_institutions__user_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__user
    ADD CONSTRAINT rel_institutions__user_pkey PRIMARY KEY (institutions_id, user_id);


--
-- Name: rel_surveys__institution rel_surveys__institution_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_surveys__institution
    ADD CONSTRAINT rel_surveys__institution_pkey PRIMARY KEY (surveys_id, institution_id);


--
-- Name: replies replies_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.replies
    ADD CONSTRAINT replies_pkey PRIMARY KEY (id);


--
-- Name: reply_attachments reply_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.reply_attachments
    ADD CONSTRAINT reply_attachments_pkey PRIMARY KEY (id);


--
-- Name: reply_details reply_details_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.reply_details
    ADD CONSTRAINT reply_details_pkey PRIMARY KEY (id);


--
-- Name: survey_to_dos survey_to_dos_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_to_dos
    ADD CONSTRAINT survey_to_dos_pkey PRIMARY KEY (id);


--
-- Name: survey_versions survey_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_versions
    ADD CONSTRAINT survey_versions_pkey PRIMARY KEY (id);


--
-- Name: surveys surveys_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.surveys
    ADD CONSTRAINT surveys_pkey PRIMARY KEY (id);


--
-- Name: training_programs_economic_sector training_programs_economic_sector_pkey; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.training_programs_economic_sector
    ADD CONSTRAINT training_programs_economic_sector_pkey PRIMARY KEY (id);


--
-- Name: jhi_user ux_user_email; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user
    ADD CONSTRAINT ux_user_email UNIQUE (email);


--
-- Name: jhi_user ux_user_login; Type: CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user
    ADD CONSTRAINT ux_user_login UNIQUE (login);


--
-- Name: jhi_user_authority fk_authority_name; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user_authority
    ADD CONSTRAINT fk_authority_name FOREIGN KEY (authority_name) REFERENCES public.jhi_authority(name);


--
-- Name: governorates fk_governorates__region_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.governorates
    ADD CONSTRAINT fk_governorates__region_id FOREIGN KEY (region_id) REFERENCES public.regions(id);


--
-- Name: institutions fk_institutions__accreditation_body_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.institutions
    ADD CONSTRAINT fk_institutions__accreditation_body_id FOREIGN KEY (accreditation_body_id) REFERENCES public.accreditation_bodies(id);


--
-- Name: institutions fk_institutions__governorate_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.institutions
    ADD CONSTRAINT fk_institutions__governorate_id FOREIGN KEY (governorate_id) REFERENCES public.governorates(id);


--
-- Name: institutions fk_institutions__program_level_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.institutions
    ADD CONSTRAINT fk_institutions__program_level_id FOREIGN KEY (program_level_id) REFERENCES public.programs_level(id);


--
-- Name: institutions fk_institutions__region_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.institutions
    ADD CONSTRAINT fk_institutions__region_id FOREIGN KEY (region_id) REFERENCES public.regions(id);


--
-- Name: question_options fk_question_options__question_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.question_options
    ADD CONSTRAINT fk_question_options__question_id FOREIGN KEY (question_id) REFERENCES public.questions(id);


--
-- Name: questions fk_questions__indicator_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT fk_questions__indicator_id FOREIGN KEY (indicator_id) REFERENCES public.indicators(id);


--
-- Name: questions fk_questions__survey_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT fk_questions__survey_id FOREIGN KEY (survey_id) REFERENCES public.surveys(id);


--
-- Name: rel_institutions__available_facilitie fk_rel_institutions__available___available_facilitie_17_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__available_facilitie
    ADD CONSTRAINT fk_rel_institutions__available___available_facilitie_17_id FOREIGN KEY (available_facilitie_id) REFERENCES public.available_facilities(id);


--
-- Name: rel_institutions__available_facilitie fk_rel_institutions__available_facilitie__institutions_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__available_facilitie
    ADD CONSTRAINT fk_rel_institutions__available_facilitie__institutions_id FOREIGN KEY (institutions_id) REFERENCES public.institutions(id);


--
-- Name: rel_institutions__training_program_economic_sector fk_rel_institutions__training_p__institutions_f6_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__training_program_economic_sector
    ADD CONSTRAINT fk_rel_institutions__training_p__institutions_f6_id FOREIGN KEY (institutions_id) REFERENCES public.institutions(id);


--
-- Name: rel_institutions__training_program_economic_sector fk_rel_institutions__training_p__training_program_economi_14_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__training_program_economic_sector
    ADD CONSTRAINT fk_rel_institutions__training_p__training_program_economi_14_id FOREIGN KEY (training_program_economic_sector_id) REFERENCES public.training_programs_economic_sector(id);


--
-- Name: rel_institutions__user fk_rel_institutions__user__institutions_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__user
    ADD CONSTRAINT fk_rel_institutions__user__institutions_id FOREIGN KEY (institutions_id) REFERENCES public.institutions(id);


--
-- Name: rel_institutions__user fk_rel_institutions__user__user_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_institutions__user
    ADD CONSTRAINT fk_rel_institutions__user__user_id FOREIGN KEY (user_id) REFERENCES public.jhi_user(id);


--
-- Name: rel_surveys__institution fk_rel_surveys__institution__institution_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_surveys__institution
    ADD CONSTRAINT fk_rel_surveys__institution__institution_id FOREIGN KEY (institution_id) REFERENCES public.institutions(id);


--
-- Name: rel_surveys__institution fk_rel_surveys__institution__surveys_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.rel_surveys__institution
    ADD CONSTRAINT fk_rel_surveys__institution__surveys_id FOREIGN KEY (surveys_id) REFERENCES public.surveys(id);


--
-- Name: replies fk_replies__institution_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.replies
    ADD CONSTRAINT fk_replies__institution_id FOREIGN KEY (institution_id) REFERENCES public.institutions(id);


--
-- Name: replies fk_replies__review_user_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.replies
    ADD CONSTRAINT fk_replies__review_user_id FOREIGN KEY (review_user_id) REFERENCES public.jhi_user(id);


--
-- Name: replies fk_replies__submitter_user_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.replies
    ADD CONSTRAINT fk_replies__submitter_user_id FOREIGN KEY (submitter_user_id) REFERENCES public.jhi_user(id);


--
-- Name: replies fk_replies__survey_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.replies
    ADD CONSTRAINT fk_replies__survey_id FOREIGN KEY (survey_id) REFERENCES public.surveys(id);


--
-- Name: reply_attachments fk_reply_attachments__reply_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.reply_attachments
    ADD CONSTRAINT fk_reply_attachments__reply_id FOREIGN KEY (reply_id) REFERENCES public.replies(id);


--
-- Name: reply_details fk_reply_details__question_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.reply_details
    ADD CONSTRAINT fk_reply_details__question_id FOREIGN KEY (question_id) REFERENCES public.questions(id);


--
-- Name: reply_details fk_reply_details__reply_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.reply_details
    ADD CONSTRAINT fk_reply_details__reply_id FOREIGN KEY (reply_id) REFERENCES public.replies(id);


--
-- Name: survey_to_dos fk_survey_to_dos__institution_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_to_dos
    ADD CONSTRAINT fk_survey_to_dos__institution_id FOREIGN KEY (institution_id) REFERENCES public.institutions(id);


--
-- Name: survey_to_dos fk_survey_to_dos__reply_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_to_dos
    ADD CONSTRAINT fk_survey_to_dos__reply_id FOREIGN KEY (reply_id) REFERENCES public.replies(id);


--
-- Name: survey_to_dos fk_survey_to_dos__survey_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_to_dos
    ADD CONSTRAINT fk_survey_to_dos__survey_id FOREIGN KEY (survey_id) REFERENCES public.surveys(id);


--
-- Name: survey_versions fk_survey_versions__survey_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.survey_versions
    ADD CONSTRAINT fk_survey_versions__survey_id FOREIGN KEY (survey_id) REFERENCES public.surveys(id);


--
-- Name: jhi_user_authority fk_user_id; Type: FK CONSTRAINT; Schema: public; Owner: forsah
--

ALTER TABLE ONLY public.jhi_user_authority
    ADD CONSTRAINT fk_user_id FOREIGN KEY (user_id) REFERENCES public.jhi_user(id);


--
-- PostgreSQL database dump complete
--

