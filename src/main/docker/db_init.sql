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
    description text,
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
    review_comment text,
    survey_id bigint NOT NULL,
    review_user_id bigint,
    locator_id integer,
    submitter_user_id bigint,
    institution_id bigint,
    kobo_id_response bigint,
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
    comment text,
    year integer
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
    name character varying(255),
    type character varying(255)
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
20240507165621	drossi	config/liquibase/changelog/20240514150702_fixing_entity_Reply.xml	2024-05-14 19:11:03.934788	60	EXECUTED	9:345fd8003e7b5fa27ce198fc839afde2	sql; sql; sql; modifyDataType columnName=kobo_id_response, tableName=replies		\N	4.24.0	\N	\N	5713863703
20240515000502-1	drossi	config/liquibase/changelog/20240515000502_edit_entity_Reply.xml	2024-05-20 15:14:23.134061	61	EXECUTED	9:d72efc41886bb48156022d54cd29a278	modifyDataType columnName=review_comment, tableName=replies		\N	4.24.0	\N	\N	6218063011
20240515000502-2	drossi	config/liquibase/changelog/20240515000502_edit_entity_Reply.xml	2024-05-20 15:14:23.148403	62	EXECUTED	9:0feed0a8e6c5f1b630894bd808003e8d	modifyDataType columnName=comment, tableName=survey_to_dos		\N	4.24.0	\N	\N	6218063011
20240521104352	drossi	config/liquibase/changelog/20240521104352_update_Surveys.xml	2024-05-22 00:23:14.647221	63	EXECUTED	9:c249a3fa35e164dcc394690021bda9c9	sql; sql		\N	4.24.0	\N	\N	6337394434
20240522180552	drossi	config/liquibase/changelog/20240522180552_insert_validator_role.xml	2024-05-23 17:28:22.930258	64	EXECUTED	9:0bf6c862dc8777cf953660e2acc37172	sql		\N	4.24.0	\N	\N	6485302752
20240528101456	drossi	config/liquibase/changelog/20240528101456_edit_survey_versions_to_sync_questions.xml	2024-05-28 18:06:59.361758	65	EXECUTED	9:673559853e5282c604b0d5d2ef2b841f	sql		\N	4.24.0	\N	\N	6919619109
20240528122802-1	drossi	config/liquibase/changelog/20240528122802_changes_to_sync_desc_of_questions.xml	2024-05-28 18:06:59.429726	66	EXECUTED	9:39abb99dc9c4a8ff76899911167a1d0d	modifyDataType columnName=description, tableName=questions		\N	4.24.0	\N	\N	6919619109
20240528122802-2	drossi	config/liquibase/changelog/20240528122802_changes_to_sync_desc_of_questions.xml	2024-05-28 18:06:59.457582	67	EXECUTED	9:fa19cff2a6a20a430648775d256363e2	sql		\N	4.24.0	\N	\N	6919619109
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
3451	NECC	West Bank Institution	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2	16	2	2
4754	inst-test2	This institutions for test purposes	\N	\N	Test Road 200 EST	lkmlklkmlkmk	Romi	rtest@test.com	123456789	051234567	\N	\N	\N	\N	\N	\N	2	14	1	1
4753	inst-test2	This institutions for test purposes	\N	\N	\N	\N	\N	\N	0511111111	051234512	\N	\N	\N	\N	\N	10-19;20-29;30-39;40-49	1	6	2	1
3952	TestingInstitution	for testing purposes	\N	\N	\N	\N	\N	\N			\N	\N	\N	\N	\N	\N	1	4	1	3
3951	IREX	A new institution in West Bank	\N	\N	Test Road 200 EST	\N	Romi	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	4	1	4
8951	DG 22		\N		Test Road 200 EST	\N	Romi	rtest@test.com	0512345678	058768768	1900	12000	4	80	10	20-29	1	1	1	1
11654	The Lutheran World Federation Vocational Training Program		\N		\N	\N	\N				\N	\N	\N	\N	\N	\N	3	\N	1	1
11655	Hisham Hijjawi College of Technology		\N		\N	\N	\N				\N	\N	\N	\N	\N	\N	1	1	1	1
11656	Near East Council of Churches - Department of Services to Palestinian Refugees (NECC/DSPR - Gaza)		\N		\N	\N	\N				\N	\N	\N	\N	\N	\N	2	13	1	1
11657	Test_R		\N	R	Test Rd 200 apt 007	\N	Romi	rsayago+11@developmentgateway.org	0512345654	050000000	1945	12000	12	50	5	20-29	1	1	1	1
3452	HHTC	Gaza Institution	\N	\N	\N	\N	\N				\N	\N	\N	\N	\N	\N	2	12	1	2
11751	Institution to show bug		\N		Test drive 45	\N	Romi	rsayago@developmentgateway.org	0522222255	052222222	1943	200	10	60	10	30-39;20-29	1	1	1	1
4751	Salesian Institute and Convent	This institution is for test purposes	\N	\N	Test Rd 220 apt 01	\N	Romi	rsayago+14@developmentgateway.org	0512345655	050000000	1914	\N	12	125	50	30-39	1	9	1	1
11651	New Institution		\N		\N	\N	\N	rsayago+15@developmentgateway.org	0522222255	050000000	1960	200	10	100	8	20-29;30-39	1	9	1	1
11652	Palestine Polytechnic University (PPU)	no comments	\N		Test Rd 200 apt 007	\N	Rome	rsayago@developmentgateway.org	0522222278	050004587	1980	150	12	120	14	20-29;30-39	1	10	1	1
14501	Institution TEST		\N		\N	\N	Romi	rsayago@developmentgateway.org	0522222288	050000777	1985	185	\N	100	12	20-29;50-59	1	1	1	1
11653	The Episcopal Technological and Vocational Training Center (ETVTC)		\N		Test drive 45	\N	Rome	rsayago@developmentgateway.org	0522222255	055989888	1980	250	15	120	20	20-29;30-39	1	8	1	1
15401	Development Gateway		\N		Washington DC	\N	Nafissatou Cisse	ncisse@developmentgateway.org	0528492859	052849385	1992	500	10	100	-2	30-39	1	1	1	2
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
ROLE_VALIDATOR
\.


--
-- Data for Name: jhi_user; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.jhi_user (id, login, password_hash, first_name, last_name, email, image_url, activated, lang_key, activation_key, reset_key, created_by, created_date, reset_date, last_modified_by, last_modified_date) FROM stdin;
12001	nafi	$2a$10$bJxHu2T5SzEltnVZFNtBDu6GPkjGQdXBmU979cZqhPY5F9TR4UZZK	Nafissatou	Cisse	lamnadiaw@gmail.com	\N	t	en	\N	\N	admin	2024-05-22 02:14:17.631295	\N	admin	2024-05-28 22:39:41.893094
11403	allam_test	$2a$10$CdgksoqhjHurKuePxZluXuY.80qvqQFLOTlLoEBi9Ln/bxeWurwQy	Allam	Fatayer	leby+allam@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-21 20:27:22.734719	\N	anonymousUser	2024-05-21 20:39:07.531652
3904	aida	$2a$10$hLF65jNRnGOXkE9wL3vNDO56qtou5fRLjkf2jxjwvOJIL0udAD12y	Aida	Allouch	ncisse@developmentgateway.org	\N	t	en	t5SvMTwUEdwuC4bFyOoz	\N	anonymousUser	2024-04-17 12:44:26.759078	\N	admin	2024-05-29 22:07:57.789337
5263	ddimunzio	$2a$10$LHw4PwAI1ksynB5oKScmOexxeB1M1E.48J9l6cyz0WW5n2/qA6vt2	Diego	Dimunzio	ddimunzio@gmail.com	\N	t	en	\N	ciejxfEuKIswQrzWb2HT	admin	2024-04-24 17:39:30.323025	2024-05-08 11:55:02.29457	admin	2024-05-23 17:44:11.354614
11405	testuser	$2a$10$.zBs/q09WRaB.XC/1y/geOiqs8jVfW7vE8RhgBuf5Hg8Wrv2zFs.K	TVET Admin	User	rsayago+12@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-21 21:26:29.140412	\N	anonymousUser	2024-06-03 13:52:00.360465
12451	tvet_validator	$2a$10$v2WdK2YlngXkU.Xeu1lmnewifY/hiiZOGVXqm8KGt3p.gRI0oTu4e	TVET Validator	User	rsayago+15@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-23 23:10:39.829363	\N	admin	2024-05-24 17:47:18.375279
11402	abdallah_test	$2a$10$5Dm6huIuRZ8AsiI5NM8eYuWQtrgRi7ji9EnJLgAbrIu9bpbsdMgXO	Abdallah	Alselawi	leby+abdallah@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-21 20:17:23.80564	\N	admin	2024-05-21 23:09:12.654351
14451	tvetdclilit	$2a$10$7a2nLtL.nGZ8PnZir/dZueXqZqkz3K0IMWXjIwzzuV9SGfuUXs//a	data collector	Lilit	lkarapetyan@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-27 14:25:32.008619	\N	anonymousUser	2024-05-27 14:28:08.909658
11401	tvet_data_collector	$2a$10$A/gq.AX6myw5iZjwMEmVm.f2Z1Tix4OoyhxfqlZU749VYmhA1r6EW	TVET Data_Collector	User	rsayago+11@developmentgateway.org	\N	t	en	\N	\N	admin	2024-05-21 14:21:31.348742	\N	admin	2024-05-28 14:00:00.915119
1	admin	$2a$10$gSAhZrxMllrbgj/kkK9UceBPpChGWJA7SYIb1Mqo.n5aNLq1/oRrC	Administrator	Administrator	admin@localhost.com		t	en	\N	BwggueZSctEOnHlvgxe1	system	\N	2024-04-30 15:24:52.164346	admin	2024-05-28 17:54:17.801396
\.


--
-- Data for Name: jhi_user_authority; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.jhi_user_authority (user_id, authority_name) FROM stdin;
1	ROLE_ADMIN
5263	ROLE_ADMIN
11401	ROLE_TVET_USER
11403	ROLE_IREX_USER
11402	ROLE_TVET_USER
11405	ROLE_TVET_ADMIN
5263	ROLE_VALIDATOR
12451	ROLE_VALIDATOR
14451	ROLE_TVET_USER
3904	ROLE_TVET_USER
12001	ROLE_VALIDATOR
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
12951	No recorded or very limited procedures for awarding credit and assessing learning	1	12901
12952	Some examples of procedures for awarding credit and assessing learning	2	12901
12953	Evidence of recorded procedures for awarding credit and assessing learning that is being applied to both mainstream and short-term courses	3	12901
12954	Established recorded procedures for awarding credits and assessing learning is applied to both mainstream and short-term courses, and is developed in consultation with employers, and is widely understood by instructors and employers	4	12901
12955	No or very limited examples of financial processes and tools	1	12902
12956	Some examples of financial processes and budgetary planning	2	12902
12957	Evidence of financial processes and budgetary planning that has the capacity to deliver well managed and resourced programmes	3	12902
12958	Established application of financial processes and budgetary planning that promotes the effective management and delivery of well resourced programmes	4	12902
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.questions (id, question, description, kobo_x_path, kobo_name, survey_id, indicator_id) FROM stdin;
5905	Please add your review comment	\N	Please_add_your_review_comment	Please_add_your_review_comment	1005	\N
5911	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_1/evidence_5_1_1	evidence_5_1_1	1005	\N
5917	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_1/evidence_collected_5_1_1	evidence_collected_5_1_1	1005	\N
5918		\N	section_5/section_5_1/section_5_1_1/group_in9zq40	group_in9zq40	1005	\N
5920	Continue	\N	section_5/section_5_1/section_5_1_1/continue_1	continue_1	1005	\N
5924	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_2/evidence_5_1_2	evidence_5_1_2	1005	\N
5930	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_2/evidence_collected_5_1_2	evidence_collected_5_1_2	1005	\N
5931		\N	section_5/section_5_1/section_5_1_2/group_in9zq40_001	group_in9zq40_001	1005	\N
5933	Continue	\N	section_5/section_5_1/section_5_1_2/continue_2	continue_2	1005	\N
5937	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_3/evidence_5_1_3	evidence_5_1_3	1005	\N
5943	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_3/evidence_collected_5_1_3	evidence_collected_5_1_3	1005	\N
5944		\N	section_5/section_5_1/section_5_1_3/group_in9zq40_002	group_in9zq40_002	1005	\N
5946	Continue	\N	section_5/section_5_1/section_5_1_3/continue_3	continue_3	1005	\N
5950	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_4/evidence_5_1_4	evidence_5_1_4	1005	\N
5956	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_4/evidence_collected_5_1_4	evidence_collected_5_1_4	1005	\N
5957		\N	section_5/section_5_1/section_5_1_4/group_in9zq40_003	group_in9zq40_003	1005	\N
5901	This note can be read out loud		banner	banner	1005	\N
5902	Hidden Locator ID		_locatorId	_locatorId	1005	\N
5903	Hidden TodoID		_todoId	_todoId	1005	\N
5904	Hidden User application		_appUser	_appUser	1005	\N
5906	Section 5: Infrastructure		section_5	section_5	1005	\N
5907	5.1. Managing campus infrastructure		section_5/section_5_1	section_5_1	1005	\N
6309			answers_4_1_5	answers_4_1_5	1006	\N
5959	Continue	\N	section_5/section_5_1/section_5_1_4/continue_4	continue_4	1005	\N
5963	Recommended evidence sources	\N	section_5/section_5_1/section_5_1_5/evidence_5_1_5	evidence_5_1_5	1005	\N
5969	List of evidence(s) collected	\N	section_5/section_5_1/section_5_1_5/evidence_collected_5_1_5	evidence_collected_5_1_5	1005	\N
5970		\N	section_5/section_5_1/section_5_1_5/group_in9zq40_004	group_in9zq40_004	1005	\N
5981	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1002	\N
5987		\N	section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1002	\N
5988	Evidence name	\N	section_1/section_1_1/section_1_1_1/group_in9zq40/evidence_collected_1_1_1	evidence_collected_1_1_1	1002	\N
5993	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1002	\N
5999		\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001	group_in9zq40_001	1002	\N
6000	Evidence name	\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001/evidence_collected_1_1_2	evidence_collected_1_1_2	1002	\N
6005	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_3/evidence_1_1_3	evidence_1_1_3	1002	\N
6011		\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002	group_in9zq40_002	1002	\N
6012	Evidence name	\N	section_1/section_1_1/section_1_1_3/group_in9zq40_002/evidence_collected_1_1_3	evidence_collected_1_1_3	1002	\N
6001	1.1.2. Employers embedded in VET institution planning and governance | Evidences	\N	section_1/section_1_1/section_1_1_2/group_in9zq40_001/Upload_evidences_001		1002	\N
5971	5.1.5. Digital Resources | Evidences	\N	section_5/section_5_1/section_5_1_5/group_in9zq40_004/Upload_evidences_004		1005	\N
5960	5.1.5. Digital Resources		section_5/section_5_1/section_5_1_5	section_5_1_5	1005	\N
5961	Objective	Green strategy describing green objectives, resources and activities	section_5/section_5_1/section_5_1_5/objective_5_1_5	objective_5_1_5	1005	\N
6017	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_4/evidence_1_1_4	evidence_1_1_4	1002	\N
6023		\N	section_1/section_1_1/section_1_1_4/group_in9zq40_003	group_in9zq40_003	1002	\N
6024	Evidence name	\N	section_1/section_1_1/section_1_1_4/group_in9zq40_003/evidence_collected_1_1_4	evidence_collected_1_1_4	1002	\N
6029	Recommended evidence sources	\N	section_1/section_1_1/section_1_1_5/evidence_1_1_5	evidence_1_1_5	1002	\N
6035		\N	section_1/section_1_1/section_1_1_5/group_in9zq40_004	group_in9zq40_004	1002	\N
6036	Evidence name	\N	section_1/section_1_1/section_1_1_5/group_in9zq40_004/evidence_collected_1_1_5	evidence_collected_1_1_5	1002	\N
6042	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_1/evidence_1_2_1	evidence_1_2_1	1002	\N
6048		\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005	group_in9zq40_005	1002	\N
6049	Evidence name	\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005/evidence_collected_1_2_1	evidence_collected_1_2_1	1002	\N
6054	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_2/evidence_1_2_2	evidence_1_2_2	1002	\N
6060		\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006	group_in9zq40_006	1002	\N
6061	Evidence name	\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006/evidence_collected_1_2_2	evidence_collected_1_2_2	1002	\N
6066	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_3/evidence_1_2_3	evidence_1_2_3	1002	\N
6072		\N	section_1/section_1_2/section_1_2_3/group_in9zq40_007	group_in9zq40_007	1002	\N
6073	Evidence name	\N	section_1/section_1_2/section_1_2_3/group_in9zq40_007/evidence_collected_1_2_3	evidence_collected_1_2_3	1002	\N
6050	1.2.1. Programme offer aligned with industry demand | Evidences	\N	section_1/section_1_2/section_1_2_1/group_in9zq40_005/Upload_evidences_005		1002	\N
6062	1.2.2. Work-based learning (WBL) programmes | Evidences	\N	section_1/section_1_2/section_1_2_2/group_in9zq40_006/Upload_evidences_006		1002	\N
6019	Recommended stakeholders for consultation	PS organizations and representatives; Government relevant institutions.	section_1/section_1_1/section_1_1_4/stakeholders_1_1_4	stakeholders_1_1_4	1002	\N
6078	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_4/evidence_1_2_4	evidence_1_2_4	1002	\N
6084		\N	section_1/section_1_2/section_1_2_4/group_in9zq40_008	group_in9zq40_008	1002	\N
6085	Evidence name	\N	section_1/section_1_2/section_1_2_4/group_in9zq40_008/evidence_collected_1_2_4	evidence_collected_1_2_4	1002	\N
6090	Recommended evidence sources	\N	section_1/section_1_2/section_1_2_5/evidence_1_2_5	evidence_1_2_5	1002	\N
6096		\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009	group_in9zq40_009	1002	\N
6097	Evidence name	\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009/evidence_collected_1_2_5	evidence_collected_1_2_5	1002	\N
6103	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_1/evidence_1_3_1	evidence_1_3_1	1002	\N
6109		\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010	group_in9zq40_010	1002	\N
6110	Evidence name	\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010/evidence_collected_1_3_1	evidence_collected_1_3_1	1002	\N
6115	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_2/evidence_1_3_2	evidence_1_3_2	1002	\N
6121		\N	section_1/section_1_3/section_1_3_2/group_in9zq40_011	group_in9zq40_011	1002	\N
6122	Evidence name	\N	section_1/section_1_3/section_1_3_2/group_in9zq40_011/evidence_collected_1_3_2	evidence_collected_1_3_2	1002	\N
6127	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_3/evidence_1_3_3	evidence_1_3_3	1002	\N
6310		\N	evidence_collected_4_1_5	evidence_collected_4_1_5	1006	\N
6098	1.2.5. Resources to deliver WBL and industry aligned programmes | Evidences	\N	section_1/section_1_2/section_1_2_5/group_in9zq40_009/Upload_evidences_009		1002	\N
6111	1.3.1. Careers advice and guidance (CAG) with capacity to introduce Career Development Centre (CDC) structures | Evidences	\N	section_1/section_1_3/section_1_3_1/group_in9zq40_010/Upload_evidences_010		1002	\N
6075	1.2.4. Instructor industry expertise		section_1/section_1_2/section_1_2_4	section_1_2_4	1002	\N
6082	Stakeholder answers		section_1/section_1_2/section_1_2_4/answers_1_2_4	answers_1_2_4	1002	\N
6133		\N	section_1/section_1_3/section_1_3_3/group_in9zq40_012	group_in9zq40_012	1002	\N
6134	Evidence name	\N	section_1/section_1_3/section_1_3_3/group_in9zq40_012/evidence_collected_1_3_3	evidence_collected_1_3_3	1002	\N
6139	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_4/evidence_1_3_4	evidence_1_3_4	1002	\N
6145		\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013	group_in9zq40_013	1002	\N
6146	Evidence name	\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013/evidence_collected_1_3_4	evidence_collected_1_3_4	1002	\N
6151	Recommended evidence sources	\N	section_1/section_1_3/section_1_3_5/evidence_1_3_5	evidence_1_3_5	1002	\N
6157		\N	section_1/section_1_3/section_1_3_5/group_in9zq40_014	group_in9zq40_014	1002	\N
6158	Evidence name	\N	section_1/section_1_3/section_1_3_5/group_in9zq40_014/evidence_collected_1_3_5	evidence_collected_1_3_5	1002	\N
6190		\N	evidence_collected_5_1_1	evidence_collected_5_1_1	1004	\N
6192		\N	evidence_collected_5_1_2	evidence_collected_5_1_2	1004	\N
6194		\N	evidence_collected_5_1_3	evidence_collected_5_1_3	1004	\N
6196		\N	evidence_collected_5_1_4	evidence_collected_5_1_4	1004	\N
6198		\N	evidence_collected_5_1_5	evidence_collected_5_1_5	1004	\N
6147	1.3.4. Employability (soft) Skills | Evidences	\N	section_1/section_1_3/section_1_3_4/group_in9zq40_013/Upload_evidences_013		1002	\N
6131	Stakeholder answers		section_1/section_1_3/section_1_3_3/answers_1_3_3	answers_1_3_3	1002	\N
6132	Evidence available?		section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	evidence_available_1_3_3	1002	\N
6254	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_evidence_collected_5_1_1	fup_evidence_collected_5_1_1	1004	\N
6256	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements1_5_1_1	fup_capacity_building_requirements1_5_1_1	1004	\N
6262	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_evidence_collected_5_1_2	fup_evidence_collected_5_1_2	1004	\N
6270	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_evidence_collected_5_1_3	fup_evidence_collected_5_1_3	1004	\N
6278	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_evidence_collected_5_1_4	fup_evidence_collected_5_1_4	1004	\N
6286	List of evidence(s) collected	\N	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_evidence_collected_5_1_5	fup_evidence_collected_5_1_5	1004	\N
6291		\N	fup_section_5/fup_section_5_1/fup_score_5_1	fup_score_5_1	1004	\N
6292	Section status	\N	fup_status	fup_status	1004	\N
6293	Status	\N	fup_status/fup_status_select	fup_status_select	1004	\N
6294	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1004	\N
6295	Validator comment	\N	fup_status/fup_comment	fup_comment	1004	\N
6302		\N	evidence_collected_4_1_1	evidence_collected_4_1_1	1006	\N
6304		\N	evidence_collected_4_1_2	evidence_collected_4_1_2	1006	\N
6306		\N	evidence_collected_4_1_3	evidence_collected_4_1_3	1006	\N
6308		\N	evidence_collected_4_1_4	evidence_collected_4_1_4	1006	\N
6316	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_evidence_collected_4_1_1	fup_evidence_collected_4_1_1	1006	\N
6324	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_evidence_collected_4_1_2	fup_evidence_collected_4_1_2	1006	\N
6332	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_evidence_collected_4_1_3	fup_evidence_collected_4_1_3	1006	\N
6340	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_evidence_collected_4_1_4	fup_evidence_collected_4_1_4	1006	\N
6348	List of evidence(s) collected	\N	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_evidence_collected_4_1_5	fup_evidence_collected_4_1_5	1006	\N
6353		\N	fup_section_4/fup_section_4_1/fup_score_4_1	fup_score_4_1	1006	\N
6354	Section status	\N	fup_status	fup_status	1006	\N
6355	Status	\N	fup_status/fup_status_select	fup_status_select	1006	\N
6356	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1006	\N
6357	Validator comment	\N	fup_status/fup_comment	fup_comment	1006	\N
6422		\N	section_4/section_4_1/section_4_1_5/group_in9zq40_004	group_in9zq40_004	1007	\N
6367	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_1/evidence_4_1_1	evidence_4_1_1	1007	\N
6373	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_1/evidence_collected_4_1_1	evidence_collected_4_1_1	1007	\N
6374		\N	section_4/section_4_1/section_4_1_1/group_in9zq40	group_in9zq40	1007	\N
6379	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_2/evidence_4_1_2	evidence_4_1_2	1007	\N
6385	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_2/evidence_collected_4_1_2	evidence_collected_4_1_2	1007	\N
6386		\N	section_4/section_4_1/section_4_1_2/group_in9zq40_001	group_in9zq40_001	1007	\N
6391	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_3/evidence_4_1_3	evidence_4_1_3	1007	\N
6397	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_3/evidence_collected_4_1_3	evidence_collected_4_1_3	1007	\N
6398		\N	section_4/section_4_1/section_4_1_3/group_in9zq40_002	group_in9zq40_002	1007	\N
6403	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_4/evidence_4_1_4	evidence_4_1_4	1007	\N
6409	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_4/evidence_collected_4_1_4	evidence_collected_4_1_4	1007	\N
6410		\N	section_4/section_4_1/section_4_1_4/group_in9zq40_003	group_in9zq40_003	1007	\N
6415	Recommended evidence sources	\N	section_4/section_4_1/section_4_1_5/evidence_4_1_5	evidence_4_1_5	1007	\N
6421	List of evidence(s) collected	\N	section_4/section_4_1/section_4_1_5/evidence_collected_4_1_5	evidence_collected_4_1_5	1007	\N
6387	4.1.2. Green Curriculum and Training | Evidences	\N	section_4/section_4_1/section_4_1_2/group_in9zq40_001/Upload_evidences_001		1007	\N
6399	4.1.3. Green Culture | Evidences	\N	section_4/section_4_1/section_4_1_3/group_in9zq40_002/Upload_evidences_002		1007	\N
6411	4.1.4. Green Community | Evidences	\N	section_4/section_4_1/section_4_1_4/group_in9zq40_003/Upload_evidences_003		1007	\N
6376	4.1.2. Green Curriculum and Training		section_4/section_4_1/section_4_1_2	section_4_1_2	1007	\N
6430		\N	evidence_collected_3_1_1	evidence_collected_3_1_1	1008	\N
6432		\N	evidence_collected_3_1_2	evidence_collected_3_1_2	1008	\N
6434		\N	evidence_collected_3_1_3	evidence_collected_3_1_3	1008	\N
6436		\N	evidence_collected_3_1_4	evidence_collected_3_1_4	1008	\N
6438		\N	evidence_collected_3_1_5	evidence_collected_3_1_5	1008	\N
6440		\N	evidence_collected_3_2_1	evidence_collected_3_2_1	1008	\N
6442		\N	evidence_collected_3_2_2	evidence_collected_3_2_2	1008	\N
6444		\N	evidence_collected_3_2_3	evidence_collected_3_2_3	1008	\N
6446		\N	evidence_collected_3_2_4	evidence_collected_3_2_4	1008	\N
6448		\N	evidence_collected_3_2_5	evidence_collected_3_2_5	1008	\N
6454	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_evidence_collected_3_1_1	fup_evidence_collected_3_1_1	1008	\N
6455	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_Score_category_3_1_1	fup_Score_category_3_1_1	1008	\N
6456	Identified Capacity Building Requirements	\N	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements1_3_1_1	fup_capacity_building_requirements1_3_1_1	1008	\N
6462	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_evidence_collected_3_1_2	fup_evidence_collected_3_1_2	1008	\N
6463	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_Score_category_3_1_2	fup_Score_category_3_1_2	1008	\N
6470	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_evidence_collected_3_1_3	fup_evidence_collected_3_1_3	1008	\N
6471	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_Score_category_3_1_3	fup_Score_category_3_1_3	1008	\N
6478	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_evidence_collected_3_1_4	fup_evidence_collected_3_1_4	1008	\N
6479	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_Score_category_3_1_4	fup_Score_category_3_1_4	1008	\N
6534	Section status	\N	fup_status	fup_status	1008	\N
6424	File_name		section3_step1	section3_step1	1008	\N
6425	This note can be read out loud		banner	banner	1008	\N
6486	List of evidence(s) collected	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_evidence_collected_3_1_5	fup_evidence_collected_3_1_5	1008	\N
6487	Score category	\N	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_Score_category_3_1_5	fup_Score_category_3_1_5	1008	\N
6491		\N	fup_section_3/fup_section_3_1/fup_score_3_1	fup_score_3_1	1008	\N
6496	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_evidence_collected_3_2_1	fup_evidence_collected_3_2_1	1008	\N
6497	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_Score_category_3_2_1	fup_Score_category_3_2_1	1008	\N
6504	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_evidence_collected_3_2_2	fup_evidence_collected_3_2_2	1008	\N
6505	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_Score_category_3_2_2	fup_Score_category_3_2_2	1008	\N
6512	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_evidence_collected_3_2_3	fup_evidence_collected_3_2_3	1008	\N
6513	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_Score_category_3_2_3	fup_Score_category_3_2_3	1008	\N
6520	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_evidence_collected_3_2_4	fup_evidence_collected_3_2_4	1008	\N
6521	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_Score_category_3_2_4	fup_Score_category_3_2_4	1008	\N
6528	List of evidence(s) collected	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_evidence_collected_3_2_5	fup_evidence_collected_3_2_5	1008	\N
6529	Score category	\N	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_Score_category_3_2_5	fup_Score_category_3_2_5	1008	\N
6533		\N	fup_section_3/fup_section_3_2/fup_score_3_2	fup_score_3_2	1008	\N
6535	Status	\N	fup_status/fup_status_select	fup_status_select	1008	\N
6536	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1008	\N
6537	Validator comment	\N	fup_status/fup_comment	fup_comment	1008	\N
6547	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_1/evidence_3_1_1	evidence_3_1_1	1009	\N
6553	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_1/evidence_collected_3_1_1	evidence_collected_3_1_1	1009	\N
6554		\N	section_3/section_3_1/section_3_1_1/group_in9zq40	group_in9zq40	1009	\N
6559	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_2/evidence_3_1_2	evidence_3_1_2	1009	\N
6565	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_2/evidence_collected_3_1_2	evidence_collected_3_1_2	1009	\N
6566		\N	section_3/section_3_1/section_3_1_2/group_in9zq40_001	group_in9zq40_001	1009	\N
6571	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_3/evidence_3_1_3	evidence_3_1_3	1009	\N
6577	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_3/evidence_collected_3_1_3	evidence_collected_3_1_3	1009	\N
6578		\N	section_3/section_3_1/section_3_1_3/group_in9zq40_002	group_in9zq40_002	1009	\N
6583	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_4/evidence_3_1_4	evidence_3_1_4	1009	\N
6589	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_4/evidence_collected_3_1_4	evidence_collected_3_1_4	1009	\N
6590		\N	section_3/section_3_1/section_3_1_4/group_in9zq40_003	group_in9zq40_003	1009	\N
6567	3.1.2. Inclusive Leadership and Staff | Evidences	\N	section_3/section_3_1/section_3_1_2/group_in9zq40_001/Upload_evidences_001		1009	\N
6579	3.1.3 Design and delivery of inclusive training programmes | Evidences	\N	section_3/section_3_1/section_3_1_3/group_in9zq40_002/Upload_evidences_002		1009	\N
6591	3.1.4. Campus Accessibility | Evidences	\N	section_3/section_3_1/section_3_1_4/group_in9zq40_003/Upload_evidences_003		1009	\N
6538	This note can be read out loud		banner	banner	1009	\N
6595	Recommended evidence sources	\N	section_3/section_3_1/section_3_1_5/evidence_3_1_5	evidence_3_1_5	1009	\N
6601	List of evidence(s) collected	\N	section_3/section_3_1/section_3_1_5/evidence_collected_3_1_5	evidence_collected_3_1_5	1009	\N
6602		\N	section_3/section_3_1/section_3_1_5/group_in9zq40_004	group_in9zq40_004	1009	\N
6608	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_1/evidence_3_2_1	evidence_3_2_1	1009	\N
6614	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_1/evidence_collected_3_2_1	evidence_collected_3_2_1	1009	\N
6615		\N	section_3/section_3_2/section_3_2_1/group_in9zq40_005	group_in9zq40_005	1009	\N
6620	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_2/evidence_3_2_2	evidence_3_2_2	1009	\N
6626	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_2/evidence_collected_3_2_2	evidence_collected_3_2_2	1009	\N
6627		\N	section_3/section_3_2/section_3_2_2/group_in9zq40_006	group_in9zq40_006	1009	\N
6632	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_3/evidence_3_2_3	evidence_3_2_3	1009	\N
6638	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_3/evidence_collected_3_2_3	evidence_collected_3_2_3	1009	\N
6639		\N	section_3/section_3_2/section_3_2_3/group_in9zq40_007	group_in9zq40_007	1009	\N
6644	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_4/evidence_3_2_4	evidence_3_2_4	1009	\N
6616	3.2.1. Marketing of training opportunities | Evidences	\N	section_3/section_3_2/section_3_2_1/group_in9zq40_005/Upload_evidences_005		1009	\N
6640	3.2.3. Student Services and Pastoral Care | Evidences	\N	section_3/section_3_2/section_3_2_3/group_in9zq40_007/Upload_evidences_007		1009	\N
6597	Recommended stakeholders for consultation	Student support services, \nLearners	section_3/section_3_1/section_3_1_5/stakeholders_3_1_5	stakeholders_3_1_5	1009	\N
6650	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_4/evidence_collected_3_2_4	evidence_collected_3_2_4	1009	\N
6651		\N	section_3/section_3_2/section_3_2_4/group_in9zq40_008	group_in9zq40_008	1009	\N
6656	Recommended evidence sources	\N	section_3/section_3_2/section_3_2_5/evidence_3_2_5	evidence_3_2_5	1009	\N
6662	List of evidence(s) collected	\N	section_3/section_3_2/section_3_2_5/evidence_collected_3_2_5	evidence_collected_3_2_5	1009	\N
6663		\N	section_3/section_3_2/section_3_2_5/group_in9zq40_009	group_in9zq40_009	1009	\N
6671		\N	evidence_collected_2_1_1	evidence_collected_2_1_1	1010	\N
6673		\N	evidence_collected_2_1_2	evidence_collected_2_1_2	1010	\N
6675		\N	evidence_collected_2_1_3	evidence_collected_2_1_3	1010	\N
6677		\N	evidence_collected_2_1_4	evidence_collected_2_1_4	1010	\N
6679		\N	evidence_collected_2_1_5	evidence_collected_2_1_5	1010	\N
6681		\N	evidence_collected_2_2_1	evidence_collected_2_2_1	1010	\N
6683		\N	evidence_collected_2_2_2	evidence_collected_2_2_2	1010	\N
6685		\N	evidence_collected_2_2_3	evidence_collected_2_2_3	1010	\N
6687		\N	evidence_collected_2_2_4	evidence_collected_2_2_4	1010	\N
6689		\N	evidence_collected_2_2_5	evidence_collected_2_2_5	1010	\N
6695	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_evidence_collected_2_1_1	fup_evidence_collected_2_1_1	1010	\N
6696	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_Score_category_2_1_1	fup_Score_category_2_1_1	1010	\N
6703	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_evidence_collected_2_1_2	fup_evidence_collected_2_1_2	1010	\N
6704	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_Score_category_2_1_2	fup_Score_category_2_1_2	1010	\N
6707	Score	\N	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_2_2	fup_score_2_2_2	1010	\N
6711	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_evidence_collected_2_1_3	fup_evidence_collected_2_1_3	1010	\N
6712	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_Score_category_2_1_3	fup_Score_category_2_1_3	1010	\N
6664	3.2.5 Linking learners to wider initiatives and exchange programmes | Evidences	\N	section_3/section_3_2/section_3_2_5/group_in9zq40_009/Upload_evidences_009		1009	\N
6653	3.2.5 Linking learners to wider initiatives and exchange programmes		section_3/section_3_2/section_3_2_5	section_3_2_5	1009	\N
6719	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_evidence_collected_2_1_4	fup_evidence_collected_2_1_4	1010	\N
6720	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_Score_category_2_1_4	fup_Score_category_2_1_4	1010	\N
6727	List of evidence(s) collected	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_evidence_collected_2_1_5	fup_evidence_collected_2_1_5	1010	\N
6728	Score category	\N	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_Score_category_2_1_5	fup_Score_category_2_1_5	1010	\N
6732		\N	fup_section_2/fup_section_2_1/fup_score_2_1	fup_score_2_1	1010	\N
6737	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_evidence_collected_2_2_1	fup_evidence_collected_2_2_1	1010	\N
6738	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_Score_category_2_2_1	fup_Score_category_2_2_1	1010	\N
6745	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_evidence_collected_2_2_2	fup_evidence_collected_2_2_2	1010	\N
6746	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_Score_category_2_2_2	fup_Score_category_2_2_2	1010	\N
6749	Score	\N	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2_001	fup_score_2_2_2_001	1010	\N
6753	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_evidence_collected_2_2_3	fup_evidence_collected_2_2_3	1010	\N
6754	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_Score_category_2_2_3	fup_Score_category_2_2_3	1010	\N
6761	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_evidence_collected_2_2_4	fup_evidence_collected_2_2_4	1010	\N
6762	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_Score_category_2_2_4	fup_Score_category_2_2_4	1010	\N
6769	List of evidence(s) collected	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_evidence_collected_2_2_5	fup_evidence_collected_2_2_5	1010	\N
6770	Score category	\N	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_Score_category_2_2_5	fup_Score_category_2_2_5	1010	\N
6774		\N	fup_section_2/fup_section_2_2/fup_score_2_2	fup_score_2_2	1010	\N
6775	Section status	\N	fup_status	fup_status	1010	\N
6776	Status	\N	fup_status/fup_status_select	fup_status_select	1010	\N
6777	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1010	\N
6778	Validator comment	\N	fup_status/fup_comment	fup_comment	1010	\N
6788	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_1/evidence_2_1_1	evidence_2_1_1	1011	\N
6794	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_1/evidence_collected_2_1_1	evidence_collected_2_1_1	1011	\N
6795		\N	section_2/section_2_1/section_2_1_1/group_in9zq40	group_in9zq40	1011	\N
6800	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_2/evidence_2_1_2	evidence_2_1_2	1011	\N
6806	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_2/evidence_collected_2_1_2	evidence_collected_2_1_2	1011	\N
6807		\N	section_2/section_2_1/section_2_1_2/group_in9zq40_001	group_in9zq40_001	1011	\N
6812	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_3/evidence_2_1_3	evidence_2_1_3	1011	\N
6818	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_3/evidence_collected_2_1_3	evidence_collected_2_1_3	1011	\N
6819		\N	section_2/section_2_1/section_2_1_3/group_in9zq40_002	group_in9zq40_002	1011	\N
6763	Identified Capacity Building Requirements		fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	fup_capacity_building_requirements_2_2_4	1010	\N
6781	Hidden TodoID		_todoId	_todoId	1011	\N
6824	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_4/evidence_2_1_4	evidence_2_1_4	1011	\N
6830	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_4/evidence_collected_2_1_4	evidence_collected_2_1_4	1011	\N
6831		\N	section_2/section_2_1/section_2_1_4/group_in9zq40_003	group_in9zq40_003	1011	\N
6836	Recommended evidence sources	\N	section_2/section_2_1/section_2_1_5/evidence_2_1_5	evidence_2_1_5	1011	\N
6842	List of evidence(s) collected	\N	section_2/section_2_1/section_2_1_5/evidence_collected_2_1_5	evidence_collected_2_1_5	1011	\N
6843		\N	section_2/section_2_1/section_2_1_5/group_in9zq40_004	group_in9zq40_004	1011	\N
6849	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_1/evidence_2_2_1	evidence_2_2_1	1011	\N
6855	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_1/evidence_collected_2_2_1	evidence_collected_2_2_1	1011	\N
6856		\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005	group_in9zq40_005	1011	\N
6861	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_2/evidence_2_2_2	evidence_2_2_2	1011	\N
6867	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_2/evidence_collected_2_2_2	evidence_collected_2_2_2	1011	\N
6868		\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006	group_in9zq40_006	1011	\N
6873	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_3/evidence_2_2_3	evidence_2_2_3	1011	\N
6832	2.1.4. Mission, vision and goals aligned with employer needs | Evidences	\N	section_2/section_2_1/section_2_1_4/group_in9zq40_003/Upload_evidences_003		1011	\N
6857	2.2.1. Procedures for training programme development and approval | Evidences	\N	section_2/section_2_2/section_2_2_1/group_in9zq40_005/Upload_evidences_005		1011	\N
6869	2.2.2. Procedures for awarding credit and assessing learning | Evidences	\N	section_2/section_2_2/section_2_2_2/group_in9zq40_006/Upload_evidences_006		1011	\N
6821	2.1.4. Mission, vision and goals aligned with employer needs		section_2/section_2_1/section_2_1_4	section_2_1_4	1011	\N
6879	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_3/evidence_collected_2_2_3	evidence_collected_2_2_3	1011	\N
6880		\N	section_2/section_2_2/section_2_2_3/group_in9zq40_007	group_in9zq40_007	1011	\N
6885	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_4/evidence_2_2_4	evidence_2_2_4	1011	\N
6891	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_4/evidence_collected_2_2_4	evidence_collected_2_2_4	1011	\N
6892		\N	section_2/section_2_2/section_2_2_4/group_in9zq40_008	group_in9zq40_008	1011	\N
6897	Recommended evidence sources	\N	section_2/section_2_2/section_2_2_5/evidence_2_2_5	evidence_2_2_5	1011	\N
6903	List of evidence(s) collected	\N	section_2/section_2_2/section_2_2_5/evidence_collected_2_2_5	evidence_collected_2_2_5	1011	\N
6904		\N	section_2/section_2_2/section_2_2_5/group_in9zq40_009	group_in9zq40_009	1011	\N
6912		\N	evidence_collected_1_1_1	evidence_collected_1_1_1	1003	\N
6914		\N	evidence_collected_1_1_2	evidence_collected_1_1_2	1003	\N
6916		\N	evidence_collected_1_1_3	evidence_collected_1_1_3	1003	\N
6918		\N	evidence_collected_1_1_4	evidence_collected_1_1_4	1003	\N
6920		\N	evidence_collected_1_1_5	evidence_collected_1_1_5	1003	\N
6922		\N	evidence_collected_1_2_1	evidence_collected_1_2_1	1003	\N
6924		\N	evidence_collected_1_2_2	evidence_collected_1_2_2	1003	\N
6926		\N	evidence_collected_1_2_3	evidence_collected_1_2_3	1003	\N
6928		\N	evidence_collected_1_2_4	evidence_collected_1_2_4	1003	\N
6930		\N	evidence_collected_1_2_5	evidence_collected_1_2_5	1003	\N
6932		\N	evidence_collected_1_3_1	evidence_collected_1_3_1	1003	\N
6934		\N	evidence_collected_1_3_2	evidence_collected_1_3_2	1003	\N
6936		\N	evidence_collected_1_3_3	evidence_collected_1_3_3	1003	\N
6938		\N	evidence_collected_1_3_4	evidence_collected_1_3_4	1003	\N
6940		\N	evidence_collected_1_3_5	evidence_collected_1_3_5	1003	\N
6893	2.2.4. Implementation of policies/ procedures related to the management of training programmes | Evidences	\N	section_2/section_2_2/section_2_2_4/group_in9zq40_008/Upload_evidences_008		1011	\N
6905	2.2.5. Entry Requirement policy | Evidences	\N	section_2/section_2_2/section_2_2_5/group_in9zq40_009/Upload_evidences_009		1011	\N
6906	File_name		section1_step1	section1_step1	1003	\N
6909	Hidden TodoID		_todoId	_todoId	1003	\N
6946	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_collected_1_1_1	fup_evidence_collected_1_1_1	1003	\N
6947	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_Score_category_1_1_1	fup_Score_category_1_1_1	1003	\N
6954	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_evidence_collected_1_1_2	fup_evidence_collected_1_1_2	1003	\N
6955	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_Score_category_1_1_2	fup_Score_category_1_1_2	1003	\N
6962	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_evidence_collected_1_1_3	fup_evidence_collected_1_1_3	1003	\N
6963	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_Score_category_1_1_3	fup_Score_category_1_1_3	1003	\N
6970	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_evidence_collected_1_1_4	fup_evidence_collected_1_1_4	1003	\N
6971	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_Score_category_1_1_4	fup_Score_category_1_1_4	1003	\N
6978	List of evidence(s) collected	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_evidence_collected_1_1_5	fup_evidence_collected_1_1_5	1003	\N
6979	Score category	\N	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_Score_category_1_1_5	fup_Score_category_1_1_5	1003	\N
6983		\N	fup_section_1/fup_section_1_1/fup_score_1_1	fup_score_1_1	1003	\N
6988	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_evidence_collected_1_2_1	fup_evidence_collected_1_2_1	1003	\N
6989	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_Score_category_1_2_1	fup_Score_category_1_2_1	1003	\N
6996	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_evidence_collected_1_2_2	fup_evidence_collected_1_2_2	1003	\N
6997	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_Score_category_1_2_2	fup_Score_category_1_2_2	1003	\N
7004	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_evidence_collected_1_2_3	fup_evidence_collected_1_2_3	1003	\N
7005	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_Score_category_1_2_3	fup_Score_category_1_2_3	1003	\N
7012	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_evidence_collected_1_2_4	fup_evidence_collected_1_2_4	1003	\N
7013	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_Score_category_1_2_4	fup_Score_category_1_2_4	1003	\N
7020	List of evidence(s) collected	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_evidence_collected_1_2_5	fup_evidence_collected_1_2_5	1003	\N
7021	Score category	\N	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_Score_category_1_2_5	fup_Score_category_1_2_5	1003	\N
7025		\N	fup_section_1/fup_section_1_2/calculation	calculation	1003	\N
7030	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_evidence_collected_1_3_1	fup_evidence_collected_1_3_1	1003	\N
7031	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_Score_category_1_3_1	fup_Score_category_1_3_1	1003	\N
7038	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_evidence_collected_1_3_2	fup_evidence_collected_1_3_2	1003	\N
7039	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_Score_category_1_3_2	fup_Score_category_1_3_2	1003	\N
7046	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_evidence_collected_1_3_3	fup_evidence_collected_1_3_3	1003	\N
7047	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_Score_category_1_3_3	fup_Score_category_1_3_3	1003	\N
7054	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_evidence_collected_1_3_4	fup_evidence_collected_1_3_4	1003	\N
7055	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_Score_category_1_3_4	fup_Score_category_1_3_4	1003	\N
7062	List of evidence(s) collected	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_evidence_collected_1_3_5	fup_evidence_collected_1_3_5	1003	\N
7063	Score category	\N	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_Score_category_1_3_5	fup_Score_category_1_3_5	1003	\N
7067		\N	fup_section_1/fup_section_1_3/fup_score_1_3	fup_score_1_3	1003	\N
7068	Section status	\N	fup_status	fup_status	1003	\N
7069	Status	\N	fup_status/fup_status_select	fup_status_select	1003	\N
7070	Validation status	\N	fup_status/fup_validation_status	fup_validation_status	1003	\N
7071	Validator comment	\N	fup_status/fup_comment	fup_comment	1003	\N
7072	This note can be read out loud		banner	banner	1001	\N
7073	Hidden Locator ID		_locatorId	_locatorId	1001	\N
7074	Hidden TodoID		_todoId	_todoId	1001	\N
7102	1.1.3. Institutional leadership capacity to engage with industry		section_1/section_1_1/section_1_1_3	section_1_1_3	1001	\N
7165	How many partnerships?		group/group_jk5ka38_006/Partnerships	Partnerships	1012	\N
8601	File_name	\N	section5_step3	section5_step3	1004	\N
8602		\N	val_capacity_building_requirements_5_1_1	val_capacity_building_requirements_5_1_1	1004	\N
7455	2.2.		group_ug9qu88/group_gz9xr49	group_gz9xr49	1014	\N
9252	This note can be read out loud	\N	banner	banner	9151	\N
8603		\N	val_capacity_building_requirements_5_1_2	val_capacity_building_requirements_5_1_2	1004	\N
9251	File_name	\N	section1_step1	section1_step1	9151	\N
7690	Purpose		group_ap9jt05	group_ap9jt05	1015	\N
7700	Principles of Use		group_db54o49	group_db54o49	1015	\N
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
7789	Score category		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_Score_category_1_1_1	fup_Score_category_1_1_1	1016	\N
7931	Identified Capacity Building Requirements	\N	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirem	fup_capacity_building_requirem	1004	\N
8101	Identified Capacity Building Requirements		fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	fup_capacity_building_requirements_5_1_1	1004	\N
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
9375	This note can be read out loud		banner	banner	9152	\N
9376	Hidden Locator ID		_locatorId	_locatorId	9152	\N
9377	Hidden TodoID		_todoId	_todoId	9152	\N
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
9392	2.1.1 Management of Training Resources | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_1/group_in9zq40/Upload_evidences	Upload_evidences	9152	\N
5919	5.1.1. Infrastructure capacity to accommodate new programmes and learners | Evidences	\N	section_5/section_5_1/section_5_1_1/group_in9zq40/Upload_evidences		1005	\N
5932	5.1.2. Providing an attractive learning and training environment | Evidences	\N	section_5/section_5_1/section_5_1_2/group_in9zq40_001/Upload_evidences_001		1005	\N
5945	5.1.3. Ensuring a safe training environment | Evidences	\N	section_5/section_5_1/section_5_1_3/group_in9zq40_002/Upload_evidences_002		1005	\N
5958	5.1.4 Maintenance planning | Evidences	\N	section_5/section_5_1/section_5_1_4/group_in9zq40_003/Upload_evidences_003		1005	\N
10201	Score category?		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	fup_score_category_1_1_1	1003	\N
10202	Score category?		fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	fup_score_category_1_1_2	1003	\N
10203	Score category?		fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	fup_score_category_1_1_3	1003	\N
10204	Score category?		fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	fup_score_category_1_1_4	1003	\N
10205	Score category?		fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	fup_score_category_1_1_5	1003	\N
10206			fup_section_1/fup_section_1_1/total_score	total_score	1003	\N
10207	Score category?		fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	fup_score_category_1_2_1	1003	\N
10208	Score category?		fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	fup_score_category_1_2_2	1003	\N
10212			fup_section_1/fup_section_1_2/total_score	total_score	1003	\N
10279		\N	fup_section_1/fup_section_1_2/total_score_001	total_score_001	1003	\N
10280		\N	fup_section_1/fup_section_1_3/total_score_002	total_score_002	1003	\N
10651		\N	fup_section_1/fup_section_1_1/total_score_001_001	total_score_001_001	1003	\N
10951	hidden	\N	data_collection	data_collection	1002	\N
10222	1.1.1. Established employer network | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_1/evidence_group_1_1_1/evidence_upload_1_1_1	evidence_upload_1_1_1	1002	\N
10226	1.1.2. Employers embedded in VET institution planning and governance | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_2/evidence_group_1_1_2/evidence_upload_1_1_2	evidence_upload_1_1_2	1002	\N
10230	1.1.3. Institutional leadership capacity to engage with industry | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_3/evidence_group_1_1_3/evidence_upload_1_1_3	evidence_upload_1_1_3	1002	\N
10234	1.1.4. Industry engagement in TVET Processes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_4/evidence_group_1_1_4/evidence_upload_1_1_4	evidence_upload_1_1_4	1002	\N
10238	1.1.5. Strategic planning aligned with industry needs and skills demand | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_5/evidence_group_1_1_5/evidence_upload_1_1_5	evidence_upload_1_1_5	1002	\N
10242	1.2.1. Programme offer aligned with industry demand | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_2/section_1_2_1/evidence_group_1_2_1/evidence_upload_1_2_1	evidence_upload_1_2_1	1002	\N
10248			section_1/section_1_2/section_1_2_3/evidence_group_1_2_3	evidence_group_1_2_3	1002	\N
10993	* Hidden Form Type variable		form_type	form_type	1009	\N
10270	1.3.3. Mentorship | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_3/section_1_3_3/evidence_group_1_3_3/evidence_upload_1_3_3	evidence_upload_1_3_3	1002	\N
10274	1.3.4. Employability (soft) Skills | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_3/section_1_3_4/evidence_group_1_3_4/evidence_upload_1_3_4	evidence_upload_1_3_4	1002	\N
10278	1.3.5. Business start-up support | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_3/section_1_3_5/evidence_group_1_3_5/evidence_upload_1_3_5	evidence_upload_1_3_5	1002	\N
10952	* Hidden Form Type variable		form_type	form_type	1002	\N
10953	Recommended evidence sources	Learning resource plan\nEvidence of procurement of new resources\nWell equipped classrooms\nInstructors confidently using new equipment	section_2/section_2_1/section_2_1_1/recommended_evidence_2_1_1	recommended_evidence_2_1_1	1011	\N
10954			section_2/section_2_1/section_2_1_1/evidence_group_2_1_1	evidence_group_2_1_1	1011	\N
10955	Evidence name		section_2/section_2_1/section_2_1_1/evidence_group_2_1_1/evidence_name_2_1_1	evidence_name_2_1_1	1011	\N
10956	2.1.1 Management of Training Resources | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_1/evidence_group_2_1_1/evidence_upload_2_1_1	evidence_upload_2_1_1	1011	\N
10958			section_2/section_2_1/section_2_1_2/evidence_group_2_1_2	evidence_group_2_1_2	1011	\N
10959	Evidence name		section_2/section_2_1/section_2_1_2/evidence_group_2_1_2/evidence_name_2_1_2	evidence_name_2_1_2	1011	\N
10995	Recommended evidence sources	Written GESI policy/strategy and inclusion practices\nExamples of community engagement to promote programmes to underserved groups\nUse of metrics to ensure minimum representation of target groups in staff and learners\nCourse fees and concessions used to promote GESI outcomes\nExamples of GESI focused resources and models (including digital and e- accessibility)\nExamples of outreach targeting women, PwD, and underserved groups	section_3/section_3_1/section_3_1_1/recommended_evidence_3_1_1	recommended_evidence_3_1_1	1009	\N
10996			section_3/section_3_1/section_3_1_1/evidence_group_3_1_1	evidence_group_3_1_1	1009	\N
10997	Evidence name		section_3/section_3_1/section_3_1_1/evidence_group_3_1_1/evidence_name_3_1_1	evidence_name_3_1_1	1009	\N
10999	Recommended evidence sources	Underserved group membership of institutional leadership and governance teams\nEvidence of GESI metrics monitoring\nFemale Faculty (Dis: Mid/Senior levels)\nExamples of leadership staff accessibility and inclusion capacity building	section_3/section_3_1/section_3_1_2/recommended_evidence_3_1_2	recommended_evidence_3_1_2	1009	\N
11000			section_3/section_3_1/section_3_1_2/evidence_group_3_1_2	evidence_group_3_1_2	1009	\N
11001	Evidence name		section_3/section_3_1/section_3_1_2/evidence_group_3_1_2/evidence_name_3_1_2	evidence_name_3_1_2	1009	\N
11004			section_3/section_3_1/section_3_1_3/evidence_group_3_1_3	evidence_group_3_1_3	1009	\N
11005	Evidence name		section_3/section_3_1/section_3_1_3/evidence_group_3_1_3/evidence_name_3_1_3	evidence_name_3_1_3	1009	\N
11008			section_3/section_3_1/section_3_1_4/evidence_group_3_1_4	evidence_group_3_1_4	1009	\N
11056	* Hidden Form Type variable		form_type	form_type	1005	\N
11057	Recommended evidence sources	Infrastructure strategy/plan\nEvidence of a modern campus environment with well equipped learning spaces and resources to support learner success and enrolment	section_5/section_5_1/section_5_1_1/recommended_evidence_5_1_1	recommended_evidence_5_1_1	1005	\N
11058			section_5/section_5_1/section_5_1_1/evidence_group_5_1_1	evidence_group_5_1_1	1005	\N
11059	Evidence name		section_5/section_5_1/section_5_1_1/evidence_group_5_1_1/evidence_name_5_1_1	evidence_name_5_1_1	1005	\N
11060	5.1.1. Infrastructure capacity to accommodate new programmes and learners | Evidences	Click the '+' to upload more than one evidence for this criteria	section_5/section_5_1/section_5_1_1/evidence_group_5_1_1/evidence_upload_5_1_1	evidence_upload_5_1_1	1005	\N
7075	Hidden User application		_appUser	_appUser	1001	\N
7076	Section 1: Relevance		section_1	section_1	1001	\N
7077	1.1. Employer engagement in institutional governance and leadership		section_1/section_1_1	section_1_1	1001	\N
7078	1.1.1. Established employer network - v3.0		section_1/section_1_1/section_1_1_1	section_1_1_1	1001	\N
7079	Objective	Established employer and stakeholder partnership network, including through membership of Industry Advisory Boards. 2.0	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1001	\N
7080	Review Questions	Does the institution have an employer database? Does the institution hold regular employer forums to discuss local skills demand and gaps, work-based learning (WBL) opportunities/activities?  Are there members of staff with designated roles and responsibilities for stakeholder and employer engagement activities? Does the institution have formal partnership agreements with employers ?	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1001	\N
7081	Recommended evidence sources	Established employer and stakeholder partnership network, Membership of Industry Advisory Board(s), Formal partnerships with private sector stakeholders and employers	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1001	\N
7082	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1001	\N
7083	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1001	\N
7084	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1001	\N
7085	Stakeholder responses		section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1001	\N
7086	Evidence available?		section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1001	\N
7087	List of evidence(s) collected		section_1/section_1_1/section_1_1_1/evidence_collected_1_1_1	evidence_collected_1_1_1	1001	\N
7088			section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1001	\N
7089	1.1.1. Established employer network - v3.0 | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_1/group_in9zq40/Upload_evidences	Upload_evidences	1001	\N
7090	1.1.2. Employers embedded in VET institution planning and governance		section_1/section_1_1/section_1_1_2	section_1_1_2	1001	\N
7091	Objective	Employer and stakeholder representatives are embedded in institutional governance forums and public private partnerships.	section_1/section_1_1/section_1_1_2/objective_1_1_2	objective_1_1_2	1001	\N
7092	Review Questions	Are there employer/industry representatives members in institution governance committees (Board etc)? Do employers/industry representatives have a formal and defined roles and responsibilities on governance committees? Are VET institution planning decisions made in consultation with employers?	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1001	\N
7093	Recommended evidence sources	Institution governance forum membership includes employers, Examples of employers contributing to institutional planning and governance, Defined governance roles and responsibilities	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1001	\N
7094	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers, Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1001	\N
7095	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1001	\N
7096	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1001	\N
7097	Stakeholder responses		section_1/section_1_1/section_1_1_2/answers_1_1_2	answers_1_1_2	1001	\N
7098	Evidence available?		section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	evidence_available_1_1_2	1001	\N
7099	List of evidence(s) collected		section_1/section_1_1/section_1_1_2/evidence_collected_1_1_2	evidence_collected_1_1_2	1001	\N
7100			section_1/section_1_1/section_1_1_2/group_in9zq40_001	group_in9zq40_001	1001	\N
7101	1.1.2. Employers embedded in VET institution planning and governance | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_2/group_in9zq40_001/Upload_evidences_001	Upload_evidences_001	1001	\N
7103	Objective	Leadership has an up-to-date understanding of industry practice that allows them to develop training that reflects skills demands and gaps.	section_1/section_1_1/section_1_1_3/objective_1_1_3	objective_1_1_3	1001	\N
7104	Review Questions	Do Institutional leaders have an up to date understanding of local, and national, employer skills demand and industry practices?   How do institutional leaders keep their technical understanding and skills up to date? Do leaders have regular formal and informal meetings with employers and industry representatives?	section_1/section_1_1/section_1_1_3/review_questions_1_1_3	review_questions_1_1_3	1001	\N
7105	Recommended evidence sources	Leaders demonstrate an up to date understanding of skills demand and industry practices, Leaders regularly have meetings with employers and industry representatives	section_1/section_1_1/section_1_1_3/evidence_1_1_3	evidence_1_1_3	1001	\N
7106	Quantifiable data	Number of meetings (per month) scheduled between institution leaders and employers, Percentage of leadership team who have an up to date understanding of industry practice	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_3	quantifiable_data_1_1_3	1001	\N
7107	Recommended stakeholders for consultation	IInstitution leadership team	section_1/section_1_1/section_1_1_3/stakeholders_1_1_3	stakeholders_1_1_3	1001	\N
7108	Recommended Documentation	IInstitution leaders' CVs	section_1/section_1_1/section_1_1_3/documentation_1_1_3	documentation_1_1_3	1001	\N
7109	Stakeholder answers		section_1/section_1_1/section_1_1_3/answers_1_1_3	answers_1_1_3	1001	\N
7110	Evidence available?		section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	evidence_available_1_1_3	1001	\N
7111	List of evidence(s) collected		section_1/section_1_1/section_1_1_3/evidence_collected_1_1_3	evidence_collected_1_1_3	1001	\N
7112			section_1/section_1_1/section_1_1_3/group_in9zq40_002	group_in9zq40_002	1001	\N
7113	1.1.3. Institutional leadership capacity to engage with industry | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_3/group_in9zq40_002/Upload_evidences_002	Upload_evidences_002	1001	\N
6539	Hidden Locator ID		_locatorId	_locatorId	1009	\N
6540	Hidden TodoID		_todoId	_todoId	1009	\N
6541	Hidden User application		_appUser	_appUser	1009	\N
6542	Section 3: Access and Inclusion		section_3	section_3	1009	\N
6543	3.1. Promoting Access and Inclusion		section_3/section_3_1	section_3_1	1009	\N
6544	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI)		section_3/section_3_1/section_3_1_1	section_3_1_1	1009	\N
6545	Objective	Commitment to embedding a strategic approach embedding GESI values and positive outcomes	section_3/section_3_1/section_3_1_1/objective_3_1_1	objective_3_1_1	1009	\N
6546	Review Questions	Is there an official GESI strategy/approach adopted by the institution?\nDoes the GESI strategy include support for women, PwD, and underserved groups?\nHow did you establish your GESI strategy/approach? Is there a designated budget for GESI activities?\nIs the GESI strategy incorporated into the different functions of the institution? (enrolment, outreach, scholarships, infrastructure, career guidance)\nWhat are the metrics and practices used to monitor the implementation and outcomes of the GESI strategy?	section_3/section_3_1/section_3_1_1/review_questions_3_1_1	review_questions_3_1_1	1009	\N
6634	Recommended stakeholders for consultation	Student support services staff,  \nLearners,	section_3/section_3_2/section_3_2_3/stakeholders_3_2_3	stakeholders_3_2_3	1009	\N
6548	Quantifiable data	Percentage of enrolled learners from underserved groups\nPercentage of staff who are from underserved groups \nPercentage of institution leaders and board members who are from underserved groups\nNumber of youth-led public awareness campaigns\nNumber of faculty-led awareness campaigns	section_3/section_3_1/section_3_1_1/quantifiable_data_3_1_1	quantifiable_data_3_1_1	1009	\N
6549	Recommended stakeholders for consultation	Institution leadership team, \nLearners from underserved groups,\nCommunity representatives, \nStudent support services,	section_3/section_3_1/section_3_1_1/stakeholders_3_1_1	stakeholders_3_1_1	1009	\N
6550	Recommended Documentation	Enrolment data on underserved groups \nEvidence of quotas to promote GESI enrolment\nGESI Strategy and/or Inclusion Policy	section_3/section_3_1/section_3_1_1/documentation_3_1_1	documentation_3_1_1	1009	\N
6551	Stakeholder responses	Examples of GESI focused resources and models (including digital and e-accessibility)	section_3/section_3_1/section_3_1_1/answers_3_1_1	answers_3_1_1	1009	\N
6552	Evidence available?	Records of instructor training to use new equipment	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	evidence_available_3_1_1	1009	\N
6556	3.1.2. Inclusive Leadership and Staff		section_3/section_3_1/section_3_1_2	section_3_1_2	1009	\N
6557	Objective	Leadership and staff include representative membership from underserved groups	section_3/section_3_1/section_3_1_2/objective_3_1_2	objective_3_1_2	1009	\N
6558	Review Questions	Does the leadership team and governance bodies currently include representatives from underserved groups?\nDoes the institution have policies or initiatives in place to ensure the inclusion of underserved groups in the leadership team?\nDoes the institution recruit inclusive teaching and administrative teams?\nAre instructors and other staff provided with CPD to promote their capacity to effectively engage with learners from disadvantaged groups?	section_3/section_3_1/section_3_1_2/review_questions_3_1_2	review_questions_3_1_2	1009	\N
6560	Quantifiable data	Percentage of leadership and  governance team members who are from underserved groups\nPercentage of staff (faculty and administration) who are from underserved groups\nPercentage of staff who have received CPD in working with learners from underserved groups	section_3/section_3_1/section_3_1_2/quantifiable_data_3_1_2	quantifiable_data_3_1_2	1009	\N
6561	Recommended stakeholders for consultation	Institutional leadership team, \nCommunity representatives, \nBoard members, \nHR staff	section_3/section_3_1/section_3_1_2/stakeholders_3_1_2	stakeholders_3_1_2	1009	\N
6562	Recommended Documentation	Records of leadership and governance membership,\nStaff profiles and CPD records	section_3/section_3_1/section_3_1_2/documentation_3_1_2	documentation_3_1_2	1009	\N
6563	Stakeholder responses	Female Faculty (Dis: Mid/Senior levels)	section_3/section_3_1/section_3_1_2/answers_3_1_2	answers_3_1_2	1009	\N
6564	Evidence available?		section_3/section_3_1/section_3_1_2/evidence_available_3_1_2	evidence_available_3_1_2	1009	\N
6568	3.1.3 Design and delivery of inclusive training programmes		section_3/section_3_1/section_3_1_3	section_3_1_3	1009	\N
6569	Objective	Programmes that support GESI enrolments and positive outcomes	section_3/section_3_1/section_3_1_3/objective_3_1_3	objective_3_1_3	1009	\N
6570	Review Questions	Are programmes (including GESI focused courses) developed to promote positive GESI enrolment and outcomes Are underserved learners and representatives consulted on programme development and delivery? \nAre there specific orientation and enrolment processes that support positive GESI outcomes? \nDoes the institution utilise ICT resources to promote positive GESI outcomes through introducing e-accessibility?	section_3/section_3_1/section_3_1_3/review_questions_3_1_3	review_questions_3_1_3	1009	\N
6572	Quantifiable data	Number of programmes that have been developed for GESI learners?\nAvailability of GESI supportive resources, including ICT?	section_3/section_3_1/section_3_1_3/quantifiable_data_3_1_3	quantifiable_data_3_1_3	1009	\N
6573	Recommended stakeholders for consultation	Learners from underserved groups\nCommunity representatives,\nProgramme Managers	section_3/section_3_1/section_3_1_3/stakeholders_3_1_3	stakeholders_3_1_3	1009	\N
6574	Recommended Documentation	List of courses developed with a focus on GESI outcomes	section_3/section_3_1/section_3_1_3/documentation_3_1_3	documentation_3_1_3	1009	\N
6575	Stakeholder answers		section_3/section_3_1/section_3_1_3/answers_3_1_3	answers_3_1_3	1009	\N
6576	Evidence available?		section_3/section_3_1/section_3_1_3/evidence_available_3_1_3	evidence_available_3_1_3	1009	\N
6580	3.1.4. Campus Accessibility		section_3/section_3_1/section_3_1_4	section_3_1_4	1009	\N
6581	Objective	Ensuring campus infrastructure that promotes access and inclusive training spaces	section_3/section_3_1/section_3_1_4/objective_3_1_4	objective_3_1_4	1009	\N
6582	Review Questions	Are campus facilities (workshops, classrooms, toilets etc.) accessible? \nDo facilities provide comfortable and safe spaces for all groups? Is campus accessibility regularly monitored and updated?	section_3/section_3_1/section_3_1_4/review_questions_3_1_4	review_questions_3_1_4	1009	\N
6584	Quantifiable data	Percentage retention of learners from underserved groups \nPercentage of classrooms/workshops/facilities that are accessible for all learners\nNumber of classrooms/workshops that have been upgraded for enhanced accessibility in the last 12 months	section_3/section_3_1/section_3_1_4/quantifiable_data_3_1_4	quantifiable_data_3_1_4	1009	\N
6585	Recommended stakeholders for consultation	Community representatives, \nFacilities manager, \nLearners	section_3/section_3_1/section_3_1_4/stakeholders_3_1_4	stakeholders_3_1_4	1009	\N
6586	Recommended Documentation	List of accessible workshops and classrooms \nList of GESI supportive facilities	section_3/section_3_1/section_3_1_4/documentation_3_1_4	documentation_3_1_4	1009	\N
6587	Stakeholder answers	CPD records	section_3/section_3_1/section_3_1_4/answers_3_1_4	answers_3_1_4	1009	\N
6588	Evidence available?	Records of training observations and quality audits	section_3/section_3_1/section_3_1_4/evidence_available_3_1_4	evidence_available_3_1_4	1009	\N
6592	3.1.5. Learner Voice		section_3/section_3_1/section_3_1_5	section_3_1_5	1009	\N
6593	Objective	Learners have the opportunity to feedback on their study/training experience, including through a defined appeals procedure, course feedback forms, and student governance.	section_3/section_3_1/section_3_1_5/objective_3_1_5	objective_3_1_5	1009	\N
6633	Quantifiable data	Percentage of learners who receive student support during their programmes \nRatio of student support staff to learners\nNumber of student support staff	section_3/section_3_2/section_3_2_3/quantifiable_data_3_2_3	quantifiable_data_3_2_3	1009	\N
6594	Review Questions	Are there regular and various opportunities for learner feedback? Do learners contribute to governance forums and planning activities? \nAre learners provided with opportunities to contribute to 'youth roundtables' through regional, national and international forums? Are there learner feedback records and aligned action plans?	section_3/section_3_1/section_3_1_5/review_questions_3_1_5	review_questions_3_1_5	1009	\N
6596	Quantifiable data	Quantity of feedback opportunities embedded into training programmes calendars \nNumber of student representatives on governance forums and planning groups	section_3/section_3_1/section_3_1_5/quantifiable_data_3_1_5	quantifiable_data_3_1_5	1009	\N
6598	Recommended Documentation	Student feedback records	section_3/section_3_1/section_3_1_5/documentation_3_1_5	documentation_3_1_5	1009	\N
6599	Stakeholder answers		section_3/section_3_1/section_3_1_5/answers_3_1_5	answers_3_1_5	1009	\N
6600	Evidence available?		section_3/section_3_1/section_3_1_5/evidence_available_3_1_5	evidence_available_3_1_5	1009	\N
6604	3.2. Marketing and Student Support		section_3/section_3_2	section_3_2	1009	\N
6605	3.2.1. Marketing of training opportunities		section_3/section_3_2/section_3_2_1	section_3_2_1	1009	\N
6606	Objective	Marketing strategy that facilitates the inclusive recruitment of a good number of trainees onto programmes aligned with their professional ambitions	section_3/section_3_2/section_3_2_1/objective_3_2_1	objective_3_2_1	1009	\N
6607	Review Questions	Is there a marketing strategy and supporting materials?\nIs there a monthly media plan to ensure implementation of the strategy?\nDo you have a social media planner?\nIs there a specific approach for public relations and networking?\nDoes the institution use a variety of marketing activities?\nIs social media used to promote courses, including through a website? \nDoes the institution engage stakeholders in their events?\nAre there reports to evaluate the media and outreach plans?\nHow often do you execute awareness/advocacy campaigns?\nDoes the institution make efforts to build and improve the outreach capacities for their focal points?\nIs there annual budget for communications?\nDoes the institution follow-up with graduates for communications purposes?\nDoes the institution carry-out market research or any other evaluation methods to identify the interest of its target audience?\nAre there specific measures to make the communications and outreach materials inclusive?\nIs there a consistent use of the institution’s branding throughout the promotional materials?\nDoes the institution rely mainly on inhouse or external production of materials?\nDoes the institution have specialized and designated staff for the communications and outreach.\nDoes the institution visit local schools to promote TVET sector interest and enrolments?	section_3/section_3_2/section_3_2_1/review_questions_3_2_1	review_questions_3_2_1	1009	\N
6609	Quantifiable data	Number of potential learners reached by marketing activities, including through social media 'hits'\nEnrolment trends over the last five years\nNumber of communication events conducted in the last 12 months including youth-led and faculty-led public awareness campaigns\nNumber of learners from underserved groups who are reached through marketing activities?\nNumber of school visits conducted in the last 12 months	section_3/section_3_2/section_3_2_1/quantifiable_data_3_2_1	quantifiable_data_3_2_1	1009	\N
6610	Recommended stakeholders for consultation	Marketing staff,\nLearners,\nInstructors	section_3/section_3_2/section_3_2_1/stakeholders_3_2_1	stakeholders_3_2_1	1009	\N
6611	Recommended Documentation	Institution marketing strategy\nExamples of marketing materials (including social media and website)	section_3/section_3_2/section_3_2_1/documentation_3_2_1	documentation_3_2_1	1009	\N
6612	Stakeholder answers		section_3/section_3_2/section_3_2_1/answers_3_2_1	answers_3_2_1	1009	\N
6613	Evidence available?	List of accredited programmes	section_3/section_3_2/section_3_2_1/evidence_available_3_2_1	evidence_available_3_2_1	1009	\N
6617	3.2.2. Scholarship management to promote access and inclusion		section_3/section_3_2/section_3_2_2	section_3_2_2	1009	\N
6618	Objective	Scholarship strategy that promotes inclusive and successful training and employment outcomes for learners from underserved groups	section_3/section_3_2/section_3_2_2/objective_3_2_2	objective_3_2_2	1009	\N
6619	Review Questions	Is there a scholarship strategy with determined clear criteria that targeted learner from marginalized area, females, and people with disabilities?\nAre scholarship strategies developed in collaboration with stakeholders, including employers, community representatives, and youth?\nAre there scholarships offered by institutions exclusively targeting females, people with disabilities, and marginalized student for the purpose of promoting inclusive enrolment?\nIs there a clear scholarship management and implementation plan?\nWhat are the metrics used by the institution to review and update the scholarship management plan? How often is the scholarship strategy updated?	section_3/section_3_2/section_3_2_2/review_questions_3_2_2	review_questions_3_2_2	1009	\N
6621	Quantifiable data	Number of learners who receive scholarships\nValue of the institution's scholarship fund (per annum)\nIncrease in value of institution's scholarship fund (per annum) over last three years\nPercent of scholarship value accessed by underserved students	section_3/section_3_2/section_3_2_2/quantifiable_data_3_2_2	quantifiable_data_3_2_2	1009	\N
6622	Recommended stakeholders for consultation	Student support services (scholarship team), \nScholarship partners/funders (development partners, employers etc.), \nLearners (scholarship recipients)	section_3/section_3_2/section_3_2_2/stakeholders_3_2_2	stakeholders_3_2_2	1009	\N
6623	Recommended Documentation	Records of allocated scholarships,\nScholarship criteria,\nScholarship management and implementation process	section_3/section_3_2/section_3_2_2/documentation_3_2_2	documentation_3_2_2	1009	\N
6624	Stakeholder answers		section_3/section_3_2/section_3_2_2/answers_3_2_2	answers_3_2_2	1009	\N
6625	Evidence available?		section_3/section_3_2/section_3_2_2/evidence_available_3_2_2	evidence_available_3_2_2	1009	\N
6629	3.2.3. Student Services and Pastoral Care		section_3/section_3_2/section_3_2_3	section_3_2_3	1009	\N
6630	Objective	Learners receive support throughout their programme allowing them to succeed and progress	section_3/section_3_2/section_3_2_3/objective_3_2_3	objective_3_2_3	1009	\N
6631	Review Questions	Is there an institutional student support strategy?\nAre there resourced student support services?\nAre there trained student support staff?\nDo learners receive individualised support to reflect their assessed needs?\nDoes Students receive sufficient advising sessions?\nIs there a mechanism to track student’s feedback?\nAre students; part of the planning of student support strategies?	section_3/section_3_2/section_3_2_3/review_questions_3_2_3	review_questions_3_2_3	1009	\N
6667	Hidden Locator ID		_locatorId	_locatorId	1010	\N
6635	Recommended Documentation	Institution's student support service strategy \nRecords from student support activities	section_3/section_3_2/section_3_2_3/documentation_3_2_3	documentation_3_2_3	1009	\N
6636	Stakeholder answers	Records from QA reviews/inspections (internal/external)	section_3/section_3_2/section_3_2_3/answers_3_2_3	answers_3_2_3	1009	\N
6637	Evidence available?		section_3/section_3_2/section_3_2_3/evidence_available_3_2_3	evidence_available_3_2_3	1009	\N
6641	3.2.4. Alumni		section_3/section_3_2/section_3_2_4	section_3_2_4	1009	\N
6642	Objective	Alumni are tracked and engaged to support the quality of training programmes and learner support activities	section_3/section_3_2/section_3_2_4/objective_3_2_4	objective_3_2_4	1009	\N
6643	Review Questions	Does the institution conduct tracer studies to track alumni outcomes? \nAre alumni outreach activities conducted? Is there a database of engaged alumni? How are alumni used to support training, CAG, student support, mentoring, marketing activities?	section_3/section_3_2/section_3_2_4/review_questions_3_2_4	review_questions_3_2_4	1009	\N
6645	Quantifiable data	Number of recorded alumni on database\nNumber of alumni involved in institution activities (CAG, student support, mentoring, training, marketing etc.) in the last 12 months	section_3/section_3_2/section_3_2_4/quantifiable_data_3_2_4	quantifiable_data_3_2_4	1009	\N
6646	Recommended stakeholders for consultation	Student support services, \nAlumni	section_3/section_3_2/section_3_2_4/stakeholders_3_2_4	stakeholders_3_2_4	1009	\N
6647	Recommended Documentation	Alumni database	section_3/section_3_2/section_3_2_4/documentation_3_2_4	documentation_3_2_4	1009	\N
6648	Stakeholder answers	Programme managers	section_3/section_3_2/section_3_2_4/answers_3_2_4	answers_3_2_4	1009	\N
6649	Evidence available?		section_3/section_3_2/section_3_2_4/evidence_available_3_2_4	evidence_available_3_2_4	1009	\N
6654	Objective	Contribution to wider education and employment interventions and activities, that enhances institutional performance and learner opportunities to engage with national and international programmes	section_3/section_3_2/section_3_2_5/objective_3_2_5	objective_3_2_5	1009	\N
6655	Review Questions	Are there links with wider TVET sector programmes and initiatives? \nHow many partnerships does the institution have with national/international organisations? \nDo staff have the resources and responsibility to interact with wider TVET programmes? Does the institution participate in regional, national and international exchange programmes?	section_3/section_3_2/section_3_2_5/review_questions_3_2_5	review_questions_3_2_5	1009	\N
6657	Quantifiable data	Number of wider TVET sector initiatives that the institution has engaged with in the last 12 months \nNumber of learners and staff who have participated in wider TVET sector initiatives in the last 12 months	section_3/section_3_2/section_3_2_5/quantifiable_data_3_2_5	quantifiable_data_3_2_5	1009	\N
6658	Recommended stakeholders for consultation	Student support services, \nInstructors, \nLearners, \nProgramme managers	section_3/section_3_2/section_3_2_5/stakeholders_3_2_5	stakeholders_3_2_5	1009	\N
6659	Recommended Documentation	Records of engagement with wider TVET programmes	section_3/section_3_2/section_3_2_5/documentation_3_2_5	documentation_3_2_5	1009	\N
6660	Stakeholder answers	Admissions Policy	section_3/section_3_2/section_3_2_5/answers_3_2_5	answers_3_2_5	1009	\N
6661	Evidence available?		section_3/section_3_2/section_3_2_5/evidence_available_3_2_5	evidence_available_3_2_5	1009	\N
10998	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI) | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_1/section_3_1_1/evidence_group_3_1_1/evidence_upload_3_1_1	evidence_upload_3_1_1	1009	\N
11002	3.1.2. Inclusive Leadership and Staff | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_1/section_3_1_2/evidence_group_3_1_2/evidence_upload_3_1_2	evidence_upload_3_1_2	1009	\N
11003	Recommended evidence sources	Examples of programmes being developed or revised to align with GESI needs\nExamples of learners and representatives being consulted on programme development\nExamples of GESI focused enrolment and orientation activities\nExamples of GESI focused resources, including the use of ICT to promote e-accessibility outcomes	section_3/section_3_1/section_3_1_3/recommended_evidence_3_1_3	recommended_evidence_3_1_3	1009	\N
11006	3.1.3 Design and delivery of inclusive training programmes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_1/section_3_1_3/evidence_group_3_1_3/evidence_upload_3_1_3	evidence_upload_3_1_3	1009	\N
11007	Recommended evidence sources	Examples of accessible workshops and facilities	section_3/section_3_1/section_3_1_4/recommended_evidence_3_1_4	recommended_evidence_3_1_4	1009	\N
11009	Evidence name		section_3/section_3_1/section_3_1_4/evidence_group_3_1_4/evidence_name_3_1_4	evidence_name_3_1_4	1009	\N
11010	3.1.4. Campus Accessibility | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_1/section_3_1_4/evidence_group_3_1_4/evidence_upload_3_1_4	evidence_upload_3_1_4	1009	\N
11011	Recommended evidence sources	Evidence of student feedback opportunities and forums (during and after training programmes)\nOpportunities for student body to contribute to governance forums and strategic planning\nStudent feedback records	section_3/section_3_1/section_3_1_5/recommended_evidence_3_1_5	recommended_evidence_3_1_5	1009	\N
11012			section_3/section_3_1/section_3_1_5/evidence_group_3_1_5	evidence_group_3_1_5	1009	\N
11013	Evidence name		section_3/section_3_1/section_3_1_5/evidence_group_3_1_5/evidence_name_3_1_5	evidence_name_3_1_5	1009	\N
11014	3.1.5. Learner Voice | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_1/section_3_1_5/evidence_group_3_1_5/evidence_upload_3_1_5	evidence_upload_3_1_5	1009	\N
11015	Recommended evidence sources	Examples of marketing materials, social media, website, public information campaigns \nPre-course advice and guidance documentation and processes\nCommunity (including school) outreach activities including youth-led and faculty-led awareness raising campaigns	section_3/section_3_2/section_3_2_1/recommended_evidence_3_2_1	recommended_evidence_3_2_1	1009	\N
11016			section_3/section_3_2/section_3_2_1/evidence_group_3_2_1	evidence_group_3_2_1	1009	\N
11017	Evidence name		section_3/section_3_2/section_3_2_1/evidence_group_3_2_1/evidence_name_3_2_1	evidence_name_3_2_1	1009	\N
11018	3.2.1. Marketing of training opportunities | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_2/section_3_2_1/evidence_group_3_2_1/evidence_upload_3_2_1	evidence_upload_3_2_1	1009	\N
11019	Recommended evidence sources	Scholarship strategy and clear criteria\nExamples of scholarships being developed in collaboration with employers, community representatives and members from target underserved groups\nExamples of scholarships being utilised to promote training opportunities to target females, people with disabilities, and students from marginalized areas.	section_3/section_3_2/section_3_2_2/recommended_evidence_3_2_2	recommended_evidence_3_2_2	1009	\N
11020			section_3/section_3_2/section_3_2_2/evidence_group_3_2_2	evidence_group_3_2_2	1009	\N
11021	Evidence name		section_3/section_3_2/section_3_2_2/evidence_group_3_2_2/evidence_name_3_2_2	evidence_name_3_2_2	1009	\N
11022	3.2.2. Scholarship management to promote access and inclusion | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_2/section_3_2_2/evidence_group_3_2_2/evidence_upload_3_2_2	evidence_upload_3_2_2	1009	\N
11023	Recommended evidence sources	Records of student support strategy         \nEvidence of meetings with student support services team \nEvidence of student support services resources	section_3/section_3_2/section_3_2_3/recommended_evidence_3_2_3	recommended_evidence_3_2_3	1009	\N
11024			section_3/section_3_2/section_3_2_3/evidence_group_3_2_3	evidence_group_3_2_3	1009	\N
11025	Evidence name		section_3/section_3_2/section_3_2_3/evidence_group_3_2_3/evidence_name_3_2_3	evidence_name_3_2_3	1009	\N
11026	3.2.3. Student Services and Pastoral Care | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_2/section_3_2_3/evidence_group_3_2_3/evidence_upload_3_2_3	evidence_upload_3_2_3	1009	\N
11027	Recommended evidence sources	Evidence of alumni outreach activities and tracking \nExamples of alumni being utilised in marketing, mentorship and strategic planning \nAlumni database	section_3/section_3_2/section_3_2_4/recommended_evidence_3_2_4	recommended_evidence_3_2_4	1009	\N
11028			section_3/section_3_2/section_3_2_4/evidence_group_3_2_4	evidence_group_3_2_4	1009	\N
11029	Evidence name		section_3/section_3_2/section_3_2_4/evidence_group_3_2_4/evidence_name_3_2_4	evidence_name_3_2_4	1009	\N
11030	3.2.4. Alumni | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_2/section_3_2_4/evidence_group_3_2_4/evidence_upload_3_2_4	evidence_upload_3_2_4	1009	\N
11031	Recommended evidence sources	Evidence of linkages with other TVET sector initiatives\nUse of resources and materials from other TVET programmes \nLearners supported to engage with wider activities, including through exchange programmes	section_3/section_3_2/section_3_2_5/recommended_evidence_3_2_5	recommended_evidence_3_2_5	1009	\N
11032			section_3/section_3_2/section_3_2_5/evidence_group_3_2_5	evidence_group_3_2_5	1009	\N
11033	Evidence name		section_3/section_3_2/section_3_2_5/evidence_group_3_2_5/evidence_name_3_2_5	evidence_name_3_2_5	1009	\N
11034	3.2.5 Linking learners to wider initiatives and exchange programmes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_3/section_3_2/section_3_2_5/evidence_group_3_2_5/evidence_upload_3_2_5	evidence_upload_3_2_5	1009	\N
5908	5.1.1. Infrastructure capacity to accommodate new programmes and learners		section_5/section_5_1/section_5_1_1	section_5_1_1	1005	\N
5909	Objective	Environmentally sustainable campus with embedded green practices and resources	section_5/section_5_1/section_5_1_1/objective_5_1_1	objective_5_1_1	1005	\N
5910	Review Questions	Is there an institutional infrastructure strategy and/or plan? \nIs campus infrastructure sufficient to accommodate existing programmes e.g. classrooms, workshops, libraries, sanitary facilities? Is there available campus infrastructure capacity and planning to support new programmes and training activities?	section_5/section_5_1/section_5_1_1/review_questions_5_1_1	review_questions_5_1_1	1005	\N
5912	Quantifiable data	Percentage of utilised workshops/classrooms\nNumber of new programmes introduced in the last 12 months\nNumber of currently available workshops/learning spaces	section_5/section_5_1/section_5_1_1/quantifiable_data_5_1_1	quantifiable_data_5_1_1	1005	\N
5913	Recommended stakeholders for consultation	Facilities manager, \nLeadership team	section_5/section_5_1/section_5_1_1/stakeholders_5_1_1	stakeholders_5_1_1	1005	\N
5914	Recommended Documentation	Records of existing training resources and infrastructure \nInstitution Infrastructure plan and planning records	section_5/section_5_1/section_5_1_1/documentation_5_1_1	documentation_5_1_1	1005	\N
5915	Stakeholder responses		section_5/section_5_1/section_5_1_1/answers_5_1_1	answers_5_1_1	1005	\N
5916	Evidence available?		section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	evidence_available_5_1_1	1005	\N
5921	5.1.2. Providing an attractive learning and training environment		section_5/section_5_1/section_5_1_2	section_5_1_2	1005	\N
5922	Objective	Programmes embed training that develops learners’ green skills including with a focus on employment in identified green jobs	section_5/section_5_1/section_5_1_2/objective_5_1_2	objective_5_1_2	1005	\N
5923	Review Questions	Is there a campus development strategy/plan?\nAre there examples of green spaces, communal eating areas, natural lighting and decoration?\nDoes the institution consulted with learners on shared campus spaces to review their attractiveness and use?	section_5/section_5_1/section_5_1_2/review_questions_5_1_2	review_questions_5_1_2	1005	\N
5925	Quantifiable data	Available budget to develop campus spaces	section_5/section_5_1/section_5_1_2/quantifiable_data_5_1_2	quantifiable_data_5_1_2	1005	\N
5926	Recommended stakeholders for consultation	Learners,\nFacilities manager and staff, \nLeadership team	section_5/section_5_1/section_5_1_2/stakeholders_5_1_2	stakeholders_5_1_2	1005	\N
5927	Recommended Documentation	Campus infrastructure budget \nRecords of campus Infrastructure reviews \nPhotographs of campus environment	section_5/section_5_1/section_5_1_2/documentation_5_1_2	documentation_5_1_2	1005	\N
5928	Stakeholder responses		section_5/section_5_1/section_5_1_2/answers_5_1_2	answers_5_1_2	1005	\N
5929	Evidence available?		section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	evidence_available_5_1_2	1005	\N
5934	5.1.3. Ensuring a safe training environment		section_5/section_5_1/section_5_1_3	section_5_1_3	1005	\N
5935	Objective	Institutional culture includes a shared committed to green practice and behaviours	section_5/section_5_1/section_5_1_3/objective_5_1_3	objective_5_1_3	1005	\N
11076	5.1.5. Digital Resources | Evidences	Click the '+' to upload more than one evidence for this criteria	section_5/section_5_1/section_5_1_5/evidence_group_5_1_5/evidence_upload_5_1_5	evidence_upload_5_1_5	1005	\N
6665	File_name		section2_step1	section2_step1	1010	\N
5936	Review Questions	Is there an institutional health and safety policy and/or manual?\nAre health and safety policies regularly reviewed and checked?\nAre staff and learners aware of health and safety requirements?\nIs there available health and safety equipment that is regularly checked and updated?\nAre there emergency exists and signs, alarm systems, accessible fire extinguishers and first aid kits?	section_5/section_5_1/section_5_1_3/review_questions_5_1_3	review_questions_5_1_3	1005	\N
5938	Quantifiable data	Percentage of instructors have received health and safety training/updating in the last 12 months\nPercentage of learners who receive health and safety instruction in induction\nNumber of recorded onsite accidents in the last three years	section_5/section_5_1/section_5_1_3/quantifiable_data_5_1_3	quantifiable_data_5_1_3	1005	\N
5939	Recommended stakeholders for consultation	Instructors,\nLearners,\nFacilities manager and staff,	section_5/section_5_1/section_5_1_3/stakeholders_5_1_3	stakeholders_5_1_3	1005	\N
5940	Recommended Documentation	Health and Safety policy and manual\nHealth and safety training materials \nAccident records	section_5/section_5_1/section_5_1_3/documentation_5_1_3	documentation_5_1_3	1005	\N
5941	Stakeholder answers		section_5/section_5_1/section_5_1_3/answers_5_1_3	answers_5_1_3	1005	\N
5942	Evidence available?		section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	evidence_available_5_1_3	1005	\N
5947	5.1.4 Maintenance planning		section_5/section_5_1/section_5_1_4	section_5_1_4	1005	\N
5948	Objective	Community engagement with internal and external stakeholders to promote a shared understanding and commitment to green issues and opportunities	section_5/section_5_1/section_5_1_4/objective_5_1_4	objective_5_1_4	1005	\N
5949	Review Questions	Is there an institutional maintenance plan and budget?\nIs the plan regularly monitored to ensure access to well maintained and checked training resources?\nIs there a resourced maintenance team with assigned roles and responsibilities?\nAre there records of maintenance checks?	section_5/section_5_1/section_5_1_4/review_questions_5_1_4	review_questions_5_1_4	1005	\N
5951	Quantifiable data	Percentage of equipment that has been checked in the last 12 months	section_5/section_5_1/section_5_1_4/quantifiable_data_5_1_4	quantifiable_data_5_1_4	1005	\N
5952	Recommended stakeholders for consultation	Facilities manager and staff,	section_5/section_5_1/section_5_1_4/stakeholders_5_1_4	stakeholders_5_1_4	1005	\N
5953	Recommended Documentation	Institutional Maintenance plan\nMaintenance records	section_5/section_5_1/section_5_1_4/documentation_5_1_4	documentation_5_1_4	1005	\N
5954	Stakeholder answers		section_5/section_5_1/section_5_1_4/answers_5_1_4	answers_5_1_4	1005	\N
5955	Evidence available?		section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	evidence_available_5_1_4	1005	\N
5962	Review Questions	Does the institution have up to date ICT resources that are available to learners?\nAre learner's; digital skills developed?\nAre instructors trained to develop their ICT skills?\nAre there on-line training modules?\nIs there an IT platform for instructors and learners? \nIs there an electronic certification management system? \nIs there an inventory management system? Is there an electronic student tracking system?	section_5/section_5_1/section_5_1_5/review_questions_5_1_5	review_questions_5_1_5	1005	\N
5964	Quantifiable data	Percentage of learners who can access IT campus platform \nNumber of available on-line training modules	section_5/section_5_1/section_5_1_5/quantifiable_data_5_1_5	quantifiable_data_5_1_5	1005	\N
5965	Recommended stakeholders for consultation	Digital resource lead,\nInstructors, \nLearners	section_5/section_5_1/section_5_1_5/stakeholders_5_1_5	stakeholders_5_1_5	1005	\N
5966	Recommended Documentation	Digitalisation strategy/approach \nList of ICT equipment \nEvidence of IT campus platform	section_5/section_5_1/section_5_1_5/documentation_5_1_5	documentation_5_1_5	1005	\N
5967	Stakeholder answers		section_5/section_5_1/section_5_1_5/answers_5_1_5	answers_5_1_5	1005	\N
5968	Evidence available?		section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	evidence_available_5_1_5	1005	\N
11061	Recommended evidence sources	Review of campus facilities and environment\nConsultation with learners on their feelings regarding campus environment \nExamples of attractive learning and training environment and communal spaces	section_5/section_5_1/section_5_1_2/recommended_evidence_5_1_2	recommended_evidence_5_1_2	1005	\N
11062			section_5/section_5_1/section_5_1_2/evidence_group_5_1_2	evidence_group_5_1_2	1005	\N
11063	Evidence name		section_5/section_5_1/section_5_1_2/evidence_group_5_1_2/evidence_name_5_1_2	evidence_name_5_1_2	1005	\N
11064	5.1.2. Providing an attractive learning and training environment | Evidences	Click the '+' to upload more than one evidence for this criteria	section_5/section_5_1/section_5_1_2/evidence_group_5_1_2/evidence_upload_5_1_2	evidence_upload_5_1_2	1005	\N
11065	Recommended evidence sources	Available Health and Safety policies, manuals and records\nAvailable Health and Safety equipment \nTraining to ensure a safe training environment	section_5/section_5_1/section_5_1_3/recommended_evidence_5_1_3	recommended_evidence_5_1_3	1005	\N
11066			section_5/section_5_1/section_5_1_3/evidence_group_5_1_3	evidence_group_5_1_3	1005	\N
11067	Evidence name		section_5/section_5_1/section_5_1_3/evidence_group_5_1_3/evidence_name_5_1_3	evidence_name_5_1_3	1005	\N
11068	5.1.3. Ensuring a safe training environment | Evidences	Click the '+' to upload more than one evidence for this criteria	section_5/section_5_1/section_5_1_3/evidence_group_5_1_3/evidence_upload_5_1_3	evidence_upload_5_1_3	1005	\N
11069	Recommended evidence sources	Maintenance plan and records \nEvidence of maintenance resources	section_5/section_5_1/section_5_1_4/recommended_evidence_5_1_4	recommended_evidence_5_1_4	1005	\N
11070			section_5/section_5_1/section_5_1_4/evidence_group_5_1_4	evidence_group_5_1_4	1005	\N
11071	Evidence name		section_5/section_5_1/section_5_1_4/evidence_group_5_1_4/evidence_name_5_1_4	evidence_name_5_1_4	1005	\N
11072	5.1.4 Maintenance planning | Evidences	Click the '+' to upload more than one evidence for this criteria	section_5/section_5_1/section_5_1_4/evidence_group_5_1_4/evidence_upload_5_1_4	evidence_upload_5_1_4	1005	\N
11073	Recommended evidence sources	IT campus platform for instructors and learners \nOn-line training modules	section_5/section_5_1/section_5_1_5/recommended_evidence_5_1_5	recommended_evidence_5_1_5	1005	\N
11074			section_5/section_5_1/section_5_1_5/evidence_group_5_1_5	evidence_group_5_1_5	1005	\N
11075	Evidence name		section_5/section_5_1/section_5_1_5/evidence_group_5_1_5/evidence_name_5_1_5	evidence_name_5_1_5	1005	\N
6666	This note can be read out loud		banner	banner	1010	\N
6668	Hidden TodoID		_todoId	_todoId	1010	\N
6669	Hidden User application		_appUser	_appUser	1010	\N
6670			answers_2_1_1	answers_2_1_1	1010	\N
6672			answers_2_1_2	answers_2_1_2	1010	\N
6674			answers_2_1_3	answers_2_1_3	1010	\N
6676			answers_2_1_4	answers_2_1_4	1010	\N
6678			answers_2_1_5	answers_2_1_5	1010	\N
6680			answers_2_2_1	answers_2_2_1	1010	\N
6682			answers_2_2_2	answers_2_2_2	1010	\N
6684			answers_2_2_3	answers_2_2_3	1010	\N
6686			answers_2_2_4	answers_2_2_4	1010	\N
6688			answers_2_2_5	answers_2_2_5	1010	\N
6690	Section 2: Quality		fup_section_2	fup_section_2	1010	\N
6691	2.1.\tManaging the Quality of Training		fup_section_2/fup_section_2_1	fup_section_2_1	1010	\N
6692	2.1.1. Management of training resources		fup_section_2/fup_section_2_1/fup_section_2_1_1	fup_section_2_1_1	1010	\N
6693	Objective	Management of training resources ensures well equipped and modern classrooms and workshops	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_objective_2_1_1	fup_objective_2_1_1	1010	\N
6694	Stakeholder responses		fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	fup_answers_2_1_1	1010	\N
6697	Identified Capacity Building Requirements		fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	fup_capacity_building_requirements1_2_1_1	1010	\N
6698	Facilitator Comments		fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	fup_facilitator_comments_2_1_1	1010	\N
6699	Score		fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	fup_score_2_1_1	1010	\N
6700	2.1.2. Training Programme Budgeting		fup_section_2/fup_section_2_1/fup_section_2_1_2	fup_section_2_1_2	1010	\N
6701	Objective	Programmes are appropriately budgeted and financially managed	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_objective_2_1_2	fup_objective_2_1_2	1010	\N
6702	Stakeholder responses		fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	fup_answers_2_1_2	1010	\N
6705	Identified Capacity Building Requirements		fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	fup_capacity_building_requirements_2_1_2	1010	\N
6706	Facilitator Comments		fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	fup_facilitator_comments_2_1_2	1010	\N
6708	2.1.3. Monitoring and Evaluation of teaching and learning		fup_section_2/fup_section_2_1/fup_section_2_1_3	fup_section_2_1_3	1010	\N
6709	Objective	The quality of training and learner success is carefully measured and monitored through the application of Monitoring and Evaluation criteria and tools	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_objective_2_1_3	fup_objective_2_1_3	1010	\N
6710	Stakeholder answers		fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	fup_answers_2_1_3	1010	\N
6713	Identified Capacity Building Requirements		fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	fup_capacity_building_requirements_2_1_3	1010	\N
6714	Facilitator Comments		fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	fup_facilitator_comments_2_1_3	1010	\N
6715	Score		fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	fup_score_2_1_3	1010	\N
6716	2.1.4. Instructor Quality		fup_section_2/fup_section_2_1/fup_section_2_1_4	fup_section_2_1_4	1010	\N
6717	Objective	Instructors are qualified and have an up to date knowledge of industry practices and requirements, which they maintain through CPD opportunities	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_objective_2_1_4	fup_objective_2_1_4	1010	\N
6718	Stakeholder answers		fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	fup_answers_2_1_4	1010	\N
6721	Identified Capacity Building Requirements		fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	fup_capacity_building_requirements_2_1_4	1010	\N
6722	Facilitator Comments		fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	fup_facilitator_comments_2_1_4	1010	\N
6723	Score		fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	fup_score_2_1_4	1010	\N
6724	2.1.5. Institutional Management Capacity		fup_section_2/fup_section_2_1/fup_section_2_1_5	fup_section_2_1_5	1010	\N
6725	Objective	Leadership team has the capacity to effectively oversee the design, delivery and management of quality programmes	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_objective_2_1_5	fup_objective_2_1_5	1010	\N
6726	Stakeholder answers		fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	fup_answers_2_1_5	1010	\N
6729	Identified Capacity Building Requirements		fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	fup_capacity_building_requirements_2_1_5	1010	\N
6730	Facilitator Comments		fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	fup_facilitator_comments_2_1_5	1010	\N
6731	Score		fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	fup_score_2_1_5	1010	\N
6733	2.2. Quality Polices and Processes		fup_section_2/fup_section_2_2	fup_section_2_2	1010	\N
6734	2.2.1. Procedures for Training programme development and approval		fup_section_2/fup_section_2_2/fup_section_2_2_1	fup_section_2_2_1	1010	\N
6735	Objective	Defined training programme development and approval process that ensures programmes meet local and national skills demand	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_objective_2_2_1	fup_objective_2_2_1	1010	\N
6736	Stakeholder answers	Defined training programme development and approval process that ensures programmes meet local and national skills demand	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	fup_answers_2_2_1	1010	\N
6739	Identified Capacity Building Requirements		fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	fup_capacity_building_requirements_2_2_1	1010	\N
6740	Facilitator Comments		fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	fup_facilitator_comments_2_2_1	1010	\N
6741	Score		fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	fup_score_2_2_1	1010	\N
6742	2.2.2. Procedures for awarding credit and assessing learning		fup_section_2/fup_section_2_2/fup_section_2_2_2	fup_section_2_2_2	1010	\N
6743	Objective	Clear procedures for the award of training qualifications, which ensures credit is transparently and consistently applied where learning outcomes are met	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_objective_2_2_2	fup_objective_2_2_2	1010	\N
6744	Stakeholder answers		fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	fup_answers_2_2_2	1010	\N
6747	Identified Capacity Building Requirements		fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	fup_capacity_building_requirements_2_2_2	1010	\N
6748	Facilitator Comments		fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	fup_facilitator_comments_2_2_2	1010	\N
6750	2.2.3. Internal Quality Assurance (QA) processes		fup_section_2/fup_section_2_2/fup_section_2_2_3	fup_section_2_2_3	1010	\N
6751	Objective	Application of QA strategy and processes that ensure an improved level of learning outcomes and training delivery	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_objective_2_2_3	fup_objective_2_2_3	1010	\N
6752	Stakeholder answers		fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	fup_answers_2_2_3	1010	\N
6755	Identified Capacity Building Requirements		fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	fup_capacity_building_requirements_2_2_3	1010	\N
6756	Facilitator Comments		fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	fup_facilitator_comments_2_2_3	1010	\N
6757	Score		fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	fup_score_2_2_3	1010	\N
6758	2.2.4. Implementation of policies/ procedures for management of training programmes		fup_section_2/fup_section_2_2/fup_section_2_2_4	fup_section_2_2_4	1010	\N
6759	Objective	Well defined and understood training programme policies and procedures that are effectively implemented across the institution	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_objective_2_2_4	fup_objective_2_2_4	1010	\N
6760	Stakeholder answers		fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	fup_answers_2_2_4	1010	\N
6764	Facilitator Comments		fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	fup_facilitator_comments_2_2_4	1010	\N
6765	Score		fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	fup_score_2_2_4	1010	\N
6766	2.2.5. Entry Requirements Policy		fup_section_2/fup_section_2_2/fup_section_2_2_5	fup_section_2_2_5	1010	\N
6767	Objective	Learners, employers and community stakeholders, have a clear understanding of entry requirements	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_objective_2_2_5	fup_objective_2_2_5	1010	\N
6768	Stakeholder answers		fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	fup_answers_2_2_5	1010	\N
6771	Identified Capacity Building Requirements		fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	fup_capacity_building_requirements_2_2_5	1010	\N
6772	Facilitator Comments		fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	fup_facilitator_comments_2_2_5	1010	\N
6773	Score		fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	fup_score_2_2_5	1010	\N
11078	* Hidden Form Type variable		form_type	form_type	1010	\N
11079	Score category		fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	fup_score_category_2_1_1	1010	\N
11080	Score category		fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_category_2_1_2	fup_score_category_2_1_2	1010	\N
11081	Score category		fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_category_2_1_3	fup_score_category_2_1_3	1010	\N
11082	Score category		fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	fup_score_category_2_1_4	1010	\N
11083	Score category		fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_category_2_1_5	fup_score_category_2_1_5	1010	\N
11084			fup_section_2/fup_section_2_1/total_score	total_score	1010	\N
11085	Score category		fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_category_2_2_1	fup_score_category_2_2_1	1010	\N
11086	Score category		fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_category_2_2_2	fup_score_category_2_2_2	1010	\N
11087	Score category		fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_category_2_2_3	fup_score_category_2_2_3	1010	\N
11088	Score category		fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_category_2_2_4	fup_score_category_2_2_4	1010	\N
11089	Score category		fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	fup_score_category_2_2_5	1010	\N
11090			fup_section_2/fup_section_2_2/total_score	total_score	1010	\N
12901	Score		fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	fup_score_2_2_2	1010	\N
12902	Score		fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	fup_score_2_1_2	1010	\N
6426	Hidden Locator ID		_locatorId	_locatorId	1008	\N
6427	Hidden TodoID		_todoId	_todoId	1008	\N
6428	Hidden User application		_appUser	_appUser	1008	\N
6429			answers_3_1_1	answers_3_1_1	1008	\N
6431			answers_3_1_2	answers_3_1_2	1008	\N
6433			answers_3_1_3	answers_3_1_3	1008	\N
6435			answers_3_1_4	answers_3_1_4	1008	\N
6437			answers_3_1_5	answers_3_1_5	1008	\N
6439			answers_3_2_1	answers_3_2_1	1008	\N
6441			answers_3_2_2	answers_3_2_2	1008	\N
6443			answers_3_2_3	answers_3_2_3	1008	\N
6445			answers_3_2_4	answers_3_2_4	1008	\N
6447			answers_3_2_5	answers_3_2_5	1008	\N
6449	Section 3: Access and Inclusion		fup_section_3	fup_section_3	1008	\N
6450	3.1. Promoting Access and Inclusion		fup_section_3/fup_section_3_1	fup_section_3_1	1008	\N
6451	3.1.1. Strategic Approach to Gender Equality and Social inclusion (GESI)		fup_section_3/fup_section_3_1/fup_section_3_1_1	fup_section_3_1_1	1008	\N
6452	Objective	Commitment to implementing a strategic approach that integrates GESI values and promotes positive outcomes	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_objective_3_1_1	fup_objective_3_1_1	1008	\N
6453	Stakeholder responses		fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_answers_3_1_1	fup_answers_3_1_1	1008	\N
6457	Facilitator Comments		fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	fup_facilitator_comments_3_1_1	1008	\N
6458	Score		fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	fup_score_3_1_1	1008	\N
6459	3.1.2. Inclusive Leadership and Staff		fup_section_3/fup_section_3_1/fup_section_3_1_2	fup_section_3_1_2	1008	\N
6460	Objective	Leadership and staff prioritize representation from underserved groups and actively cultivate an inclusive work environment	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_objective_3_1_2	fup_objective_3_1_2	1008	\N
6461	Stakeholder responses		fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_answers_3_1_2	fup_answers_3_1_2	1008	\N
6464	Identified Capacity Building Requirements		fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	fup_capacity_building_requirements_3_1_2	1008	\N
6465	Facilitator Comments		fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	fup_facilitator_comments_3_1_2	1008	\N
6466	Score		fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	fup_score_3_1_2	1008	\N
6467	3.1.3 Design and delivery of inclusive training programmes		fup_section_3/fup_section_3_1/fup_section_3_1_3	fup_section_3_1_3	1008	\N
6468	Objective	Programmes that support inclusive enrolments and promote positive learning outcomes for underserved groups	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_objective_3_1_3	fup_objective_3_1_3	1008	\N
6469	Stakeholder answers		fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_answers_3_1_3	fup_answers_3_1_3	1008	\N
6472	Identified Capacity Building Requirements		fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	fup_capacity_building_requirements_3_1_3	1008	\N
6473	Facilitator Comments		fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	fup_facilitator_comments_3_1_3	1008	\N
6474	Score		fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	fup_score_3_1_3	1008	\N
6475	3.1.4. Campus Accessibility		fup_section_3/fup_section_3_1/fup_section_3_1_4	fup_section_3_1_4	1008	\N
6476	Objective	Ensuring campus infrastructure that promotes access and inclusive training spaces	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_objective_3_1_4	fup_objective_3_1_4	1008	\N
6477	Stakeholder answers		fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_answers_3_1_4	fup_answers_3_1_4	1008	\N
6480	Identified Capacity Building Requirements		fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	fup_capacity_building_requirements_3_1_4	1008	\N
6481	Facilitator Comments		fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	fup_facilitator_comments_3_1_4	1008	\N
6482	Score		fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	fup_score_3_1_4	1008	\N
6483	3.1.5. Learner Voice		fup_section_3/fup_section_3_1/fup_section_3_1_5	fup_section_3_1_5	1008	\N
6484	Objective	Learners have the opportunity to feedback on their study/training experience, including through a defined appeals procedure, course feedback forms, and student governance.	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_objective_3_1_5	fup_objective_3_1_5	1008	\N
6485	Stakeholder answers		fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_answers_3_1_5	fup_answers_3_1_5	1008	\N
6488	Identified Capacity Building Requirements		fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	fup_capacity_building_requirements_3_1_5	1008	\N
6489	Facilitator Comments		fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	fup_facilitator_comments_3_1_5	1008	\N
6490	Score		fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	fup_score_3_1_5	1008	\N
6492	3.2. Marketing and Student Support		fup_section_3/fup_section_3_2	fup_section_3_2	1008	\N
6493	3.2.1. Marketing of training opportunities		fup_section_3/fup_section_3_2/fup_section_3_2_1	fup_section_3_2_1	1008	\N
6494	Objective	Marketing strategy that facilitates the inclusive recruitment of a good number of trainees onto programmes aligned with their professional ambitions and established media plans that ensure the implementation of inclusive marketing of the TVET institution and programs/curricula	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_objective_3_2_1	fup_objective_3_2_1	1008	\N
6495	Stakeholder answers	Defined training programme development and approval process that ensures programmes meet local and national skills demand	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_answers_3_2_1	fup_answers_3_2_1	1008	\N
6498	Identified Capacity Building Requirements		fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	fup_capacity_building_requirements_3_2_1	1008	\N
6499	Facilitator Comments		fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	fup_facilitator_comments_3_2_1	1008	\N
6500	Score		fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	fup_score_3_2_1	1008	\N
6501	3.2.2. Scholarship management to promote access and inclusion		fup_section_3/fup_section_3_2/fup_section_3_2_2	fup_section_3_2_2	1008	\N
6502	Objective	Comprehensive scholarship strategy that promotes inclusive and successful training and employment outcomes for learners from underserved groups	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_objective_3_2_2	fup_objective_3_2_2	1008	\N
6503	Stakeholder answers		fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_answers_3_2_2	fup_answers_3_2_2	1008	\N
6506	Identified Capacity Building Requirements		fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	fup_capacity_building_requirements_3_2_2	1008	\N
6507	Facilitator Comments		fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	fup_facilitator_comments_3_2_2	1008	\N
6508	Score		fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	fup_score_3_2_2	1008	\N
6509	3.2.3. Student Services and Pastoral Care		fup_section_3/fup_section_3_2/fup_section_3_2_3	fup_section_3_2_3	1008	\N
6510	Objective	Learners receive support throughout their programme allowing them to succeed and progress	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_objective_3_2_3	fup_objective_3_2_3	1008	\N
6511	Stakeholder answers		fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_answers_3_2_3	fup_answers_3_2_3	1008	\N
7008	Score		fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	fup_score_1_2_3	1003	\N
6514	Identified Capacity Building Requirements		fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	fup_capacity_building_requirements_3_2_3	1008	\N
6515	Facilitator Comments		fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	fup_facilitator_comments_3_2_3	1008	\N
6516	Score		fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	fup_score_3_2_3	1008	\N
6517	3.2.4. Alumni		fup_section_3/fup_section_3_2/fup_section_3_2_4	fup_section_3_2_4	1008	\N
6518	Objective	Alumni are tracked and engaged to support the quality of training programmes and learner support activities	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_objective_3_2_4	fup_objective_3_2_4	1008	\N
6519	Stakeholder answers		fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_answers_3_2_4	fup_answers_3_2_4	1008	\N
6522	Identified Capacity Building Requirements		fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	fup_capacity_building_requirements_3_2_4	1008	\N
6523	Facilitator Comments		fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	fup_facilitator_comments_3_2_4	1008	\N
6524	Score		fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	fup_score_3_2_4	1008	\N
6525	3.2.5 Linking learners to wider initiatives and exchange programmes		fup_section_3/fup_section_3_2/fup_section_3_2_5	fup_section_3_2_5	1008	\N
6526	Objective	Contribution to wider education and employment interventions and activities, that enhances institutional performance and learner opportunities to engage with national and international programmes	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_objective_3_2_5	fup_objective_3_2_5	1008	\N
6527	Stakeholder answers		fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_answers_3_2_5	fup_answers_3_2_5	1008	\N
6530	Identified Capacity Building Requirements		fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	fup_capacity_building_requirements_3_2_5	1008	\N
6531	Facilitator Comments		fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	fup_facilitator_comments_3_2_5	1008	\N
6532	Score		fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	fup_score_3_2_5	1008	\N
11091	* Hidden Form Type variable		form_type	form_type	1008	\N
11092	Score category		fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_category_3_1_1	fup_score_category_3_1_1	1008	\N
11093	Identified Capacity Building Requirements		fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	fup_capacity_building_requirements_3_1_1	1008	\N
11094	Score category		fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_category_3_1_2	fup_score_category_3_1_2	1008	\N
11095	Score category		fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_category_3_1_3	fup_score_category_3_1_3	1008	\N
11096	Score category		fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_category_3_1_4	fup_score_category_3_1_4	1008	\N
11097	Score category		fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_category_3_1_5	fup_score_category_3_1_5	1008	\N
11098			fup_section_3/fup_section_3_1/total_score	total_score	1008	\N
11099	Score category		fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_category_3_2_1	fup_score_category_3_2_1	1008	\N
11100	Score category		fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_category_3_2_2	fup_score_category_3_2_2	1008	\N
11101	Score category		fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_category_3_2_3	fup_score_category_3_2_3	1008	\N
11102	Score category		fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_category_3_2_4	fup_score_category_3_2_4	1008	\N
11103	Score category		fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_category_3_2_5	fup_score_category_3_2_5	1008	\N
11104			fup_section_3/fup_section_3_2/total_score	total_score	1008	\N
6907	This note can be read out loud		banner	banner	1003	\N
6908	Hidden Locator ID		_locatorId	_locatorId	1003	\N
6910	Hidden User application		_appUser	_appUser	1003	\N
6911			answers_1_1_1	answers_1_1_1	1003	\N
6913			answers_1_1_2	answers_1_1_2	1003	\N
6915			answers_1_1_3	answers_1_1_3	1003	\N
6917			answers_1_1_4	answers_1_1_4	1003	\N
6919			answers_1_1_5	answers_1_1_5	1003	\N
6921			answers_1_2_1	answers_1_2_1	1003	\N
6923			answers_1_2_2	answers_1_2_2	1003	\N
6925			answers_1_2_3	answers_1_2_3	1003	\N
6927			answers_1_2_4	answers_1_2_4	1003	\N
6929			answers_1_2_5	answers_1_2_5	1003	\N
6931			answers_1_3_1	answers_1_3_1	1003	\N
6933			answers_1_3_2	answers_1_3_2	1003	\N
6935			answers_1_3_3	answers_1_3_3	1003	\N
6937			answers_1_3_4	answers_1_3_4	1003	\N
6939			answers_1_3_5	answers_1_3_5	1003	\N
6941	Section 1: Relevance		fup_section_1	fup_section_1	1003	\N
6942	1.1. Strategic alignment with industry		fup_section_1/fup_section_1_1	fup_section_1_1	1003	\N
6943	1.1.1. Established employer network		fup_section_1/fup_section_1_1/fup_section_1_1_1	fup_section_1_1_1	1003	\N
6944	Objective	Established employer and stakeholder partnership network, including through membership of Industry Advisory Boards	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_objective_1_1_1	fup_objective_1_1_1	1003	\N
6945	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	fup_answers_1_1_1	1003	\N
6948	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	fup_capacity_building_requirements1_1_1_1	1003	\N
6949	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	fup_facilitator_comments_1_1_1	1003	\N
6950	Score		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	fup_score_1_1_1	1003	\N
6951	1.1.2. Employers embedded in VET institution planning and governance		fup_section_1/fup_section_1_1/fup_section_1_1_2	fup_section_1_1_2	1003	\N
7009	1.2.4. Instructor industry expertise		fup_section_1/fup_section_1_2/fup_section_1_2_4	fup_section_1_2_4	1003	\N
6952	Objective	Employer and stakeholder representatives are embedded in institutional governance forums and public private partnerships.	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_objective_1_1_2	fup_objective_1_1_2	1003	\N
6953	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	fup_answers_1_1_2	1003	\N
6956	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	fup_capacity_building_requirements_1_1_2	1003	\N
6957	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	fup_facilitator_comments_1_1_2	1003	\N
6958	Score		fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	fup_score_1_1_2	1003	\N
6959	1.1.3. Institutional leadership capacity to engage with industry		fup_section_1/fup_section_1_1/fup_section_1_1_3	fup_section_1_1_3	1003	\N
6960	Objective	Leadership has an up-to-date understanding of industry practice that allows them to develop training that reflects skills demands and gaps.	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_objective_1_1_3	fup_objective_1_1_3	1003	\N
6961	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	fup_answers_1_1_3	1003	\N
6964	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	fup_capacity_building_requirements_1_1_3	1003	\N
6965	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	fup_facilitator_comments_1_1_3	1003	\N
6966	Score		fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	fup_score_1_1_3	1003	\N
6967	1.1.4.  Industry Engagement in TVET Processes		fup_section_1/fup_section_1_1/fup_section_1_1_4	fup_section_1_1_4	1003	\N
6968	Objective	Industry engagement organized within a clear strategy ensuring the alignment of TVET offerings with industry needs through industry-driven skill development responsive to workforce development challenges, fostered knowledge exchange and skills development initiatives, and enhanced employment opportunities for TVET graduates.	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_objective_1_1_4	fup_objective_1_1_4	1003	\N
6969	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	fup_answers_1_1_4	1003	\N
6972	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	fup_capacity_building_requirements_1_1_4	1003	\N
6973	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	fup_facilitator_comments_1_1_4	1003	\N
6974	Score		fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	fup_score_1_1_4	1003	\N
6975	1.1.5. Strategic planning aligned with industry needs and skills demand		fup_section_1/fup_section_1_1/fup_section_1_1_5	fup_section_1_1_5	1003	\N
6976	Objective	Strategic plan that responds to local and national skills demand and set a clear vision, mission and goals and activities designed in agreement with employers to ensure alignment with industry.	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_objective_1_1_5	fup_objective_1_1_5	1003	\N
6977	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	fup_answers_1_1_5	1003	\N
6980	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	fup_capacity_building_requirements_1_1_5	1003	\N
6981	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	fup_facilitator_comments_1_1_5	1003	\N
6982	Score		fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	fup_score_1_1_5	1003	\N
6984	1.2. Industry aligned training		fup_section_1/fup_section_1_2	fup_section_1_2	1003	\N
6985	1.2.1. Training programme offer aligned with industry demand		fup_section_1/fup_section_1_2/fup_section_1_2_1	fup_section_1_2_1	1003	\N
6986	Objective	Programmes are developed and designed to reflect identified skills needs.	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_objective_1_2_1	fup_objective_1_2_1	1003	\N
6987	Stakeholder responses		fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	fup_answers_1_2_1	1003	\N
6990	Identified Capacity Building Requirements		fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	fup_capacity_building_requirements_1_2_1	1003	\N
6991	Facilitator Comments		fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	fup_facilitator_comments_1_2_1	1003	\N
6992	Score		fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	fup_score_1_2_1	1003	\N
6993	1.2.2.  Work-based learning (WBL) programmes		fup_section_1/fup_section_1_2/fup_section_1_2_2	fup_section_1_2_2	1003	\N
6994	Objective	WBL is an embedded in training promoting programme relevance, quality and learner transition to employment	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_objective_1_2_2	fup_objective_1_2_2	1003	\N
6995	Stakeholder responses		fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	fup_answers_1_2_2	1003	\N
6998	Identified Capacity Building Requirements		fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	fup_capacity_building_requirements_1_2_2	1003	\N
6999	Facilitator Comments		fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	fup_facilitator_comments_1_2_2	1003	\N
7000	Score		fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	fup_score_1_2_2	1003	\N
7001	1.2.3. Defined WBL processes and operating procedures		fup_section_1/fup_section_1_2/fup_section_1_2_3	fup_section_1_2_3	1003	\N
7002	Objective	WBL is implemented in the institution programs with a clear structure, procedure, and defined roles and responsibilities for learners, instructors and employers that ensure training relevance and quality.	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_objective_1_2_3	fup_objective_1_2_3	1003	\N
7003	Stakeholder responses		fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	fup_answers_1_2_3	1003	\N
7006	Identified Capacity Building Requirements		fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	fup_capacity_building_requirements_1_2_3	1003	\N
7007	Facilitator Comments		fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	fup_facilitator_comments_1_2_3	1003	\N
7010	Objective	Instructors are qualified and have an up to date knowledge of industry practices and requirements, which they maintain through CPD opportunities.	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_objective_1_2_4	fup_objective_1_2_4	1003	\N
7011	Stakeholder responses		fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	fup_answers_1_2_4	1003	\N
7014	Identified Capacity Building Requirements		fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	fup_capacity_building_requirements_1_2_4	1003	\N
7015	Facilitator Comments		fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	fup_facilitator_comments_1_2_4	1003	\N
7016	Score		fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	fup_score_1_2_4	1003	\N
7017	1.2.5. Resources to deliver WBL and industry aligned programmes		fup_section_1/fup_section_1_2/fup_section_1_2_5	fup_section_1_2_5	1003	\N
7018	Objective	Learners have access to WBL opportunities and up to date resources that reflect the workplace.	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_objective_1_2_5	fup_objective_1_2_5	1003	\N
7019	Stakeholder responses		fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	fup_answers_1_2_5	1003	\N
7022	Identified Capacity Building Requirements		fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	fup_capacity_building_requirements_1_2_5	1003	\N
7023	Facilitator Comments		fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	fup_facilitator_comments_1_2_5	1003	\N
7024	Score		fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	fup_score_1_2_5	1003	\N
7026	1.3. Successful transition from training to employment/self-employment		fup_section_1/fup_section_1_3	fup_section_1_3	1003	\N
7027	1.3.1. Careers advice and guidance (CAG) with capacity to introduce Career Development Centre (CDC) structures		fup_section_1/fup_section_1_3/fup_section_1_3_1	fup_section_1_3_1	1003	\N
7028	Objective	Available CAG support and resource that promote learners' successful transition to employment.	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_objective_1_3_1	fup_objective_1_3_1	1003	\N
7029	Stakeholder responses		fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	fup_answers_1_3_1	1003	\N
7032	Identified Capacity Building Requirements		fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	fup_capacity_building_requirements_1_3_1	1003	\N
7033	Facilitator Comments		fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	fup_facilitator_comments_1_3_1	1003	\N
7034	Score		fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	fup_score_1_3_1	1003	\N
7035	1.3.2. Enrolment and Orientation		fup_section_1/fup_section_1_3/fup_section_1_3_2	fup_section_1_3_2	1003	\N
7036	Objective	An enrollment and  orientation process that ensures that all learners receive appropriate advice and guidance before starting their training programmes and supports their progression onto employment.	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_objective_1_3_2	fup_objective_1_3_2	1003	\N
7037	Stakeholder responses		fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	fup_answers_1_3_2	1003	\N
7040	Identified Capacity Building Requirements		fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	fup_capacity_building_requirements_1_3_2	1003	\N
7041	Facilitator Comments		fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	fup_facilitator_comments_1_3_2	1003	\N
7042	Score		fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	fup_score_1_3_2	1003	\N
7043	1.3.3. Mentorship		fup_section_1/fup_section_1_3/fup_section_1_3_3	fup_section_1_3_3	1003	\N
7044	Objective	Learners have access to employer/stakeholder mentors to promote their success and transition to employment.	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_objective_1_3_3	fup_objective_1_3_3	1003	\N
7045	Stakeholder responses		fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	fup_answers_1_3_3	1003	\N
7048	Identified Capacity Building Requirements		fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	fup_capacity_building_requirements_1_3_3	1003	\N
7049	Facilitator Comments		fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	fup_facilitator_comments_1_3_3	1003	\N
7050	Score		fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	fup_score_1_3_3	1003	\N
7051	1.3.4. Employability (soft) skills		fup_section_1/fup_section_1_3/fup_section_1_3_4	fup_section_1_3_4	1003	\N
7052	Objective	Learners have a mixture of technical, employability and entrepreneurship skills that supports their successful transition to employment and meet employers’ demands.	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_objective_1_3_4	fup_objective_1_3_4	1003	\N
7053	Stakeholder responses		fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	fup_answers_1_3_4	1003	\N
7056	Identified Capacity Building Requirements		fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	fup_capacity_building_requirements_1_3_4	1003	\N
7057	Facilitator Comments		fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	fup_facilitator_comments_1_3_4	1003	\N
7058	Score		fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	fup_score_1_3_4	1003	\N
7059	1.3.5. Business start-up support		fup_section_1/fup_section_1_3/fup_section_1_3_5	fup_section_1_3_5	1003	\N
7060	Objective	Learners provided with start-up support through access to college infrastructure (including through a designated business incubation hubs), resources and funding.	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_objective_1_3_5	fup_objective_1_3_5	1003	\N
7061	Stakeholder responses		fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	fup_answers_1_3_5	1003	\N
7064	Identified Capacity Building Requirements		fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	fup_capacity_building_requirements_1_3_5	1003	\N
7065	Facilitator Comments		fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	fup_facilitator_comments_1_3_5	1003	\N
7066	Score		fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	fup_score_1_3_5	1003	\N
10209	Score category?		fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	fup_score_category_1_2_3	1003	\N
10210	Score category		fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	fup_score_category_1_2_4	1003	\N
10211	Score category?		fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	fup_score_category_1_2_5	1003	\N
10213	Score category?		fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	fup_score_category_1_3_1	1003	\N
10214	Score category?		fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	fup_score_category_1_3_2	1003	\N
10215	Score category?		fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	fup_score_category_1_3_3	1003	\N
10216	Score category?		fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	fup_score_category_1_3_4	1003	\N
10217	Score category?		fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	fup_score_category_1_3_5	1003	\N
10218			fup_section_1/fup_section_1_3/total_score	total_score	1003	\N
11077	* Hidden Form Type variable		form_type	form_type	1003	\N
5972	This note can be read out loud		banner	banner	1002	\N
5973	Hidden Locator ID		_locatorId	_locatorId	1002	\N
5974	Hidden TodoID		_todoId	_todoId	1002	\N
5975	Hidden User application		_appUser	_appUser	1002	\N
5976	Section 1: Relevance		section_1	section_1	1002	\N
5977	1.1. Strategic alignment with industry		section_1/section_1_1	section_1_1	1002	\N
5978	1.1.1. Established employer network		section_1/section_1_1/section_1_1_1	section_1_1_1	1002	\N
5979	Objective	Established employer and stakeholder partnership network, including through membership of Industry Advisory Boards.	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1002	\N
5980	Review Questions	Does the institution have an employer database? in what format? What does it include? Does the database include a network for each sector or TVET program? How the database is managed? is the data checked forcompleteness? how it is update? How often? Are there members of staff with designated roles and responsibilities to maintain and ensure the use of the database across the institution? Who use the database and how/for what activities (e.g. WBL, skills workshops, curriculum development)? and who have access to this database? How are employers or stakeholders recruited? Are there activities/plan/strategy implemented for outreach to maintain and expand the existing network? Are there any industry boards or sectoral committees formed by the institution or included in the institution network for different engagement activities? Do you have someone from the PS who shares his experience with you?	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1002	\N
5982	Quantifiable data	Number of employers and industry representatives on the institution's partnership database; Number of signed MOUs with private sector stakeholders and employers; Number of sustainable TVET-PS MoUs (more than 1 year); Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1002	\N
5983	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1002	\N
5984	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1002	\N
5985	Stakeholder responses		section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1002	\N
5986	Evidence available?		section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1002	\N
5990	1.1.2. Employers embedded in VET institution planning and governance		section_1/section_1_1/section_1_1_2	section_1_1_2	1002	\N
5991	Objective	Employer and stakeholder representatives are embedded in institutional governance forums and public private partnerships.	section_1/section_1_1/section_1_1_2/objective_1_1_2	objective_1_1_2	1002	\N
5992	Review Questions	Are there employer/industry representatives members in institution governance committees (Board etc)? \nDo employers/industry representatives have a formal and defined roles and responsibilities on governance committees? Are VET institution planning decisions made in consultation with employers?	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1002	\N
5994	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers, Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1002	\N
5995	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1002	\N
5996	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1002	\N
5997	Stakeholder responses		section_1/section_1_1/section_1_1_2/answers_1_1_2	answers_1_1_2	1002	\N
5998	Evidence available?		section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	evidence_available_1_1_2	1002	\N
6002	1.1.3. Institutional leadership capacity to engage with industry		section_1/section_1_1/section_1_1_3	section_1_1_3	1002	\N
6003	Objective	Leadership has an up-to-date understanding of industry practice that allows them to develop training that reflects skills demands and gaps.	section_1/section_1_1/section_1_1_3/objective_1_1_3	objective_1_1_3	1002	\N
6004	Review Questions	Do Institutional leaders have an up to date understanding of local, and national, employer skills demand and industry practices?  \nHow do institutional leaders keep their technical understanding and skills up to date? Do leaders have regular formal and informal meetings with employers and industry representatives?	section_1/section_1_1/section_1_1_3/review_questions_1_1_3	review_questions_1_1_3	1002	\N
6006	Quantifiable data	Number of meetings (per month) scheduled between institution leaders and employers, Percentage of leadership team who have an up to date understanding of industry practice	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_3	quantifiable_data_1_1_3	1002	\N
6007	Recommended stakeholders for consultation	IInstitution leadership team	section_1/section_1_1/section_1_1_3/stakeholders_1_1_3	stakeholders_1_1_3	1002	\N
6328	Score		fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	fup_score_4_1_2	1006	\N
6008	Recommended Documentation	IInstitution leaders' CVs	section_1/section_1_1/section_1_1_3/documentation_1_1_3	documentation_1_1_3	1002	\N
6009	Stakeholder answers		section_1/section_1_1/section_1_1_3/answers_1_1_3	answers_1_1_3	1002	\N
6010	Evidence available?		section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	evidence_available_1_1_3	1002	\N
6014	1.1.4. Industry engagement in TVET Processes		section_1/section_1_1/section_1_1_4	section_1_1_4	1002	\N
6015	Objective	Clear vision, mission and goals designed in agreement with employers to ensure alignment with industry.	section_1/section_1_1/section_1_1_4/objective_1_1_4	objective_1_1_4	1002	\N
6016	Review Questions	How does the institution establish and enhance partnerships with industry stakeholders and PS organizations? What communication and collaboration mechanisms exist between the institution and industry partners? How does the institution ensure that TVET programs align with current industry practices and demands? Does the institution hold regular employer forums to discuss local skills demand and gaps, work-based learning (WBL) opportunities/activities? What opportunities are available for students to engage with industry, and how does the institution support their placement? How does the institution gather feedback from industry partners and evaluate the impact of industry engagement initiatives? What measures are in place to ensure the sustainability of industry engagement efforts over the long term? Does the institution have formal partnership agreements with employers? Is there any documented strategy/policy for industry/employers engagement? Are there members of staff with designated roles and responsibilities for stakeholder and employer engagement activities?	section_1/section_1_1/section_1_1_4/review_questions_1_1_4	review_questions_1_1_4	1002	\N
6018	Quantifiable data	Number of industry partnerships established; Number of industry representatives involved in curriculum development; Frequency of communication and meeting with industry partners; Employer satisfaction rates with graduates; skills	section_1/section_1_1/section_1_1_4/quantifiable_data_1_1_4	quantifiable_data_1_1_4	1002	\N
6020	Recommended Documentation	Partnership MoUs; Guidelines and frameworks; Surveys assessing industry feedback and impact	section_1/section_1_1/section_1_1_4/documentation_1_1_4	documentation_1_1_4	1002	\N
6021	Stakeholder answers		section_1/section_1_1/section_1_1_4/answers_1_1_4	answers_1_1_4	1002	\N
6022	Evidence available?		section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	evidence_available_1_1_4	1002	\N
6026	1.1.5. Strategic planning aligned with industry needs and skills demand		section_1/section_1_1/section_1_1_5	section_1_1_5	1002	\N
6027	Objective	Clear vision, mission and goals designed in agreement with employers to ensure alignment with industry.	section_1/section_1_1/section_1_1_5/objective_1_1_5	objective_1_1_5	1002	\N
6028	Review Questions	Are there vision, mission, and goal statements? Do employers contribute to the development of the institution’s vision, mission and goals? Do the vision, mission and goals include reference to meeting industry needs? Is progress towards realisation of vision, mission and goal statements tracked? Does the strategic planning process include an assessment of local and national skills needs? Are employers included in the strategic plan development process? Are industry alignment and skills need included in the goals? are there specific activities and KPI for it?	section_1/section_1_1/section_1_1_5/review_questions_1_1_5	review_questions_1_1_5	1002	\N
6030	Quantifiable data	Number of employers who have contributed to the development of the strategic plan; Number of labour market data sources utilised in the development of the strategic plan (including for example) local and national skills reports, sector studies, job vacancy sites; Number of measurable vision, mission and goal KPIs that have been realised	section_1/section_1_1/section_1_1_5/quantifiable_data_1_1_5	quantifiable_data_1_1_5	1002	\N
6031	Recommended stakeholders for consultation	Institution leadership team, Instructors, Employers, Institution leadership team, Board members, Employers	section_1/section_1_1/section_1_1_5/stakeholders_1_1_5	stakeholders_1_1_5	1002	\N
6032	Recommended Documentation	Institution's strategic Plan; Institution's vision, mission and goals statements	section_1/section_1_1/section_1_1_5/documentation_1_1_5	documentation_1_1_5	1002	\N
6033	Stakeholder answers		section_1/section_1_1/section_1_1_5/answers_1_1_5	answers_1_1_5	1002	\N
6034	Evidence available?		section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	evidence_available_1_1_5	1002	\N
6038	1.2. Industry Aligned Training		section_1/section_1_2	section_1_2	1002	\N
6039	1.2.1. Programme offer aligned with industry demand		section_1/section_1_2/section_1_2_1	section_1_2_1	1002	\N
6040	Objective	Programmes are developed and designed to reflect identified skills needs.	section_1/section_1_2/section_1_2_1/objective_1_2_1	objective_1_2_1	1002	\N
6041	Review Questions	Has the institution introduced new programmes (including short courses) or revisited existing programmes in response to identified industry demand? Do employers review current training programmes to ensure relevance to industry skills demand? Are digital skills and literacy Integrated into programme curriculum?	section_1/section_1_2/section_1_2_1/review_questions_1_2_1	review_questions_1_2_1	1002	\N
6043	Quantifiable data	Percentage of programmes that have been developed in consultation with employers via DACUM and/or similar models. Number of programmes that have been introduced/revised to respond to specific industry demand (including short courses). Percentage of programmes that have been reviewed and updated in the last 12 months	section_1/section_1_2/section_1_2_1/quantifiable_data_1_2_1	quantifiable_data_1_2_1	1002	\N
6044	Recommended stakeholders for consultation	Employers, instructors, Institution leadership team	section_1/section_1_2/section_1_2_1/stakeholders_1_2_1	stakeholders_1_2_1	1002	\N
6045	Recommended Documentation	LMI sources used to inform curriculum and programme development.	section_1/section_1_2/section_1_2_1/documentation_1_2_1	documentation_1_2_1	1002	\N
6046	Stakeholder answers		section_1/section_1_2/section_1_2_1/answers_1_2_1	answers_1_2_1	1002	\N
6047	Evidence available?		section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	evidence_available_1_2_1	1002	\N
6051	1.2.2. Work-based learning (WBL) programmes		section_1/section_1_2/section_1_2_2	section_1_2_2	1002	\N
6052	Objective	WBL is an embedded in training promoting programme relevance, quality and learner transition to employment	section_1/section_1_2/section_1_2_2/objective_1_2_2	objective_1_2_2	1002	\N
6259	5.1.2. Providing an attractive learning and training environment		fup_section_5/fup_section_5_1/fup_section_5_1_2	fup_section_5_1_2	1004	\N
6053	Review Questions	Do courses include a WBL element? Do learners have the opportunity to train at workplaces as part of their training programmes? What types of WBL programmes does the institution offer? Do employers have an embedded and defined roles in the delivery of training programmes?	section_1/section_1_2/section_1_2_2/review_questions_1_2_2	review_questions_1_2_2	1002	\N
6055	Quantifiable data	Percentage of programmes that include a WBL element. Number of WBL programmes developed in the last 12 months. Number of employers who are involved in the design and delivering of training.	section_1/section_1_2/section_1_2_2/quantifiable_data_1_2_2	quantifiable_data_1_2_2	1002	\N
6056	Recommended stakeholders for consultation	Programme managers, Instructors, Employers.	section_1/section_1_2/section_1_2_2/stakeholders_1_2_2	stakeholders_1_2_2	1002	\N
6057	Recommended Documentation	List of available WBL programmes/activities. List of employers delivering training in partnership with the institution.	section_1/section_1_2/section_1_2_2/documentation_1_2_2	documentation_1_2_2	1002	\N
6058	Stakeholder answers		section_1/section_1_2/section_1_2_2/answers_1_2_2	answers_1_2_2	1002	\N
6059	Evidence available?		section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	evidence_available_1_2_2	1002	\N
6063	1.2.3. Defined WBL processes		section_1/section_1_2/section_1_2_3	section_1_2_3	1002	\N
6064	Objective	WBL programmes are developed with a clear structure and defined roles and responsibilities for learners, instructors and employers that ensure training relevance and quality.	section_1/section_1_2/section_1_2_3/objective_1_2_3	objective_1_2_3	1002	\N
6065	Review Questions	Are there agreed processes (operating procedures), and defined roles and responsibilities for the design and delivery of WBL courses? Are WBL courses regularly reviewed for quality and relevance? Do learners have contracts/agreements with employers as part of their WBL programmes? Does the institution ensure appropriate health and safety and violence and harassment requirements are met as part of WBL programmes? Has the institution assigned appropriate roles and responsibilities and resources to manage WBL activities?	section_1/section_1_2/section_1_2_3/review_questions_1_2_3	review_questions_1_2_3	1002	\N
6067	Quantifiable data	Percentage of WBL programmes and employer premises reviewed in the last 12 months. Percentage of learners who have a written agreement with employers as part of their WBL programme.	section_1/section_1_2/section_1_2_3/quantifiable_data_1_2_3	quantifiable_data_1_2_3	1002	\N
6068	Recommended stakeholders for consultation	Instructors, Employers, Programme managers/WBL Co-ordinator Learners.	section_1/section_1_2/section_1_2_3/stakeholders_1_2_3	stakeholders_1_2_3	1002	\N
6069	Recommended Documentation	WBL processes, Records from WBL programme reviews, Examples of learner/employer agreements, Learners WBL records.	section_1/section_1_2/section_1_2_3/documentation_1_2_3	documentation_1_2_3	1002	\N
6070	Stakeholder answers		section_1/section_1_2/section_1_2_3/answers_1_2_3	answers_1_2_3	1002	\N
6071	Evidence available?		section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	evidence_available_1_2_3	1002	\N
6076	Objective	Instructors are qualified and have an up to date knowledge of industry practices and requirements, which they maintain through CPD opportunities.	section_1/section_1_2/section_1_2_4/objective_1_2_4	objective_1_2_4	1002	\N
6077	Review Questions	Does the institution hire qualified staff with an up-to-date industry experience and expertise? \nDoes the institution provide opportunities for instructors to update their industry knowledge, including through exposure visits, and CPD, and national/international peer exchanges? Are instructors trained to used digital tools to deliver training and monitor learning?	section_1/section_1_2/section_1_2_4/review_questions_1_2_4	review_questions_1_2_4	1002	\N
6079	Quantifiable data	Percentage of instructors who have previous industry experience. Percentage of instructors who received CPD in the last 12 months. Number of trainers in sector-specialized areas.	section_1/section_1_2/section_1_2_4/quantifiable_data_1_2_4	quantifiable_data_1_2_4	1002	\N
6080	Recommended stakeholders for consultation	Instructors, Programme managers, Leadership team.	section_1/section_1_2/section_1_2_4/stakeholders_1_2_4	stakeholders_1_2_4	1002	\N
6081	Recommended Documentation	Instructors' CVs, Instructors' CPD training records.	section_1/section_1_2/section_1_2_4/documentation_1_2_4	documentation_1_2_4	1002	\N
6083	Evidence available?		section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	evidence_available_1_2_4	1002	\N
6087	1.2.5. Resources to deliver WBL and industry aligned programmes		section_1/section_1_2/section_1_2_5	section_1_2_5	1002	\N
6088	Objective	Learners have access to WBL opportunities and up to date resources that reflect the workplace.	section_1/section_1_2/section_1_2_5/objective_1_2_5	objective_1_2_5	1002	\N
6089	Review Questions	Are learners trained on modern, industry relevant, resources? Are employers consulted as part of its equipment procurement process? Are workplace visits conducted as part of resource reviews to ensure an understanding of industry equipment? Does the institution utilise digital resources to provide simulated learning opportunities? Do you have an outreach plan for coordinating and managing WBL?	section_1/section_1_2/section_1_2_5/review_questions_1_2_5	review_questions_1_2_5	1002	\N
6091	Quantifiable data	Number of resource and equipment reviews conducted in the last 12 months. Percentage of learners who access to ICT equipment. Percentage of programmes that included simulated learning activities.	section_1/section_1_2/section_1_2_5/quantifiable_data_1_2_5	quantifiable_data_1_2_5	1002	\N
6092	Recommended stakeholders for consultation	Employers, Instructors, Learners, Programme managers, Institution leaders.	section_1/section_1_2/section_1_2_5/stakeholders_1_2_5	stakeholders_1_2_5	1002	\N
6093	Recommended Documentation	Lists of equipment and resources, including ICT.	section_1/section_1_2/section_1_2_5/documentation_1_2_5	documentation_1_2_5	1002	\N
6094	Stakeholder answers		section_1/section_1_2/section_1_2_5/answers_1_2_5	answers_1_2_5	1002	\N
6095	Evidence available?		section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	evidence_available_1_2_5	1002	\N
6099	1.3. Successful transition from training to employment/self-employment		section_1/section_1_3	section_1_3	1002	\N
6100	1.3.1. Careers advice and guidance (CAG) with capacity to introduce Career Development Centre (CDC) structures		section_1/section_1_3/section_1_3_1	section_1_3_1	1002	\N
6101	Objective	Available CAG support and resource that promote learners' successful transition to employment.	section_1/section_1_3/section_1_3_1/objective_1_3_1	objective_1_3_1	1002	\N
6102	Review Questions	Do you have a dedicated space career development services? Are there designated CAG experts? What resources do you have that serves the CAG? Do learners have access to computer resources to allow them to search and apply for job opportunities online? How are learners supported with their job applications (sourcing jobs, letters of application, CV, preparing for interview)? Is there an institutional jobs board (or equivalent) to promote employment opportunities to learners? Does CAG align with local industry developed in consultation with employers, including through advisory committees? Does the institution organise Career and employability activities (such as job fairs and other opportunities for learners to meet employers? Do you have a follow-up criterion with Alumni’s?	section_1/section_1_3/section_1_3_1/review_questions__1_3_1	review_questions__1_3_1	1002	\N
6104	Quantifiable data	Percentage of learners successfully transitioning to employment or further training within 6 months of graduation. Percentage of learners receiving individualised CAG. Number of employment opportunities disseminated to learners in the last 12 months. Number of staff with allocated CAG roles and responsibilities. Number of employers included in CAG activities in the last 12 months. Number of job fairs held in the last 12 months.	section_1/section_1_3/section_1_3_1/quantifiable_data_1_3_1	quantifiable_data_1_3_1	1002	\N
6105	Recommended stakeholders for consultation	Learners, CAG staff, Alumni (graduates), TVET leadership	section_1/section_1_3/section_1_3_1/stakeholders_1_3_1	stakeholders_1_3_1	1002	\N
6106	Recommended Documentation	CAG strategy/approach, List of CAG resources and staff, List of advertised job opportunities (last 12 months), Graduate progression records and database, Job Board, Records from job fairs (attendees, presenters etc.).	section_1/section_1_3/section_1_3_1/documentation_1_3_1	documentation_1_3_1	1002	\N
6107	Stakeholder answers		section_1/section_1_3/section_1_3_1/answers_1_3_1	answers_1_3_1	1002	\N
6108	Evidence available?		section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	evidence_available_1_3_1	1002	\N
6112	1.3.2. Enrolment and Orientation		section_1/section_1_3/section_1_3_2	section_1_3_2	1002	\N
6113	Objective	An enrollment and orientation process that ensures that all learners receive appropriate advice and guidance before starting their training programmes and supports their progression onto employment.	section_1/section_1_3/section_1_3_2/objective_1_3_2	objective_1_3_2	1002	\N
6114	Review Questions	Are learners supported in enrolling on programmes that reflect their employment objectives and capabilities? Do learners receive careers advice and guidance as part of their orientation? Do learners receive information on course requirements in terms of qualifications, skills and experience before they enrol? Do learners have a clear understanding of their programmes before they enrolled? Are learners given 'individual learning plans' during enrolment?	section_1/section_1_3/section_1_3_2/review_questions_1_3_2	review_questions_1_3_2	1002	\N
6116	Quantifiable data	Percentage of learners who are enrolled from underserved groups (PWD/Gender/marginalised/poor). Percentage of learners who receive individualised orientation as part of enrolment.	section_1/section_1_3/section_1_3_2/quantifiable_data_1_3_2	quantifiable_data_1_3_2	1002	\N
6117	Recommended stakeholders for consultation	Learners, Student support staff/CAG staff.	section_1/section_1_3/section_1_3_2/stakeholders_1_3_2	stakeholders_1_3_2	1002	\N
6118	Recommended Documentation	Enrolment and orientation processes.	section_1/section_1_3/section_1_3_2/documentation_1_3_2	documentation_1_3_2	1002	\N
6119	Stakeholder answers		section_1/section_1_3/section_1_3_2/answers_1_3_2	answers_1_3_2	1002	\N
6120	Evidence available?		section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	evidence_available_1_3_2	1002	\N
6124	1.3.3. Mentorship		section_1/section_1_3/section_1_3_3	section_1_3_3	1002	\N
6125	Objective	Learners have access to employer/stakeholder mentors to promote their success and transition to employment.	section_1/section_1_3/section_1_3_3/objective_1_3_3	objective_1_3_3	1002	\N
6126	Review Questions	Are employers, alumni and community stakeholders assigned as mentors to learners? Are mentors provided with training and resources? Are learners undertaking WBL programmes assigned an industry mentor? Is there evidence of the positive impact of mentors on learners’ achievement and progression?	section_1/section_1_3/section_1_3_3/review_questions_1_3_3	review_questions_1_3_3	1002	\N
6128	Quantifiable data	Number of mentors working with the institution. Percentage of learners with an assigned a mentor.	section_1/section_1_3/section_1_3_3/quantifiable_data_1_3_3	quantifiable_data_1_3_3	1002	\N
6129	Recommended stakeholders for consultation	Learners, Mentors.	section_1/section_1_3/section_1_3_3/stakeholders_1_3_3	stakeholders_1_3_3	1002	\N
6130	Recommended Documentation	List of mentors, Records of mentor/mentee partnerships and meetings.	section_1/section_1_3/section_1_3_3/documentation_1_3_3	documentation_1_3_3	1002	\N
6136	1.3.4. Employability (soft) Skills		section_1/section_1_3/section_1_3_4	section_1_3_4	1002	\N
6137	Objective	Learners have a mixture of technical, employability and entrepreneurship skills that supports their successful transition to employment and meet employers’ demands.	section_1/section_1_3/section_1_3_4/objective_1_3_4	objective_1_3_4	1002	\N
6138	Review Questions	Do programmes develop learners’ soft/employability skills? Do employers help to define required soft/employability skills? Are instructors supported in developing learners employability skills? Are learners provided with the opportunity to develop digital skills and literacy?	section_1/section_1_3/section_1_3_4/review_questions_1_3_4	review_questions_1_3_4	1002	\N
6140	Quantifiable data	Percentage of programmes that include training to develop employability skills.	section_1/section_1_3/section_1_3_4/quantifiable_data_1_3_4	quantifiable_data_1_3_4	1002	\N
6141	Recommended stakeholders for consultation	Learners, Instructors.	section_1/section_1_3/section_1_3_4/stakeholders_1_3_4	stakeholders_1_3_4	1002	\N
6142	Recommended Documentation	Examples of soft/employability skills being included in curriculums.	section_1/section_1_3/section_1_3_4/documentation_1_3_4	documentation_1_3_4	1002	\N
6143	Stakeholder answers		section_1/section_1_3/section_1_3_4/answers_1_3_4	answers_1_3_4	1002	\N
6144	Evidence available?		section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	evidence_available_1_3_4	1002	\N
6148	1.3.5. Business start-up support		section_1/section_1_3/section_1_3_5	section_1_3_5	1002	\N
6149	Objective	Learners provided with start-up support through access to college infrastructure (including through a designated business incubation hubs), resources and funding.	section_1/section_1_3/section_1_3_5/objective_1_3_5	objective_1_3_5	1002	\N
6150	Review Questions	Are there examples of learner start-ups? Are there business incubation resources where learner start-ups can receive support? Are self-employment/entrepreneurship skills and knowledge embedded into programmes? Are employers, alumni and community stakeholders assigned as mentors to learners? Have instructors had experience of establishing or supporting start-ups?	section_1/section_1_3/section_1_3_5/review_questions_1_3_5	review_questions_1_3_5	1002	\N
6152	Quantifiable data	Number of learner start-ups established in the last 12 months. Percentage of learner start-ups that have continued to operate 6 months after being established. Number of learners who are involved in start-ups.	section_1/section_1_3/section_1_3_5/quantifiable_data_1_3_5	quantifiable_data_1_3_5	1002	\N
6153	Recommended stakeholders for consultation	Learners, Instructors.	section_1/section_1_3/section_1_3_5/stakeholders_1_3_5	stakeholders_1_3_5	1002	\N
6154	Recommended Documentation	Learner start-ups records.	section_1/section_1_3/section_1_3_5/documentation_1_3_5	documentation_1_3_5	1002	\N
6155	Stakeholder answers		section_1/section_1_3/section_1_3_5/answers_1_3_5	answers_1_3_5	1002	\N
6156	Evidence available?		section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	evidence_available_1_3_5	1002	\N
10219	Recommended evidence sources	Established employer and stakeholder partnership network (database or other existing forms of documentation); Membership of Industry Advisory Board(s); Formal partnerships with private sector stakeholders and employers; Meetings minutes; Agreements with employers	section_1/section_1_1/section_1_1_1/recommended_evidence_1_1_1	recommended_evidence_1_1_1	1002	\N
10220			section_1/section_1_1/section_1_1_1/evidence_group_1_1_1	evidence_group_1_1_1	1002	\N
10221	Evidence name		section_1/section_1_1/section_1_1_1/evidence_group_1_1_1/evidence_name_1_1_1	evidence_name_1_1_1	1002	\N
10223	Recommended evidence sources	Institution governance forum membership includes employers, Examples of employers contributing to institutional planning and governance, Defined governance roles and responsibilities	section_1/section_1_1/section_1_1_2/recommended_evidence_1_1_2	recommended_evidence_1_1_2	1002	\N
10224			section_1/section_1_1/section_1_1_2/evidence_group_1_1_2	evidence_group_1_1_2	1002	\N
10225	Evidence name		section_1/section_1_1/section_1_1_2/evidence_group_1_1_2/evidence_name_1_1_2	evidence_name_1_1_2	1002	\N
10227	Recommended evidence sources	Leaders demonstrate an up to date understanding of skills demand and industry practices, Leaders regularly have meetings with employers and industry representatives	section_1/section_1_1/section_1_1_3/recommended_evidence_1_1_3	recommended_evidence_1_1_3	1002	\N
10228			section_1/section_1_1/section_1_1_3/evidence_group_1_1_3	evidence_group_1_1_3	1002	\N
10229	Evidence name		section_1/section_1_1/section_1_1_3/evidence_group_1_1_3/evidence_name_1_1_3	evidence_name_1_1_3	1002	\N
10231	Recommended evidence sources	Signed partnership agreements with PS organizations; Meeting minutes with industry representatives; Collaboration guidelines; Feedback surveys from industry partners; industry input records	section_1/section_1_1/section_1_1_4/recommended_evidence_1_1_4	recommended_evidence_1_1_4	1002	\N
10232			section_1/section_1_1/section_1_1_4/evidence_group_1_1_4	evidence_group_1_1_4	1002	\N
10233	Evidence name		section_1/section_1_1/section_1_1_4/evidence_group_1_1_4/evidence_name_1_1_4	evidence_name_1_1_4	1002	\N
10235	Recommended evidence sources	Strategic plan references local and national current and future skills needs; Evidence-based approach to strategic planning utilising labour market information (LMI); Defined KPIs to measure progress towards medium to long-term (3 to 5 years) objectives; Employers involved in the development and measuring of the institution's strategic plan; Vision, mission and goals designed in agreement with employers; Vision, mission and goals include reference to mapping to industry needs; Vision, mission and goals monitored for impact on industry needs	section_1/section_1_1/section_1_1_5/recommended_evidence_1_1_5	recommended_evidence_1_1_5	1002	\N
10236			section_1/section_1_1/section_1_1_5/evidence_group_1_1_5	evidence_group_1_1_5	1002	\N
10237	Evidence name		section_1/section_1_1/section_1_1_5/evidence_group_1_1_5/evidence_name_1_1_5	evidence_name_1_1_5	1002	\N
10239	Recommended evidence sources	Introduction of modernised curriculum (including short courses) to meet industry demand. Examples of training programmes being developed/revisited in consultation with employers via DACUM and/or similar models. List of employers who contribute to training programmes. Records of skills information being generated through employer networks	section_1/section_1_2/section_1_2_1/recommended_evidence_1_2_1	recommended_evidence_1_2_1	1002	\N
10240			section_1/section_1_2/section_1_2_1/evidence_group_1_2_1	evidence_group_1_2_1	1002	\N
10241	Evidence name		section_1/section_1_2/section_1_2_1/evidence_group_1_2_1/evidence_name_1_2_1	evidence_name_1_2_1	1002	\N
10243	Recommended evidence sources	List of WBL programmes offered by the institution. WBL embedded in programmes. Defined role for employers in the design, delivery and assessment of programmes.	section_1/section_1_2/section_1_2_2/recommended_evidence_1_2_2	recommended_evidence_1_2_2	1002	\N
10244			section_1/section_1_2/section_1_2_2/evidence_group_1_2_2	evidence_group_1_2_2	1002	\N
10245	Evidence name		section_1/section_1_2/section_1_2_2/evidence_group_1_2_2/evidence_name_1_2_2	evidence_name_1_2_2	1002	\N
10246	1.2.2. Work-based learning (WBL) programmes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_2/section_1_2_2/evidence_group_1_2_2/evidence_upload_1_2_2	evidence_upload_1_2_2	1002	\N
10247	Recommended evidence sources	Defined processes and roles and responsibilities for WBL programmes design and delivery. Written agreements between defining training and safeguarding responsibilities. Processes ensuring a safe training environment and appropriate insurance. Appropriate WBL resources and roles and responsibilities, including a nominated WBL coordinator. Evidence of WBL field monitoring and reviews. WBL learners records.	section_1/section_1_2/section_1_2_3/recommended_evidence_1_2_3	recommended_evidence_1_2_3	1002	\N
10249	Evidence name		section_1/section_1_2/section_1_2_3/evidence_group_1_2_3/evidence_name_1_2_3	evidence_name_1_2_3	1002	\N
10250	1.2.3. Defined WBL processes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_2/section_1_2_3/evidence_group_1_2_3/evidence_upload_1_2_3	evidence_upload_1_2_3	1002	\N
6260	Objective	Programmes embed training that develops learners’ green skills including with a focus on employment in identified green jobs	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_objective_5_1_2	fup_objective_5_1_2	1004	\N
10251	Recommended evidence sources	Instructors have industry experience and expertise as part of their job descriptions. Staff recruitment plan to attract and retain qualified expert instructors. Instructors receive regular CPD defined through needs assessments to update industry knowledge.	section_1/section_1_2/section_1_2_4/recommended_evidence_1_2_4	recommended_evidence_1_2_4	1002	\N
10252			section_1/section_1_2/section_1_2_4/evidence_group_1_2_4	evidence_group_1_2_4	1002	\N
10253	Evidence name		section_1/section_1_2/section_1_2_4/evidence_group_1_2_4/evidence_name_1_2_4	evidence_name_1_2_4	1002	\N
10254	1.2.4. Instructor industry expertise | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_2/section_1_2_4/evidence_group_1_2_4/evidence_upload_1_2_4	evidence_upload_1_2_4	1002	\N
10255	Recommended evidence sources	Up to date equipment and resources, including digital and simulation resources. Visits to employers to ensure an understanding of workplace equipment and resources. Examples of employers paying for or donating industry equipment.	section_1/section_1_2/section_1_2_5/recommended_evidence_1_2_5	recommended_evidence_1_2_5	1002	\N
10256			section_1/section_1_2/section_1_2_5/evidence_group_1_2_5	evidence_group_1_2_5	1002	\N
10257	Evidence name		section_1/section_1_2/section_1_2_5/evidence_group_1_2_5/evidence_name_1_2_5	evidence_name_1_2_5	1002	\N
10258	1.2.5. Resources to deliver WBL and industry aligned programmes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_2/section_1_2_5/evidence_group_1_2_5/evidence_upload_1_2_5	evidence_upload_1_2_5	1002	\N
10259	Recommended evidence sources	Examples of CAG activities being embedded throughout learners’ programmes. CAG staff resource and training materials. Individualised learner CAG programmes. Presented employment opportunities /job boards. Examples of CAG activities e.g. job fairs and employer meetings. Graduate progression records/database. Computer resources and training for online job hunting and application. Evidence of CAG activities and institutional structures aligned with the IREX CDC Professional Standards Matrix (PSM).	section_1/section_1_3/section_1_3_1/recommended_evidence_1_3_1	recommended_evidence_1_3_1	1002	\N
10260			section_1/section_1_3/section_1_3_1/evidence_group_1_3_1	evidence_group_1_3_1	1002	\N
10261	Evidence name		section_1/section_1_3/section_1_3_1/evidence_group_1_3_1/evidence_name_1_3_1	evidence_name_1_3_1	1002	\N
10262	1.3.1. Careers advice and guidance (CAG) with capacity to introduce Career Development Centre (CDC) structures | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_3/section_1_3_1/evidence_group_1_3_1/evidence_upload_1_3_1	evidence_upload_1_3_1	1002	\N
10263	Recommended evidence sources	Defined learner orientation and enrolment processes and plans, Admissions Policy, Examples of CAG being conducted during enrolment and orientation, Examples of individual learning plans.	section_1/section_1_3/section_1_3_2/recommended_evidence_1_3_2	recommended_evidence_1_3_2	1002	\N
10264			section_1/section_1_3/section_1_3_2/evidence_group_1_3_2	evidence_group_1_3_2	1002	\N
10265	Evidence name		section_1/section_1_3/section_1_3_2/evidence_group_1_3_2/evidence_name_1_3_2	evidence_name_1_3_2	1002	\N
10266	1.3.2. Enrolment and Orientation | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_3/section_1_3_2/evidence_group_1_3_2/evidence_upload_1_3_2	evidence_upload_1_3_2	1002	\N
10267	Recommended evidence sources	List of Mentors (including employer based mentors). Evidence of support for mentors to grow their capacity to support learners.	section_1/section_1_3/section_1_3_3/recommended_evidence_1_3_3	recommended_evidence_1_3_3	1002	\N
10268			section_1/section_1_3/section_1_3_3/evidence_group_1_3_3	evidence_group_1_3_3	1002	\N
10269	Evidence name		section_1/section_1_3/section_1_3_3/evidence_group_1_3_3/evidence_name_1_3_3	evidence_name_1_3_3	1002	\N
10271	Recommended evidence sources	Curriculum that references employability competencies/skills. Instructor development to support their capacity to develop employability skills. Examples of activities the develop employability skills.	section_1/section_1_3/section_1_3_4/recommended_evidence_1_3_4	recommended_evidence_1_3_4	1002	\N
10272			section_1/section_1_3/section_1_3_4/evidence_group_1_3_4	evidence_group_1_3_4	1002	\N
10273	Evidence name		section_1/section_1_3/section_1_3_4/evidence_group_1_3_4/evidence_name_1_3_4	evidence_name_1_3_4	1002	\N
10275	Recommended evidence sources	Evidence of established learner start-ups. Evidence of support for learner business start-ups through college incubators and access to finance and resources (including digital).	section_1/section_1_3/section_1_3_5/recommended_evidence_1_3_5	recommended_evidence_1_3_5	1002	\N
10276			section_1/section_1_3/section_1_3_5/evidence_group_1_3_5	evidence_group_1_3_5	1002	\N
10277	Evidence name		section_1/section_1_3/section_1_3_5/evidence_group_1_3_5/evidence_name_1_3_5	evidence_name_1_3_5	1002	\N
6184	File_name		section5_step1	section5_step1	1004	\N
6185	This note can be read out loud		banner	banner	1004	\N
6186	Hidden Locator ID		_locatorId	_locatorId	1004	\N
6187	Hidden TodoID		_todoId	_todoId	1004	\N
6188	Hidden User application		_appUser	_appUser	1004	\N
6189			answers_5_1_1	answers_5_1_1	1004	\N
6191			answers_5_1_2	answers_5_1_2	1004	\N
6193			answers_5_1_3	answers_5_1_3	1004	\N
6195			answers_5_1_4	answers_5_1_4	1004	\N
6197			answers_5_1_5	answers_5_1_5	1004	\N
6199	Section 5: Infrastructure		fup_section_5	fup_section_5	1004	\N
6200	5.1. Managing campus infrastructure		fup_section_5/fup_section_5_1	fup_section_5_1	1004	\N
6251	5.1.1. Infrastructure capacity to accommodate new programmes and learners		fup_section_5/fup_section_5_1/fup_section_5_1_1	fup_section_5_1_1	1004	\N
6252	Objective	Environmentally sustainable campus with embedded green practices and resources	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_objective_5_1_1	fup_objective_5_1_1	1004	\N
6253	Stakeholder responses		fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	fup_answers_5_1_1	1004	\N
6255	Score category		fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	fup_Score_category_5_1_1	1004	\N
6257	Facilitator Comments		fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	fup_facilitator_comments_5_1_1	1004	\N
6258	Score		fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	fup_score_5_1_1	1004	\N
6261	Stakeholder responses		fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	fup_answers_5_1_2	1004	\N
6263	Score category		fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	fup_Score_category_5_1_2	1004	\N
6264	Identified Capacity Building Requirements		fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	fup_capacity_building_requirements_5_1_2	1004	\N
6265	Facilitator Comments		fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	fup_facilitator_comments_5_1_2	1004	\N
6266	Score		fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	fup_score_5_1_2	1004	\N
6267	5.1.3. Ensuring a safe training environment		fup_section_5/fup_section_5_1/fup_section_5_1_3	fup_section_5_1_3	1004	\N
6268	Objective	Institutional culture includes a shared committed to green practice and behaviours	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_objective_5_1_3	fup_objective_5_1_3	1004	\N
6269	Stakeholder answers		fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	fup_answers_5_1_3	1004	\N
6271	Score category		fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	fup_Score_category_5_1_3	1004	\N
6272	Identified Capacity Building Requirements		fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	fup_capacity_building_requirements_5_1_3	1004	\N
6273	Facilitator Comments		fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	fup_facilitator_comments_5_1_3	1004	\N
6274	Score		fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	fup_score_5_1_3	1004	\N
6275	5.1.4 Maintenance planning		fup_section_5/fup_section_5_1/fup_section_5_1_4	fup_section_5_1_4	1004	\N
6276	Objective	Community engagement with internal and external stakeholders to promote a shared understanding and commitment to green issues and opportunities	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_objective_5_1_4	fup_objective_5_1_4	1004	\N
6277	Stakeholder answers		fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	fup_answers_5_1_4	1004	\N
6279	Score category		fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	fup_Score_category_5_1_4	1004	\N
6280	Identified Capacity Building Requirements		fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	fup_capacity_building_requirements_5_1_4	1004	\N
6281	Facilitator Comments		fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	fup_facilitator_comments_5_1_4	1004	\N
6282	Score		fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	fup_score_5_1_4	1004	\N
6283	5.1.5. Digital Resources		fup_section_5/fup_section_5_1/fup_section_5_1_5	fup_section_5_1_5	1004	\N
6284	Objective	Green strategy describing green objectives, resources and activities	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_objective_5_1_5	fup_objective_5_1_5	1004	\N
6285	Stakeholder answers		fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	fup_answers_5_1_5	1004	\N
6287	Score category		fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	fup_Score_category_5_1_5	1004	\N
6288	Identified Capacity Building Requirements		fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	fup_capacity_building_requirements_5_1_5	1004	\N
6289	Facilitator Comments		fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	fup_facilitator_comments_5_1_5	1004	\N
6290	Score		fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	fup_score_5_1_5	1004	\N
11107	* Hidden Form Type variable		form_type	form_type	1004	\N
11108			fup_section_5/fup_section_5_1/total_score	total_score	1004	\N
6296	File_name		section4_step1	section4_step1	1006	\N
6297	This note can be read out loud		banner	banner	1006	\N
6298	Hidden Locator ID		_locatorId	_locatorId	1006	\N
6299	Hidden TodoID		_todoId	_todoId	1006	\N
6300	Hidden User application		_appUser	_appUser	1006	\N
6301			answers_4_1_1	answers_4_1_1	1006	\N
6303			answers_4_1_2	answers_4_1_2	1006	\N
6305			answers_4_1_3	answers_4_1_3	1006	\N
6307			answers_4_1_4	answers_4_1_4	1006	\N
6311	Section 4: Greening of TVET		fup_section_4	fup_section_4	1006	\N
6312	4.1. Introduction of Green skills, resources, and practices		fup_section_4/fup_section_4_1	fup_section_4_1	1006	\N
6313	4.1.1. Green Campus		fup_section_4/fup_section_4_1/fup_section_4_1_1	fup_section_4_1_1	1006	\N
6314	Objective	Environmentally sustainable campus with embedded green practices and resources	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_objective_4_1_1	fup_objective_4_1_1	1006	\N
6315	Stakeholder responses		fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	fup_answers_4_1_1	1006	\N
6317	Score category		fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	fup_Score_category_4_1_1	1006	\N
6318	Identified Capacity Building Requirements		fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	fup_capacity_building_requirements1_4_1_1	1006	\N
6319	Facilitator Comments		fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	fup_facilitator_comments_4_1_1	1006	\N
6320	Score		fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	fup_score_4_1_1	1006	\N
6321	4.1.2. Green Curriculum and Training		fup_section_4/fup_section_4_1/fup_section_4_1_2	fup_section_4_1_2	1006	\N
6322	Objective	Programmes embed training that develops learners’ green skills including with a focus on employment in identified green jobs	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_objective_4_1_2	fup_objective_4_1_2	1006	\N
6323	Stakeholder responses		fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	fup_answers_4_1_2	1006	\N
6325	Score category		fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	fup_Score_category_4_1_2	1006	\N
6326	Identified Capacity Building Requirements		fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	fup_capacity_building_requirements_4_1_2	1006	\N
6327	Facilitator Comments		fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	fup_facilitator_comments_4_1_2	1006	\N
6329	4.1.3. Green Culture		fup_section_4/fup_section_4_1/fup_section_4_1_3	fup_section_4_1_3	1006	\N
6330	Objective	Institutional culture includes a shared committed to green practice and behaviours	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_objective_4_1_3	fup_objective_4_1_3	1006	\N
6331	Stakeholder answers		fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	fup_answers_4_1_3	1006	\N
6333	Score category		fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	fup_Score_category_4_1_3	1006	\N
6334	Identified Capacity Building Requirements		fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	fup_capacity_building_requirements_4_1_3	1006	\N
6335	Facilitator Comments		fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	fup_facilitator_comments_4_1_3	1006	\N
6336	Score		fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	fup_score_4_1_3	1006	\N
6337	4.1.4. Green Community		fup_section_4/fup_section_4_1/fup_section_4_1_4	fup_section_4_1_4	1006	\N
6338	Objective	Community engagement with internal and external stakeholders to promote a shared understanding and commitment to green issues and opportunities	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_objective_4_1_4	fup_objective_4_1_4	1006	\N
6339	Stakeholder answers		fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	fup_answers_4_1_4	1006	\N
6341	Score category		fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	fup_Score_category_4_1_4	1006	\N
6342	Identified Capacity Building Requirements		fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	fup_capacity_building_requirements_4_1_4	1006	\N
6343	Facilitator Comments		fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	fup_facilitator_comments_4_1_4	1006	\N
6344	Score		fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	fup_score_4_1_4	1006	\N
6345	4.1.5. Green Strategy/Policy		fup_section_4/fup_section_4_1/fup_section_4_1_5	fup_section_4_1_5	1006	\N
6346	Objective	Green strategy describing green objectives, resources and activities	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_objective_4_1_5	fup_objective_4_1_5	1006	\N
6347	Stakeholder answers		fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	fup_answers_4_1_5	1006	\N
6349	Score category		fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	fup_Score_category_4_1_5	1006	\N
6350	Identified Capacity Building Requirements		fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	fup_capacity_building_requirements_4_1_5	1006	\N
6351	Facilitator Comments		fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	fup_facilitator_comments_4_1_5	1006	\N
6352	Score		fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	fup_score_4_1_5	1006	\N
11105	* Hidden Form Type variable		form_type	form_type	1006	\N
11106			fup_section_4/fup_section_4_1/total_score	total_score	1006	\N
6358			banner	banner	1007	\N
6359	Hidden Locator ID		_locatorId	_locatorId	1007	\N
6360	Hidden TodoID		_todoId	_todoId	1007	\N
6361	Hidden User application		_appUser	_appUser	1007	\N
6362	Section 4: Greening of TVET		section_4	section_4	1007	\N
6363	4.1. Introduction of Green skills, resources, and practices		section_4/section_4_1	section_4_1	1007	\N
6364	4.1.1. Green Campus		section_4/section_4_1/section_4_1_1	section_4_1_1	1007	\N
6365	Objective	Environmentally sustainable campus with embedded green practices and resources	section_4/section_4_1/section_4_1_1/objective_4_1_1	objective_4_1_1	1007	\N
6366	Review Questions	Are there available green campus resources (recycling bins, use of renewable materials, energy etc.)?  \nDo campus buildings integrate environmental design elements, such as; solar panels, smart lighting systems?	section_4/section_4_1/section_4_1_1/review_questions_4_1_1	review_questions_4_1_1	1007	\N
6368	Quantifiable data	Quantity of green campus resources (recycling bins, use of renewable materials etc.)\nData on emissions, recycling, renewable energy generation and water conservation	section_4/section_4_1/section_4_1_1/quantifiable_data_4_1_1	quantifiable_data_4_1_1	1007	\N
6369	Recommended stakeholders for consultation	Assigned Green lead(s)/champions, \nInstitution leadership team	section_4/section_4_1/section_4_1_1/stakeholders_4_1_1	stakeholders_4_1_1	1007	\N
6370	Recommended Documentation	Green campus policies and procedures/Recycling Program\nList of Green building and energy resources \nWater conservation plan	section_4/section_4_1/section_4_1_1/documentation_4_1_1	documentation_4_1_1	1007	\N
6371	Stakeholder responses	Examples of GESI focused resources and models (including digital and e-accessibility)	section_4/section_4_1/section_4_1_1/answers_4_1_1	answers_4_1_1	1007	\N
6372	Evidence available?	Records of instructor training to use new equipment	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	evidence_available_4_1_1	1007	\N
6377	Objective	Programmes embed training that develops learners’ green skills including with a focus on employment in identified green jobs	section_4/section_4_1/section_4_1_2/objective_4_1_2	objective_4_1_2	1007	\N
6378	Review Questions	Are demanded green skills and green job profiles identified?\nAre green skills and competencies embedded in training curriculum and programmes?\nDo green experts input into programmes, including through masterclasses? \nAre instructors provided with training support to build their capacity to deliver green skills and curriculum?	section_4/section_4_1/section_4_1_2/review_questions_4_1_2	review_questions_4_1_2	1007	\N
6380	Quantifiable data	Percentage of programmes that have green skills included in their curriculum and training delivery \nNumber of instructors who receive CPD in developing green understanding\nNumber of masterclasses promoting green issues in the last 12 months\nNumber of green modules offered by the institution	section_4/section_4_1/section_4_1_2/quantifiable_data_4_1_2	quantifiable_data_4_1_2	1007	\N
6381	Recommended stakeholders for consultation	Assigned Green lead(s)/champions, \nInstructors, \nProgramme managers,	section_4/section_4_1/section_4_1_2/stakeholders_4_1_2	stakeholders_4_1_2	1007	\N
6382	Recommended Documentation	List of green skills and green jobs referenced in curriculum \nList of green modules	section_4/section_4_1/section_4_1_2/documentation_4_1_2	documentation_4_1_2	1007	\N
6383	Stakeholder responses	Female Faculty (Dis: Mid/Senior levels)	section_4/section_4_1/section_4_1_2/answers_4_1_2	answers_4_1_2	1007	\N
6384	Evidence available?		section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	evidence_available_4_1_2	1007	\N
6388	4.1.3. Green Culture		section_4/section_4_1/section_4_1_3	section_4_1_3	1007	\N
6389	Objective	Institutional culture includes a shared committed to green practice and behaviours	section_4/section_4_1/section_4_1_3/objective_4_1_3	objective_4_1_3	1007	\N
6390	Review Questions	Are green issues discussed in tutorials and programmes?\nAre there nominated ‘green champions’ from staff or student bodies who promote environmental issues?\nIs there a shared institutional commitment to promoting green issues and practices?\nAre instructors and staff provided with CPD to support their capacity to discuss green issues?	section_4/section_4_1/section_4_1_3/review_questions_4_1_3	review_questions_4_1_3	1007	\N
6392	Quantifiable data	Number of green masterclasses promoting green issues in the last 12 months \nNumber of staff who receive CPD in developing green understanding	section_4/section_4_1/section_4_1_3/quantifiable_data_4_1_3	quantifiable_data_4_1_3	1007	\N
6393	Recommended stakeholders for consultation	Assigned Green lead(s)/champions, \nInstructors, \nProgramme managers,	section_4/section_4_1/section_4_1_3/stakeholders_4_1_3	stakeholders_4_1_3	1007	\N
6394	Recommended Documentation	Record of green topics discussed in tutorials	section_4/section_4_1/section_4_1_3/documentation_4_1_3	documentation_4_1_3	1007	\N
6395	Stakeholder answers		section_4/section_4_1/section_4_1_3/answers_4_1_3	answers_4_1_3	1007	\N
6396	Evidence available?		section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	evidence_available_4_1_3	1007	\N
6400	4.1.4. Green Community		section_4/section_4_1/section_4_1_4	section_4_1_4	1007	\N
6401	Objective	Community engagement with internal and external stakeholders to promote a shared understanding and commitment to green issues and opportunities	section_4/section_4_1/section_4_1_4/objective_4_1_4	objective_4_1_4	1007	\N
6402	Review Questions	Does the institution run campaigns and activities promoting green issues to both internal and external stakeholders? \nIs there developed green promotional materials?\nAre Green issues included in the institution's strategy, vision, mission statements etc.\nAre  green values, objectives and practices included in partnership agreements?	section_4/section_4_1/section_4_1_4/review_questions_4_1_4	review_questions_4_1_4	1007	\N
6404	Quantifiable data	Number of public information campaigns conducted to promote green issues in the last 12 months \nNumber of employers and stakeholder partnered on green issues in the last 12 months\nNumber of learners, staff and partners who have learnt about green issues through the institution in the last 12 months	section_4/section_4_1/section_4_1_4/quantifiable_data_4_1_4	quantifiable_data_4_1_4	1007	\N
6405	Recommended stakeholders for consultation	Assigned Green lead(s)/champions, \nInstructors, \nProgramme managers,\nEmployers	section_4/section_4_1/section_4_1_4/stakeholders_4_1_4	stakeholders_4_1_4	1007	\N
6406	Recommended Documentation	Green public information campaign records and materials	section_4/section_4_1/section_4_1_4/documentation_4_1_4	documentation_4_1_4	1007	\N
6407	Stakeholder answers	CPD records	section_4/section_4_1/section_4_1_4/answers_4_1_4	answers_4_1_4	1007	\N
6408	Evidence available?	Records of training observations and quality audits	section_4/section_4_1/section_4_1_4/evidence_available_4_1_4	evidence_available_4_1_4	1007	\N
6412	4.1.5. Green Strategy/Policy		section_4/section_4_1/section_4_1_5	section_4_1_5	1007	\N
6413	Objective	Green strategy describing green objectives, resources and activities	section_4/section_4_1/section_4_1_5/objective_4_1_5	objective_4_1_5	1007	\N
6414	Review Questions	Is there an institution green strategy?\nIs the green strategy monitored for impact and uptake?\nDo  the institution's strategic documents include references to green objectives and activities?\nAre internal and external stakeholders aware of the institution's green strategy and approach?	section_4/section_4_1/section_4_1_5/review_questions_4_1_5	review_questions_4_1_5	1007	\N
6416	Quantifiable data	Percentage of governance meetings that include discussion on green issues and approaches \nPercentage of staff, partners and learners who are aware of green strategy	section_4/section_4_1/section_4_1_5/quantifiable_data_4_1_5	quantifiable_data_4_1_5	1007	\N
6417	Recommended stakeholders for consultation	Assigned Green lead(s)/champions, \nInstructors, \nProgramme managers,\nEmployers	section_4/section_4_1/section_4_1_5/stakeholders_4_1_5	stakeholders_4_1_5	1007	\N
6418	Recommended Documentation	Green strategy and policies	section_4/section_4_1/section_4_1_5/documentation_4_1_5	documentation_4_1_5	1007	\N
6419	Stakeholder answers		section_4/section_4_1/section_4_1_5/answers_4_1_5	answers_4_1_5	1007	\N
6420	Evidence available?		section_4/section_4_1/section_4_1_5/evidence_available_4_1_5	evidence_available_4_1_5	1007	\N
11035	* Hidden Form Type variable		form_type	form_type	1007	\N
11036	Recommended evidence sources	Evidence of green campus resources for recycling and carbon off-set reduction\nEvidence of green building (e.g. green roof, smart lighting)\nEvidence of green energy sources (solar etc.), water conservation	section_4/section_4_1/section_4_1_1/recommended_evidence_4_1_1	recommended_evidence_4_1_1	1007	\N
11037			section_4/section_4_1/section_4_1_1/evidence_group_4_1_1	evidence_group_4_1_1	1007	\N
11038	Evidence name		section_4/section_4_1/section_4_1_1/evidence_group_4_1_1/evidence_name_4_1_1	evidence_name_4_1_1	1007	\N
11039	4.1.1. Green Campus | Evidences	Click the '+' to upload more than one evidence for this criteria	section_4/section_4_1/section_4_1_1/evidence_group_4_1_1/evidence_upload_4_1_1	evidence_upload_4_1_1	1007	\N
11040	Recommended evidence sources	Examples of green skills and green jobs being identified for curriculum development \nEvidence of Green skills embedded in curriculum and training programmes\nInstructors' CPD opportunities to develop their green understanding \nIntroduction of Green Modules	section_4/section_4_1/section_4_1_2/recommended_evidence_4_1_2	recommended_evidence_4_1_2	1007	\N
11041			section_4/section_4_1/section_4_1_2/evidence_group_4_1_2	evidence_group_4_1_2	1007	\N
11042	Evidence name		section_4/section_4_1/section_4_1_2/evidence_group_4_1_2/evidence_name_4_1_2	evidence_name_4_1_2	1007	\N
11043	4.1.2. Green Curriculum and Training | Evidences	Click the '+' to upload more than one evidence for this criteria	section_4/section_4_1/section_4_1_2/evidence_group_4_1_2/evidence_upload_4_1_2	evidence_upload_4_1_2	1007	\N
11044	Recommended evidence sources	Examples of green issues being prepared for and discussed in classes and tutorials\nEvidence of a shared institutional understanding of green priorities and responsibilities \nStaff CPD opportunities to develop their green understanding	section_4/section_4_1/section_4_1_3/recommended_evidence_4_1_3	recommended_evidence_4_1_3	1007	\N
11045			section_4/section_4_1/section_4_1_3/evidence_group_4_1_3	evidence_group_4_1_3	1007	\N
11046	Evidence name		section_4/section_4_1/section_4_1_3/evidence_group_4_1_3/evidence_name_4_1_3	evidence_name_4_1_3	1007	\N
11047	4.1.3. Green Culture | Evidences	Click the '+' to upload more than one evidence for this criteria	section_4/section_4_1/section_4_1_3/evidence_group_4_1_3/evidence_upload_4_1_3	evidence_upload_4_1_3	1007	\N
11048	Recommended evidence sources	Defined green messages and priorities\nPublic information campaigns (PIC) promoting green agenda to its community \nList of sustainable partnerships between TVET institutions and private sector firms	section_4/section_4_1/section_4_1_4/recommended_evidence_4_1_4	recommended_evidence_4_1_4	1007	\N
11049			section_4/section_4_1/section_4_1_4/evidence_group_4_1_4	evidence_group_4_1_4	1007	\N
11050	Evidence name		section_4/section_4_1/section_4_1_4/evidence_group_4_1_4/evidence_name_4_1_4	evidence_name_4_1_4	1007	\N
11051	4.1.4. Green Community | Evidences	Click the '+' to upload more than one evidence for this criteria	section_4/section_4_1/section_4_1_4/evidence_group_4_1_4/evidence_upload_4_1_4	evidence_upload_4_1_4	1007	\N
11052	Recommended evidence sources	Evidence of a Green strategy\nList of green management policies \nList of monitored Green KPIs	section_4/section_4_1/section_4_1_5/recommended_evidence_4_1_5	recommended_evidence_4_1_5	1007	\N
11053			section_4/section_4_1/section_4_1_5/evidence_group_4_1_5	evidence_group_4_1_5	1007	\N
11054	Evidence name		section_4/section_4_1/section_4_1_5/evidence_group_4_1_5/evidence_name_4_1_5	evidence_name_4_1_5	1007	\N
11055	4.1.5. Green Strategy/Policy | Evidences	Click the '+' to upload more than one evidence for this criteria	section_4/section_4_1/section_4_1_5/evidence_group_4_1_5/evidence_upload_4_1_5	evidence_upload_4_1_5	1007	\N
6779	This note can be read out loud		banner	banner	1011	\N
6780	Hidden Locator ID		_locatorId	_locatorId	1011	\N
6782	Hidden User application		_appUser	_appUser	1011	\N
6783	Section 2:Quality		section_2	section_2	1011	\N
6784	2.1. Managing the Quality of Training		section_2/section_2_1	section_2_1	1011	\N
6785	2.1.1 Management of Training Resources		section_2/section_2_1/section_2_1_1	section_2_1_1	1011	\N
6786	Objective	Management of training resources ensures well equipped classrooms and workshops	section_2/section_2_1/section_2_1_1/objective_2_1_1	objective_2_1_1	1011	\N
6787	Review Questions	Do classrooms have up to date equipment and resources?\nAre there regular reviews of teaching and learning resources (human and physical) to ensure they are kept up-to-date?\nAre stakeholders (employers, instructors, learners etc.) consulted on the quality and relevance of teaching and learning resources?\nAre instructors given CPD to use new equipment?	section_2/section_2_1/section_2_1_1/review_questions_2_1_1	review_questions_2_1_1	1011	\N
6789	Quantifiable data	Ratio of tools/equipment to students \nPercentage of classrooms that up to date technology and resources (e.g. audio-visual aids equipment) \nNumber of Innovative Laboratories (Business incubation lab, greening technology lab, virtual lab, etc.)	section_2/section_2_1/section_2_1_1/quantifiable_data_2_1_1	quantifiable_data_2_1_1	1011	\N
6790	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_1/section_2_1_1/stakeholders_2_1_1	stakeholders_2_1_1	1011	\N
6791	Recommended Documentation	Records from teaching and learning resource reviews	section_2/section_2_1/section_2_1_1/documentation_2_1_1	documentation_2_1_1	1011	\N
6792	Stakeholder responses	Records of new equipment procurement	section_2/section_2_1/section_2_1_1/answers_2_1_1	answers_2_1_1	1011	\N
6793	Evidence available?	Records of instructor training to use new equipment	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	evidence_available_2_1_1	1011	\N
6797	2.1.2 Training programme budgeting		section_2/section_2_1/section_2_1_2	section_2_1_2	1011	\N
6798	Objective		section_2/section_2_1/section_2_1_2/objective_2_1_2	objective_2_1_2	1011	\N
6799	Review Questions	Does the institution have defined financial processes and policies for resourcing training programmes?\nDoes the institution employ digital financial tools to support effective financial programme management?\nDo programmes have sufficient budget for their successful delivery?	section_2/section_2_1/section_2_1_2/review_questions_2_1_2	review_questions_2_1_2	1011	\N
6801	Quantifiable data	Percentage of programmes that have resourced budget plans	section_2/section_2_1/section_2_1_2/quantifiable_data_2_1_2	quantifiable_data_2_1_2	1011	\N
6802	Recommended stakeholders for consultation	Finance and administration staff,	section_2/section_2_1/section_2_1_2/stakeholders_2_1_2	stakeholders_2_1_2	1011	\N
6803	Recommended Documentation	Financial processes	section_2/section_2_1/section_2_1_2/documentation_2_1_2	documentation_2_1_2	1011	\N
6804	Stakeholder responses	Programme budget records	section_2/section_2_1/section_2_1_2/answers_2_1_2	answers_2_1_2	1011	\N
6805	Evidence available?		section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	evidence_available_2_1_2	1011	\N
6809	2.1.3. Institutional leadership capacity to engage with industry		section_2/section_2_1/section_2_1_3	section_2_1_3	1011	\N
6810	Objective		section_2/section_2_1/section_2_1_3/objective_2_1_3	objective_2_1_3	1011	\N
6811	Review Questions	Are learner records mapped to key QA metrics (e.g., enrolment, retention, attendance, achievement, progression)?\nDoes the institution conduct tracer studies to measure learner progress?\nAre digital tools used to support the M&E of teaching and learning and the monitoring of key metrics?	section_2/section_2_1/section_2_1_3/review_questions_2_1_3	review_questions_2_1_3	1011	\N
6813	Quantifiable data	Attendance (percentage over the last 12 months)\n Retention (percentage of learners have dropped out in last 12 months)\n Achievement (percentage of learners who have successfully graduated)\n Progression (percentage of learners who have found employment or further study within 6 months of graduation)	section_2/section_2_1/section_2_1_3/quantifiable_data_2_1_3	quantifiable_data_2_1_3	1011	\N
6814	Recommended stakeholders for consultation	Staff with QA roles and responsibilities,	section_2/section_2_1/section_2_1_3/stakeholders_2_1_3	stakeholders_2_1_3	1011	\N
6815	Recommended Documentation	Learner data mapped against key metrics (e.g. attendance, retention, achievement, progression)	section_2/section_2_1/section_2_1_3/documentation_2_1_3	documentation_2_1_3	1011	\N
6816	Stakeholder answers		section_2/section_2_1/section_2_1_3/answers_2_1_3	answers_2_1_3	1011	\N
6817	Evidence available?		section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	evidence_available_2_1_3	1011	\N
6822	Objective	Instructors are qualified and have an up to date knowledge of industry practices and requirements, which they maintain through CPD opportunities	section_2/section_2_1/section_2_1_4/objective_2_1_4	objective_2_1_4	1011	\N
6823	Review Questions	Does the institution recruit and retain experienced and expert instructors? \n Does the institution regularly review instructor quality? \n Are there CPD opportunities for instructors to develop their skills and knowledge?\n Is there an appropriate ratio of instructors to learners?	section_2/section_2_1/section_2_1_4/review_questions_2_1_4	review_questions_2_1_4	1011	\N
6825	Quantifiable data	Percentage of instructors who have a teaching qualification\n Percentage of instructors who have had a review in the last 12 months\n Staff turnover rate for the last 12 months \n Instructor/ learner ratio	section_2/section_2_1/section_2_1_4/quantifiable_data_2_1_4	quantifiable_data_2_1_4	1011	\N
6826	Recommended stakeholders for consultation	Staff with QA roles and responsibilities,	section_2/section_2_1/section_2_1_4/stakeholders_2_1_4	stakeholders_2_1_4	1011	\N
6827	Recommended Documentation	Records of instructors qualifications	section_2/section_2_1/section_2_1_4/documentation_2_1_4	documentation_2_1_4	1011	\N
6828	Stakeholder answers	CPD records	section_2/section_2_1/section_2_1_4/answers_2_1_4	answers_2_1_4	1011	\N
6829	Evidence available?	Records of training observations and quality audits	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	evidence_available_2_1_4	1011	\N
6833	2.1.5. Strategic planning linked to identified skills needs		section_2/section_2_1/section_2_1_5	section_2_1_5	1011	\N
6834	Objective	Leadership team has the capacity to effectively oversee the design, delivery and management of quality programmes	section_2/section_2_1/section_2_1_5/objective_2_1_5	objective_2_1_5	1011	\N
6835	Review Questions	Does the leadership team have the appropriate level of experience and expertise to manage the institution?\nIs there a defined management structure with clear reporting lines \nDoes the institution employ digital tools to support the effective management and monitoring of training programmes? \nIs the institution’s leadership and management teams sufficiently resourced to carry out their activities?\nAre there regular planning and management meetings?	section_2/section_2_1/section_2_1_5/review_questions_2_1_5	review_questions_2_1_5	1011	\N
6837	Quantifiable data	Senior Management Team's years of experience \n Number of current vacancies in organisational structure	section_2/section_2_1/section_2_1_5/quantifiable_data_2_1_5	quantifiable_data_2_1_5	1011	\N
6838	Recommended stakeholders for consultation	Institution leadership team	section_2/section_2_1/section_2_1_5/stakeholders_2_1_5	stakeholders_2_1_5	1011	\N
6839	Recommended Documentation	Copy of institution's organisational structure with filled roles	section_2/section_2_1/section_2_1_5/documentation_2_1_5	documentation_2_1_5	1011	\N
6840	Stakeholder answers		section_2/section_2_1/section_2_1_5/answers_2_1_5	answers_2_1_5	1011	\N
6841	Evidence available?		section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	evidence_available_2_1_5	1011	\N
6845	2.2. Quality Policies and Processes		section_2/section_2_2	section_2_2	1011	\N
6846	2.2.1. Procedures for training programme development and approval		section_2/section_2_2/section_2_2_1	section_2_2_1	1011	\N
6847	Objective	Defined training programme development and approval process that ensures programmes meet local and national skills demand	section_2/section_2_2/section_2_2_1/objective_2_2_1	objective_2_2_1	1011	\N
6848	Review Questions	Is there an agreed training programme development and approval processes and criteria?\nAre training programme regularly reviewed to ensure relevance to local and national skills needs?\nAre employers involved in the training programme the development and approval process?\nDoes the institution produce training programme descriptions that include information on curriculum, learning outcomes, and assessment?	section_2/section_2_2/section_2_2_1/review_questions_2_2_1	review_questions_2_2_1	1011	\N
6850	Quantifiable data	Percentage of programmes approved through the recorded process\n Number of accredited programmes \n Percentage of programmes reviewed in the last 12 months	section_2/section_2_2/section_2_2_1/quantifiable_data_2_2_1	quantifiable_data_2_2_1	1011	\N
6851	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_2/section_2_2_1/stakeholders_2_2_1	stakeholders_2_2_1	1011	\N
6852	Recommended Documentation	Record of training programme development and approval processes,	section_2/section_2_2/section_2_2_1/documentation_2_2_1	documentation_2_2_1	1011	\N
6853	Stakeholder answers	Training Calendar	section_2/section_2_2/section_2_2_1/answers_2_2_1	answers_2_2_1	1011	\N
6854	Evidence available?	List of accredited programmes	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	evidence_available_2_2_1	1011	\N
6858	2.2.2. Procedures for awarding credit and assessing learning		section_2/section_2_2/section_2_2_2	section_2_2_2	1011	\N
6859	Objective	Are there a defined and published assessment and credit awarding processes shared with learners?\nAre instructors trained to effectively assess learners?\nAre employers included in learner assessment?	section_2/section_2_2/section_2_2_2/objective_2_2_2	objective_2_2_2	1011	\N
6860	Review Questions		section_2/section_2_2/section_2_2_2/review_questions_2_2_2	review_questions_2_2_2	1011	\N
6862	Quantifiable data	Percentage of programmes that have defined assessment processes\n Percentage of learners who are formally assessed as part of their programmes?	section_2/section_2_2/section_2_2_2/quantifiable_data_2_2_2	quantifiable_data_2_2_2	1011	\N
6863	Recommended stakeholders for consultation	Instructors,	section_2/section_2_2/section_2_2_2/stakeholders_2_2_2	stakeholders_2_2_2	1011	\N
6864	Recommended Documentation	Records of training programme assessment and credit awarding processes	section_2/section_2_2/section_2_2_2/documentation_2_2_2	documentation_2_2_2	1011	\N
6865	Stakeholder answers	Examples of conducted learner assessments	section_2/section_2_2/section_2_2_2/answers_2_2_2	answers_2_2_2	1011	\N
6866	Evidence available?		section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	evidence_available_2_2_2	1011	\N
6870	2.2.3. Internal Quality Assurance (QA) processes		section_2/section_2_2/section_2_2_3	section_2_2_3	1011	\N
6871	Objective	Application of QA strategy and processes that ensure an improved level of learning outcomes and training delivery	section_2/section_2_2/section_2_2_3/objective_2_2_3	objective_2_2_3	1011	\N
6872	Review Questions	Is there an institution QA strategy and/or approach supported with appropriate resources and policies?\nAre there records of programme reviews (inspections, looking at key programme data)?\nAre there staff members with assigned QA roles?\nDoes the institution receive external inspections/reviews?	section_2/section_2_2/section_2_2_3/review_questions_2_2_3	review_questions_2_2_3	1011	\N
6874	Quantifiable data	Number of internal QA reviews/inspections conducted in the last 12 months\n Number of external QA reviews/inspections conducted in the last 12 months\n Percentage of programmes that have been QA by the institution in the last 12 months	section_2/section_2_2/section_2_2_3/quantifiable_data_2_2_3	quantifiable_data_2_2_3	1011	\N
6875	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_2/section_2_2_3/stakeholders_2_2_3	stakeholders_2_2_3	1011	\N
6876	Recommended Documentation	Institution's Quality Assurance (QA) policy and procedures	section_2/section_2_2/section_2_2_3/documentation_2_2_3	documentation_2_2_3	1011	\N
6877	Stakeholder answers	Records from QA reviews/inspections (internal/external)	section_2/section_2_2/section_2_2_3/answers_2_2_3	answers_2_2_3	1011	\N
6878	Evidence available?		section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	evidence_available_2_2_3	1011	\N
6882	2.2.4. Implementation of policies/ procedures related to the management of training programmes		section_2/section_2_2/section_2_2_4	section_2_2_4	1011	\N
6883	Objective	Well defined and understood training programme policies and procedures that are effectively implemented across the institution	section_2/section_2_2/section_2_2_4/objective_2_2_4	objective_2_2_4	1011	\N
6884	Review Questions	there recorded training programme policies and procedures?\nDo staff learners and stakeholders understand the contents of training programme polices?\nIs the effectiveness of training programme polices and procedures regularly monitored?	section_2/section_2_2/section_2_2_4/review_questions_2_2_4	review_questions_2_2_4	1011	\N
6886	Quantifiable data	Percentage of training programmes that have recorded policies and procedures	section_2/section_2_2/section_2_2_4/quantifiable_data_2_2_4	quantifiable_data_2_2_4	1011	\N
6887	Recommended stakeholders for consultation	Instructors,	section_2/section_2_2/section_2_2_4/stakeholders_2_2_4	stakeholders_2_2_4	1011	\N
6888	Recommended Documentation	Training programme policies and procedures	section_2/section_2_2/section_2_2_4/documentation_2_2_4	documentation_2_2_4	1011	\N
6889	Stakeholder answers	Programme managers	section_2/section_2_2/section_2_2_4/answers_2_2_4	answers_2_2_4	1011	\N
6890	Evidence available?		section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	evidence_available_2_2_4	1011	\N
6894	2.2.5. Entry Requirement policy		section_2/section_2_2/section_2_2_5	section_2_2_5	1011	\N
6895	Objective	Learners, employers and community stakeholders, have a clear understanding of entry requirements	section_2/section_2_2/section_2_2_5/objective_2_2_5	objective_2_2_5	1011	\N
6896	Review Questions	Are there published entry requirements for training programmes?\nAre entry requirements aligned with programme levels to ensure learner success?\nIs there a process for setting programme entry requirements?\nIs Recognition of Prior Learning (RPL) utilised to assess entry requirements for some learners?	section_2/section_2_2/section_2_2_5/review_questions_2_2_5	review_questions_2_2_5	1011	\N
6898	Quantifiable data	Percentage of programmes with defined entry requirements	section_2/section_2_2/section_2_2_5/quantifiable_data_2_2_5	quantifiable_data_2_2_5	1011	\N
6899	Recommended stakeholders for consultation	Programme Managers,	section_2/section_2_2/section_2_2_5/stakeholders_2_2_5	stakeholders_2_2_5	1011	\N
6900	Recommended Documentation	Published entry requirements,	section_2/section_2_2/section_2_2_5/documentation_2_2_5	documentation_2_2_5	1011	\N
6901	Stakeholder answers	Admissions Policy	section_2/section_2_2/section_2_2_5/answers_2_2_5	answers_2_2_5	1011	\N
6902	Evidence available?		section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	evidence_available_2_2_5	1011	\N
10957	Recommended evidence sources	Recorded financial processes, \nProgramme budget allocation \nFinancial management tools, including monitoring and evaluation systems \nWell developed procurement processes that supports the purchasing of up-to-date training resources	section_2/section_2_1/section_2_1_2/recommended_evidence_2_1_2	recommended_evidence_2_1_2	1011	\N
10960	2.1.2 Training programme budgeting | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_2/evidence_group_2_1_2/evidence_upload_2_1_2	evidence_upload_2_1_2	1011	\N
10961	Recommended evidence sources	List of M&E metrics used to monitor training quality and learning\nAvailable data recorded and mapped against key quality metrics (e.g. recruitment, retention, attendance, achievement, progression) \nUse of digital tools to monitor and evaluate teaching and learning outcomes	section_2/section_2_1/section_2_1_3/recommended_evidence_2_1_3	recommended_evidence_2_1_3	1011	\N
10962			section_2/section_2_1/section_2_1_3/evidence_group_2_1_3	evidence_group_2_1_3	1011	\N
10963	Evidence name		section_2/section_2_1/section_2_1_3/evidence_group_2_1_3/evidence_name_2_1_3	evidence_name_2_1_3	1011	\N
10964	2.1.3. Institutional leadership capacity to engage with industry | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_3/evidence_group_2_1_3/evidence_upload_2_1_3	evidence_upload_2_1_3	1011	\N
10965	Recommended evidence sources	Staff recruitment plan to attract and retain qualified expert instructors \nInstructors receive regular continuous professional development (CPD) defined through needs assessments  \nInstructor observations and assessments  \nFaculty years of experience and specialisation	section_2/section_2_1/section_2_1_4/recommended_evidence_2_1_4	recommended_evidence_2_1_4	1011	\N
10966			section_2/section_2_1/section_2_1_4/evidence_group_2_1_4	evidence_group_2_1_4	1011	\N
10967	Evidence name		section_2/section_2_1/section_2_1_4/evidence_group_2_1_4/evidence_name_2_1_4	evidence_name_2_1_4	1011	\N
10968	2.1.4. Mission, vision and goals aligned with employer needs | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_4/evidence_group_2_1_4/evidence_upload_2_1_4	evidence_upload_2_1_4	1011	\N
10969	Recommended evidence sources	Records of leadership team experience and expertise, and resources\nInstitution's organisational structure\nRecords of management and planning meetings \nExamples of digital tools being employed to support effective training programme management	section_2/section_2_1/section_2_1_5/recommended_evidence_2_1_5	recommended_evidence_2_1_5	1011	\N
10970			section_2/section_2_1/section_2_1_5/evidence_group_2_1_5	evidence_group_2_1_5	1011	\N
10971	Evidence name		section_2/section_2_1/section_2_1_5/evidence_group_2_1_5/evidence_name_2_1_5	evidence_name_2_1_5	1011	\N
10972	2.1.5. Strategic planning linked to identified skills needs | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_5/evidence_group_2_1_5/evidence_upload_2_1_5	evidence_upload_2_1_5	1011	\N
10973	Recommended evidence sources	Recorded training programme approval processes\nExamples of training programmes being developed and reviewed in consultation with employers \nExamples of learners being consulted on programme development	section_2/section_2_2/section_2_2_1/recommended_evidence_2_2_1	recommended_evidence_2_2_1	1011	\N
10974			section_2/section_2_2/section_2_2_1/evidence_group_2_2_1	evidence_group_2_2_1	1011	\N
10975	Evidence name		section_2/section_2_2/section_2_2_1/evidence_group_2_2_1/evidence_name_2_2_1	evidence_name_2_2_1	1011	\N
10976	2.2.1. Procedures for training programme development and approval | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_1/evidence_group_2_2_1/evidence_upload_2_2_1	evidence_upload_2_2_1	1011	\N
10977	Recommended evidence sources	Evidence of a defined credit and assessment processes \n Examples of employers included in skills assessment to verify certification\n Assessment processes are widely understood by learners, instructors and employers	section_2/section_2_2/section_2_2_2/recommended_evidence_2_2_2	recommended_evidence_2_2_2	1011	\N
10978			section_2/section_2_2/section_2_2_2/evidence_group_2_2_2	evidence_group_2_2_2	1011	\N
10979	Evidence name		section_2/section_2_2/section_2_2_2/evidence_group_2_2_2/evidence_name_2_2_2	evidence_name_2_2_2	1011	\N
10980	2.2.2. Procedures for awarding credit and assessing learning | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_2/evidence_group_2_2_2/evidence_upload_2_2_2	evidence_upload_2_2_2	1011	\N
10981	Recommended evidence sources	Evidence of designated QA resource, polices and practices\n Defined programme quality management roles and responsibilities \n Records from programme reviews (internal inspections)	section_2/section_2_2/section_2_2_3/recommended_evidence_2_2_3	recommended_evidence_2_2_3	1011	\N
10982			section_2/section_2_2/section_2_2_3/evidence_group_2_2_3	evidence_group_2_2_3	1011	\N
10983	Evidence name		section_2/section_2_2/section_2_2_3/evidence_group_2_2_3/evidence_name_2_2_3	evidence_name_2_2_3	1011	\N
10984	2.2.3. Internal Quality Assurance (QA) processes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_3/evidence_group_2_2_3/evidence_upload_2_2_3	evidence_upload_2_2_3	1011	\N
10985	Recommended evidence sources	Examples of training programme policies and procedures\n Records of implementation of training programme policies/procedures	section_2/section_2_2/section_2_2_4/recommended_evidence_2_2_4	recommended_evidence_2_2_4	1011	\N
10986			section_2/section_2_2/section_2_2_4/evidence_group_2_2_4	evidence_group_2_2_4	1011	\N
10987	Evidence name		section_2/section_2_2/section_2_2_4/evidence_group_2_2_4/evidence_name_2_2_4	evidence_name_2_2_4	1011	\N
10988	2.2.4. Implementation of policies/ procedures related to the management of training programmes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_4/evidence_group_2_2_4/evidence_upload_2_2_4	evidence_upload_2_2_4	1011	\N
10989	Recommended evidence sources	Published training programme entry requirements aligned with programme level \n Evidence of processes for setting entry requirements \n Admissions Policy	section_2/section_2_2/section_2_2_5/recommended_evidence_2_2_5	recommended_evidence_2_2_5	1011	\N
10990			section_2/section_2_2/section_2_2_5/evidence_group_2_2_5	evidence_group_2_2_5	1011	\N
10991	Evidence name		section_2/section_2_2/section_2_2_5/evidence_group_2_2_5/evidence_name_2_2_5	evidence_name_2_2_5	1011	\N
10992	2.2.5. Entry Requirement policy | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_5/evidence_group_2_2_5/evidence_upload_2_2_5	evidence_upload_2_2_5	1011	\N
10994	* Hidden Form Type variable		form_type	form_type	1011	\N
9378	Hidden User application		_appUser	_appUser	9152	\N
9379	Section 2:Quality		section_2	section_2	9152	\N
9380	2.1. Managing the Quality of Training		section_2/section_2_1	section_2_1	9152	\N
9381	2.1.1 Management of Training Resources		section_2/section_2_1/section_2_1_1	section_2_1_1	9152	\N
9382	Objective	Management of training resources ensures well equipped classrooms and workshops	section_2/section_2_1/section_2_1_1/objective_2_1_1	objective_2_1_1	9152	\N
9383	Review Questions	Do classrooms have up to date equipment and resources?\nAre there regular reviews of teaching and learning resources (human and physical) to ensure they are kept up-to-date?\nAre stakeholders (employers, instructors, learners etc.) consulted on the quality and relevance of teaching and learning resources?\nAre instructors given CPD to use new equipment?	section_2/section_2_1/section_2_1_1/review_questions_2_1_1	review_questions_2_1_1	9152	\N
9384	Recommended evidence sources	Learning resource plan\nEvidence of procurement of new resources\nWell equipped classrooms\nInstructors confidently using new equipment	section_2/section_2_1/section_2_1_1/evidence_2_1_1	evidence_2_1_1	9152	\N
9385	Quantifiable data	Ratio of tools/equipment to students \nPercentage of classrooms that up to date technology and resources (e.g. audio-visual aids equipment) \nNumber of Innovative Laboratories (Business incubation lab, greening technology lab, virtual lab, etc.)	section_2/section_2_1/section_2_1_1/quantifiable_data_2_1_1	quantifiable_data_2_1_1	9152	\N
9386	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_1/section_2_1_1/stakeholders_2_1_1	stakeholders_2_1_1	9152	\N
9387	Recommended Documentation	Records from teaching and learning resource reviews	section_2/section_2_1/section_2_1_1/documentation_2_1_1	documentation_2_1_1	9152	\N
9388	Stakeholder responses	Records of new equipment procurement	section_2/section_2_1/section_2_1_1/answers_2_1_1	answers_2_1_1	9152	\N
7279	Score		section_1/section_1_1/section_1_1_1/score_1_1_1	score_1_1_1	1014	\N
9389	Evidence available?	Records of instructor training to use new equipment	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	evidence_available_2_1_1	9152	\N
9390			section_2/section_2_1/section_2_1_1/group_in9zq40	group_in9zq40	9152	\N
9391	Evidence name		section_2/section_2_1/section_2_1_1/group_in9zq40/evidence_collected_2_1_1	evidence_collected_2_1_1	9152	\N
9393	2.1.2 Training programme budgeting		section_2/section_2_1/section_2_1_2	section_2_1_2	9152	\N
9394	Objective		section_2/section_2_1/section_2_1_2/objective_2_1_2	objective_2_1_2	9152	\N
9395	Review Questions	Does the institution have defined financial processes and policies for resourcing training programmes?\nDoes the institution employ digital financial tools to support effective financial programme management?\nDo programmes have sufficient budget for their successful delivery?	section_2/section_2_1/section_2_1_2/review_questions_2_1_2	review_questions_2_1_2	9152	\N
9396	Recommended evidence sources	Recorded financial processes, \nProgramme budget allocation \nFinancial management tools, including monitoring and evaluation systems \nWell developed procurement processes that supports the purchasing of up-to-date training resources	section_2/section_2_1/section_2_1_2/evidence_2_1_2	evidence_2_1_2	9152	\N
9397	Quantifiable data	Percentage of programmes that have resourced budget plans	section_2/section_2_1/section_2_1_2/quantifiable_data_2_1_2	quantifiable_data_2_1_2	9152	\N
9398	Recommended stakeholders for consultation	Finance and administration staff,	section_2/section_2_1/section_2_1_2/stakeholders_2_1_2	stakeholders_2_1_2	9152	\N
9399	Recommended Documentation	Financial processes	section_2/section_2_1/section_2_1_2/documentation_2_1_2	documentation_2_1_2	9152	\N
9400	Stakeholder responses	Programme budget records	section_2/section_2_1/section_2_1_2/answers_2_1_2	answers_2_1_2	9152	\N
9401	Evidence available?		section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	evidence_available_2_1_2	9152	\N
9402			section_2/section_2_1/section_2_1_2/group_in9zq40_001	group_in9zq40_001	9152	\N
9403	Evidence name		section_2/section_2_1/section_2_1_2/group_in9zq40_001/evidence_collected_2_1_2	evidence_collected_2_1_2	9152	\N
9404	2.1.2 Training programme budgeting | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_1/section_2_1_2/group_in9zq40_001/Upload_evidences_001	Upload_evidences_001	9152	\N
9405	2.2. Quality Policies and Processes		section_2/section_2_2	section_2_2	9152	\N
9406	2.2.1. Procedures for training programme development and approval		section_2/section_2_2/section_2_2_1	section_2_2_1	9152	\N
9407	Objective	Defined training programme development and approval process that ensures programmes meet local and national skills demand	section_2/section_2_2/section_2_2_1/objective_2_2_1	objective_2_2_1	9152	\N
9408	Review Questions	Is there an agreed training programme development and approval processes and criteria?\nAre training programme regularly reviewed to ensure relevance to local and national skills needs?\nAre employers involved in the training programme the development and approval process?\nDoes the institution produce training programme descriptions that include information on curriculum, learning outcomes, and assessment?	section_2/section_2_2/section_2_2_1/review_questions_2_2_1	review_questions_2_2_1	9152	\N
9409	Recommended evidence sources	Recorded training programme approval processes\nExamples of training programmes being developed and reviewed in consultation with employers \nExamples of learners being consulted on programme development	section_2/section_2_2/section_2_2_1/evidence_2_2_1	evidence_2_2_1	9152	\N
9410	Quantifiable data	Percentage of programmes approved through the recorded process\n Number of accredited programmes \n Percentage of programmes reviewed in the last 12 months	section_2/section_2_2/section_2_2_1/quantifiable_data_2_2_1	quantifiable_data_2_2_1	9152	\N
9411	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_2/section_2_2_1/stakeholders_2_2_1	stakeholders_2_2_1	9152	\N
9412	Recommended Documentation	Record of training programme development and approval processes,	section_2/section_2_2/section_2_2_1/documentation_2_2_1	documentation_2_2_1	9152	\N
9413	Stakeholder answers	Training Calendar	section_2/section_2_2/section_2_2_1/answers_2_2_1	answers_2_2_1	9152	\N
9414	Evidence available?	List of accredited programmes	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	evidence_available_2_2_1	9152	\N
9415			section_2/section_2_2/section_2_2_1/group_in9zq40_005	group_in9zq40_005	9152	\N
9416	Evidence name		section_2/section_2_2/section_2_2_1/group_in9zq40_005/evidence_collected_2_2_1	evidence_collected_2_2_1	9152	\N
9417	2.2.1. Procedures for training programme development and approval | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_1/group_in9zq40_005/Upload_evidences_005	Upload_evidences_005	9152	\N
9418	2.2.2. Procedures for awarding credit and assessing learning		section_2/section_2_2/section_2_2_2	section_2_2_2	9152	\N
9419	Objective	Are there a defined and published assessment and credit awarding processes shared with learners?\nAre instructors trained to effectively assess learners?\nAre employers included in learner assessment?	section_2/section_2_2/section_2_2_2/objective_2_2_2	objective_2_2_2	9152	\N
9420	Review Questions		section_2/section_2_2/section_2_2_2/review_questions_2_2_2	review_questions_2_2_2	9152	\N
9421	Recommended evidence sources	Evidence of a defined credit and assessment processes \n Examples of employers included in skills assessment to verify certification\n Assessment processes are widely understood by learners, instructors and employers	section_2/section_2_2/section_2_2_2/evidence_2_2_2	evidence_2_2_2	9152	\N
9422	Quantifiable data	Percentage of programmes that have defined assessment processes\n Percentage of learners who are formally assessed as part of their programmes?	section_2/section_2_2/section_2_2_2/quantifiable_data_2_2_2	quantifiable_data_2_2_2	9152	\N
9423	Recommended stakeholders for consultation	Instructors,	section_2/section_2_2/section_2_2_2/stakeholders_2_2_2	stakeholders_2_2_2	9152	\N
9424	Recommended Documentation	Records of training programme assessment and credit awarding processes	section_2/section_2_2/section_2_2_2/documentation_2_2_2	documentation_2_2_2	9152	\N
9425	Stakeholder answers	Examples of conducted learner assessments	section_2/section_2_2/section_2_2_2/answers_2_2_2	answers_2_2_2	9152	\N
9426	Evidence available?		section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	evidence_available_2_2_2	9152	\N
9427			section_2/section_2_2/section_2_2_2/group_in9zq40_006	group_in9zq40_006	9152	\N
9428	Evidence name		section_2/section_2_2/section_2_2_2/group_in9zq40_006/evidence_collected_2_2_2	evidence_collected_2_2_2	9152	\N
9429	2.2.2. Procedures for awarding credit and assessing learning | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_2/group_in9zq40_006/Upload_evidences_006	Upload_evidences_006	9152	\N
9430	2.2.3. Internal Quality Assurance (QA) processes		section_2/section_2_2/section_2_2_3	section_2_2_3	9152	\N
9431	Objective	Application of QA strategy and processes that ensure an improved level of learning outcomes and training delivery	section_2/section_2_2/section_2_2_3/objective_2_2_3	objective_2_2_3	9152	\N
9432	Review Questions	Is there an institution QA strategy and/or approach supported with appropriate resources and policies?\nAre there records of programme reviews (inspections, looking at key programme data)?\nAre there staff members with assigned QA roles?\nDoes the institution receive external inspections/reviews?	section_2/section_2_2/section_2_2_3/review_questions_2_2_3	review_questions_2_2_3	9152	\N
9433	Recommended evidence sources	Evidence of designated QA resource, polices and practices\n Defined programme quality management roles and responsibilities \n Records from programme reviews (internal inspections)	section_2/section_2_2/section_2_2_3/evidence_2_2_3	evidence_2_2_3	9152	\N
9434	Quantifiable data	Number of internal QA reviews/inspections conducted in the last 12 months\n Number of external QA reviews/inspections conducted in the last 12 months\n Percentage of programmes that have been QA by the institution in the last 12 months	section_2/section_2_2/section_2_2_3/quantifiable_data_2_2_3	quantifiable_data_2_2_3	9152	\N
9435	Recommended stakeholders for consultation	Programme managers,	section_2/section_2_2/section_2_2_3/stakeholders_2_2_3	stakeholders_2_2_3	9152	\N
9436	Recommended Documentation	Institution's Quality Assurance (QA) policy and procedures	section_2/section_2_2/section_2_2_3/documentation_2_2_3	documentation_2_2_3	9152	\N
9437	Stakeholder answers	Records from QA reviews/inspections (internal/external)	section_2/section_2_2/section_2_2_3/answers_2_2_3	answers_2_2_3	9152	\N
9438	Evidence available?		section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	evidence_available_2_2_3	9152	\N
9439			section_2/section_2_2/section_2_2_3/group_in9zq40_007	group_in9zq40_007	9152	\N
9440	Evidence name		section_2/section_2_2/section_2_2_3/group_in9zq40_007/evidence_collected_2_2_3	evidence_collected_2_2_3	9152	\N
9441	2.2.3. Internal Quality Assurance (QA) processes | Evidences	Click the '+' to upload more than one evidence for this criteria	section_2/section_2_2/section_2_2_3/group_in9zq40_007/Upload_evidences_007	Upload_evidences_007	9152	\N
6160	hidden		hidden	\N	4251	\N
6161	Institution Name		Institution_Name	\N	4251	\N
6162	Institution Logo		Institution_Logo	\N	4251	\N
6163	Primary Location		group_uz3tz41	group_uz3tz41	4251	\N
6164	Address		group_uz3tz41/Address	\N	4251	\N
6165	region		group_uz3tz41/region	\N	4251	\N
6166	governorate		group_uz3tz41/governorate	\N	4251	\N
6167	Other Locations		Other_Locations	\N	4251	\N
6168	Contact Information		group_qq8ao31	group_qq8ao31	4251	\N
6169	Focal Point Name		group_qq8ao31/Focal_Point_Name	\N	4251	\N
6170	Email	Standard email validation	group_qq8ao31/Email	\N	4251	\N
6171	Mobile phone	Starts with 05, 10 digits total	group_qq8ao31/Mobile_phone	\N	4251	\N
6172	Telephone	Starts with 0, 9 digits total	group_qq8ao31/Telephone	\N	4251	\N
6173	Year of Establishment	Four digits between 1900 and today's year	Year_of_Establishment	Year_of_Establishment	4251	\N
6174	Total Surface Area (m2)	Up to 1 decimal place; need to determine a min and a max	Total_Surface_Area_m2	\N	4251	\N
6175	Available facilities		Available_facilities	\N	4251	\N
6176	Accreditation body		Accreditation_body	\N	4251	\N
6177	TVET Programs Level		TVET_Programs_Level	\N	4251	\N
6178	Number of Programs		Number_of_Programs	\N	4251	\N
6179	Training Programs Economic Sectors		Training_Programs_Economic_Sectors	\N	4251	\N
6180	Number of full-time students		Number_of_full_time_students	\N	4251	\N
6181	Number of part-time students		Number_of_part_time_students	\N	4251	\N
6182	Age group of students trained		Age_group_of_students_trained	\N	4251	\N
6183	Any other relevant background information		Any_other_relevant_b_ckground_information	\N	4251	\N
7114			group	group	1012	\N
7115	Infrastructure		group/group_jk5ka38	group_jk5ka38	1012	\N
7116	Infrastructure capacity	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/Infrastructure_capacity	Infrastructure_capacity	1012	\N
7117	Female facilities	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/Female_facilities	Female_facilities	1012	\N
7118	Well-equipped classroom	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/Well_equipped_classroom	Well_equipped_classroom	1012	\N
7119	PWD accessibility	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/PWD_accessibility	PWD_accessibility	1012	\N
7120	Safe training environment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/Safe_training_environment	Safe_training_environment	1012	\N
7121	Attractive learning and training environment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38/Attractive_learning_training	Attractive_learning_training	1012	\N
7122	Equipment		group/group_jk5ka38_001	group_jk5ka38_001	1012	\N
7123	Teaching/training equipment availability	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_001/Teaching_training_equipment	Teaching_training_equipment	1012	\N
7124	Digitized equipment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_001/Digitized_equipment	Digitized_equipment	1012	\N
7125	Green equipment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_001/Green_equipment	Green_equipment	1012	\N
7126	Greening		group/group_jk5ka38_002	group_jk5ka38_002	1012	\N
7127	Greening policy	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Greening_policy	Greening_policy	1012	\N
7128	Green building	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_building	Green_building	1012	\N
7129	Green strategy	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_strategy	Green_strategy	1012	\N
7130	Solar energy	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Solar_energy	Solar_energy	1012	\N
7131	Renewable energy	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Renewable_energy	Renewable_energy	1012	\N
7132	Water conservation plan	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Water_conservation_plan	Water_conservation_plan	1012	\N
7133	Recycling Program	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Recycling_Program	Recycling_Program	1012	\N
7134	Green Equipment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_Equipment_001	Green_Equipment_001	1012	\N
7135	Zero emission economy	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Zero_emission_economy	Zero_emission_economy	1012	\N
7136	Greenhouse emissions	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Greenhouse_emissions	Greenhouse_emissions	1012	\N
7137	Green Roof	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_Roof	Green_Roof	1012	\N
7138	Green campus	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_campus	Green_campus	1012	\N
7139	Green Space	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Green_Space	Green_Space	1012	\N
7140	Carbon off-set reduction	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_002/Carbon_offset_reduction	Carbon_offset_reduction	1012	\N
7141	Inclusion		group/group_jk5ka38_003	group_jk5ka38_003	1012	\N
7142	How many female board members?		group/group_jk5ka38_003/Female_board_members	Female_board_members	1012	\N
7143	How many women in adminstration (Dis: Mid/Senior levels)?		group/group_jk5ka38_003/Women_in_adminstration	Women_in_adminstration	1012	\N
7144	How many Female Faculty (Dis: Mid/Senior levels)?		group/group_jk5ka38_003/Female_Faculty	Female_Faculty	1012	\N
7145	Admission policy (Dis by Gender, PWD, marginalized, poor)	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/Admission_policy	Admission_policy	1012	\N
7146	Inclusion practices	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/Inclusion_practices	Inclusion_practices	1012	\N
7147	Inclusion procedures	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/Inclusion_procedures	Inclusion_procedures	1012	\N
7148	PWD accessibility	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/PWD_accessibility_001	PWD_accessibility_001	1012	\N
7149	Learners voice in programming	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/Learners_voice_in_programming	Learners_voice_in_programming	1012	\N
7150	Inclusion Policies (Dis by types)	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_003/Inclusion_Policies	Inclusion_Policies	1012	\N
7151	Relevancy		group/group_jk5ka38_004	group_jk5ka38_004	1012	\N
7152	Labour market needs	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_004/Labour_market_needs	Labour_market_needs	1012	\N
7153	TVET-PSEs WBL models	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_004/TVET_PSEs_WBL_models	TVET_PSEs_WBL_models	1012	\N
7154	Employability skills	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_004/Employability_skills	Employability_skills	1012	\N
7155	Demand-driven programs	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_004/Demand_driven_programs	Demand_driven_programs	1012	\N
7156	Digitization		group/group_jk5ka38_005	group_jk5ka38_005	1012	\N
7157	Registry	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Registry	Registry	1012	\N
7158	Monitoring and evaluation system	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Monitoring_evaluation_system	Monitoring_evaluation_system	1012	\N
7159	Campus platform for teachers	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Campus_platform_teachers	Campus_platform_teachers	1012	\N
7160	Capacity assessment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Capacity_assessment	Capacity_assessment	1012	\N
7161	Simulation programs	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Simulation_programs	Simulation_programs	1012	\N
7162	On-line training modules	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/Online_training_modules	Online_training_modules	1012	\N
7163	WBL	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_005/WBL	WBL	1012	\N
7164	Partnerships		group/group_jk5ka38_006	group_jk5ka38_006	1012	\N
7166	Financial	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/Financial	Financial	1012	\N
7167	Strategic	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/Strategic	Strategic	1012	\N
7168	Data exchange	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/Data_exchange	Data_exchange	1012	\N
7169	Technical	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/Technical	Technical	1012	\N
7170	Employment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/Employment	Employment	1012	\N
7171	On Job training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_006/On_Job_training	On_Job_training	1012	\N
7172	Training		group/group_jk5ka38_007	group_jk5ka38_007	1012	\N
7173	Accredited training (Levels, i.e., entry, intermediate, advanced)	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Accredited_training	Accredited_training	1012	\N
7174	Modernized training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Modernized_training	Modernized_training	1012	\N
7175	Relevant training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Relevant_training	Relevant_training	1012	\N
7176	Learning assessment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Learning_assessment	Learning_assessment	1012	\N
7177	Training assessment	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Training_assessment	Training_assessment	1012	\N
7178	DACUM Model	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/DACUM_Model	DACUM_Model	1012	\N
7179	Inclusive training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Inclusive_training	Inclusive_training	1012	\N
7180	Safe training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Safe_training	Safe_training	1012	\N
7181	Greening training	Please provide additional details; if not applicable, enter N/A	group/group_jk5ka38_007/Greening_training	Greening_training	1012	\N
7182	Curriculum		group/group_jk5ka38_008	group_jk5ka38_008	1012	\N
7183	Accredited curriculum		group/group_jk5ka38_008/Accredited_curriculum	Accredited_curriculum	1012	\N
7184	Modernized curriculum		group/group_jk5ka38_008/Modernized_curriculum	Modernized_curriculum	1012	\N
7185	Relevant curriculum (Levels, i.e., entry, intermediate, advanced)		group/group_jk5ka38_008/Relevant_curriculum	Relevant_curriculum	1012	\N
7186	Teaching assessment		group/group_jk5ka38_008/Teaching_assessment	Teaching_assessment	1012	\N
7187	Inclusive curriculum		group/group_jk5ka38_008/Inclusive_curriculum	Inclusive_curriculum	1012	\N
7188	Greening curriculum		group/group_jk5ka38_008/Greening_curriculum	Greening_curriculum	1012	\N
7189	Enrollment, Graduation, and Employment		group/group_jk5ka38_009	group_jk5ka38_009	1012	\N
7190	Outreach procedures		group/group_jk5ka38_009/Outreach_procedures	Outreach_procedures	1012	\N
7191	Youth-led awareness campaigns		group/group_jk5ka38_009/Youth_awareness_campaigns	Youth_awareness_campaigns	1012	\N
7192	Facility-led awareness campaigns		group/group_jk5ka38_009/Facility_awareness_campaigns	Facility_awareness_campaigns	1012	\N
7193	What is the enrollment rate?		group/group_jk5ka38_009/Enrollment_rate	Enrollment_rate	1012	\N
7194	What is the graduation rate?		group/group_jk5ka38_009/Graduation_rate	Graduation_rate	1012	\N
7195	What is the employment rate?		group/group_jk5ka38_009/Employment_rate	Employment_rate	1012	\N
7196	Scholarships		group/group_jk5ka38_010	group_jk5ka38_010	1012	\N
7197	Scholarship policy		group/group_jk5ka38_010/Scholarship_policy	Scholarship_policy	1012	\N
7198	Scholarship program		group/group_jk5ka38_010/Scholarship_program	Scholarship_program	1012	\N
7199	Funds allocated		group/group_jk5ka38_010/Funds_allocated	Funds_allocated	1012	\N
7200	How many Scholarships are accessible (Dis by Gender, PWD, marginalized, poor)?		group/group_jk5ka38_010/Scholarships_accessibility	Scholarships_accessibility	1012	\N
7201	Career advice and guidance		group/group_jk5ka38_011	group_jk5ka38_011	1012	\N
7202	Career Counselling		group/group_jk5ka38_011/Career_Counselling	Career_Counselling	1012	\N
7203	Networking		group/group_jk5ka38_011/Networking	Networking	1012	\N
7204	Mentorship		group/group_jk5ka38_011/Mentorship	Mentorship	1012	\N
7205	Self-employment support		group/group_jk5ka38_011/Self_employment_support	Self_employment_support	1012	\N
7206	Apprenticeship arrangement		group/group_jk5ka38_011/Apprenticeship_arrangement	Apprenticeship_arrangement	1012	\N
7207	Employability training		group/group_jk5ka38_011/Employability_training	Employability_training	1012	\N
7208	Job fair		group/group_jk5ka38_011/Job_fair	Job_fair	1012	\N
7209	Section status		fup_status	fup_status	1012	\N
7210	Status		fup_status/fup_status_select	fup_status_select	1012	\N
7211	Validation status		fup_status/fup_validation_status	fup_validation_status	1012	\N
7212	Validator comment		fup_status/fup_comment	fup_comment	1012	\N
7213	4.1. Introduction of Green skills and practices		group_ey53t25	group_ey53t25	1013	\N
7214	Please upload supporting documentation	Recommended evidences include: Green campus policies and procedures, Green focused training materials, Green public information campaign records and materials, Green strategy and policies	group_ey53t25/text-documentation-1	text-documentation-1	1013	\N
7215	Please select the category/categories associated with this evidence (test versioning)		group_ey53t25/Please_select_the_ca_d_with_this_evidence	Please_select_the_ca_d_with_this_evidence	1013	\N
7216	This is a new Question		group_ey53t25/This_is_a_new_Question	\N	1013	\N
7217	4.1.1 - Green Campus		group_ey53t25/group_cs0xw85	group_cs0xw85	1013	\N
7218	Review Template		group_ey53t25/group_cs0xw85/group_dk1cp80	group_dk1cp80	1013	\N
7219	Review Questions: Are there available green campus resources (recycling bins, use of renewable materials, energy etc.)? Do campus buildings integrate environmental design elements, such as; solar panels, smart lighting systems?  (test versioning)		group_ey53t25/group_cs0xw85/group_dk1cp80/Review_Questions_Ar_art_lighting_systems	Review_Questions_Ar_art_lighting_systems	1013	\N
7220	Recommended evidence sources: Evidence of green campus resources for recycling and carbon off-set reduction; Evidence of green building (e.g. green roof, smart lighting); Evidence of green energy sources (solar etc.), water conservation  (test versioning)		group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_evidence_water_conservation	Recommended_evidence_water_conservation	1013	\N
7221	Quantifiable data: Quantity of green campus resources (recycling bins, use of renewable materials etc.); Data on emissions, recycling, renewable energy generation and water conservation  (test versioning)		group_ey53t25/group_cs0xw85/group_dk1cp80/Quantifiable_data_Q_d_water_conservation	Quantifiable_data_Q_d_water_conservation	1013	\N
7222	Recommended stakeholders for consultation: Assigned Green lead(s)/champions; Institution leadership team (test versioning)		group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_stakehol_tion_leadership_team	Recommended_stakehol_tion_leadership_team	1013	\N
7223	Recommended Documentation: Green campus policies and procedures/Recycling Program; List of Green building and energy resources; Water conservation plan (test versioning)		group_ey53t25/group_cs0xw85/group_dk1cp80/Recommended_Document_er_conservation_plan	Recommended_Document_er_conservation_plan	1013	\N
7224	This is another new question		group_ey53t25/group_cs0xw85/group_dk1cp80/This_is_another_new_question	\N	1013	\N
7225	Scoring		group_ey53t25/group_cs0xw85/group_ff3wc70	group_ff3wc70	1013	\N
7226	Please score the TVET according to the following criteria:		group_ey53t25/group_cs0xw85/group_ff3wc70/Q1	Q1	1013	\N
7227	Please provide a narrative justification and comment on the category status  (test versioning)		group_ey53t25/group_cs0xw85/group_ff3wc70/text_narrative_justification-0	text_narrative_justification-0	1013	\N
7228	Please provide description of the identified Capacity Building Requirements (test versioning)		group_ey53t25/group_cs0xw85/group_ff3wc70/text_capacity_building_0	text_capacity_building_0	1013	\N
7229	4.1.2 - Green Curriculum		group_ey53t25/group_ft9wv00	group_ft9wv00	1013	\N
7230	4.1.2 - Please score the TVET according to the following criteria:		group_ey53t25/group_ft9wv00/Q2	Q2	1013	\N
7231	Please provide a narrative justification and comment on the category status		group_ey53t25/group_ft9wv00/text_narrative_justification-1	text_narrative_justification-1	1013	\N
7232	Please provide description of the identified Capacity Building Requirements		group_ey53t25/group_ft9wv00/text_capacity_building_1	text_capacity_building_1	1013	\N
7233	4.1.3 - Green Culture		group_ey53t25/group_nd6gq57	group_nd6gq57	1013	\N
7234	4.1.3 - Please score the TVET according to the following criteria:		group_ey53t25/group_nd6gq57/Q3	Q3	1013	\N
7235	Please provide a narrative justification and comment on the category status		group_ey53t25/group_nd6gq57/text_narrative_justification-2	text_narrative_justification-2	1013	\N
7236	Please provide description of the identified Capacity Building Requirements		group_ey53t25/group_nd6gq57/text_capacity_building_2	text_capacity_building_2	1013	\N
7237	4.1.4 - Green community		group_ey53t25/group_zi3wn61	group_zi3wn61	1013	\N
7238	4.1.4 - Please score the TVET according to the following criteria:		group_ey53t25/group_zi3wn61/Q4	Q4	1013	\N
7239	Please provide a narrative justification and comment on the category status		group_ey53t25/group_zi3wn61/text_narrative_justification_2	text_narrative_justification_2	1013	\N
7240	Please provide description of the identified Capacity Building Requirements		group_ey53t25/group_zi3wn61/text_capacity_building_3	text_capacity_building_3	1013	\N
7241	4.1.5 - Green Strategy		group_ey53t25/group_fs5hp55	group_fs5hp55	1013	\N
7242	4.1.5 Please score the TVET according to the following criteria:		group_ey53t25/group_fs5hp55/Q5	Q5	1013	\N
7243	Please provide a narrative justification and comment on the category status		group_ey53t25/group_fs5hp55/text_narrative_justification-3	text_narrative_justification-3	1013	\N
7244	Please provide description of the identified Capacity Building Requirements		group_ey53t25/group_fs5hp55/text_capacity_building_4	text_capacity_building_4	1013	\N
7245			C1	C1	1013	\N
7246			C2	C2	1013	\N
7247			C3	C3	1013	\N
7248			C4	C4	1013	\N
7249			C5	C5	1013	\N
7250			C6	C6	1013	\N
7251			C7	C7	1013	\N
7252			C8	C8	1013	\N
7253			C9	C9	1013	\N
7254			C10	C10	1013	\N
7255			C11	C11	1013	\N
7256			C12	C12	1013	\N
7257			C13	C13	1013	\N
7258			C14	C14	1013	\N
7259			C15	C15	1013	\N
7260			C16	C16	1013	\N
7261			C17	C17	1013	\N
7262			C18	C18	1013	\N
7263			C19	C19	1013	\N
7264			C20	C20	1013	\N
7265			T1	T1	1013	\N
7266	Score		group_eg8qf61	group_eg8qf61	1013	\N
7267	Total Score for Introduction  Green skills and practices : ${T1}		group_eg8qf61/Total_Score_T1	Total_Score_T1	1013	\N
7268	Section 1: Relevance		section_1	section_1	1014	\N
7269	1.1. Employer engagement in institutional governance and leadership		section_1/section_1_1	section_1_1	1014	\N
7270	1.1.1. Established employer network		section_1/section_1_1/section_1_1_1	section_1_1_1	1014	\N
7271	Evidence [here] (https://drive.google.com/drive/folders/1cl8Y1_Jdi3kQqwnoqx0uTH9ep8lkOzQI?usp=sharing)		section_1/section_1_1/section_1_1_1/Evidence_here_htt_p8lkOzQI_usp_sharing	\N	1014	\N
7272	Review Questions	Does the institution have an employer database? Does the institution hold regular employer forums to discuss local skills demand and gaps, work-based learning (WBL) opportunities/activities?  Are there members of staff with designated roles and responsibilities for stakeholder and employer engagement activities? Does the institution have formal partnership agreements with employers ?	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1014	\N
7273	Recommended evidence sources	Established employer and stakeholder partnership network, Membership of Industry Advisory Board(s), Formal partnerships with private sector stakeholders and employers	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1014	\N
7274	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1014	\N
7275	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1014	\N
7276	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1014	\N
7277	Identified Capacity Building Requirements		section_1/section_1_1/section_1_1_1/capacity_building_requirements_1_1_1	capacity_building_requirements_1_1_1	1014	\N
7278	Facilitator Comments		section_1/section_1_1/section_1_1_1/facilitator_comments_1_1_1	facilitator_comments_1_1_1	1014	\N
7280	1.1.2. Employers embedded in VET institution planning and governance		section_1/section_1_1/section_1_1_2	section_1_1_2	1014	\N
7281	Review Questions	Are there employer/industry representatives members in institution governance committees (Board etc)? Do employers/industry representatives have a formal and defined roles and responsibilities on governance committees? Are VET institution planning decisions made in consultation with employers?	section_1/section_1_1/section_1_1_2/review_questions_1_1_2	review_questions_1_1_2	1014	\N
7282	Recommended evidence sources	Institution governance forum membership includes employers, Examples of employers contributing to institutional planning and governance, Defined governance roles and responsibilities	section_1/section_1_1/section_1_1_2/evidence_1_1_2	evidence_1_1_2	1014	\N
7283	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers, Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_2/quantifiable_data_1_1_2	quantifiable_data_1_1_2	1014	\N
7284	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_2/stakeholders_1_1_2	stakeholders_1_1_2	1014	\N
7285	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_2/documentation_1_1_2	documentation_1_1_2	1014	\N
7286	Identified Capacity Building Requirements		section_1/section_1_1/section_1_1_2/capacity_building_requirements_1_1_2	capacity_building_requirements_1_1_2	1014	\N
7287	Facilitator Comments		section_1/section_1_1/section_1_1_2/facilitator_comments_1_1_2	facilitator_comments_1_1_2	1014	\N
7288	Score		section_1/section_1_1/section_1_1_2/score_1_1_2	score_1_1_2	1014	\N
7289	1.1.3. Institutional leadership capacity to engage with industry		section_1/section_1_1/section_1_1_3	section_1_1_3	1014	\N
7290	Review Questions	Do Institutional leaders have an up to date understanding of local, and national, employer skills demand and industry practices?   How do institutional leaders keep their technical understanding and skills up to date? Do leaders have regular formal and informal meetings with employers and industry representatives?	section_1/section_1_1/section_1_1_3/review_questions_1_1_1_001	review_questions_1_1_1_001	1014	\N
7291	Recommended evidence sources	Leaders demonstrate an up to date understanding of skills demand and industry practices, Leaders regularly have meetings with employers and industry representatives	section_1/section_1_1/section_1_1_3/evidence_1_1_1_001	evidence_1_1_1_001	1014	\N
7292	Quantifiable data	Number of meetings (per month) scheduled between institution leaders and employers, Percentage of leadership team who have an up to date understanding of industry practice	section_1/section_1_1/section_1_1_3/quantifiable_data_1_1_1_001	quantifiable_data_1_1_1_001	1014	\N
7293	Recommended stakeholders for consultation	IInstitution leadership team	section_1/section_1_1/section_1_1_3/stakeholders_1_1_1_001	stakeholders_1_1_1_001	1014	\N
7294	Recommended Documentation	IInstitution leaders' CVs	section_1/section_1_1/section_1_1_3/documentation_1_1_1_001	documentation_1_1_1_001	1014	\N
7295	Identified Capacity Building Requirements		section_1/section_1_1/section_1_1_3/capacity_building_requirements_1_1_1_001	capacity_building_requirements_1_1_1_001	1014	\N
7296	Facilitator Comments		section_1/section_1_1/section_1_1_3/facilitator_comments_1_1_1_001	facilitator_comments_1_1_1_001	1014	\N
7297	Score		section_1/section_1_1/section_1_1_3/score_1_1_1_001	score_1_1_1_001	1014	\N
7298	1.1.4. Mission, vision and goals aligned with employer needs		section_1/section_1_1/section_1_1_4	section_1_1_4	1014	\N
7299	Review Questions	Are there vision, mission, and goal statements? Do employers contribute to the development of the institution’s vision, mission and goals? Do the vision, mission and goals include reference to meeting industry needs? Is progress towards realisation of vision, mission and goal statements tracked?	section_1/section_1_1/section_1_1_4/review_questions_1_1_1_002	review_questions_1_1_1_002	1014	\N
7300	Recommended evidence sources	Vision, mission and goals designed in agreement with employers, Vision, mission and goals include reference to mapping to industry needs, Vision, mission and goals monitored for impact on industry needs	section_1/section_1_1/section_1_1_4/evidence_1_1_1_002	evidence_1_1_1_002	1014	\N
7301	Quantifiable data	Number of measurable vision, mission and goal KPIs that have been realised	section_1/section_1_1/section_1_1_4/quantifiable_data_1_1_1_002	quantifiable_data_1_1_1_002	1014	\N
7302	Recommended stakeholders for consultation	Institution leadership team, Board members, Employers	section_1/section_1_1/section_1_1_4/stakeholders_1_1_1_002	stakeholders_1_1_1_002	1014	\N
7303	Recommended Documentation		section_1/section_1_1/section_1_1_4/documentation_1_1_1_002	documentation_1_1_1_002	1014	\N
7304	Identified Capacity Building Requirements		section_1/section_1_1/section_1_1_4/capacity_building_requirements_1_1_1_002	capacity_building_requirements_1_1_1_002	1014	\N
7305	Facilitator Comments		section_1/section_1_1/section_1_1_4/facilitator_comments_1_1_1_002	facilitator_comments_1_1_1_002	1014	\N
7306	Score		section_1/section_1_1/section_1_1_4/score_1_1_1_002	score_1_1_1_002	1014	\N
7307	1.1.5. Strategic planning linked to identified skills needs		section_1/section_1_1/section_1_1_5	section_1_1_5	1014	\N
7308	Review Questions	Does the strategic planning process include an assessment of local and national skills needs? Are employers included in the strategic plan development process?	section_1/section_1_1/section_1_1_5/review_questions_1_1_1_003	review_questions_1_1_1_003	1014	\N
7309	Recommended evidence sources	Strategic plan references local and national current and future skills needs, Evidence-based approach to strategic planning utilising labour market information (LMI), Defined KPIs to measure progress towards medium to long-term (3 to 5 years) objectives, Employers involved in the development and measuring of the institution's strategic plan	section_1/section_1_1/section_1_1_5/evidence_1_1_1_003	evidence_1_1_1_003	1014	\N
7310	Quantifiable data	Number of employers who have contributed to the development of the strategic plan, Number of labour market data sources utilised in the development of the strategic plan (including for example) local and national skills reports, sector studies, job vacancy sites	section_1/section_1_1/section_1_1_5/quantifiable_data_1_1_1_003	quantifiable_data_1_1_1_003	1014	\N
7364	Review Questions		section_1/section_1_3/section_1_3_1/review_questions_1_1_1_009	review_questions_1_1_1_009	1014	\N
7311	Recommended stakeholders for consultation	Institution leadership team, Instructors, Employers	section_1/section_1_1/section_1_1_5/stakeholders_1_1_1_003	stakeholders_1_1_1_003	1014	\N
7312	Recommended Documentation		section_1/section_1_1/section_1_1_5/documentation_1_1_1_003	documentation_1_1_1_003	1014	\N
7313	Identified Capacity Building Requirements		section_1/section_1_1/section_1_1_5/capacity_building_requirements_1_1_1_003	capacity_building_requirements_1_1_1_003	1014	\N
7314	Facilitator Comments		section_1/section_1_1/section_1_1_5/facilitator_comments_1_1_1_003	facilitator_comments_1_1_1_003	1014	\N
7315	Score		section_1/section_1_1/section_1_1_5/score_1_1_1_003	score_1_1_1_003	1014	\N
7316	1.2.		section_1/section_1_2	section_1_2	1014	\N
7317	1.2.1.		section_1/section_1_2/section_1_2_1	section_1_2_1	1014	\N
7318	Review Questions		section_1/section_1_2/section_1_2_1/review_questions_1_1_1_004	review_questions_1_1_1_004	1014	\N
7319	Recommended evidence sources		section_1/section_1_2/section_1_2_1/evidence_1_1_1_004	evidence_1_1_1_004	1014	\N
7320	Quantifiable data		section_1/section_1_2/section_1_2_1/quantifiable_data_1_1_1_004	quantifiable_data_1_1_1_004	1014	\N
7321	Recommended stakeholders for consultation		section_1/section_1_2/section_1_2_1/stakeholders_1_1_1_004	stakeholders_1_1_1_004	1014	\N
7322	Recommended Documentation		section_1/section_1_2/section_1_2_1/documentation_1_1_1_004	documentation_1_1_1_004	1014	\N
7323	Identified Capacity Building Requirements		section_1/section_1_2/section_1_2_1/capacity_building_requirements_1_1_1_004	capacity_building_requirements_1_1_1_004	1014	\N
7324	Facilitator Comments		section_1/section_1_2/section_1_2_1/facilitator_comments_1_1_1_004	facilitator_comments_1_1_1_004	1014	\N
7325	Score		section_1/section_1_2/section_1_2_1/score_1_1_1_004	score_1_1_1_004	1014	\N
7326	1.2.2.		section_1/section_1_2/section_1_2_2	section_1_2_2	1014	\N
7327	Review Questions		section_1/section_1_2/section_1_2_2/review_questions_1_1_1_005	review_questions_1_1_1_005	1014	\N
7328	Recommended evidence sources		section_1/section_1_2/section_1_2_2/evidence_1_1_1_005	evidence_1_1_1_005	1014	\N
7329	Quantifiable data		section_1/section_1_2/section_1_2_2/quantifiable_data_1_1_1_005	quantifiable_data_1_1_1_005	1014	\N
7330	Recommended stakeholders for consultation		section_1/section_1_2/section_1_2_2/stakeholders_1_1_1_005	stakeholders_1_1_1_005	1014	\N
7331	Recommended Documentation		section_1/section_1_2/section_1_2_2/documentation_1_1_1_005	documentation_1_1_1_005	1014	\N
7332	Identified Capacity Building Requirements		section_1/section_1_2/section_1_2_2/capacity_building_requirements_1_1_1_005	capacity_building_requirements_1_1_1_005	1014	\N
7333	Facilitator Comments		section_1/section_1_2/section_1_2_2/facilitator_comments_1_1_1_005	facilitator_comments_1_1_1_005	1014	\N
7334	Score		section_1/section_1_2/section_1_2_2/score_1_1_1_005	score_1_1_1_005	1014	\N
7335	1.2.3.		section_1/section_1_2/section_1_2_3	section_1_2_3	1014	\N
7336	Review Questions		section_1/section_1_2/section_1_2_3/review_questions_1_1_1_006	review_questions_1_1_1_006	1014	\N
7337	Recommended evidence sources		section_1/section_1_2/section_1_2_3/evidence_1_1_1_006	evidence_1_1_1_006	1014	\N
7338	Quantifiable data		section_1/section_1_2/section_1_2_3/quantifiable_data_1_1_1_006	quantifiable_data_1_1_1_006	1014	\N
7339	Recommended stakeholders for consultation		section_1/section_1_2/section_1_2_3/stakeholders_1_1_1_006	stakeholders_1_1_1_006	1014	\N
7340	Recommended Documentation		section_1/section_1_2/section_1_2_3/documentation_1_1_1_006	documentation_1_1_1_006	1014	\N
7341	Identified Capacity Building Requirements		section_1/section_1_2/section_1_2_3/capacity_building_requirements_1_1_1_006	capacity_building_requirements_1_1_1_006	1014	\N
7342	Facilitator Comments		section_1/section_1_2/section_1_2_3/facilitator_comments_1_1_1_006	facilitator_comments_1_1_1_006	1014	\N
7343	Score		section_1/section_1_2/section_1_2_3/score_1_1_1_006	score_1_1_1_006	1014	\N
7344	1.2.4.		section_1/section_1_2/section_1_2_4	section_1_2_4	1014	\N
7345	Review Questions		section_1/section_1_2/section_1_2_4/review_questions_1_1_1_007	review_questions_1_1_1_007	1014	\N
7346	Recommended evidence sources		section_1/section_1_2/section_1_2_4/evidence_1_1_1_007	evidence_1_1_1_007	1014	\N
7347	Quantifiable data		section_1/section_1_2/section_1_2_4/quantifiable_data_1_1_1_007	quantifiable_data_1_1_1_007	1014	\N
7348	Recommended stakeholders for consultation		section_1/section_1_2/section_1_2_4/stakeholders_1_1_1_007	stakeholders_1_1_1_007	1014	\N
7349	Recommended Documentation		section_1/section_1_2/section_1_2_4/documentation_1_1_1_007	documentation_1_1_1_007	1014	\N
7350	Identified Capacity Building Requirements		section_1/section_1_2/section_1_2_4/capacity_building_requirements_1_1_1_007	capacity_building_requirements_1_1_1_007	1014	\N
7351	Facilitator Comments		section_1/section_1_2/section_1_2_4/facilitator_comments_1_1_1_007	facilitator_comments_1_1_1_007	1014	\N
7352	Score		section_1/section_1_2/section_1_2_4/score_1_1_1_007	score_1_1_1_007	1014	\N
7353	1.2.5.		section_1/section_1_2/section_1_2_5	section_1_2_5	1014	\N
7354	Review Questions		section_1/section_1_2/section_1_2_5/review_questions_1_1_1_008	review_questions_1_1_1_008	1014	\N
7355	Recommended evidence sources		section_1/section_1_2/section_1_2_5/evidence_1_1_1_008	evidence_1_1_1_008	1014	\N
7356	Quantifiable data		section_1/section_1_2/section_1_2_5/quantifiable_data_1_1_1_008	quantifiable_data_1_1_1_008	1014	\N
7357	Recommended stakeholders for consultation		section_1/section_1_2/section_1_2_5/stakeholders_1_1_1_008	stakeholders_1_1_1_008	1014	\N
7358	Recommended Documentation		section_1/section_1_2/section_1_2_5/documentation_1_1_1_008	documentation_1_1_1_008	1014	\N
7359	Identified Capacity Building Requirements		section_1/section_1_2/section_1_2_5/capacity_building_requirements_1_1_1_008	capacity_building_requirements_1_1_1_008	1014	\N
7360	Facilitator Comments		section_1/section_1_2/section_1_2_5/facilitator_comments_1_1_1_008	facilitator_comments_1_1_1_008	1014	\N
7361	Score		section_1/section_1_2/section_1_2_5/score_1_1_1_008	score_1_1_1_008	1014	\N
7362	1.3.		section_1/section_1_3	section_1_3	1014	\N
7363	1.3.1.		section_1/section_1_3/section_1_3_1	section_1_3_1	1014	\N
7365	Recommended evidence sources		section_1/section_1_3/section_1_3_1/evidence_1_1_1_009	evidence_1_1_1_009	1014	\N
7366	Quantifiable data		section_1/section_1_3/section_1_3_1/quantifiable_data_1_1_1_009	quantifiable_data_1_1_1_009	1014	\N
7367	Recommended stakeholders for consultation		section_1/section_1_3/section_1_3_1/stakeholders_1_1_1_009	stakeholders_1_1_1_009	1014	\N
7368	Recommended Documentation		section_1/section_1_3/section_1_3_1/documentation_1_1_1_009	documentation_1_1_1_009	1014	\N
7369	Identified Capacity Building Requirements		section_1/section_1_3/section_1_3_1/capacity_building_requirements_1_1_1_009	capacity_building_requirements_1_1_1_009	1014	\N
7370	Facilitator Comments		section_1/section_1_3/section_1_3_1/facilitator_comments_1_1_1_009	facilitator_comments_1_1_1_009	1014	\N
7371	Score		section_1/section_1_3/section_1_3_1/score_1_1_1_009	score_1_1_1_009	1014	\N
7372	1.3.2.		section_1/section_1_3/section_1_3_2	section_1_3_2	1014	\N
7373	Review Questions		section_1/section_1_3/section_1_3_2/review_questions_1_1_1_010	review_questions_1_1_1_010	1014	\N
7374	Recommended evidence sources		section_1/section_1_3/section_1_3_2/evidence_1_1_1_010	evidence_1_1_1_010	1014	\N
7375	Quantifiable data		section_1/section_1_3/section_1_3_2/quantifiable_data_1_1_1_010	quantifiable_data_1_1_1_010	1014	\N
7376	Recommended stakeholders for consultation		section_1/section_1_3/section_1_3_2/stakeholders_1_1_1_010	stakeholders_1_1_1_010	1014	\N
7377	Recommended Documentation		section_1/section_1_3/section_1_3_2/documentation_1_1_1_010	documentation_1_1_1_010	1014	\N
7378	Identified Capacity Building Requirements		section_1/section_1_3/section_1_3_2/capacity_building_requirements_1_1_1_010	capacity_building_requirements_1_1_1_010	1014	\N
7379	Facilitator Comments		section_1/section_1_3/section_1_3_2/facilitator_comments_1_1_1_010	facilitator_comments_1_1_1_010	1014	\N
7380	Score		section_1/section_1_3/section_1_3_2/score_1_1_1_010	score_1_1_1_010	1014	\N
7381	1.3.3.		section_1/section_1_3/section_1_3_3	section_1_3_3	1014	\N
7382	Review Questions		section_1/section_1_3/section_1_3_3/review_questions_1_1_1_011	review_questions_1_1_1_011	1014	\N
7383	Recommended evidence sources		section_1/section_1_3/section_1_3_3/evidence_1_1_1_011	evidence_1_1_1_011	1014	\N
7384	Quantifiable data		section_1/section_1_3/section_1_3_3/quantifiable_data_1_1_1_011	quantifiable_data_1_1_1_011	1014	\N
7385	Recommended stakeholders for consultation		section_1/section_1_3/section_1_3_3/stakeholders_1_1_1_011	stakeholders_1_1_1_011	1014	\N
7386	Recommended Documentation		section_1/section_1_3/section_1_3_3/documentation_1_1_1_011	documentation_1_1_1_011	1014	\N
7387	Identified Capacity Building Requirements		section_1/section_1_3/section_1_3_3/capacity_building_requirements_1_1_1_011	capacity_building_requirements_1_1_1_011	1014	\N
7388	Facilitator Comments		section_1/section_1_3/section_1_3_3/facilitator_comments_1_1_1_011	facilitator_comments_1_1_1_011	1014	\N
7389	Score		section_1/section_1_3/section_1_3_3/score_1_1_1_011	score_1_1_1_011	1014	\N
7390	1.3.4.		section_1/section_1_3/section_1_3_4	section_1_3_4	1014	\N
7391	Review Questions		section_1/section_1_3/section_1_3_4/review_questions_1_1_1_012	review_questions_1_1_1_012	1014	\N
7392	Recommended evidence sources		section_1/section_1_3/section_1_3_4/evidence_1_1_1_012	evidence_1_1_1_012	1014	\N
7393	Quantifiable data		section_1/section_1_3/section_1_3_4/quantifiable_data_1_1_1_012	quantifiable_data_1_1_1_012	1014	\N
7394	Recommended stakeholders for consultation		section_1/section_1_3/section_1_3_4/stakeholders_1_1_1_012	stakeholders_1_1_1_012	1014	\N
7395	Recommended Documentation		section_1/section_1_3/section_1_3_4/documentation_1_1_1_012	documentation_1_1_1_012	1014	\N
7396	Identified Capacity Building Requirements		section_1/section_1_3/section_1_3_4/capacity_building_requirements_1_1_1_012	capacity_building_requirements_1_1_1_012	1014	\N
7397	Facilitator Comments		section_1/section_1_3/section_1_3_4/facilitator_comments_1_1_1_012	facilitator_comments_1_1_1_012	1014	\N
7398	Score		section_1/section_1_3/section_1_3_4/score_1_1_1_012	score_1_1_1_012	1014	\N
7399	1.3.5.		section_1/section_1_3/section_1_3_5	section_1_3_5	1014	\N
7400	Review Questions		section_1/section_1_3/section_1_3_5/review_questions_1_1_1_013	review_questions_1_1_1_013	1014	\N
7401	Recommended evidence sources		section_1/section_1_3/section_1_3_5/evidence_1_1_1_013	evidence_1_1_1_013	1014	\N
7402	Quantifiable data		section_1/section_1_3/section_1_3_5/quantifiable_data_1_1_1_013	quantifiable_data_1_1_1_013	1014	\N
7403	Recommended stakeholders for consultation		section_1/section_1_3/section_1_3_5/stakeholders_1_1_1_013	stakeholders_1_1_1_013	1014	\N
7404	Recommended Documentation		section_1/section_1_3/section_1_3_5/documentation_1_1_1_013	documentation_1_1_1_013	1014	\N
7405	Identified Capacity Building Requirements		section_1/section_1_3/section_1_3_5/capacity_building_requirements_1_1_1_013	capacity_building_requirements_1_1_1_013	1014	\N
7406	Facilitator Comments		section_1/section_1_3/section_1_3_5/facilitator_comments_1_1_1_013	facilitator_comments_1_1_1_013	1014	\N
7407	Score		section_1/section_1_3/section_1_3_5/score_1_1_1_013	score_1_1_1_013	1014	\N
7408	Section 2: Quality		group_ug9qu88	group_ug9qu88	1014	\N
7409	2.1.		group_ug9qu88/group_pp6aq05	group_pp6aq05	1014	\N
7410	2.1.1.		group_ug9qu88/group_pp6aq05/section_1_1_1_001	section_1_1_1_001	1014	\N
7411	Review Questions		group_ug9qu88/group_pp6aq05/section_1_1_1_001/review_questions_1_1_1_014	review_questions_1_1_1_014	1014	\N
7412	Recommended evidence sources		group_ug9qu88/group_pp6aq05/section_1_1_1_001/evidence_1_1_1_014	evidence_1_1_1_014	1014	\N
7413	Quantifiable data		group_ug9qu88/group_pp6aq05/section_1_1_1_001/quantifiable_data_1_1_1_014	quantifiable_data_1_1_1_014	1014	\N
7414	Recommended stakeholders for consultation		group_ug9qu88/group_pp6aq05/section_1_1_1_001/stakeholders_1_1_1_014	stakeholders_1_1_1_014	1014	\N
7415	Recommended Documentation		group_ug9qu88/group_pp6aq05/section_1_1_1_001/documentation_1_1_1_014	documentation_1_1_1_014	1014	\N
7416	Identified Capacity Building Requirements		group_ug9qu88/group_pp6aq05/section_1_1_1_001/capacity_building_requirements_1_1_1_014	capacity_building_requirements_1_1_1_014	1014	\N
7417	Facilitator Comments		group_ug9qu88/group_pp6aq05/section_1_1_1_001/facilitator_comments_1_1_1_014	facilitator_comments_1_1_1_014	1014	\N
7418	Score		group_ug9qu88/group_pp6aq05/section_1_1_1_001/score_1_1_1_014	score_1_1_1_014	1014	\N
7419	2.1.2.		group_ug9qu88/group_pp6aq05/section_1_1_1_002	section_1_1_1_002	1014	\N
7420	Review Questions		group_ug9qu88/group_pp6aq05/section_1_1_1_002/review_questions_1_1_1_015	review_questions_1_1_1_015	1014	\N
7421	Recommended evidence sources		group_ug9qu88/group_pp6aq05/section_1_1_1_002/evidence_1_1_1_015	evidence_1_1_1_015	1014	\N
7422	Quantifiable data		group_ug9qu88/group_pp6aq05/section_1_1_1_002/quantifiable_data_1_1_1_015	quantifiable_data_1_1_1_015	1014	\N
7423	Recommended stakeholders for consultation		group_ug9qu88/group_pp6aq05/section_1_1_1_002/stakeholders_1_1_1_015	stakeholders_1_1_1_015	1014	\N
7424	Recommended Documentation		group_ug9qu88/group_pp6aq05/section_1_1_1_002/documentation_1_1_1_015	documentation_1_1_1_015	1014	\N
7425	Identified Capacity Building Requirements		group_ug9qu88/group_pp6aq05/section_1_1_1_002/capacity_building_requirements_1_1_1_015	capacity_building_requirements_1_1_1_015	1014	\N
7426	Facilitator Comments		group_ug9qu88/group_pp6aq05/section_1_1_1_002/facilitator_comments_1_1_1_015	facilitator_comments_1_1_1_015	1014	\N
7427	Score		group_ug9qu88/group_pp6aq05/section_1_1_1_002/score_1_1_1_015	score_1_1_1_015	1014	\N
7428	2.1.3.		group_ug9qu88/group_pp6aq05/section_1_1_1_003	section_1_1_1_003	1014	\N
7429	Review Questions		group_ug9qu88/group_pp6aq05/section_1_1_1_003/review_questions_1_1_1_016	review_questions_1_1_1_016	1014	\N
7430	Recommended evidence sources		group_ug9qu88/group_pp6aq05/section_1_1_1_003/evidence_1_1_1_016	evidence_1_1_1_016	1014	\N
7431	Quantifiable data		group_ug9qu88/group_pp6aq05/section_1_1_1_003/quantifiable_data_1_1_1_016	quantifiable_data_1_1_1_016	1014	\N
7432	Recommended stakeholders for consultation		group_ug9qu88/group_pp6aq05/section_1_1_1_003/stakeholders_1_1_1_016	stakeholders_1_1_1_016	1014	\N
7433	Recommended Documentation		group_ug9qu88/group_pp6aq05/section_1_1_1_003/documentation_1_1_1_016	documentation_1_1_1_016	1014	\N
7434	Identified Capacity Building Requirements		group_ug9qu88/group_pp6aq05/section_1_1_1_003/capacity_building_requirements_1_1_1_016	capacity_building_requirements_1_1_1_016	1014	\N
7435	Facilitator Comments		group_ug9qu88/group_pp6aq05/section_1_1_1_003/facilitator_comments_1_1_1_016	facilitator_comments_1_1_1_016	1014	\N
7436	Score		group_ug9qu88/group_pp6aq05/section_1_1_1_003/score_1_1_1_016	score_1_1_1_016	1014	\N
7437	2.1.4.		group_ug9qu88/group_pp6aq05/section_1_1_1_004	section_1_1_1_004	1014	\N
7438	Review Questions		group_ug9qu88/group_pp6aq05/section_1_1_1_004/review_questions_1_1_1_017	review_questions_1_1_1_017	1014	\N
7439	Recommended evidence sources		group_ug9qu88/group_pp6aq05/section_1_1_1_004/evidence_1_1_1_017	evidence_1_1_1_017	1014	\N
7440	Quantifiable data		group_ug9qu88/group_pp6aq05/section_1_1_1_004/quantifiable_data_1_1_1_017	quantifiable_data_1_1_1_017	1014	\N
7441	Recommended stakeholders for consultation		group_ug9qu88/group_pp6aq05/section_1_1_1_004/stakeholders_1_1_1_017	stakeholders_1_1_1_017	1014	\N
7442	Recommended Documentation		group_ug9qu88/group_pp6aq05/section_1_1_1_004/documentation_1_1_1_017	documentation_1_1_1_017	1014	\N
7443	Identified Capacity Building Requirements		group_ug9qu88/group_pp6aq05/section_1_1_1_004/capacity_building_requirements_1_1_1_017	capacity_building_requirements_1_1_1_017	1014	\N
7444	Facilitator Comments		group_ug9qu88/group_pp6aq05/section_1_1_1_004/facilitator_comments_1_1_1_017	facilitator_comments_1_1_1_017	1014	\N
7445	Score		group_ug9qu88/group_pp6aq05/section_1_1_1_004/score_1_1_1_017	score_1_1_1_017	1014	\N
7446	2.1.5.		group_ug9qu88/group_pp6aq05/section_1_1_1_005	section_1_1_1_005	1014	\N
7447	Review Questions		group_ug9qu88/group_pp6aq05/section_1_1_1_005/review_questions_1_1_1_018	review_questions_1_1_1_018	1014	\N
7448	Recommended evidence sources		group_ug9qu88/group_pp6aq05/section_1_1_1_005/evidence_1_1_1_018	evidence_1_1_1_018	1014	\N
7449	Quantifiable data		group_ug9qu88/group_pp6aq05/section_1_1_1_005/quantifiable_data_1_1_1_018	quantifiable_data_1_1_1_018	1014	\N
7450	Recommended stakeholders for consultation		group_ug9qu88/group_pp6aq05/section_1_1_1_005/stakeholders_1_1_1_018	stakeholders_1_1_1_018	1014	\N
7451	Recommended Documentation		group_ug9qu88/group_pp6aq05/section_1_1_1_005/documentation_1_1_1_018	documentation_1_1_1_018	1014	\N
7452	Identified Capacity Building Requirements		group_ug9qu88/group_pp6aq05/section_1_1_1_005/capacity_building_requirements_1_1_1_018	capacity_building_requirements_1_1_1_018	1014	\N
7453	Facilitator Comments		group_ug9qu88/group_pp6aq05/section_1_1_1_005/facilitator_comments_1_1_1_018	facilitator_comments_1_1_1_018	1014	\N
7454	Score		group_ug9qu88/group_pp6aq05/section_1_1_1_005/score_1_1_1_018	score_1_1_1_018	1014	\N
7456	2.2.1.		group_ug9qu88/group_gz9xr49/section_1_1_1_006	section_1_1_1_006	1014	\N
7457	Review Questions		group_ug9qu88/group_gz9xr49/section_1_1_1_006/review_questions_1_1_1_019	review_questions_1_1_1_019	1014	\N
7458	Recommended evidence sources		group_ug9qu88/group_gz9xr49/section_1_1_1_006/evidence_1_1_1_019	evidence_1_1_1_019	1014	\N
7459	Quantifiable data		group_ug9qu88/group_gz9xr49/section_1_1_1_006/quantifiable_data_1_1_1_019	quantifiable_data_1_1_1_019	1014	\N
7460	Recommended stakeholders for consultation		group_ug9qu88/group_gz9xr49/section_1_1_1_006/stakeholders_1_1_1_019	stakeholders_1_1_1_019	1014	\N
7461	Recommended Documentation		group_ug9qu88/group_gz9xr49/section_1_1_1_006/documentation_1_1_1_019	documentation_1_1_1_019	1014	\N
7462	Identified Capacity Building Requirements		group_ug9qu88/group_gz9xr49/section_1_1_1_006/capacity_building_requirements_1_1_1_019	capacity_building_requirements_1_1_1_019	1014	\N
7463	Facilitator Comments		group_ug9qu88/group_gz9xr49/section_1_1_1_006/facilitator_comments_1_1_1_019	facilitator_comments_1_1_1_019	1014	\N
7464	Score		group_ug9qu88/group_gz9xr49/section_1_1_1_006/score_1_1_1_019	score_1_1_1_019	1014	\N
7465	2.2.2.		group_ug9qu88/group_gz9xr49/section_1_1_1_007	section_1_1_1_007	1014	\N
7466	Review Questions		group_ug9qu88/group_gz9xr49/section_1_1_1_007/review_questions_1_1_1_020	review_questions_1_1_1_020	1014	\N
7467	Recommended evidence sources		group_ug9qu88/group_gz9xr49/section_1_1_1_007/evidence_1_1_1_020	evidence_1_1_1_020	1014	\N
7468	Quantifiable data		group_ug9qu88/group_gz9xr49/section_1_1_1_007/quantifiable_data_1_1_1_020	quantifiable_data_1_1_1_020	1014	\N
7469	Recommended stakeholders for consultation		group_ug9qu88/group_gz9xr49/section_1_1_1_007/stakeholders_1_1_1_020	stakeholders_1_1_1_020	1014	\N
7470	Recommended Documentation		group_ug9qu88/group_gz9xr49/section_1_1_1_007/documentation_1_1_1_020	documentation_1_1_1_020	1014	\N
7471	Identified Capacity Building Requirements		group_ug9qu88/group_gz9xr49/section_1_1_1_007/capacity_building_requirements_1_1_1_020	capacity_building_requirements_1_1_1_020	1014	\N
7472	Facilitator Comments		group_ug9qu88/group_gz9xr49/section_1_1_1_007/facilitator_comments_1_1_1_020	facilitator_comments_1_1_1_020	1014	\N
7473	Score		group_ug9qu88/group_gz9xr49/section_1_1_1_007/score_1_1_1_020	score_1_1_1_020	1014	\N
7474	2.2.3.		group_ug9qu88/group_gz9xr49/section_1_1_1_008	section_1_1_1_008	1014	\N
7475	Review Questions		group_ug9qu88/group_gz9xr49/section_1_1_1_008/review_questions_1_1_1_021	review_questions_1_1_1_021	1014	\N
7476	Recommended evidence sources		group_ug9qu88/group_gz9xr49/section_1_1_1_008/evidence_1_1_1_021	evidence_1_1_1_021	1014	\N
7477	Quantifiable data		group_ug9qu88/group_gz9xr49/section_1_1_1_008/quantifiable_data_1_1_1_021	quantifiable_data_1_1_1_021	1014	\N
7478	Recommended stakeholders for consultation		group_ug9qu88/group_gz9xr49/section_1_1_1_008/stakeholders_1_1_1_021	stakeholders_1_1_1_021	1014	\N
7479	Recommended Documentation		group_ug9qu88/group_gz9xr49/section_1_1_1_008/documentation_1_1_1_021	documentation_1_1_1_021	1014	\N
7480	Identified Capacity Building Requirements		group_ug9qu88/group_gz9xr49/section_1_1_1_008/capacity_building_requirements_1_1_1_021	capacity_building_requirements_1_1_1_021	1014	\N
7481	Facilitator Comments		group_ug9qu88/group_gz9xr49/section_1_1_1_008/facilitator_comments_1_1_1_021	facilitator_comments_1_1_1_021	1014	\N
7482	Score		group_ug9qu88/group_gz9xr49/section_1_1_1_008/score_1_1_1_021	score_1_1_1_021	1014	\N
7483	2.2.4.		group_ug9qu88/group_gz9xr49/section_1_1_1_009	section_1_1_1_009	1014	\N
7484	Review Questions		group_ug9qu88/group_gz9xr49/section_1_1_1_009/review_questions_1_1_1_022	review_questions_1_1_1_022	1014	\N
7485	Recommended evidence sources		group_ug9qu88/group_gz9xr49/section_1_1_1_009/evidence_1_1_1_022	evidence_1_1_1_022	1014	\N
7486	Quantifiable data		group_ug9qu88/group_gz9xr49/section_1_1_1_009/quantifiable_data_1_1_1_022	quantifiable_data_1_1_1_022	1014	\N
7487	Recommended stakeholders for consultation		group_ug9qu88/group_gz9xr49/section_1_1_1_009/stakeholders_1_1_1_022	stakeholders_1_1_1_022	1014	\N
7488	Recommended Documentation		group_ug9qu88/group_gz9xr49/section_1_1_1_009/documentation_1_1_1_022	documentation_1_1_1_022	1014	\N
7489	Identified Capacity Building Requirements		group_ug9qu88/group_gz9xr49/section_1_1_1_009/capacity_building_requirements_1_1_1_022	capacity_building_requirements_1_1_1_022	1014	\N
7490	Facilitator Comments		group_ug9qu88/group_gz9xr49/section_1_1_1_009/facilitator_comments_1_1_1_022	facilitator_comments_1_1_1_022	1014	\N
7491	Score		group_ug9qu88/group_gz9xr49/section_1_1_1_009/score_1_1_1_022	score_1_1_1_022	1014	\N
7492	2.2.5.		group_ug9qu88/group_gz9xr49/section_1_1_1_010	section_1_1_1_010	1014	\N
7493	Review Questions		group_ug9qu88/group_gz9xr49/section_1_1_1_010/review_questions_1_1_1_023	review_questions_1_1_1_023	1014	\N
7494	Recommended evidence sources		group_ug9qu88/group_gz9xr49/section_1_1_1_010/evidence_1_1_1_023	evidence_1_1_1_023	1014	\N
7495	Quantifiable data		group_ug9qu88/group_gz9xr49/section_1_1_1_010/quantifiable_data_1_1_1_023	quantifiable_data_1_1_1_023	1014	\N
7496	Recommended stakeholders for consultation		group_ug9qu88/group_gz9xr49/section_1_1_1_010/stakeholders_1_1_1_023	stakeholders_1_1_1_023	1014	\N
7497	Recommended Documentation		group_ug9qu88/group_gz9xr49/section_1_1_1_010/documentation_1_1_1_023	documentation_1_1_1_023	1014	\N
7498	Identified Capacity Building Requirements		group_ug9qu88/group_gz9xr49/section_1_1_1_010/capacity_building_requirements_1_1_1_023	capacity_building_requirements_1_1_1_023	1014	\N
7499	Facilitator Comments		group_ug9qu88/group_gz9xr49/section_1_1_1_010/facilitator_comments_1_1_1_023	facilitator_comments_1_1_1_023	1014	\N
7500	Score		group_ug9qu88/group_gz9xr49/section_1_1_1_010/score_1_1_1_023	score_1_1_1_023	1014	\N
7501	Section 3: Access and Inclusion		group_lz2hy52	group_lz2hy52	1014	\N
7502	3.1.		group_lz2hy52/group_ve8if21	group_ve8if21	1014	\N
7503	3.1.1.		group_lz2hy52/group_ve8if21/section_1_1_1_011	section_1_1_1_011	1014	\N
7504	Review Questions		group_lz2hy52/group_ve8if21/section_1_1_1_011/review_questions_1_1_1_024	review_questions_1_1_1_024	1014	\N
7505	Recommended evidence sources		group_lz2hy52/group_ve8if21/section_1_1_1_011/evidence_1_1_1_024	evidence_1_1_1_024	1014	\N
7506	Quantifiable data		group_lz2hy52/group_ve8if21/section_1_1_1_011/quantifiable_data_1_1_1_024	quantifiable_data_1_1_1_024	1014	\N
7507	Recommended stakeholders for consultation		group_lz2hy52/group_ve8if21/section_1_1_1_011/stakeholders_1_1_1_024	stakeholders_1_1_1_024	1014	\N
7508	Recommended Documentation		group_lz2hy52/group_ve8if21/section_1_1_1_011/documentation_1_1_1_024	documentation_1_1_1_024	1014	\N
7509	Identified Capacity Building Requirements		group_lz2hy52/group_ve8if21/section_1_1_1_011/capacity_building_requirements_1_1_1_024	capacity_building_requirements_1_1_1_024	1014	\N
7510	Facilitator Comments		group_lz2hy52/group_ve8if21/section_1_1_1_011/facilitator_comments_1_1_1_024	facilitator_comments_1_1_1_024	1014	\N
7511	Score		group_lz2hy52/group_ve8if21/section_1_1_1_011/score_1_1_1_024	score_1_1_1_024	1014	\N
7512	3.1.2.		group_lz2hy52/group_ve8if21/section_1_1_1_012	section_1_1_1_012	1014	\N
7513	Review Questions		group_lz2hy52/group_ve8if21/section_1_1_1_012/review_questions_1_1_1_025	review_questions_1_1_1_025	1014	\N
7514	Recommended evidence sources		group_lz2hy52/group_ve8if21/section_1_1_1_012/evidence_1_1_1_025	evidence_1_1_1_025	1014	\N
7515	Quantifiable data		group_lz2hy52/group_ve8if21/section_1_1_1_012/quantifiable_data_1_1_1_025	quantifiable_data_1_1_1_025	1014	\N
7704	Understanding the TVCAT fields and tabs		group_qh1oz46	group_qh1oz46	1015	\N
7516	Recommended stakeholders for consultation		group_lz2hy52/group_ve8if21/section_1_1_1_012/stakeholders_1_1_1_025	stakeholders_1_1_1_025	1014	\N
7517	Recommended Documentation		group_lz2hy52/group_ve8if21/section_1_1_1_012/documentation_1_1_1_025	documentation_1_1_1_025	1014	\N
7518	Identified Capacity Building Requirements		group_lz2hy52/group_ve8if21/section_1_1_1_012/capacity_building_requirements_1_1_1_025	capacity_building_requirements_1_1_1_025	1014	\N
7519	Facilitator Comments		group_lz2hy52/group_ve8if21/section_1_1_1_012/facilitator_comments_1_1_1_025	facilitator_comments_1_1_1_025	1014	\N
7520	Score		group_lz2hy52/group_ve8if21/section_1_1_1_012/score_1_1_1_025	score_1_1_1_025	1014	\N
7521	3.1.3.		group_lz2hy52/group_ve8if21/section_1_1_1_013	section_1_1_1_013	1014	\N
7522	Review Questions		group_lz2hy52/group_ve8if21/section_1_1_1_013/review_questions_1_1_1_026	review_questions_1_1_1_026	1014	\N
7523	Recommended evidence sources		group_lz2hy52/group_ve8if21/section_1_1_1_013/evidence_1_1_1_026	evidence_1_1_1_026	1014	\N
7524	Quantifiable data		group_lz2hy52/group_ve8if21/section_1_1_1_013/quantifiable_data_1_1_1_026	quantifiable_data_1_1_1_026	1014	\N
7525	Recommended stakeholders for consultation		group_lz2hy52/group_ve8if21/section_1_1_1_013/stakeholders_1_1_1_026	stakeholders_1_1_1_026	1014	\N
7526	Recommended Documentation		group_lz2hy52/group_ve8if21/section_1_1_1_013/documentation_1_1_1_026	documentation_1_1_1_026	1014	\N
7527	Identified Capacity Building Requirements		group_lz2hy52/group_ve8if21/section_1_1_1_013/capacity_building_requirements_1_1_1_026	capacity_building_requirements_1_1_1_026	1014	\N
7528	Facilitator Comments		group_lz2hy52/group_ve8if21/section_1_1_1_013/facilitator_comments_1_1_1_026	facilitator_comments_1_1_1_026	1014	\N
7529	Score		group_lz2hy52/group_ve8if21/section_1_1_1_013/score_1_1_1_026	score_1_1_1_026	1014	\N
7530	3.1.4.		group_lz2hy52/group_ve8if21/section_1_1_1_014	section_1_1_1_014	1014	\N
7531	Review Questions		group_lz2hy52/group_ve8if21/section_1_1_1_014/review_questions_1_1_1_027	review_questions_1_1_1_027	1014	\N
7532	Recommended evidence sources		group_lz2hy52/group_ve8if21/section_1_1_1_014/evidence_1_1_1_027	evidence_1_1_1_027	1014	\N
7533	Quantifiable data		group_lz2hy52/group_ve8if21/section_1_1_1_014/quantifiable_data_1_1_1_027	quantifiable_data_1_1_1_027	1014	\N
7534	Recommended stakeholders for consultation		group_lz2hy52/group_ve8if21/section_1_1_1_014/stakeholders_1_1_1_027	stakeholders_1_1_1_027	1014	\N
7535	Recommended Documentation		group_lz2hy52/group_ve8if21/section_1_1_1_014/documentation_1_1_1_027	documentation_1_1_1_027	1014	\N
7536	Identified Capacity Building Requirements		group_lz2hy52/group_ve8if21/section_1_1_1_014/capacity_building_requirements_1_1_1_027	capacity_building_requirements_1_1_1_027	1014	\N
7537	Facilitator Comments		group_lz2hy52/group_ve8if21/section_1_1_1_014/facilitator_comments_1_1_1_027	facilitator_comments_1_1_1_027	1014	\N
7538	Score		group_lz2hy52/group_ve8if21/section_1_1_1_014/score_1_1_1_027	score_1_1_1_027	1014	\N
7539	3.1.5.		group_lz2hy52/group_ve8if21/section_1_1_1_015	section_1_1_1_015	1014	\N
7540	Review Questions		group_lz2hy52/group_ve8if21/section_1_1_1_015/review_questions_1_1_1_028	review_questions_1_1_1_028	1014	\N
7541	Recommended evidence sources		group_lz2hy52/group_ve8if21/section_1_1_1_015/evidence_1_1_1_028	evidence_1_1_1_028	1014	\N
7542	Quantifiable data		group_lz2hy52/group_ve8if21/section_1_1_1_015/quantifiable_data_1_1_1_028	quantifiable_data_1_1_1_028	1014	\N
7543	Recommended stakeholders for consultation		group_lz2hy52/group_ve8if21/section_1_1_1_015/stakeholders_1_1_1_028	stakeholders_1_1_1_028	1014	\N
7544	Recommended Documentation		group_lz2hy52/group_ve8if21/section_1_1_1_015/documentation_1_1_1_028	documentation_1_1_1_028	1014	\N
7545	Identified Capacity Building Requirements		group_lz2hy52/group_ve8if21/section_1_1_1_015/capacity_building_requirements_1_1_1_028	capacity_building_requirements_1_1_1_028	1014	\N
7546	Facilitator Comments		group_lz2hy52/group_ve8if21/section_1_1_1_015/facilitator_comments_1_1_1_028	facilitator_comments_1_1_1_028	1014	\N
7547	Score		group_lz2hy52/group_ve8if21/section_1_1_1_015/score_1_1_1_028	score_1_1_1_028	1014	\N
7548	3.2.		group_lz2hy52/group_ou2pa33	group_ou2pa33	1014	\N
7549	3.2.1.		group_lz2hy52/group_ou2pa33/section_1_1_1_016	section_1_1_1_016	1014	\N
7550	Review Questions		group_lz2hy52/group_ou2pa33/section_1_1_1_016/review_questions_1_1_1_029	review_questions_1_1_1_029	1014	\N
7551	Recommended evidence sources		group_lz2hy52/group_ou2pa33/section_1_1_1_016/evidence_1_1_1_029	evidence_1_1_1_029	1014	\N
7552	Quantifiable data		group_lz2hy52/group_ou2pa33/section_1_1_1_016/quantifiable_data_1_1_1_029	quantifiable_data_1_1_1_029	1014	\N
7553	Recommended stakeholders for consultation		group_lz2hy52/group_ou2pa33/section_1_1_1_016/stakeholders_1_1_1_029	stakeholders_1_1_1_029	1014	\N
7554	Recommended Documentation		group_lz2hy52/group_ou2pa33/section_1_1_1_016/documentation_1_1_1_029	documentation_1_1_1_029	1014	\N
7555	Identified Capacity Building Requirements		group_lz2hy52/group_ou2pa33/section_1_1_1_016/capacity_building_requirements_1_1_1_029	capacity_building_requirements_1_1_1_029	1014	\N
7556	Facilitator Comments		group_lz2hy52/group_ou2pa33/section_1_1_1_016/facilitator_comments_1_1_1_029	facilitator_comments_1_1_1_029	1014	\N
7557	Score		group_lz2hy52/group_ou2pa33/section_1_1_1_016/score_1_1_1_029	score_1_1_1_029	1014	\N
7558	3.2.2.		group_lz2hy52/group_ou2pa33/section_1_1_1_017	section_1_1_1_017	1014	\N
7559	Review Questions		group_lz2hy52/group_ou2pa33/section_1_1_1_017/review_questions_1_1_1_030	review_questions_1_1_1_030	1014	\N
7560	Recommended evidence sources		group_lz2hy52/group_ou2pa33/section_1_1_1_017/evidence_1_1_1_030	evidence_1_1_1_030	1014	\N
7561	Quantifiable data		group_lz2hy52/group_ou2pa33/section_1_1_1_017/quantifiable_data_1_1_1_030	quantifiable_data_1_1_1_030	1014	\N
7562	Recommended stakeholders for consultation		group_lz2hy52/group_ou2pa33/section_1_1_1_017/stakeholders_1_1_1_030	stakeholders_1_1_1_030	1014	\N
7563	Recommended Documentation		group_lz2hy52/group_ou2pa33/section_1_1_1_017/documentation_1_1_1_030	documentation_1_1_1_030	1014	\N
7564	Identified Capacity Building Requirements		group_lz2hy52/group_ou2pa33/section_1_1_1_017/capacity_building_requirements_1_1_1_030	capacity_building_requirements_1_1_1_030	1014	\N
7565	Facilitator Comments		group_lz2hy52/group_ou2pa33/section_1_1_1_017/facilitator_comments_1_1_1_030	facilitator_comments_1_1_1_030	1014	\N
7566	Score		group_lz2hy52/group_ou2pa33/section_1_1_1_017/score_1_1_1_030	score_1_1_1_030	1014	\N
7567	3.2.3.		group_lz2hy52/group_ou2pa33/section_1_1_1_018	section_1_1_1_018	1014	\N
7568	Review Questions		group_lz2hy52/group_ou2pa33/section_1_1_1_018/review_questions_1_1_1_031	review_questions_1_1_1_031	1014	\N
7569	Recommended evidence sources		group_lz2hy52/group_ou2pa33/section_1_1_1_018/evidence_1_1_1_031	evidence_1_1_1_031	1014	\N
7570	Quantifiable data		group_lz2hy52/group_ou2pa33/section_1_1_1_018/quantifiable_data_1_1_1_031	quantifiable_data_1_1_1_031	1014	\N
7571	Recommended stakeholders for consultation		group_lz2hy52/group_ou2pa33/section_1_1_1_018/stakeholders_1_1_1_031	stakeholders_1_1_1_031	1014	\N
7572	Recommended Documentation		group_lz2hy52/group_ou2pa33/section_1_1_1_018/documentation_1_1_1_031	documentation_1_1_1_031	1014	\N
7573	Identified Capacity Building Requirements		group_lz2hy52/group_ou2pa33/section_1_1_1_018/capacity_building_requirements_1_1_1_031	capacity_building_requirements_1_1_1_031	1014	\N
7574	Facilitator Comments		group_lz2hy52/group_ou2pa33/section_1_1_1_018/facilitator_comments_1_1_1_031	facilitator_comments_1_1_1_031	1014	\N
7575	Score		group_lz2hy52/group_ou2pa33/section_1_1_1_018/score_1_1_1_031	score_1_1_1_031	1014	\N
7576	3.2.4.		group_lz2hy52/group_ou2pa33/section_1_1_1_019	section_1_1_1_019	1014	\N
7577	Review Questions		group_lz2hy52/group_ou2pa33/section_1_1_1_019/review_questions_1_1_1_032	review_questions_1_1_1_032	1014	\N
7578	Recommended evidence sources		group_lz2hy52/group_ou2pa33/section_1_1_1_019/evidence_1_1_1_032	evidence_1_1_1_032	1014	\N
7579	Quantifiable data		group_lz2hy52/group_ou2pa33/section_1_1_1_019/quantifiable_data_1_1_1_032	quantifiable_data_1_1_1_032	1014	\N
7580	Recommended stakeholders for consultation		group_lz2hy52/group_ou2pa33/section_1_1_1_019/stakeholders_1_1_1_032	stakeholders_1_1_1_032	1014	\N
7581	Recommended Documentation		group_lz2hy52/group_ou2pa33/section_1_1_1_019/documentation_1_1_1_032	documentation_1_1_1_032	1014	\N
7582	Identified Capacity Building Requirements		group_lz2hy52/group_ou2pa33/section_1_1_1_019/capacity_building_requirements_1_1_1_032	capacity_building_requirements_1_1_1_032	1014	\N
7583	Facilitator Comments		group_lz2hy52/group_ou2pa33/section_1_1_1_019/facilitator_comments_1_1_1_032	facilitator_comments_1_1_1_032	1014	\N
7584	Score		group_lz2hy52/group_ou2pa33/section_1_1_1_019/score_1_1_1_032	score_1_1_1_032	1014	\N
7585	3.2.5.		group_lz2hy52/group_ou2pa33/section_1_1_1_020	section_1_1_1_020	1014	\N
7586	Review Questions		group_lz2hy52/group_ou2pa33/section_1_1_1_020/review_questions_1_1_1_033	review_questions_1_1_1_033	1014	\N
7587	Recommended evidence sources		group_lz2hy52/group_ou2pa33/section_1_1_1_020/evidence_1_1_1_033	evidence_1_1_1_033	1014	\N
7588	Quantifiable data		group_lz2hy52/group_ou2pa33/section_1_1_1_020/quantifiable_data_1_1_1_033	quantifiable_data_1_1_1_033	1014	\N
7589	Recommended stakeholders for consultation		group_lz2hy52/group_ou2pa33/section_1_1_1_020/stakeholders_1_1_1_033	stakeholders_1_1_1_033	1014	\N
7590	Recommended Documentation		group_lz2hy52/group_ou2pa33/section_1_1_1_020/documentation_1_1_1_033	documentation_1_1_1_033	1014	\N
7591	Identified Capacity Building Requirements		group_lz2hy52/group_ou2pa33/section_1_1_1_020/capacity_building_requirements_1_1_1_033	capacity_building_requirements_1_1_1_033	1014	\N
7592	Facilitator Comments		group_lz2hy52/group_ou2pa33/section_1_1_1_020/facilitator_comments_1_1_1_033	facilitator_comments_1_1_1_033	1014	\N
7593	Score		group_lz2hy52/group_ou2pa33/section_1_1_1_020/score_1_1_1_033	score_1_1_1_033	1014	\N
7594	Section 4: Green TVET		group_jn5ez98	group_jn5ez98	1014	\N
7595	4.1.		group_jn5ez98/group_xy1am99	group_xy1am99	1014	\N
7596	4.1.1.		group_jn5ez98/group_xy1am99/section_1_1_1_021	section_1_1_1_021	1014	\N
7597	Review Questions		group_jn5ez98/group_xy1am99/section_1_1_1_021/review_questions_1_1_1_034	review_questions_1_1_1_034	1014	\N
7598	Recommended evidence sources		group_jn5ez98/group_xy1am99/section_1_1_1_021/evidence_1_1_1_034	evidence_1_1_1_034	1014	\N
7599	Quantifiable data		group_jn5ez98/group_xy1am99/section_1_1_1_021/quantifiable_data_1_1_1_034	quantifiable_data_1_1_1_034	1014	\N
7600	Recommended stakeholders for consultation		group_jn5ez98/group_xy1am99/section_1_1_1_021/stakeholders_1_1_1_034	stakeholders_1_1_1_034	1014	\N
7601	Recommended Documentation		group_jn5ez98/group_xy1am99/section_1_1_1_021/documentation_1_1_1_034	documentation_1_1_1_034	1014	\N
7602	Identified Capacity Building Requirements		group_jn5ez98/group_xy1am99/section_1_1_1_021/capacity_building_requirements_1_1_1_034	capacity_building_requirements_1_1_1_034	1014	\N
7603	Facilitator Comments		group_jn5ez98/group_xy1am99/section_1_1_1_021/facilitator_comments_1_1_1_034	facilitator_comments_1_1_1_034	1014	\N
7604	Score		group_jn5ez98/group_xy1am99/section_1_1_1_021/score_1_1_1_034	score_1_1_1_034	1014	\N
7605	4.1.2.		group_jn5ez98/group_xy1am99/section_1_1_1_022	section_1_1_1_022	1014	\N
7606	Review Questions		group_jn5ez98/group_xy1am99/section_1_1_1_022/review_questions_1_1_1_035	review_questions_1_1_1_035	1014	\N
7607	Recommended evidence sources		group_jn5ez98/group_xy1am99/section_1_1_1_022/evidence_1_1_1_035	evidence_1_1_1_035	1014	\N
7608	Quantifiable data		group_jn5ez98/group_xy1am99/section_1_1_1_022/quantifiable_data_1_1_1_035	quantifiable_data_1_1_1_035	1014	\N
7609	Recommended stakeholders for consultation		group_jn5ez98/group_xy1am99/section_1_1_1_022/stakeholders_1_1_1_035	stakeholders_1_1_1_035	1014	\N
7610	Recommended Documentation		group_jn5ez98/group_xy1am99/section_1_1_1_022/documentation_1_1_1_035	documentation_1_1_1_035	1014	\N
7611	Identified Capacity Building Requirements		group_jn5ez98/group_xy1am99/section_1_1_1_022/capacity_building_requirements_1_1_1_035	capacity_building_requirements_1_1_1_035	1014	\N
7612	Facilitator Comments		group_jn5ez98/group_xy1am99/section_1_1_1_022/facilitator_comments_1_1_1_035	facilitator_comments_1_1_1_035	1014	\N
7613	Score		group_jn5ez98/group_xy1am99/section_1_1_1_022/score_1_1_1_035	score_1_1_1_035	1014	\N
7614	4.1.3.		group_jn5ez98/group_xy1am99/section_1_1_1_023	section_1_1_1_023	1014	\N
7615	Review Questions		group_jn5ez98/group_xy1am99/section_1_1_1_023/review_questions_1_1_1_036	review_questions_1_1_1_036	1014	\N
7616	Recommended evidence sources		group_jn5ez98/group_xy1am99/section_1_1_1_023/evidence_1_1_1_036	evidence_1_1_1_036	1014	\N
7617	Quantifiable data		group_jn5ez98/group_xy1am99/section_1_1_1_023/quantifiable_data_1_1_1_036	quantifiable_data_1_1_1_036	1014	\N
7618	Recommended stakeholders for consultation		group_jn5ez98/group_xy1am99/section_1_1_1_023/stakeholders_1_1_1_036	stakeholders_1_1_1_036	1014	\N
7619	Recommended Documentation		group_jn5ez98/group_xy1am99/section_1_1_1_023/documentation_1_1_1_036	documentation_1_1_1_036	1014	\N
7620	Identified Capacity Building Requirements		group_jn5ez98/group_xy1am99/section_1_1_1_023/capacity_building_requirements_1_1_1_036	capacity_building_requirements_1_1_1_036	1014	\N
7621	Facilitator Comments		group_jn5ez98/group_xy1am99/section_1_1_1_023/facilitator_comments_1_1_1_036	facilitator_comments_1_1_1_036	1014	\N
7622	Score		group_jn5ez98/group_xy1am99/section_1_1_1_023/score_1_1_1_036	score_1_1_1_036	1014	\N
7623	4.1.4.		group_jn5ez98/group_xy1am99/section_1_1_1_024	section_1_1_1_024	1014	\N
7624	Review Questions		group_jn5ez98/group_xy1am99/section_1_1_1_024/review_questions_1_1_1_037	review_questions_1_1_1_037	1014	\N
7625	Recommended evidence sources		group_jn5ez98/group_xy1am99/section_1_1_1_024/evidence_1_1_1_037	evidence_1_1_1_037	1014	\N
7626	Quantifiable data		group_jn5ez98/group_xy1am99/section_1_1_1_024/quantifiable_data_1_1_1_037	quantifiable_data_1_1_1_037	1014	\N
7627	Recommended stakeholders for consultation		group_jn5ez98/group_xy1am99/section_1_1_1_024/stakeholders_1_1_1_037	stakeholders_1_1_1_037	1014	\N
7628	Recommended Documentation		group_jn5ez98/group_xy1am99/section_1_1_1_024/documentation_1_1_1_037	documentation_1_1_1_037	1014	\N
7629	Identified Capacity Building Requirements		group_jn5ez98/group_xy1am99/section_1_1_1_024/capacity_building_requirements_1_1_1_037	capacity_building_requirements_1_1_1_037	1014	\N
7630	Facilitator Comments		group_jn5ez98/group_xy1am99/section_1_1_1_024/facilitator_comments_1_1_1_037	facilitator_comments_1_1_1_037	1014	\N
7631	Score		group_jn5ez98/group_xy1am99/section_1_1_1_024/score_1_1_1_037	score_1_1_1_037	1014	\N
7632	4.1.5.		group_jn5ez98/group_xy1am99/section_1_1_1_025	section_1_1_1_025	1014	\N
7633	Review Questions		group_jn5ez98/group_xy1am99/section_1_1_1_025/review_questions_1_1_1_038	review_questions_1_1_1_038	1014	\N
7634	Recommended evidence sources		group_jn5ez98/group_xy1am99/section_1_1_1_025/evidence_1_1_1_038	evidence_1_1_1_038	1014	\N
7635	Quantifiable data		group_jn5ez98/group_xy1am99/section_1_1_1_025/quantifiable_data_1_1_1_038	quantifiable_data_1_1_1_038	1014	\N
7636	Recommended stakeholders for consultation		group_jn5ez98/group_xy1am99/section_1_1_1_025/stakeholders_1_1_1_038	stakeholders_1_1_1_038	1014	\N
7637	Recommended Documentation		group_jn5ez98/group_xy1am99/section_1_1_1_025/documentation_1_1_1_038	documentation_1_1_1_038	1014	\N
7638	Identified Capacity Building Requirements		group_jn5ez98/group_xy1am99/section_1_1_1_025/capacity_building_requirements_1_1_1_038	capacity_building_requirements_1_1_1_038	1014	\N
7639	Facilitator Comments		group_jn5ez98/group_xy1am99/section_1_1_1_025/facilitator_comments_1_1_1_038	facilitator_comments_1_1_1_038	1014	\N
7640	Score		group_jn5ez98/group_xy1am99/section_1_1_1_025/score_1_1_1_038	score_1_1_1_038	1014	\N
7641	Section 5: Infrastructure		group_jj4hy11	group_jj4hy11	1014	\N
7642	5.1.		group_jj4hy11/group_bs6pr45	group_bs6pr45	1014	\N
7643	5.1.1.		group_jj4hy11/group_bs6pr45/section_1_1_1_026	section_1_1_1_026	1014	\N
7644	Review Questions		group_jj4hy11/group_bs6pr45/section_1_1_1_026/review_questions_1_1_1_039	review_questions_1_1_1_039	1014	\N
7645	Recommended evidence sources		group_jj4hy11/group_bs6pr45/section_1_1_1_026/evidence_1_1_1_039	evidence_1_1_1_039	1014	\N
7646	Quantifiable data		group_jj4hy11/group_bs6pr45/section_1_1_1_026/quantifiable_data_1_1_1_039	quantifiable_data_1_1_1_039	1014	\N
7647	Recommended stakeholders for consultation		group_jj4hy11/group_bs6pr45/section_1_1_1_026/stakeholders_1_1_1_039	stakeholders_1_1_1_039	1014	\N
7648	Recommended Documentation		group_jj4hy11/group_bs6pr45/section_1_1_1_026/documentation_1_1_1_039	documentation_1_1_1_039	1014	\N
7649	Identified Capacity Building Requirements		group_jj4hy11/group_bs6pr45/section_1_1_1_026/capacity_building_requirements_1_1_1_039	capacity_building_requirements_1_1_1_039	1014	\N
7650	Facilitator Comments		group_jj4hy11/group_bs6pr45/section_1_1_1_026/facilitator_comments_1_1_1_039	facilitator_comments_1_1_1_039	1014	\N
7651	Score		group_jj4hy11/group_bs6pr45/section_1_1_1_026/score_1_1_1_039	score_1_1_1_039	1014	\N
7652	5.1.2.		group_jj4hy11/group_bs6pr45/section_1_1_1_027	section_1_1_1_027	1014	\N
7653	Review Questions		group_jj4hy11/group_bs6pr45/section_1_1_1_027/review_questions_1_1_1_040	review_questions_1_1_1_040	1014	\N
7654	Recommended evidence sources		group_jj4hy11/group_bs6pr45/section_1_1_1_027/evidence_1_1_1_040	evidence_1_1_1_040	1014	\N
7655	Quantifiable data		group_jj4hy11/group_bs6pr45/section_1_1_1_027/quantifiable_data_1_1_1_040	quantifiable_data_1_1_1_040	1014	\N
7656	Recommended stakeholders for consultation		group_jj4hy11/group_bs6pr45/section_1_1_1_027/stakeholders_1_1_1_040	stakeholders_1_1_1_040	1014	\N
7657	Recommended Documentation		group_jj4hy11/group_bs6pr45/section_1_1_1_027/documentation_1_1_1_040	documentation_1_1_1_040	1014	\N
7658	Identified Capacity Building Requirements		group_jj4hy11/group_bs6pr45/section_1_1_1_027/capacity_building_requirements_1_1_1_040	capacity_building_requirements_1_1_1_040	1014	\N
7659	Facilitator Comments		group_jj4hy11/group_bs6pr45/section_1_1_1_027/facilitator_comments_1_1_1_040	facilitator_comments_1_1_1_040	1014	\N
7660	Score		group_jj4hy11/group_bs6pr45/section_1_1_1_027/score_1_1_1_040	score_1_1_1_040	1014	\N
7661	5.1.3.		group_jj4hy11/group_bs6pr45/section_1_1_1_028	section_1_1_1_028	1014	\N
7662	Review Questions		group_jj4hy11/group_bs6pr45/section_1_1_1_028/review_questions_1_1_1_041	review_questions_1_1_1_041	1014	\N
7663	Recommended evidence sources		group_jj4hy11/group_bs6pr45/section_1_1_1_028/evidence_1_1_1_041	evidence_1_1_1_041	1014	\N
7705	The TVCAT has the following fields:		group_qh1oz46/The_TVCAT_has_the_following_fields	\N	1015	\N
7664	Quantifiable data		group_jj4hy11/group_bs6pr45/section_1_1_1_028/quantifiable_data_1_1_1_041	quantifiable_data_1_1_1_041	1014	\N
7665	Recommended stakeholders for consultation		group_jj4hy11/group_bs6pr45/section_1_1_1_028/stakeholders_1_1_1_041	stakeholders_1_1_1_041	1014	\N
7666	Recommended Documentation		group_jj4hy11/group_bs6pr45/section_1_1_1_028/documentation_1_1_1_041	documentation_1_1_1_041	1014	\N
7667	Identified Capacity Building Requirements		group_jj4hy11/group_bs6pr45/section_1_1_1_028/capacity_building_requirements_1_1_1_041	capacity_building_requirements_1_1_1_041	1014	\N
7668	Facilitator Comments		group_jj4hy11/group_bs6pr45/section_1_1_1_028/facilitator_comments_1_1_1_041	facilitator_comments_1_1_1_041	1014	\N
7669	Score		group_jj4hy11/group_bs6pr45/section_1_1_1_028/score_1_1_1_041	score_1_1_1_041	1014	\N
7670	5.1.4.		group_jj4hy11/group_bs6pr45/section_1_1_1_029	section_1_1_1_029	1014	\N
7671	Review Questions		group_jj4hy11/group_bs6pr45/section_1_1_1_029/review_questions_1_1_1_042	review_questions_1_1_1_042	1014	\N
7672	Recommended evidence sources		group_jj4hy11/group_bs6pr45/section_1_1_1_029/evidence_1_1_1_042	evidence_1_1_1_042	1014	\N
7673	Quantifiable data		group_jj4hy11/group_bs6pr45/section_1_1_1_029/quantifiable_data_1_1_1_042	quantifiable_data_1_1_1_042	1014	\N
7674	Recommended stakeholders for consultation		group_jj4hy11/group_bs6pr45/section_1_1_1_029/stakeholders_1_1_1_042	stakeholders_1_1_1_042	1014	\N
7675	Recommended Documentation		group_jj4hy11/group_bs6pr45/section_1_1_1_029/documentation_1_1_1_042	documentation_1_1_1_042	1014	\N
7676	Identified Capacity Building Requirements		group_jj4hy11/group_bs6pr45/section_1_1_1_029/capacity_building_requirements_1_1_1_042	capacity_building_requirements_1_1_1_042	1014	\N
7677	Facilitator Comments		group_jj4hy11/group_bs6pr45/section_1_1_1_029/facilitator_comments_1_1_1_042	facilitator_comments_1_1_1_042	1014	\N
7678	Score		group_jj4hy11/group_bs6pr45/section_1_1_1_029/score_1_1_1_042	score_1_1_1_042	1014	\N
7679	5.1.5.		group_jj4hy11/group_bs6pr45/section_1_1_1_030	section_1_1_1_030	1014	\N
7680	Review Questions		group_jj4hy11/group_bs6pr45/section_1_1_1_030/review_questions_1_1_1_043	review_questions_1_1_1_043	1014	\N
7681	Recommended evidence sources		group_jj4hy11/group_bs6pr45/section_1_1_1_030/evidence_1_1_1_043	evidence_1_1_1_043	1014	\N
7682	Quantifiable data		group_jj4hy11/group_bs6pr45/section_1_1_1_030/quantifiable_data_1_1_1_043	quantifiable_data_1_1_1_043	1014	\N
7683	Recommended stakeholders for consultation		group_jj4hy11/group_bs6pr45/section_1_1_1_030/stakeholders_1_1_1_043	stakeholders_1_1_1_043	1014	\N
7684	Recommended Documentation		group_jj4hy11/group_bs6pr45/section_1_1_1_030/documentation_1_1_1_043	documentation_1_1_1_043	1014	\N
7685	Identified Capacity Building Requirements		group_jj4hy11/group_bs6pr45/section_1_1_1_030/capacity_building_requirements_1_1_1_043	capacity_building_requirements_1_1_1_043	1014	\N
7686	Facilitator Comments		group_jj4hy11/group_bs6pr45/section_1_1_1_030/facilitator_comments_1_1_1_043	facilitator_comments_1_1_1_043	1014	\N
7687	Score		group_jj4hy11/group_bs6pr45/section_1_1_1_030/score_1_1_1_043	score_1_1_1_043	1014	\N
7688	Introduction		group_vv9ip22	group_vv9ip22	1015	\N
7689	The Technical and Vocational Capacity Assessment Tool (TVCAT) plays a key role in meeting the Forsah TVET project's objective to improve the quality and relevance of TVET provision by building a culture of continuous enhancement amongst the project’s p...		group_vv9ip22/The_Technical_and_Vo_t_Action_Plans_PIAP	\N	1015	\N
7691	TVCAT, adapted from IREX’s, Higher Education Institutional Capacity Assessment Tool (HEICAT), has been designed to facilitate an assessment of TVET institutional needs and capacity. This will provide the Forsah TVET project, and more widely; TVET secto...		group_ap9jt05/TVCAT_adapted_from_Forsah_TVET_project	\N	1015	\N
7692	The purpose of TVCAT is to enable participating TVET institutions to:		group_ap9jt05/The_purpose_of_TVCAT_TVET_institutions_to	\N	1015	\N
7693	• Benchmark current performance against expected good practice to identify and build on strengths, whilst highlighting gaps that could be addressed through technical assistance		group_ap9jt05/_Benchmark_current_technical_assistance	\N	1015	\N
7694	• Identify existing and required faculty, financial, technological, and material resources for the delivery of relevant, quality and inclusive TVET		group_ap9jt05/_Identify_existing_y_and_inclusive_TVET	\N	1015	\N
7695	• Identify capacity to support inclusive sustainable economic growth driven through improved employment rates and the productivity of beneficiaries, including learners from underserved groups (including women and people with disabilities (PWD))		group_ap9jt05/_Identify_capacity_th_disabilities_PWD	\N	1015	\N
7696	• Act as a sustainable tool empowering TVET leaders, instructors, and learners to assess capacity and prioritize needs at systems, organisational, process and human resources levels		group_ap9jt05/_Act_as_a_sustainab_man_resources_levels	\N	1015	\N
7697	• Refresh analysis several times during the Forsah TVET delivery period to measure progress in key performance areas and to promote independent adaptation and use		group_ap9jt05/_Refresh_analysis_s_t_adaptation_and_use	\N	1015	\N
7698	• Enable TVET institutions to create a shared understanding across a range of internal  and external stakeholders of an institution's performance across key criteria		group_ap9jt05/_Enable_TVET_instit_across_key_criteria	\N	1015	\N
7699	• Link capacity building activities initiated through the TVCAT to Forsah's project indicators		group_ap9jt05/_Link_capacity_buil_s_project_indicators	\N	1015	\N
7701	TVCAT highlights key areas of good practice across a range of pillars and criteria which allow TVET institutions to align with their own institutional mission, goals, and circumstances. The tool is designed to facilitate evidence-based decision-making ...		group_db54o49/TVCAT_highlights_key_raining_environments	\N	1015	\N
7702	The tool seeks to promote a culture of continuous institutional improvement through building institutional autonomy, leadership, self-reliance, and ownership. This requires the development of a culture in which internal and external stakeholders from a...		group_db54o49/The_tool_seeks_to_pr_ntinuous_improvement	\N	1015	\N
7703	TVCAT will promote this shared commitment through generating a holistic understanding of institutional performance across a key activity areas (sections) and activities (categories), which is developed through the application of both quantitative and q...		group_db54o49/TVCAT_will_promote_t_need_to_be_included	\N	1015	\N
7706	 Scoring Matrix		group_qh1oz46/group_um0ct63	group_um0ct63	1015	\N
7707	The tool’s scoring matrix provides a framework for quantifying performance across the reviewed categories used to structure an institutional review. Using the evidence from interviews, observation and documentation, facilitators will assess and score t...		group_qh1oz46/group_um0ct63/The_tool_s_scoring_m_ssociated_categories	\N	1015	\N
7708	• Section 1: Relevance of TVET to the skill sets needed by industry and commerce in areas key to national and local economic development (3 sub-sections, 15 categories)		group_qh1oz46/group_um0ct63/_Section_1_Relevan_tions_15_categories	\N	1015	\N
7709	• Section 2: Quality of TVET to promote improved level of learning outcomes and learner progression (2 sub-sections, 10 categories)		group_qh1oz46/group_um0ct63/_Section_2_Quality_tions_10_categories	\N	1015	\N
7710	• Section 3: Promoting Access and Inclusion through models that promote inclusion and the expansion of learning opportunities for underserved groups (2 sub-sections, 10 categories)		group_qh1oz46/group_um0ct63/_Section_3_Promoti_tions_10_categories	\N	1015	\N
7711	• Section 4: Green Skills Promoting the transition to a greener, climate resilient, low-emission economy through the introduction of green skills and practices (1 sub-section, 5 categories)		group_qh1oz46/group_um0ct63/_Section_4_Green_S_ection_5_categories	\N	1015	\N
7712	• Section 5: Infrastructure promoting the resourcing of safe, attractive and quality learning environments (1 sub-section, 5 categories)		group_qh1oz46/group_um0ct63/_Section_5_Infrast_ection_5_categories	\N	1015	\N
7713	The Scoring Matrix tab is a cover sheet on which facilitators can record their assessment and recommendations. This includes adding scores 1 to 4 for each applicable criteria (1 - Fledgling, 2 - Emerging, 3 - Consolidating, 4 - Sustaining), please see ...		group_qh1oz46/group_um0ct63/The_Scoring_Matrix_t_tutional_performance	\N	1015	\N
7714	The final three columns of the TVCAT Scoring Matrix 'Identified Capacity Building Requirements', 'Facilitator Comments' and 'Evidence 'provide an opportunity for facilitators to record recommended capacity activities aligned to each category, qualitati...		group_qh1oz46/group_um0ct63/The_final_three_colu_nd_quantifiable_data	\N	1015	\N
7715	Banding Criteria		group_qh1oz46/group_lh2rh48	group_lh2rh48	1015	\N
7716	The banding criteria tab provides a band statement for each TVCAT category at the four different performance levels (1 - Fledgling, 2 - Emerging, 3 - Consolidating, 4 - Sustaining). The reviewers will have to align these statements with their assessmen...		group_qh1oz46/group_lh2rh48/The_banding_criteria_nsistent_assessments	\N	1015	\N
7717	• Fledgling - defined by no or very limited evidence of the reviewed criteria. This would typically include a lack of understanding (across different stakeholders) of the category, and none or very few examples of the category's behaviours/activities b...		group_qh1oz46/group_lh2rh48/_Fledgling_define_the_TVET_institution	\N	1015	\N
7718	• Emerging - defined by some evidence of the reviewed criteria. This would typically include some understanding (across different stakeholders) of the criteria, and some examples of the category's behaviours/activities being applied at the TVET institu...		group_qh1oz46/group_lh2rh48/_Emerging_defined_the_TVET_institution	\N	1015	\N
7719	• Consolidating - defined by evidence of the reviewed criteria being consistently applied. This would typically apply a shared understanding amongst different stakeholders of the criteria and multiple examples of the category's behaviours/activities be...		group_qh1oz46/group_lh2rh48/_Consolidating_de_the_TVET_institution	\N	1015	\N
7720	• Sustaining - defined by extensive evidence of the review criteria being consistently and confidently applied. This would include a shared understanding and commitment amongst the different stakeholders towards applying the criteria and multiple examp...		group_qh1oz46/group_lh2rh48/_Sustaining_defin_ic_planning_levels	\N	1015	\N
7721	Review Template		group_qh1oz46/group_xi3xr20	group_xi3xr20	1015	\N
7722	The review template provides examples of evidence sources for each category which reviewers can apply in making their TVCAT assessments. It provides a framework from which reviews can be conducted, including through the following sources:		group_qh1oz46/group_xi3xr20/The_review_template_he_following_sources	\N	1015	\N
7723	•  List of recommended questions that reviewers can apply in stakeholder meetings to test the extent to which the reviewed categories are being applied. It is important that the same questions are asked to different stakeholders to ensure that there is...		group_qh1oz46/group_xi3xr20/_List_of_recommend_ing_used_in_practice	\N	1015	\N
7724	• Recommended evidence sources provides an overview of the type of evidence that the reviewers should be looking to identify as they conduct a TVCAT review to help understand institutional performance in each category		group_qh1oz46/group_xi3xr20/_Recommended_eviden_nce_in_each_category	\N	1015	\N
7725	• Quantifiable data includes questions on key data (number, percentage, how often etc.) that will help to inform overall qualitative assessment. It will also allow reviewers to compare assessments between institutions to help ensure that TVCAT scoring ...		group_qh1oz46/group_xi3xr20/_Quantifiable_data_applied_consistently	\N	1015	\N
7726	• Recommended stakeholders for consultation provides a list of recommended stakeholders for each category. Reviewers should not feel limited by this list and should endeavour to consult with as wide range as stakeholders as possible. It is important th...		group_qh1oz46/group_xi3xr20/_Recommended_stakeh_ops_and_focus_groups	\N	1015	\N
7727	•  Recommended documentation provides a list of documented evidence sources that reviewers could access (if available) to test institutions' activities in each category. If institutions do not have the list documents then this could indicate fledgling ...		group_qh1oz46/group_xi3xr20/_Recommended_docum_ta_should_be_applied	\N	1015	\N
7728	Document Checklist		group_qh1oz46/group_ti3uv15	group_ti3uv15	1015	\N
7729	The document checklist tab summarises key documents that reviewers are recommended to use as part of a review. It is recommended that this list is shared with institutions before a review to allow them time to compile necessary information and to share...		group_qh1oz46/group_ti3uv15/The_document_checkli_to_their_assessments	\N	1015	\N
7730	Dashboard		group_qh1oz46/group_wl1kr13	group_wl1kr13	1015	\N
7731	The dashboard provides an infographic depiction of the reviewed institution's performance based on the scores allocated in the Scoring Matrix. This will allow participating institutions and the project to access a clear picture of strengths and areas t...		group_qh1oz46/group_wl1kr13/The_dashboard_provid_ng_follow_up_reviews	\N	1015	\N
7732	Baseline Data Checklist		group_qh1oz46/group_wm1hp10	group_wm1hp10	1015	\N
7733	The Baseline Data Checklist tab contains a list of Forsah's variable indicators. This will allow TVCAT facilitators to reference if there is evidence of the indicator within the reviewed institute (Yes/No) and to record any quantitative or qualitative ...		group_qh1oz46/group_wm1hp10/The_Baseline_Data_Ch_o_project_indicators	\N	1015	\N
7734	Forsah Indicator Summary		group_qh1oz46/group_ny4zz58	group_ny4zz58	1015	\N
7735	The Forsah Indicator Summary tab acts as a reference to the indicators for TVCAT facilitators 		group_qh1oz46/group_ny4zz58/The_Forsah_Indicator_r_TVCAT_facilitators	\N	1015	\N
7736	Forsah TVET links and Benchmarked criteria		group_qh1oz46/group_tj9pm86	group_tj9pm86	1015	\N
7737	This tab references the TVCAT to Forsah TVET activities and benchmarks to two TVET institutional self-assessment tools.		group_qh1oz46/group_tj9pm86/This_tab_references_elf_assessment_tools	\N	1015	\N
7738	• Linking to Forsah TVET activities: This tab maps TVCAT categories to Forsah TVET activity areas and can be used as reference for the development of follow up development of technical assistance interventions		group_qh1oz46/group_tj9pm86/_Linking_to_Forsah_stance_interventions	\N	1015	\N
7739	The TVCAT is further  informed through benchmarking to international good practice and has been designed with references including to: 		group_qh1oz46/group_tj9pm86/The_TVCAT_is_further_erences_including_to	\N	1015	\N
7740	• Creative’s Organisational Capacity Assessment Tool (OCAT), which supports TVET institutions to self-assess performance across a range of core pillars linked to: governance, management, HR, Finances, organisation, technical resources, programmes, perf...		group_qh1oz46/group_tj9pm86/_Creative_s_Organis_t_and_communication	\N	1015	\N
7741	• The VET Toolbox’s Self-Assessment Toolkit for Training Institutions, which allows TVET institutions to self-assess performance across criteria linked to core pillars, including; leadership and management, learning, teaching and assessment, personal d...		group_qh1oz46/group_tj9pm86/_The_VET_Toolbox_s_ng_learner_outcomes	\N	1015	\N
7742	Each of the TVCAT’s criteria have been mapped to OCAT and the Self-Assessment Toolkit on the Branding criteria tab (‘Explanation of Benchmarking Criteria’)		group_qh1oz46/group_tj9pm86/Each_of_the_TVCAT_s_enchmarking_Criteria	\N	1015	\N
7743	It is important that TVCAT application is conducted flexibly with an awareness of local delivery context, with a strong understanding of the tested criteria and the realities of delivering TVET in West Bank and Gaza. This approach will ensure that the ...		group_qh1oz46/group_tj9pm86/It_is_important_that_d_sustainable_impact	\N	1015	\N
7744	The TVCAT's  four pillars look to cover the spectrum of TVET institutional practice but they could be applied separately, or in combination, depending on an intervention’s priorities. This will allow projects to address identified needs, to maximize in...		group_qh1oz46/group_tj9pm86/The_TVCAT_s_four_pi_learner_development	\N	1015	\N
7745	TVCAT sections (Overview)		group_jc7rd70	group_jc7rd70	1015	\N
7746	Section 1: Relevance		group_jc7rd70/group_vl1od41	group_vl1od41	1015	\N
7747	This section is the highest weighted with 15 assigned criteria. This is to reflect TVET institutions’ core role in delivering industry aligned skills, in consultation with employers, to promote their learners’ successful transition to employment and en...		group_jc7rd70/group_vl1od41/This_section_is_the_o_three_sub_sections	\N	1015	\N
7748	1.1. Strategic alignment with industry		group_jc7rd70/group_vl1od41/group_xp2fm93	group_xp2fm93	1015	\N
7749	Aligning with industry explores different aspects of institutional capacity to engage with local and national level employers to embed their input into strategic direction and programme development. This includes criteria on establishing stakeholder ne...		group_jc7rd70/group_vl1od41/group_xp2fm93/Aligning_with_indust_d_strategic_planning	\N	1015	\N
7750	1.2. Industry aligned training		group_jc7rd70/group_vl1od41/group_pd8lu96	group_pd8lu96	1015	\N
7751	Industry aligned training   explores the relevance of institutional training programmes aligned with workplace practice and industry demanded skills. This includes criteria on the utilisation of Labour Market Assessments (LMA) and data to inform instit...		group_jc7rd70/group_vl1od41/group_pd8lu96/Industry_aligned_tra_y_relevant_resources	\N	1015	\N
7752	1.3. Successful transition from training to employment/self-employment		group_jc7rd70/group_vl1od41/group_pl2gp16	group_pl2gp16	1015	\N
7753	Promoting successful transition from training to employment/self-employment explores how the institution promotes the key outcome of learner (self-) employment. This includes criteria on the provision of careers, advice and guidance (CAG), access to ap...		group_jc7rd70/group_vl1od41/group_pl2gp16/Promoting_successful_eurial_opportunities	\N	1015	\N
7754	Section 2: Quality		group_jc7rd70/group_cl48m69	group_cl48m69	1015	\N
7755	This section measures institutions’ capacity to provide and assure quality driven training that meets with employers’ expectations and supports learners to develop the skills and competencies they need to transition to employment.  The Quality section ...		group_jc7rd70/group_cl48m69/This_section_measure_oss_two_sub_sections	\N	1015	\N
7756	2.1. Managing the Quality of Training		group_jc7rd70/group_cl48m69/group_sf4ma06	group_sf4ma06	1015	\N
7757	Managing the quality of training explores the institution's capacity to manage its teaching and learning resources. This includes a focus on the management of resources, budgets, learner progression and instructor quality. 		group_jc7rd70/group_cl48m69/group_sf4ma06/Managing_the_quality_d_instructor_quality	\N	1015	\N
7758	2.2. Quality Policies and Processes		group_jc7rd70/group_cl48m69/group_ge8ti27	group_ge8ti27	1015	\N
7759	Quality Polices and Processes measures the institution's capacity to implement effective polices and processes. This includes a focus on polices and procedures for training programmes approval and management, introduction of new programmes, assessment,...		group_jc7rd70/group_cl48m69/group_ge8ti27/Quality_Polices_and_d_entry_requirements	\N	1015	\N
7760	Section 3: Access and Inclusion		group_jc7rd70/group_ob62t61	group_ob62t61	1015	\N
7761	This section measures institutions’ commitment to and activities promoting an inclusive approach to ensuring learners’ access to TVET. The Access and Inclusion section of the TVCAT is also measured through 10 criteria applied across two sub-sections:		group_jc7rd70/group_ob62t61/This_section_measure_oss_two_sub_sections_001	\N	1015	\N
7762	3.1. Promoting Access and Inclusion 		group_jc7rd70/group_ob62t61/group_gf4in99	group_gf4in99	1015	\N
7809	1.1.1. Established employer network | Evidences	Click the '+' to upload more than one evidence for this criteria	section_1/section_1_1/section_1_1_1/group_in9zq40/Upload_evidences	Upload_evidences	1017	\N
7763	Promoting Inclusion explores effective practice is embedding strong Gender Equality and Social Inclusion (GESI) values in the institution. This includes a focus on the institution's GESI strategy, inclusive recruitment of staff and leadership teams, de...		group_jc7rd70/group_ob62t61/group_gf4in99/Promoting_Inclusion_ng_the_learner_voice	\N	1015	\N
7764	3.2. Marketing and Student Support		group_jc7rd70/group_ob62t61/group_lb42q76	group_lb42q76	1015	\N
7765	Marketing and Student Support concentrates on how the institution markets itself to learners and supports them during their programmes. This includes a focus on marketing activities, the use of scholarships, student support and pastoral care resources,...		group_jc7rd70/group_ob62t61/group_lb42q76/Marketing_and_Studen_of_wider_programmes	\N	1015	\N
7766	Section 4: Green Skills		group_jc7rd70/group_ts6dl32	group_ts6dl32	1015	\N
7767	This section measures the effectiveness of the institution in contributing to the transition to more sustainable, low-emission economy through the introduction of green skills and practices. The Green Skills section is measured through four criteria, i...		group_jc7rd70/group_ts6dl32/This_section_measure_of_a_green_strategy	\N	1015	\N
7768	Section 5: Infrastructure		group_jc7rd70/group_ou49e23	group_ou49e23	1015	\N
7769	This section measures the effectiveness of the institution in managing its campus infrastructure and resources. This includes the capacity of the institution to run new programmes, its effectiveness in ensuring a safe, modern, maintained and attractive...		group_jc7rd70/group_ou49e23/This_section_measure_staff_and_partners	\N	1015	\N
7770	File_name		registration	registration	1016	\N
7771	 		fup_banner	fup_banner	1016	\N
7772	Please enter the institution ID		fup_id	fup_id	1016	\N
7773			answers_1_1_1	answers_1_1_1	1016	\N
7774			evidence_available_1_1_1	evidence_available_1_1_1	1016	\N
7775			evidence_collected_1_1_1	evidence_collected_1_1_1	1016	\N
7776			Score_category_1_1_1	Score_category_1_1_1	1016	\N
7777			capacity_building_requirements_1_1_1	capacity_building_requirements_1_1_1	1016	\N
7778			facilitator_comments_1_1_1	facilitator_comments_1_1_1	1016	\N
7779			score_1_1_1	score_1_1_1	1016	\N
7780	Section 1: Relevance		fup_section_1	fup_section_1	1016	\N
7781	1.1. Employer engagement in institutional governance and leadership		fup_section_1/fup_section_1_1	fup_section_1_1	1016	\N
7782	1.1.1. Established employer network		fup_section_1/fup_section_1_1/fup_section_1_1_1	fup_section_1_1_1	1016	\N
7783	Objective	Established employer and stakeholder partnership network, including through membership of Industry Advisory Boards.	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_objective_1_1_1	fup_objective_1_1_1	1016	\N
7784	Stakeholder responses		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	fup_answers_1_1_1	1016	\N
7785	Evidence available?		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_available_1_1_1	fup_evidence_available_1_1_1	1016	\N
7786	List of evidence(s) collected		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_evidence_collected_1_1_1	fup_evidence_collected_1_1_1	1016	\N
7787			fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_group_in9zq40	fup_group_in9zq40	1016	\N
7788	1.1.1. Established employer network | Evidences	Click the '+' to upload more than one evidence for this criteria	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_group_in9zq40/fup_Upload_evidences	fup_Upload_evidences	1016	\N
7790	Identified Capacity Building Requirements		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements_1_1_1	fup_capacity_building_requirements_1_1_1	1016	\N
7791	Facilitator Comments		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	fup_facilitator_comments_1_1_1	1016	\N
7792	Score		fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	fup_score_1_1_1	1016	\N
7793	This note can be read out loud		banner	banner	1017	\N
7794	userDG		userDG	\N	1017	\N
7795	Please enter the institution ID		id	id	1017	\N
7796	Section 1: Relevance		section_1	section_1	1017	\N
7797	1.1. Employer engagement in institutional governance and leadership		section_1/section_1_1	section_1_1	1017	\N
7798	1.1.1. Established employer network		section_1/section_1_1/section_1_1_1	section_1_1_1	1017	\N
7799	Objective	Established employer and stakeholder partnership network, including through membership of Industry Advisory Boards.	section_1/section_1_1/section_1_1_1/objective_1_1_1	objective_1_1_1	1017	\N
7800	Review Questions	Does the institution have an employer database? Does the institution hold regular employer forums to discuss local skills demand and gaps, work-based learning (WBL) opportunities/activities?  Are there members of staff with designated roles and responsibilities for stakeholder and employer engagement activities? Does the institution have formal partnership agreements with employers ?	section_1/section_1_1/section_1_1_1/review_questions_1_1_1	review_questions_1_1_1	1017	\N
7801	Recommended evidence sources	Established employer and stakeholder partnership network, Membership of Industry Advisory Board(s), Formal partnerships with private sector stakeholders and employers	section_1/section_1_1/section_1_1_1/evidence_1_1_1	evidence_1_1_1	1017	\N
7802	Quantifiable data	Number of employers and industry representatives on the institution's partnership database, Number of signed MOUs with private sector stakeholders and employers Number of employer forums (per month) that the institution attends/hosts	section_1/section_1_1/section_1_1_1/quantifiable_data_1_1_1	quantifiable_data_1_1_1	1017	\N
7803	Recommended stakeholders for consultation	Employers, industry representatives, instructors, Institution leadership team	section_1/section_1_1/section_1_1_1/stakeholders_1_1_1	stakeholders_1_1_1	1017	\N
7804	Recommended Documentation	Partner database, List of employer forums/meetings that the TVET institution attends, Partnership MoUs	section_1/section_1_1/section_1_1_1/documentation_1_1_1	documentation_1_1_1	1017	\N
7805	Stakeholder responses		section_1/section_1_1/section_1_1_1/answers_1_1_1	answers_1_1_1	1017	\N
7806	Evidence available?		section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	evidence_available_1_1_1	1017	\N
7807	List of evidence(s) collected		section_1/section_1_1/section_1_1_1/evidence_collected_1_1_1	evidence_collected_1_1_1	1017	\N
7808			section_1/section_1_1/section_1_1_1/group_in9zq40	group_in9zq40	1017	\N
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
2	11657
1	4751
1	11751
2	11751
1	11651
2	11651
3	11651
4	11651
1	11652
2	11652
3	11652
4	11652
5	11652
1	14501
2	14501
3	14501
4	14501
1	11653
2	11653
3	11653
4	11653
6	11653
7	11653
1	15401
2	15401
3	15401
4	15401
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
2	11657
2	4751
3	11751
5	11751
7	11751
6	4751
7	4751
3	11651
2	11651
3	11652
6	11652
2	14501
3	14501
1	11653
3	11653
6	15401
\.


--
-- Data for Name: rel_institutions__user; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_institutions__user (user_id, institutions_id) FROM stdin;
12001	15401
3904	15401
12451	11652
12451	11654
11403	11653
11403	11655
11405	11657
11405	3452
11405	11751
11405	11652
1	4751
1	3452
1	3451
1	11652
1	11651
1	11654
11402	4751
11402	3452
11402	11651
1	11655
14451	14501
11402	11657
12451	11655
12451	11653
11401	11652
11401	11653
11401	11655
\.


--
-- Data for Name: rel_surveys__institution; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.rel_surveys__institution (institution_id, surveys_id) FROM stdin;
3952	1015
11655	1009
4751	1011
4751	1010
4751	1009
4751	1008
11655	1004
11655	1005
11655	1006
11655	1007
3951	1007
3452	1012
11655	1008
14501	1002
14501	1003
14501	1009
14501	1008
3452	1007
3452	1009
14501	1007
14501	1006
3951	1006
3951	1005
14501	1005
4751	1001
11651	1005
14501	1011
14501	1010
14501	1004
11653	1002
11653	1003
11653	1011
11653	1010
11653	1009
11653	1008
11653	1007
11653	1006
11653	1005
11653	1004
15401	1002
15401	1003
15401	1011
15401	1010
15401	1009
15401	1008
15401	1007
11651	1001
11657	1001
15401	1006
15401	1005
15401	1004
11651	1010
11651	1008
11751	1001
11654	1002
11654	1004
11654	1005
11654	1006
11654	1007
11654	1008
11654	1009
11654	1010
11654	1011
4754	1004
4753	1005
11654	1003
11652	1002
11652	1003
11652	1011
11652	1010
11652	1009
11652	1008
11652	1007
11652	1006
11652	1005
11652	1004
11655	1002
11655	1003
11655	1011
11655	1010
\.


--
-- Data for Name: replies; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.replies (id, date, review_date, review_comment, survey_id, review_user_id, locator_id, submitter_user_id, institution_id, kobo_id_response, kobo_id_str_response) FROM stdin;
8251	2024-05-06	\N	\N	1002	\N	120	1	4751	\N	\N
9901	2024-05-14	\N	\N	1002	\N	120	1	4751	125	5740f3f5-ad3f-4574-b8c7-5da54f9f2c65
8401	2024-05-06	\N	\N	1004	\N	125	3904	4754	113	10765222-4dfa-486d-adbc-af695daf4fa1
8752	2024-05-07	\N	\N	1004	\N	130	1	3452	129	84c44d00-0f1e-4597-b6e4-50aab616827d
8402	2024-05-06	\N	\N	1005	\N	125	3904	4754	112	b4ccc970-85ab-48ce-94aa-a22e41dc750e
13551	2024-05-24	2024-05-24	Approved	1002	12451	162	11401	11652	195	1ec6941a-fc84-45f0-bd31-81960588d893
13552	2024-05-24	2024-05-24	Approved	1003	12451	162	11401	11652	196	9765e342-b9d2-4673-8ed2-7c2aad27613d
13554	2024-05-24	2024-05-24	Rejected form. You need to complete the evidence for the 2.2.3	1011	12451	163	11401	11652	198	f1cbcab3-f246-4659-a1f5-60390ef95b0d
10801	2024-05-17	\N	\N	1003	\N	125	1	4754	145	84a07c81-987d-4ac0-87c3-16a9c7eb5f2c
11201	2024-05-18	\N	\N	1005	\N	135	1	3951	147	1c029a2b-b954-4124-b948-14c6a89368fb
8403	2024-05-07	2024-05-20		1005	1	124	1	4751	126	64d91abd-4d42-48c2-a50b-577267ef6d91
8751	2024-05-07	2024-05-20		1005	1	130	1	3452	128	409af07b-b8ef-4076-a0d9-0699383099e7
10351	2024-05-17	2024-05-20		1003	1	132	1	3452	143	3e897beb-2bbd-4f81-9b67-b205a57ce7f3
11501	2024-05-21	\N	\N	1002	\N	120	11401	4751	148	22fd7595-c26a-4b0d-a7fc-c4306656796f
11801	2024-05-22	\N	\N	1002	\N	124	11401	4751	149	e234546c-32a3-4ea0-8c2e-583d912387fa
11802	2024-05-22	\N	\N	1002	\N	120	11401	4751	150	6d6171e3-e682-48b7-95a5-e9c269b88564
11803	2024-05-22	\N	\N	1005	\N	130	11401	3452	151	1035c9f0-9e93-4e96-8541-82d2d7bc9b68
12051	2024-05-22	\N	\N	1003	\N	137	11401	4751	153	658dfe02-ccb3-4dda-be87-7c7daaa27926
12052	2024-05-22	\N	\N	1003	\N	137	11401	4751	154	de584574-bec2-4888-adf1-6c8b816a514f
12053	2024-05-22	\N	\N	1001	\N	138	11401	4751	156	34597198-33b8-46d1-a4e1-9a4e8008aee0
12054	2024-05-22	\N	\N	1002	\N	126	11401	3452	157	2b6f6ec2-d222-4fcd-8200-1dd428e246cc
12201	2024-05-23	\N	\N	1002	\N	123	11401	4751	164	22fd7b63-2689-48df-abdd-8e8e35160f03
12202	2024-05-23	\N	\N	1002	\N	123	11401	4751	165	16e92fff-7b56-44a6-b735-78317da13670
12203	2024-05-23	\N	\N	1005	\N	160	11401	11654	166	ea841897-3c15-417b-b027-38eca5eb970b
12204	2024-05-23	\N	\N	1004	\N	160	11401	11654	167	6c904baf-9745-4279-ae2e-a6cc49150e77
12501	2024-05-24	\N	\N	1007	\N	159	12001	11654	174	aa3d0cee-75d0-4fd2-9aa9-e92000509b6f
12502	2024-05-24	\N	\N	1006	\N	159	12001	11654	175	2f1d50df-d02a-4031-a49d-b0df21da44ef
12503	2024-05-24	\N	\N	1009	\N	158	12001	11654	176	80fddcea-127d-402c-812f-c9711ae73101
12504	2024-05-24	\N	\N	1008	\N	158	12001	11654	177	07d164a4-c0d8-4d96-9c4d-4113fb620a81
12505	2024-05-24	\N	\N	1002	\N	156	12001	11654	180	6262cfbc-39f9-4716-ac0a-a4f89e269131
12506	2024-05-24	\N	\N	1011	\N	157	12001	11654	178	6072ced8-1e7f-40b7-b8e9-c91748510377
12507	2024-05-24	\N	\N	1010	\N	157	12001	11654	179	0abb6e68-8de6-4de0-8d24-56f2a104698d
12508	2024-05-24	\N	\N	1003	\N	156	12001	11654	181	c9c5206d-3d55-4b06-9bc0-b870fd977f1a
12509	2024-05-24	\N	\N	1003	\N	156	12001	11654	182	3145e314-94b6-45eb-8321-59086fdcc109
12510	2024-05-24	\N	\N	1010	\N	157	12001	11654	183	ee720157-3e4d-49ed-a6b9-894db4e5245a
12511	2024-05-24	\N	\N	1010	\N	157	12001	11654	184	f4a4aed1-a22b-4d37-bdc6-93a4f771c700
13251	2024-05-24	\N	\N	1001	\N	161	1	11651	192	c67d5ddb-a6b6-475e-8645-c45d526bbceb
13553	2024-05-24	\N	\N	1011	\N	163	11401	11652	197	c1d79234-93e7-4224-9eba-2545ae4968db
13557	2024-05-24	2024-05-24	Approved	1008	12451	164	11401	11652	201	4185cbc9-e710-4f87-b78b-7465def09476
13558	2024-05-24	2024-05-24	Approved	1005	12451	166	11401	11652	202	4c7fe2ce-9b0a-4add-a47c-ba43e1be0608
13556	2024-05-24	2024-05-24		1009	12451	164	11401	11652	200	dcfbd189-049a-412d-8b01-1a717bcd1602
13253	2024-05-24	2024-05-24	Rejected	1010	12451	157	11401	11654	193	726d2d64-8c18-4d0d-a7bd-f1af6d50e801
13559	2024-05-24	2024-05-24		1004	12451	166	11401	11652	203	433608dd-9791-4dde-8b7d-4751a15c0541
13560	2024-05-24	2024-05-24		1007	12451	165	11401	11652	204	950ea2a3-5a25-4551-a00d-0f951806d0dc
13555	2024-05-24	2024-05-24		1010	12451	163	11401	11652	199	3de822ce-3007-42c9-a4a0-4761dfa78921
14301	2024-05-25	\N	\N	1004	\N	160	11401	11654	206	63219408-b0a3-4b12-8b0c-7d420a03fc3b
14304	2024-05-27	\N	\N	1010	\N	146	14451	11651	209	e938aeeb-9e99-4f3b-9bc2-3a433d65ac21
12513	2024-05-24	2024-05-24	Re Do	1011	12451	157	11401	11654	191	660b0261-554e-4601-b420-e170802d88aa
13252	2024-05-24	2024-05-24	Re Do	1005	12451	160	11401	11654	194	f79e59cf-59b5-4a6d-a87f-f8aad59f8fbc
14302	2024-05-27	\N	\N	1003	\N	156	11401	11654	207	48dcee1a-17e5-47db-a962-90b232e277a9
13561	2024-05-24	2024-05-24	Check the Response 4.3.2	1006	12451	165	11401	11652	205	5f559a0d-e14c-400f-9aba-d4427c4ca4a9
12512	2024-05-24	2024-05-24	Reject	1002	12451	156	11401	11654	186	c797be74-30bd-4296-9c6e-a21de511213b
14303	2024-05-27	\N	\N	1007	\N	159	11401	11654	208	6396e1bb-c00e-41f5-bc27-9f8967c30074
14651	2024-05-27	\N	\N	1003	\N	171	14451	14501	210	e43b6699-d7e8-4fe4-81c8-a9a882fc1d8b
14652	2024-05-27	\N	\N	1002	\N	171	14451	14501	212	2e93b1ba-e7e7-45b1-b90e-9e065874dddd
14653	2024-05-27	\N	\N	1010	\N	172	14451	14501	213	6a110ff8-25ab-4028-a71a-f5461e827ac3
14654	2024-05-27	\N	\N	1005	\N	175	14451	14501	216	b068b799-10d0-4385-8b88-ef951f5b2a23
14655	2024-05-27	\N	\N	1011	\N	172	14451	14501	214	1c2bc724-b890-43a5-8aed-f47cac26ee78
14656	2024-05-27	\N	\N	1004	\N	175	14451	14501	219	9864dfe7-11d2-4f1c-a58c-1ec5998c2211
14657	2024-05-28	\N	\N	1002	\N	167	11401	11655	220	8ac1dce9-e08e-4819-819b-4be4e306588f
14658	2024-05-28	\N	\N	1003	\N	167	11401	11655	221	9bb14917-3cef-4172-ab2e-2d551814b217
14659	2024-05-28	\N	\N	1011	\N	168	11401	11655	222	d5f5c57f-2a6f-4c8a-9894-441a32cf6355
14660	2024-05-28	\N	\N	1009	\N	169	11401	11655	223	7f600b86-943c-4505-aa20-902689baa282
14661	2024-05-28	\N	\N	1007	\N	170	11401	11655	224	e27fdc01-d0a1-4d51-bf14-1229c44f436e
14662	2024-05-28	\N	\N	1005	\N	151	11401	11655	225	a6e6ab86-fa6a-4cea-b926-f13b51026f3c
14663	2024-05-28	\N	\N	1010	\N	168	11401	11655	226	4df713c6-0951-4d6c-9e68-86eefc0570d1
14664	2024-05-28	\N	\N	1008	\N	169	11401	11655	227	5c7e3c9f-151c-49f6-9ffb-d95b2273988e
14665	2024-05-28	\N	\N	1006	\N	170	11401	11655	228	821227d2-a5c3-4f08-bd9f-bfad1375637b
14666	2024-05-28	\N	\N	1004	\N	151	11401	11655	229	79f00cfb-7f42-4421-a1a8-32213ed3d820
14667	2024-05-28	\N	\N	1008	\N	173	14451	14501	230	ed03607a-5688-4655-aa41-a4743929b787
14668	2024-05-28	\N	\N	1006	\N	174	14451	14501	231	39d97c75-cdf8-4b6c-b637-6d58f6b9548a
14669	2024-05-28	\N	\N	1006	\N	174	14451	14501	232	10b018e1-756b-47cd-b261-aae4a69f90ed
14670	2024-05-28	\N	\N	1009	\N	173	14451	14501	233	11112d07-117f-46e9-9369-5a2d99debd4e
14671	2024-05-28	\N	\N	1009	\N	173	14451	14501	234	fb3db7a7-8aa6-43e7-a443-63e72cfedc7b
14672	2024-05-28	\N	\N	1009	\N	173	14451	14501	235	fe01fb47-bbcb-48ad-b325-8003b230d219
14673	2024-05-28	\N	\N	1007	\N	174	14451	14501	236	4d2a4d47-d322-4881-8c46-1451b1c29a10
15501	2024-05-28	\N	\N	1002	\N	181	3904	15401	239	c38400d1-407f-4482-854a-2868d7914636
15503	2024-05-28	\N	\N	1009	\N	183	3904	15401	242	e724893b-7f18-4f89-8e4d-ad875e134aae
15504	2024-05-28	\N	\N	1011	\N	182	3904	15401	241	1a717b63-1ef9-4123-9f38-f2813c77b60b
15502	2024-05-28	2024-05-28	Approved. All recommendations and evidences are accurate.	1003	12001	181	3904	15401	240	499f0b9d-4988-45bf-b269-bb1ea1495bde
15505	2024-05-28	2024-05-28	Rejected. Evidences are missing to correctly score the section.	1010	12001	182	3904	15401	243	6c7fdaad-b1eb-4891-875c-3dd8aababf1a
15506	2024-05-28	2024-05-28	Rejected. Incorrect recommendations are noted.	1008	12001	183	3904	15401	244	412bdf34-ad07-4ca2-8843-1d1aebfb5fce
15507	2024-05-29	\N	\N	1002	\N	176	11401	11653	245	ae5f990e-f167-4af6-8966-b0121fdd6487
15508	2024-05-29	\N	\N	1007	\N	184	3904	15401	246	591e4524-4495-47a8-b9ca-5b25549708cb
15510	2024-05-29	\N	\N	1005	\N	185	3904	15401	248	c75d2370-dfb9-4f4e-a458-7f11d3717487
15509	2024-05-29	2024-05-29	Approved. all sections are filled.	1006	12001	184	3904	15401	247	32e347a8-bf8a-4c0a-99a1-969b5f731493
15511	2024-05-29	2024-05-29	Rejected. Incorrect recommendations.<br /><br />    ----------------------------------------------  <br /> --- New review comment at 2024-05-29---<br />    ----------------------------------------------  <br /><br />All good	1004	12001	185	3904	15401	249	73bfa5c1-e7f3-4a6c-af67-d2ab7c60abc2
16001	2024-05-30	2024-05-30	Rejected!!	1003	12451	176	11401	11653	250	8c7364de-f164-48ef-ba6d-3e4f9b37d33d
\.


--
-- Data for Name: reply_attachments; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.reply_attachments (id, file_name, url, reply_id, question_x_path) FROM stdin;
10051	s5s2new-12_38_46.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/39/	8402	section_5/section_5_1/section_5_1_1/group_in9zq40/Upload_evidences
10052	a7EGcgJd6XfJMWaNhEvxcz-6-12_38_58.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/40/	8402	section_5/section_5_1/section_5_1_2/group_in9zq40_001/Upload_evidences_001
10053	s5s2-12_39_9.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/41/	8402	section_5/section_5_1/section_5_1_3/group_in9zq40_002/Upload_evidences_002
10054	s3s2-12_39_20.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/42/	8402	section_5/section_5_1/section_5_1_4/group_in9zq40_003/Upload_evidences_003
10055	s2s1new-12_39_33.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/112/attachments/43/	8402	section_5/section_5_1/section_5_1_5/group_in9zq40_004/Upload_evidences_004
10056	s5s2newnew-6_45_47.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/126/attachments/44/	8403	section_5/section_5_1/section_5_1_1/group_in9zq40/Upload_evidences
11301	Section 5B-0 6 19.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/147/attachments/63/	11201	\N
11302	Section 5A 1-0 6 33.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/147/attachments/64/	11201	\N
11303	4a-0 6 52.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/147/attachments/65/	11201	\N
11304	Section 4B-0 7 9.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/147/attachments/66/	11201	\N
11305	3b-0 7 23.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/147/attachments/67/	11201	\N
11601	Log in page example-14 25 42.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_25_42.pdf	11501	\N
11602	Institution Management wireframe-14 26 39.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FInstitution_Management_wireframe-14_26_39.pdf	11501	\N
11603	Institution Management wireframe-14 27 3.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FInstitution_Management_wireframe-14_27_3.pdf	11501	\N
11604	Log in page example-14 27 22.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_27_22.pdf	11501	\N
11605	Institution Management wireframe-14 27 35.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FInstitution_Management_wireframe-14_27_35.pdf	11501	\N
11606	Log in page example-14 27 50.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_27_50.pdf	11501	\N
11607	Log in page example-14 28 18.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_28_18.pdf	11501	\N
11608	Institution Management wireframe-14 28 37.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FInstitution_Management_wireframe-14_28_37.pdf	11501	\N
11609	Institution Management wireframe-14 30 9.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FInstitution_Management_wireframe-14_30_9.pdf	11501	\N
11610	Log in page example-14 29 7.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_29_7.pdf	11501	\N
11611	Log in page example-14 29 31.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7595-c26a-4b0d-a7fc-c4306656796f%2FLog_in_page_example-14_29_31.pdf	11501	\N
11901	Log in page example-22 28 20.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_28_20.pdf	11801	\N
11902	Institution Management wireframe-22 28 51.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FInstitution_Management_wireframe-22_28_51.pdf	11801	\N
11903	Log in page example-22 29 10.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_29_10.pdf	11801	\N
13405	Test file-11 6 53.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/153/	13252	\N
13406	Log in page example-11 7 5.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/154/	13252	\N
13689	Log in page example-13 49 10.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/193/	13556	\N
13690	Institution Management wireframe-13 49 29.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/194/	13556	\N
13691	Test file-13 51 17.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/195/	13556	\N
13692	Log in page example-13 51 36.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/196/	13556	\N
13693	Log in page example-13 52 16.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/197/	13556	\N
13694	Test file-13 52 49.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/198/	13556	\N
13695	Log in page example-13 53 6.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/199/	13556	\N
13696	Log in page example-13 53 34.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/200/	13556	\N
11904	Log in page example-22 29 35.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_29_35.pdf	11801	\N
11905	Log in page example-22 30 3.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_30_3.pdf	11801	\N
11906	Log in page example-22 30 25.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_30_25.pdf	11801	\N
11907	Log in page example-22 30 47.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_30_47.pdf	11801	\N
11908	Log in page example-22 31 45.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fe234546c-32a3-4ea0-8c2e-583d912387fa%2FLog_in_page_example-22_31_45.pdf	11801	\N
11909	Log in page example-22 33 16.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FLog_in_page_example-22_33_16.pdf	11802	\N
11910	Institution Management wireframe-22 33 33.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FInstitution_Management_wireframe-22_33_33.pdf	11802	\N
11911	Log in page example-22 33 51.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FLog_in_page_example-22_33_51.pdf	11802	\N
11912	Log in page example-22 34 8.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FLog_in_page_example-22_34_8.pdf	11802	\N
11913	Institution Management wireframe-22 34 31.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FInstitution_Management_wireframe-22_34_31.pdf	11802	\N
11914	Institution Management wireframe-22 36 47.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FInstitution_Management_wireframe-22_36_47.pdf	11802	\N
11915	Log in page example-22 37 27.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FLog_in_page_example-22_37_27.pdf	11802	\N
11916	Log in page example-22 43 31.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F6d6171e3-e682-48b7-95a5-e9c269b88564%2FLog_in_page_example-22_43_31.pdf	11802	\N
11917	Log in page example-22 52 51.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/151/attachments/95/	11803	\N
11918	Institution Management wireframe-22 53 19.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/151/attachments/96/	11803	\N
11919	Log in page example-22 53 41.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/151/attachments/97/	11803	\N
12301	Log in page example-11 22 6.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7b63-2689-48df-abdd-8e8e35160f03%2FLog_in_page_example-11_22_6.pdf	12201	\N
12302	Institution Management wireframe-11 48 1.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7b63-2689-48df-abdd-8e8e35160f03%2FInstitution_Management_wireframe-11_48_1.pdf	12201	\N
12303	Log in page example-11 51 21.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7b63-2689-48df-abdd-8e8e35160f03%2FLog_in_page_example-11_51_21.pdf	12201	\N
12304	Log in page example-11 55 29.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F22fd7b63-2689-48df-abdd-8e8e35160f03%2FLog_in_page_example-11_55_29.pdf	12201	\N
12305	Section 5B-12 17 26.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_5B-12_17_26.xlsx	12202	\N
12306	Section 5A 1-12 17 40.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_5A_1-12_17_40.xlsx	12202	\N
12307	4a-12 17 52.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2F4a-12_17_52.xlsx	12202	\N
12308	Section 4B-12 18 4.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_4B-12_18_4.xlsx	12202	\N
12309	a7EGcgJd6XfJMWaNhEvxcz-8-12 18 27.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2Fa7EGcgJd6XfJMWaNhEvxcz-8-12_18_27.xlsx	12202	\N
12310	3b-12 18 48.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2F3b-12_18_48.xlsx	12202	\N
12311	2b-12 19 8.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2F2b-12_19_8.xlsx	12202	\N
12312	aAdeWjSSzjuRVHwuCsq6AU-7-12 24 2.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FaAdeWjSSzjuRVHwuCsq6AU-7-12_24_2.xlsx	12202	\N
12313	2b-12 24 16.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2F2b-12_24_16.xlsx	12202	\N
12314	aJamNTx8ZzZzqTzez9w46k-7-12 24 29.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FaJamNTx8ZzZzqTzez9w46k-7-12_24_29.xlsx	12202	\N
12315	Section 5A-12 24 45.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_5A-12_24_45.xlsx	12202	\N
12316	Section 2B-12 24 58.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_2B-12_24_58.xlsx	12202	\N
12317	Section 2A 1-12 25 17.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_2A_1-12_25_17.xlsx	12202	\N
12318	5a-12 25 31.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2F5a-12_25_31.xlsx	12202	\N
12319	Section 4A-12 25 49.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FSection_4A-12_25_49.xlsx	12202	\N
12320	aF45ycmosBf5waiQtd9E4J-5-12 26 56.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F16e92fff-7b56-44a6-b735-78317da13670%2FaF45ycmosBf5waiQtd9E4J-5-12_26_56.xlsx	12202	\N
12321	Section 5B-12 54 30.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/166/attachments/120/	12203	\N
12322	Section 5A 1-12 54 42.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/166/attachments/121/	12203	\N
12323	4a-12 54 55.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/166/attachments/122/	12203	\N
12324	Section 4B-12 55 7.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/166/attachments/123/	12203	\N
12325	3b-12 54 5.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/166/attachments/124/	12203	\N
12601	aAdeWjSSzjuRVHwuCsq6AU-21 25 36.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/174/attachments/125/	12501	\N
12602	aAdeWjSSzjuRVHwuCsq6AU-21 25 48.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/174/attachments/126/	12501	\N
12603	aAdeWjSSzjuRVHwuCsq6AU-21 26 2.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/174/attachments/127/	12501	\N
12604	aAdeWjSSzjuRVHwuCsq6AU-21 26 14.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/174/attachments/128/	12501	\N
12605	aAdeWjSSzjuRVHwuCsq6AU-21 26 30.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/174/attachments/129/	12501	\N
12606	aAdeWjSSzjuRVHwuCsq6AU-21 51 54.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/176/attachments/130/	12503	\N
12615	Log in page example-10 14 11.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/139/	12513	\N
12616	Institution Management wireframe-10 14 30.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/140/	12513	\N
12617	Test file-10 21 2.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/141/	12513	\N
12618	Institution Management wireframe-10 21 42.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/142/	12513	\N
12619	Test file-10 21 59.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/143/	12513	\N
12620	Test file-10 22 22.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/144/	12513	\N
12621	Test file-10 22 45.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/145/	12513	\N
12622	Test file-10 23 14.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/146/	12513	\N
12623	Test file-10 25 38.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/147/	12513	\N
12624	Log in page example-10 26 3.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/191/attachments/148/	12513	\N
13401	Test file-11 5 29.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/149/	13252	\N
13402	Institution Management wireframe-11 5 43.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/150/	13252	\N
13403	Log in page example-11 6 1.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/151/	13252	\N
13404	Test file-11 6 32.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/194/attachments/152/	13252	\N
13651	Log in page example-12 32 5.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_32_5.pdf	13551	\N
13652	Test file-12 32 23.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FTest_file-12_32_23.xls	13551	\N
13653	Log in page example-12 32 48.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_32_48.pdf	13551	\N
13654	Test file-12 33 36.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FTest_file-12_33_36.xls	13551	\N
13655	Log in page example-12 34 1.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_34_1.pdf	13551	\N
13656	Log in page example-12 34 25.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_34_25.pdf	13551	\N
13657	Log in page example-12 34 54.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_34_54.pdf	13551	\N
13658	Test file-12 35 43.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FTest_file-12_35_43.xls	13551	\N
13659	Institution Management wireframe-12 36 6.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FInstitution_Management_wireframe-12_36_6.pdf	13551	\N
13660	Test file-12 37 19.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FTest_file-12_37_19.xls	13551	\N
13661	Log in page example-12 37 40.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_37_40.pdf	13551	\N
13662	Log in page example-12 39 0.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_39_0.pdf	13551	\N
13663	Log in page example-12 39 45.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FLog_in_page_example-12_39_45.pdf	13551	\N
13664	Institution Management wireframe-12 40 48.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FInstitution_Management_wireframe-12_40_48.pdf	13551	\N
13665	Test file-12 41 11.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F1ec6941a-fc84-45f0-bd31-81960588d893%2FTest_file-12_41_11.xls	13551	\N
13666	Log in page example-13 16 57.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/170/	13553	\N
13667	Test file-13 17 17.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/171/	13553	\N
13668	Test file-13 17 31.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/172/	13553	\N
13669	Log in page example-13 17 49.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/173/	13553	\N
13670	Test file-13 18 9.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/174/	13553	\N
13671	Log in page example-13 18 37.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/175/	13553	\N
13672	Test file-13 19 0.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/176/	13553	\N
13673	Test file-13 19 25.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/177/	13553	\N
13674	Test file-13 19 43.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/178/	13553	\N
13675	Institution Management wireframe-13 20 6.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/197/attachments/179/	13553	\N
13687	Test file-13 48 13.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/191/	13556	\N
13688	Log in page example-13 48 26.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/200/attachments/192/	13556	\N
13697	Log in page example-14 11 3.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/202/attachments/201/	13558	\N
13698	Test file-14 11 22.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/202/attachments/202/	13558	\N
13699	Test file-14 11 49.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/202/attachments/203/	13558	\N
13700	Institution Management wireframe-14 12 10.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/202/attachments/204/	13558	\N
13951	Log in page example-14 12 41.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/202/attachments/205/	13558	\N
13952	Test file-14 26 48.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/204/attachments/206/	13560	\N
13953	Institution Management wireframe-14 27 14.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/204/attachments/207/	13560	\N
13954	Test file-14 27 51.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/204/attachments/208/	13560	\N
13955	Institution Management wireframe-14 28 28.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/204/attachments/209/	13560	\N
13956	Log in page example-14 28 44.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/204/attachments/210/	13560	\N
14112	Test file-13 21 44.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/180/	13554	\N
14113	Log in page example-13 21 58.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/181/	13554	\N
14114	Institution Management wireframe-13 22 16.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/182/	13554	\N
14115	Test file-13 22 32.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/183/	13554	\N
14116	Institution Management wireframe-13 22 48.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/184/	13554	\N
14117	Log in page example-13 23 7.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/185/	13554	\N
14118	Institution Management wireframe-13 23 34.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/186/	13554	\N
14119	Log in page example-13 23 52.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/187/	13554	\N
14120	Log in page example-13 24 5.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/188/	13554	\N
14121	Test file-13 24 25.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/189/	13554	\N
14122	Institution Management wireframe-13 24 48.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/198/attachments/190/	13554	\N
14123	Log in page example-10 1 11.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/131/	12512	\N
14124	Institution Management wireframe-10 4 15.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/132/	12512	\N
14125	Log in page example-10 5 55.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/134/	12512	\N
14126	Book 1-10 7 17.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/135/	12512	\N
14127	Book-10 7 54.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/136/	12512	\N
14128	Log in page example-10 8 20.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/137/	12512	\N
14129	Log in page example-10 9 42.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/138/	12512	\N
14130	Test file-16 47 25.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aB5vKoYH7WdeRzMTrJqNzf/data/186/attachments/211/	12512	\N
14131	Log in page example-11 36 48.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/208/attachments/212/	14303	\N
14132	Log in page example-11 37 19.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/208/attachments/213/	14303	\N
14133	Test file-11 37 41.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/208/attachments/214/	14303	\N
14751	Netflix Installer-0 35 23.exe	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F2e93b1ba-e7e7-45b1-b90e-9e065874dddd%2FNetflix_Installer-0_35_23.exe	14652	\N
14752	AMP-Burkina 01-Dec-2023-2020 data only 2000 records-0 37 1.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F2e93b1ba-e7e7-45b1-b90e-9e065874dddd%2FAMP-Burkina_01-Dec-2023-2020_data_only_2000_records-0_37_1.xlsx	14652	\N
14753	AMP-Burkina 01-Dec-2023 2016only-1 27 21.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/214/attachments/217/	14655	\N
14754	data improt-1 26 47.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/214/attachments/218/	14655	\N
14755	trade improt-1 27 56.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/214/attachments/219/	14655	\N
14756	data improt-1 27 41.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/214/attachments/220/	14655	\N
14757	Export 20-1 27 48.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/214/attachments/221/	14655	\N
14758	Test file-0 59 54.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FTest_file-0_59_54.xls	14657	\N
14759	Log in page example-1 0 8.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FLog_in_page_example-1_0_8.pdf	14657	\N
14760	Log in page example-1 0 24.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FLog_in_page_example-1_0_24.pdf	14657	\N
14761	Institution Management wireframe-1 1 2.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FInstitution_Management_wireframe-1_1_2.pdf	14657	\N
14762	Institution Management wireframe-1 1 27.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FInstitution_Management_wireframe-1_1_27.pdf	14657	\N
14763	Form-1 1 45.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FForm-1_1_45.pdf	14657	\N
14764	Institution Management wireframe-1 2 53.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FInstitution_Management_wireframe-1_2_53.pdf	14657	\N
14765	Institution Management wireframe-1 3 47.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2F8ac1dce9-e08e-4819-819b-4be4e306588f%2FInstitution_Management_wireframe-1_3_47.pdf	14657	\N
14766	Log in page example-1 12 33.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/237/	14659	\N
14767	Log in page example-1 12 51.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/238/	14659	\N
14768	Institution Management wireframe-1 13 5.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/239/	14659	\N
14769	Form-1 13 20.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/240/	14659	\N
14770	Institution Management wireframe-1 14 39.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/241/	14659	\N
14771	Log in page example-1 14 52.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/242/	14659	\N
14772	Test file-1 15 6.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/243/	14659	\N
14773	Form-1 14 24.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/244/	14659	\N
14774	Log in page example-1 15 40.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/245/	14659	\N
14775	Institution Management wireframe-1 15 23.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/222/attachments/246/	14659	\N
14776	Form-1 16 40.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/247/	14660	\N
14777	Institution Management wireframe-1 16 55.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/248/	14660	\N
14778	Log in page example-1 17 23.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/249/	14660	\N
14779	Log in page example-1 17 52.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/250/	14660	\N
14780	Institution Management wireframe-1 18 8.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/251/	14660	\N
14781	Institution Management wireframe-1 18 23.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/252/	14660	\N
14782	Test file-1 18 58.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/253/	14660	\N
14783	Form-1 17 38.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/254/	14660	\N
14784	Log in page example-1 18 37.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/255/	14660	\N
14785	Log in page example-1 19 12.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/223/attachments/256/	14660	\N
14786	Test file-1 20 5.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/224/attachments/257/	14661	\N
14787	Log in page example-1 20 19.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/224/attachments/258/	14661	\N
14788	Institution Management wireframe-1 20 33.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/224/attachments/259/	14661	\N
14789	Institution Management wireframe-1 20 48.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/224/attachments/260/	14661	\N
14790	Log in page example-1 21 3.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/224/attachments/261/	14661	\N
14791	Test file-1 21 51.xls	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/225/attachments/262/	14662	\N
14792	Log in page example-1 22 5.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/225/attachments/263/	14662	\N
14793	Institution Management wireframe-1 22 20.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/225/attachments/264/	14662	\N
14794	Form-1 22 35.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/225/attachments/265/	14662	\N
14795	Log in page example-1 22 51.pdf	https://kf.forsah-stg.dgstg.org/api/v2/assets/aRA2ABVJArY5cbpr3F9nVv/data/225/attachments/266/	14662	\N
15601	aHYB3wmeQ777Dnie9VvB8H-11-18 49 32.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2FaHYB3wmeQ777Dnie9VvB8H-11-18_49_32.xlsx	15501	\N
15602	aHYB3wmeQ777Dnie9VvB8H-11-18 49 47.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2FaHYB3wmeQ777Dnie9VvB8H-11-18_49_47.xlsx	15501	\N
15603	aHYB3wmeQ777Dnie9VvB8H-11-18 50 6.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2FaHYB3wmeQ777Dnie9VvB8H-11-18_50_6.xlsx	15501	\N
15604	aHYB3wmeQ777Dnie9VvB8H-11-18 50 20.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2FaHYB3wmeQ777Dnie9VvB8H-11-18_50_20.xlsx	15501	\N
15605	aHYB3wmeQ777Dnie9VvB8H-11-18 50 34.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2FaHYB3wmeQ777Dnie9VvB8H-11-18_50_34.xlsx	15501	\N
15606	a7EGcgJd6XfJMWaNhEvxcz-9-18 50 50.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_50_50.xlsx	15501	\N
15607	a7EGcgJd6XfJMWaNhEvxcz-9-18 51 7.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_51_7.xlsx	15501	\N
15608	a7EGcgJd6XfJMWaNhEvxcz-9-18 51 21.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_51_21.xlsx	15501	\N
15609	a7EGcgJd6XfJMWaNhEvxcz-9-18 51 34.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_51_34.xlsx	15501	\N
15610	a7EGcgJd6XfJMWaNhEvxcz-9-18 51 47.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_51_47.xlsx	15501	\N
15611	a7EGcgJd6XfJMWaNhEvxcz-9-18 52 4.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_52_4.xlsx	15501	\N
15612	a7EGcgJd6XfJMWaNhEvxcz-9-18 52 16.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_52_16.xlsx	15501	\N
15613	a7EGcgJd6XfJMWaNhEvxcz-9-18 52 27.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_52_27.xlsx	15501	\N
15614	a7EGcgJd6XfJMWaNhEvxcz-9-18 52 46.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_52_46.xlsx	15501	\N
15615	a7EGcgJd6XfJMWaNhEvxcz-9-18 53 3.xlsx	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fc38400d1-407f-4482-854a-2868d7914636%2Fa7EGcgJd6XfJMWaNhEvxcz-9-18_53_3.xlsx	15501	\N
15616	a7EGcgJd6XfJMWaNhEvxcz-9-19 6 0.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/242/attachments/292/	15503	\N
15617	a7EGcgJd6XfJMWaNhEvxcz-9-19 6 13.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/242/attachments/293/	15503	\N
15618	a7EGcgJd6XfJMWaNhEvxcz-9-19 6 25.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/242/attachments/294/	15503	\N
15619	a7EGcgJd6XfJMWaNhEvxcz-9-19 6 36.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/242/attachments/295/	15503	\N
15620	a7EGcgJd6XfJMWaNhEvxcz-9-19 6 49.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/a7PAXgzRuuVvhSg6cvmQXB/data/242/attachments/296/	15503	\N
15621	a7EGcgJd6XfJMWaNhEvxcz-9-19 1 34.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/282/	15504	\N
15622	a7EGcgJd6XfJMWaNhEvxcz-9-19 1 49.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/283/	15504	\N
15623	a7EGcgJd6XfJMWaNhEvxcz-9-19 2 1.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/284/	15504	\N
15624	a7EGcgJd6XfJMWaNhEvxcz-9-19 2 13.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/285/	15504	\N
15625	a7EGcgJd6XfJMWaNhEvxcz-9-19 2 41.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/286/	15504	\N
15626	a7EGcgJd6XfJMWaNhEvxcz-9-19 2 54.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/287/	15504	\N
15627	a7EGcgJd6XfJMWaNhEvxcz-9-19 3 7.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/288/	15504	\N
15628	a7EGcgJd6XfJMWaNhEvxcz-9-19 3 28.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/289/	15504	\N
15629	a7EGcgJd6XfJMWaNhEvxcz-9-19 3 41.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/290/	15504	\N
15630	a7EGcgJd6XfJMWaNhEvxcz-9-19 3 54.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aGfGamCJPMxieiybR9jWNJ/data/241/attachments/291/	15504	\N
15631	Form-9 23 6.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FForm-9_23_6.pdf	15507	\N
15632	Log in page example-9 23 29.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FLog_in_page_example-9_23_29.pdf	15507	\N
15633	Institution Management wireframe-9 23 42.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FInstitution_Management_wireframe-9_23_42.pdf	15507	\N
15634	Test file-9 24 20.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FTest_file-9_24_20.xls	15507	\N
15635	Institution Management wireframe-9 24 38.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FInstitution_Management_wireframe-9_24_38.pdf	15507	\N
15636	Institution Management wireframe-9 24 56.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FInstitution_Management_wireframe-9_24_56.pdf	15507	\N
15637	Log in page example-9 25 55.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FLog_in_page_example-9_25_55.pdf	15507	\N
15638	Institution Management wireframe-9 26 14.pdf	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FInstitution_Management_wireframe-9_26_14.pdf	15507	\N
15639	Test file-9 27 16.xls	https://kc.forsah-stg.dgstg.org/media/original?media_file=nafissatousn%2Fattachments%2F603a3bb6d47b425e9dfcbaa5e14981c9%2Fae5f990e-f167-4af6-8966-b0121fdd6487%2FTest_file-9_27_16.xls	15507	\N
15640	aHYB3wmeQ777Dnie9VvB8H-11-9 12 21.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/246/attachments/311/	15508	\N
15641	aHYB3wmeQ777Dnie9VvB8H-11-9 12 32.xlsx	https://kf.forsah-stg.dgstg.org/api/v2/assets/aF45ycmosBf5waiQtd9E4J/data/246/attachments/312/	15508	\N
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
10765	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	10801	10201
10766	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	10801	6948
10767	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	10801	6949
10768	1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	10801	6950
10769	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	10801	10202
10770	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	10801	6956
10771	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	10801	6957
10772	2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	10801	6958
10773	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	10801	10203
10774	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	10801	6964
10775	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	10801	6965
10776	3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	10801	6966
10777	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	10801	10204
10778	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	10801	6972
10779	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	10801	6973
10780	1	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	10801	6974
10781	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	10801	10205
10782	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	10801	6980
10783	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	10801	6981
10784	3	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	10801	6982
10785	10	fup_section_1/fup_section_1_1/total_score	10801	10206
10786	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	10801	10207
10787	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	10801	6990
10788	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	10801	6991
10789	3	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	10801	6992
10790	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	10801	10208
10791	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	10801	6998
11851	this is a test	section_1/section_1_1/section_1_1_1/answers_1_1_1	11801	5985
11852	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	11801	5986
10792	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	10801	6999
10793	1	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	10801	7000
10794	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	10801	10209
10795	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	10801	7006
10796	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	10801	7007
10797	4	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	10801	7008
10798	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	10801	10210
10799	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	10801	7014
10800	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	10801	7015
10851	1	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	10801	7016
10852	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	10801	10211
10853	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	10801	7022
10854	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	10801	7023
10855	2	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	10801	7024
9951	response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	9901	5985
9952	xxxx	section_1/section_1_1/section_1_1_2/answers_1_1_2	9901	5997
9953	xxx	section_1/section_1_1/section_1_1_3/answers_1_1_3	9901	6009
9954	xx	section_1/section_1_1/section_1_1_4/answers_1_1_4	9901	6021
9955	zzz	section_1/section_1_1/section_1_1_5/answers_1_1_5	9901	6033
9956	zzzz	section_1/section_1_2/section_1_2_1/answers_1_2_1	9901	6046
9957	zzz	section_1/section_1_2/section_1_2_2/answers_1_2_2	9901	6058
9958	zzz	section_1/section_1_2/section_1_2_3/answers_1_2_3	9901	6070
9959	zzzz	section_1/section_1_2/section_1_2_4/answers_1_2_4	9901	6082
9960	zzzz	section_1/section_1_2/section_1_2_5/answers_1_2_5	9901	6094
9961	zz	section_1/section_1_3/section_1_3_1/answers_1_3_1	9901	6107
9962	zzz	section_1/section_1_3/section_1_3_2/answers_1_3_2	9901	6119
9963	zzzz	section_1/section_1_3/section_1_3_3/answers_1_3_3	9901	6131
9964	zzzzz	section_1/section_1_3/section_1_3_4/answers_1_3_4	9901	6143
9965	zzz	section_1/section_1_3/section_1_3_5/answers_1_3_5	9901	6155
9966	test1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	8401	6253
9967	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	8401	6255
9968	training 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements1_5_1_1	8401	6256
9969	comment 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	8401	6257
9970	1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	8401	6258
9971	test 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	8401	6261
9972	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	8401	6263
9973	training 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	8401	6264
9974	comment 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	8401	6265
9975	2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	8401	6266
9976	test 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	8401	6269
9977	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	8401	6271
9978	training 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	8401	6272
9979	comment 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	8401	6273
9980	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	8401	6274
9981	test 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	8401	6277
9982	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	8401	6279
9983	training 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	8401	6280
9984	comment 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	8401	6281
9985	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	8401	6282
9986	test 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	8401	6285
9987	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	8401	6287
9988	training 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	8401	6288
9989	comment 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	8401	6289
9990	1	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	8401	6290
9991	11	fup_section_5/fup_section_5_1/fup_score_5_1	8401	6291
9992	last save test 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	8752	6253
9993	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	8752	6255
9994	last save req 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	8752	8101
9995	last save comment 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	8752	6257
9996	1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	8752	6258
9997	last save test 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	8752	6261
9998	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	8752	6263
9999	last save req 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	8752	6264
10000	last save comment 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	8752	6265
10001	2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	8752	6266
10002	last save test 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	8752	6269
10003	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	8752	6271
10004	last save req 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	8752	6272
10005	last save comment 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	8752	6273
10006	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	8752	6274
10007	last save test 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	8752	6277
10008	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	8752	6279
10009	last save req 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	8752	6280
10010	last save comment 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	8752	6281
10011	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	8752	6282
10012	last save test 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	8752	6285
10013	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	8752	6287
10014	last save req 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	8752	6288
10015	last save comment 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	8752	6289
10016	1	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	8752	6290
10017	11	fup_section_5/fup_section_5_1/fup_score_5_1	8752	6291
10018	test1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8402	5915
10019	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	8402	5916
10020	test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8402	5928
10021	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	8402	5929
10022	test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8402	5941
10023	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	8402	5942
10024	test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8402	5954
10025	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	8402	5955
10026	test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8402	5967
10027	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	8402	5968
10028	test 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8403	5915
10029	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	8403	5916
10030	test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8403	5928
10031	test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8403	5941
10032	test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8403	5954
10033	test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8403	5967
10034	last save test 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	8751	5915
10035	last save test 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	8751	5928
10036	last save test 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	8751	5941
10037	last save test 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	8751	5954
10038	last save test 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	8751	5967
10856	11	fup_section_1/fup_section_1_2/total_score_001	10801	10279
10857	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	10801	10213
10858	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	10801	7032
10859	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	10801	7033
10860	3	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	10801	7034
10861	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	10801	10214
10862	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	10801	7040
13010	5	fup_section_1/fup_section_1_1/total_score	12509	10206
10863	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	10801	7041
10864	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	10801	7042
10865	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	10801	10215
10866	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	10801	7048
10867	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	10801	7049
10868	3	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	10801	7050
10869	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	10801	10216
10870	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	10801	7056
10871	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	10801	7057
10872	2	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	10801	7058
10873	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	10801	10217
10874	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	10801	7064
10875	Establish a strategic approach to create  sustainable local employer network and to develop a professional database management system. \nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	10801	7065
10876	3	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	10801	7066
10877	14	fup_section_1/fup_section_1_3/total_score_002	10801	10280
11853	this is a test	section_1/section_1_1/section_1_1_2/answers_1_1_2	11801	5997
11854	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	11801	5998
11855	this is a test	section_1/section_1_1/section_1_1_3/answers_1_1_3	11801	6009
11856	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	11801	6010
11857	this is a test \nthis is a test \nthis is a test \nthis is a test	section_1/section_1_1/section_1_1_4/answers_1_1_4	11801	6021
11858	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	11801	6022
11859	this is a test	section_1/section_1_1/section_1_1_5/answers_1_1_5	11801	6033
11860	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	11801	6034
11861	this is a test	section_1/section_1_2/section_1_2_1/answers_1_2_1	11801	6046
11862	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	11801	6047
11863	this is a test \nthis is a test 222	section_1/section_1_2/section_1_2_2/answers_1_2_2	11801	6058
11864	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	11801	6059
11865	this is a test 555	section_1/section_1_2/section_1_2_3/answers_1_2_3	11801	6070
11866	this is a test 456	section_1/section_1_2/section_1_2_4/answers_1_2_4	11801	6082
11867	this is a test 123	section_1/section_1_2/section_1_2_5/answers_1_2_5	11801	6094
11868	this is a test 111	section_1/section_1_3/section_1_3_1/answers_1_3_1	11801	6107
11869	this is a test 11	section_1/section_1_3/section_1_3_2/answers_1_3_2	11801	6119
11870	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	11801	6120
11871	this is a test 987	section_1/section_1_3/section_1_3_3/answers_1_3_3	11801	6131
11872	this is a test 456	section_1/section_1_3/section_1_3_4/answers_1_3_4	11801	6143
11873	this is a test 888	section_1/section_1_3/section_1_3_5/answers_1_3_5	11801	6155
11874	this is a test	section_1/section_1_1/section_1_1_1/answers_1_1_1	11802	5985
11875	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	11802	5986
11876	Testing	section_1/section_1_1/section_1_1_2/answers_1_1_2	11802	5997
11877	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	11802	5998
11878	Testing	section_1/section_1_1/section_1_1_3/answers_1_1_3	11802	6009
11879	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	11802	6010
11880	testing	section_1/section_1_1/section_1_1_4/answers_1_1_4	11802	6021
11881	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	11802	6022
11882	Testing 123	section_1/section_1_1/section_1_1_5/answers_1_1_5	11802	6033
11883	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	11802	6034
11884	Testing	section_1/section_1_2/section_1_2_1/answers_1_2_1	11802	6046
11885	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	11802	6047
11886	Testing	section_1/section_1_2/section_1_2_2/answers_1_2_2	11802	6058
11887	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	11802	6059
11888	Testing 1234	section_1/section_1_2/section_1_2_3/answers_1_2_3	11802	6070
11889	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	11802	6071
11890	Testing 1452	section_1/section_1_2/section_1_2_4/answers_1_2_4	11802	6082
11891	Testing 852	section_1/section_1_2/section_1_2_5/answers_1_2_5	11802	6094
11251	response 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	11201	5915
11252	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	11201	5916
11253	response 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	11201	5928
11254	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	11201	5929
11255	response 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	11201	5941
11256	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	11201	5942
11257	response 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	11201	5954
11258	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	11201	5955
11259	response 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	11201	5967
11260	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	11201	5968
11551	this is not a response it's a test	section_1/section_1_1/section_1_1_1/answers_1_1_1	11501	5985
11552	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	11501	5986
11553	this is not a response it's a test	section_1/section_1_1/section_1_1_2/answers_1_1_2	11501	5997
11554	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	11501	5998
11555	this is not a response it's a test	section_1/section_1_1/section_1_1_3/answers_1_1_3	11501	6009
11556	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	11501	6010
11557	this is not a response it's a test	section_1/section_1_1/section_1_1_4/answers_1_1_4	11501	6021
11558	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	11501	6022
11559	this is not a response it's a test	section_1/section_1_1/section_1_1_5/answers_1_1_5	11501	6033
11560	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	11501	6034
11561	no	section_1/section_1_2/section_1_2_1/answers_1_2_1	11501	6046
11562	this is not a response it's a test	section_1/section_1_2/section_1_2_2/answers_1_2_2	11501	6058
11563	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	11501	6059
11564	this is not a response it's a test	section_1/section_1_2/section_1_2_3/answers_1_2_3	11501	6070
11565	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	11501	6071
11566	this is not a response it's a test	section_1/section_1_2/section_1_2_4/answers_1_2_4	11501	6082
10701	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	10351	10201
10702	Establish strategic approach to create a sustainable local employer network. \nDevelop employer network management system.\nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	10351	6948
10703	There is employer network but there is a lack of proper documentation. They do not have a database for follow up with the network.	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	10351	6949
10704	2	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	10351	6950
10705	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	10351	10202
10706	Engage the private sector (employer) in the institution's advisory committee board.	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	10351	6956
10707	All board members are selected by the church.\nNo employer or technical expertise engagement in the governance process.	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	10351	6957
10708	3	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	10351	6958
10709	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	10351	10203
10710	Establish a strategic plan to improve the leaders experience for local and national skills demand.\nConduct employee training on data management and documentation.	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	10351	6964
10711	The institution team has an up to date knowledge of industry practices and a good understanding of local and national skills market demand.\nThey don't have an established strategy for industry engagement.\nThey do not have proper documentation on industry engagement.	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	10351	6965
10712	1	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	10351	6966
10713	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	10351	10204
10714	Establish a strategic and prominent role for employers in setting vision, mission and goals to ensure clear alignment with industry needs.	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	10351	6972
10715	No employer input in regards to vision, mission, and goals statement	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	10351	6973
10716	4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	10351	6974
10717	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	10351	10205
10718	Establish comprehensive long-term (3-5 years) strategic plan to meet local and national needs with clearly allocated activities and objectives including defined KPIs.	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	10351	6980
10719	There is a draft strategy but it is not finalized. The private sector does contribute to the strategy, but have a limited reference to skills needs	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	10351	6981
11567	this is not a response it's a test	section_1/section_1_2/section_1_2_5/answers_1_2_5	11501	6094
11568	this is not a response it's a test	section_1/section_1_3/section_1_3_1/answers_1_3_1	11501	6107
11569	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	11501	6108
11570	this is not a response it's a test	section_1/section_1_3/section_1_3_2/answers_1_3_2	11501	6119
11571	this is not a response it's a test	section_1/section_1_3/section_1_3_3/answers_1_3_3	11501	6131
11572	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	11501	6132
11573	this is not a response it's a test	section_1/section_1_3/section_1_3_4/answers_1_3_4	11501	6143
10720	2	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	10351	6982
10721	12	fup_section_1/fup_section_1_1/total_score_001_001	10351	10651
10722	8	fup_section_1/fup_section_1_1/total_score	10351	10206
10723	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	10351	10207
10724	Establish strategic approach to consulting with employers to discuss local and national skills gaps and job opportunities and referencing available labor market data  in developing training programs with a demonstrable capacity to adapt to industry changes and short term demand.	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	10351	6990
10725	We observed that new programs were developed based on donor funding and market demand. E.g new training program (Mobile application) developed through GRIT project. There do not have approach for employer engagement.	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	10351	6991
10726	2	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	10351	6992
10727	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	10351	10208
10728	Develop processes with assigned roles and responsibilities for the design and delivery of WBL programs that are developed in consultation and partnership with employers.	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	10351	6998
10729	The WBL courses are not reviewed on a regular basis, but they are reviewed when there donor funded projects.\nWBL employers are chosen considering factors such as safety, quality, hygiene, and gender inclusivity.	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	10351	6999
10730	4	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	10351	7000
10731	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	10351	10209
10732	Establish career professional development plan and strategy.	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	10351	7006
10733	Establish career professional development plan and strategy.	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	10351	7007
10734	3	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	10351	7008
10735	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	10351	10210
10736	Establish better opportunities for learners to access WBL and industry aligned equipment including through use of digital resources for simulation training	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	10351	7014
10737	Establish better opportunities for learners to access WBL and industry aligned equipment including through use of digital resources for simulation training	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	10351	7015
10738	2	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	10351	7016
10739	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	10351	10211
10740	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	10351	7022
10741	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	10351	7023
10742	3	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	10351	7024
10743	14	fup_section_1/fup_section_1_2/total_score_001	10351	10279
10744	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	10351	10213
10745	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	10351	7032
10746	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	10351	7033
10747	2	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	10351	7034
10748	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	10351	10214
10749	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	10351	7040
10750	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	10351	7041
10751	1	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	10351	7042
10752	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	10351	10215
10753	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	10351	7048
10754	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	10351	7049
10755	1	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	10351	7050
10756	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	10351	10216
10757	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	10351	7056
10758	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	10351	7057
10759	4	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	10351	7058
10760	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	10351	10217
10761	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	10351	7064
10762	Engage private sector (employer) in the CAG process.	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	10351	7065
10763	4	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	10351	7066
10764	12	fup_section_1/fup_section_1_3/total_score_002	10351	10280
11574	this is not a response it's a test	section_1/section_1_3/section_1_3_5/answers_1_3_5	11501	6155
11575	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	11501	6156
11892	Testing963	section_1/section_1_3/section_1_3_1/answers_1_3_1	11802	6107
11893	Testing 789	section_1/section_1_3/section_1_3_2/answers_1_3_2	11802	6119
11894	Testing654	section_1/section_1_3/section_1_3_3/answers_1_3_3	11802	6131
11895	Testing987	section_1/section_1_3/section_1_3_4/answers_1_3_4	11802	6143
11896	Testing 321	section_1/section_1_3/section_1_3_5/answers_1_3_5	11802	6155
14421	Testing	section_4/section_4_1/section_4_1_1/answers_4_1_1	14303	6371
14422	OK	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	14303	6372
14423	Testing	section_4/section_4_1/section_4_1_2/answers_4_1_2	14303	6383
14424	OK	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	14303	6384
14425	Testing	section_4/section_4_1/section_4_1_3/answers_4_1_3	14303	6395
14426	OK	section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	14303	6396
14427	Testing	section_4/section_4_1/section_4_1_4/answers_4_1_4	14303	6407
14428	Testing	section_4/section_4_1/section_4_1_5/answers_4_1_5	14303	6419
14429	OK	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	14304	11079
14430	testing	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	14304	6697
14431	testing	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	14304	6698
14432	3	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	14304	6699
14433	OK	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_category_2_1_2	14304	11080
14434	testing	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	14304	6705
14435	testing	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	14304	6706
14436	1	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	14304	12902
14437	OK	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_category_2_1_3	14304	11081
14438	testing	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	14304	6713
14439	testing	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	14304	6714
14440	1	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	14304	6715
14441	OK	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	14304	11082
14442	testing	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	14304	6721
14443	testing	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	14304	6722
14444	1	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	14304	6723
14445	testing	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	14304	6729
14446	testing	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	14304	6730
14447	3	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	14304	6731
14448	9	fup_section_2/fup_section_2_1/total_score	14304	11084
14449	OK	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_category_2_2_1	14304	11085
14450	testing	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	14304	6739
14551	v	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	14304	6740
14552	2	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	14304	6741
14553	OK	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_category_2_2_2	14304	11086
14554	testing	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	14304	6747
14555	testing	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	14304	6748
14556	3	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	14304	12901
14557	OK	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_category_2_2_3	14304	11087
14558	testing	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	14304	6755
14559	testing	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	14304	6756
14560	3	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	14304	6757
14561	OK	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_category_2_2_4	14304	11088
14562	testing	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	14304	6763
14563	testing	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	14304	6764
14564	2	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	14304	6765
14565	OK	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	14304	11089
14566	testing	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	14304	6771
14567	testing	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	14304	6772
14568	3	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	14304	6773
14569	13	fup_section_2/fup_section_2_2/total_score_001	14304	\N
14701	0	fup_section_1/fup_section_1_1/total_score	14651	10206
14702	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	14651	10209
14703	test	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	14651	7006
14704	test	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	14651	7007
14705	4	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	14651	7008
14706	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	14651	10210
14707	dfsfsf	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	14651	7014
14708	sdf	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	14651	7015
11897	testing	section_5/section_5_1/section_5_1_1/answers_5_1_1	11803	5915
11898	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	11803	5916
11899	test 456	section_5/section_5_1/section_5_1_2/answers_5_1_2	11803	5928
11900	Testing456	section_5/section_5_1/section_5_1_3/answers_5_1_3	11803	5941
11951	Testing987	section_5/section_5_1/section_5_1_4/answers_5_1_4	11803	5954
11952	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	11803	5955
11953	Testing 89	section_5/section_5_1/section_5_1_5/answers_5_1_5	11803	5967
11954	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	11803	5968
12101	0	fup_section_1/fup_section_1_1/total_score_001_001	12051	10651
12102	0	fup_section_1/fup_section_1_2/total_score_001	12051	10279
12103	0	fup_section_1/fup_section_1_3/total_score_002	12051	10280
12104	0	fup_section_1/fup_section_1_1/total_score_001_001	12052	10651
12105	0	fup_section_1/fup_section_1_2/total_score_001	12052	10279
12106	0	fup_section_1/fup_section_1_3/total_score_002	12052	10280
12107	Testing	section_1/section_1_1/section_1_1_1/answers_1_1_1	12053	7085
12108	Testing	section_1/section_1_1/section_1_1_2/answers_1_1_2	12053	7097
12109	Testing	section_1/section_1_1/section_1_1_3/answers_1_1_3	12053	7109
12110	Testing	section_1/section_1_1/section_1_1_1/answers_1_1_1	12054	5985
12111	Testing	section_1/section_1_1/section_1_1_2/answers_1_1_2	12054	5997
12112	Testing	section_1/section_1_1/section_1_1_3/answers_1_1_3	12054	6009
12113	Testing	section_1/section_1_1/section_1_1_4/answers_1_1_4	12054	6021
12114	Testing	section_1/section_1_1/section_1_1_5/answers_1_1_5	12054	6033
12115	Testing	section_1/section_1_2/section_1_2_1/answers_1_2_1	12054	6046
12116	Testing	section_1/section_1_2/section_1_2_2/answers_1_2_2	12054	6058
12117	Testing	section_1/section_1_2/section_1_2_3/answers_1_2_3	12054	6070
12118	Testing	section_1/section_1_2/section_1_2_4/answers_1_2_4	12054	6082
12119	Testing	section_1/section_1_2/section_1_2_5/answers_1_2_5	12054	6094
12120	Testing	section_1/section_1_3/section_1_3_1/answers_1_3_1	12054	6107
12121	Testing	section_1/section_1_3/section_1_3_2/answers_1_3_2	12054	6119
12122	Testing	section_1/section_1_3/section_1_3_3/answers_1_3_3	12054	6131
12123	Testing	section_1/section_1_3/section_1_3_4/answers_1_3_4	12054	6143
12124	Testing	section_1/section_1_3/section_1_3_5/answers_1_3_5	12054	6155
12251	Testing text Testing text Testing text Testing text Testing text	section_1/section_1_1/section_1_1_1/answers_1_1_1	12201	5985
12252	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	12201	5986
12253	Testing	section_1/section_1_1/section_1_1_2/answers_1_1_2	12201	5997
12254	Testing	section_1/section_1_1/section_1_1_3/answers_1_1_3	12201	6009
12255	Testing	section_1/section_1_1/section_1_1_4/answers_1_1_4	12201	6021
12256	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	12201	6022
12257	Testing 2	section_1/section_1_1/section_1_1_5/answers_1_1_5	12201	6033
12258	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	12201	6034
12259	Testing	section_1/section_1_2/section_1_2_1/answers_1_2_1	12201	6046
12260	Testing	section_1/section_1_2/section_1_2_2/answers_1_2_2	12201	6058
12261	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	12201	6059
12262	Testing testing testing	section_1/section_1_2/section_1_2_3/answers_1_2_3	12201	6070
12263	Testing Testing	section_1/section_1_2/section_1_2_4/answers_1_2_4	12201	6082
12264	Testing 123	section_1/section_1_2/section_1_2_5/answers_1_2_5	12201	6094
12265	Testing 987	section_1/section_1_3/section_1_3_1/answers_1_3_1	12201	6107
12266	Testing 456	section_1/section_1_3/section_1_3_2/answers_1_3_2	12201	6119
12267	Testing 7777	section_1/section_1_3/section_1_3_3/answers_1_3_3	12201	6131
12268	Testing 111	section_1/section_1_3/section_1_3_4/answers_1_3_4	12201	6143
12269	Testing 4	section_1/section_1_3/section_1_3_5/answers_1_3_5	12201	6155
12270	response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	12202	5985
12271	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	12202	5986
12272	response 2	section_1/section_1_1/section_1_1_2/answers_1_1_2	12202	5997
12273	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	12202	5998
12274	response 3	section_1/section_1_1/section_1_1_3/answers_1_1_3	12202	6009
12275	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	12202	6010
12276	response 4	section_1/section_1_1/section_1_1_4/answers_1_1_4	12202	6021
12277	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	12202	6022
12278	response 5	section_1/section_1_1/section_1_1_5/answers_1_1_5	12202	6033
12279	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	12202	6034
12280	response 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	12202	6046
12281	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	12202	6047
12282	response 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	12202	6058
12283	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	12202	6059
12284	response 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	12202	6070
12285	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	12202	6071
12286	response 9	section_1/section_1_2/section_1_2_4/answers_1_2_4	12202	6082
12287	OK	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	12202	6083
12288	response 10	section_1/section_1_2/section_1_2_5/answers_1_2_5	12202	6094
12289	OK	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	12202	6095
12290	response 11	section_1/section_1_3/section_1_3_1/answers_1_3_1	12202	6107
12291	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	12202	6108
12292	reponse 12	section_1/section_1_3/section_1_3_2/answers_1_3_2	12202	6119
12293	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	12202	6120
12294	response 13	section_1/section_1_3/section_1_3_3/answers_1_3_3	12202	6131
12295	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	12202	6132
12296	response 14	section_1/section_1_3/section_1_3_4/answers_1_3_4	12202	6143
12297	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	12202	6144
12298	response 15	section_1/section_1_3/section_1_3_5/answers_1_3_5	12202	6155
12299	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	12202	6156
12300	response 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	12203	5915
12401	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	12203	5916
12402	response 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	12203	5928
12403	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	12203	5929
12404	response 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	12203	5941
12405	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	12203	5942
12406	response 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	12203	5954
12407	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	12203	5955
12408	response 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	12203	5967
12409	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	12203	5968
12410	response 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	12204	6253
12411	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	12204	6255
12412	training 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	12204	8101
12413	comment 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	12204	6257
12414	1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	12204	6258
12415	response 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	12204	6261
12416	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	12204	6263
12417	training 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	12204	6264
12418	comment 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	12204	6265
12419	2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	12204	6266
12420	response 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	12204	6269
12421	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	12204	6271
12422	training 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	12204	6272
12423	comment 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	12204	6273
12424	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	12204	6274
12425	response 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	12204	6277
12426	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	12204	6279
12427	training 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	12204	6280
12428	comment 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	12204	6281
12429	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	12204	6282
12430	response 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	12204	6285
12431	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	12204	6287
12432	training 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	12204	6288
12433	comment 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	12204	6289
12434	1	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	12204	6290
12435	11	fup_section_5/fup_section_5_1/total_score	12204	11108
12551	response 1	section_4/section_4_1/section_4_1_1/answers_4_1_1	12501	6371
12552	OK	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	12501	6372
12553	response 2	section_4/section_4_1/section_4_1_2/answers_4_1_2	12501	6383
12554	OK	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	12501	6384
12555	response 3	section_4/section_4_1/section_4_1_3/answers_4_1_3	12501	6395
12556	OK	section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	12501	6396
12557	response 4	section_4/section_4_1/section_4_1_4/answers_4_1_4	12501	6407
12558	OK	section_4/section_4_1/section_4_1_4/evidence_available_4_1_4	12501	6408
12559	response 5	section_4/section_4_1/section_4_1_5/answers_4_1_5	12501	6419
12560	OK	section_4/section_4_1/section_4_1_5/evidence_available_4_1_5	12501	6420
12561	response 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	12502	6315
12562	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	12502	6317
12563	training 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	12502	6318
12564	comment 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	12502	6319
12565	2	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	12502	6320
12566	response 2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	12502	6323
12567	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	12502	6325
12568	training 2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	12502	6326
12569	comment 2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	12502	6327
12570	2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	12502	6328
12571	response 3	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	12502	6331
12572	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	12502	6333
12573	training 3	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	12502	6334
12574	comment 3	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	12502	6335
12575	3	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	12502	6336
12576	response 4	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	12502	6339
12577	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	12502	6341
12578	training 4	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	12502	6342
12579	comment 4	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	12502	6343
12580	3	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	12502	6344
12581	response 5	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	12502	6347
12582	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	12502	6349
12583	training 5	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	12502	6350
12584	comment 5	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	12502	6351
12585	4	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	12502	6352
12586	14	fup_section_4/fup_section_4_1/total_score	12502	11106
12587	response 1	section_3/section_3_1/section_3_1_1/answers_3_1_1	12503	6551
12588	OK	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	12503	6552
12589	response 2	section_3/section_3_1/section_3_1_2/answers_3_1_2	12503	6563
12590	response 3	section_3/section_3_1/section_3_1_3/answers_3_1_3	12503	6575
12591	response 4	section_3/section_3_1/section_3_1_4/answers_3_1_4	12503	6587
12592	response 5	section_3/section_3_1/section_3_1_5/answers_3_1_5	12503	6599
12593	response 5	section_3/section_3_2/section_3_2_1/answers_3_2_1	12503	6612
12594	response 7	section_3/section_3_2/section_3_2_2/answers_3_2_2	12503	6624
12595	response 8	section_3/section_3_2/section_3_2_3/answers_3_2_3	12503	6636
12596	response 9	section_3/section_3_2/section_3_2_4/answers_3_2_4	12503	6648
12597	response 10	section_3/section_3_2/section_3_2_5/answers_3_2_5	12503	6660
12598	response 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_answers_3_1_1	12504	6453
12599	training 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	12504	11093
12600	comment 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	12504	6457
12651	2	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	12504	6458
12652	response 2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_answers_3_1_2	12504	6461
12653	training 2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	12504	6464
12654	comment 2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	12504	6465
12655	2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	12504	6466
12656	response 3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_answers_3_1_3	12504	6469
12657	training 3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	12504	6472
12658	comment 3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	12504	6473
12659	2	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	12504	6474
12660	response 4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_answers_3_1_4	12504	6477
12661	training 4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	12504	6480
12662	comment 4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	12504	6481
12663	2	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	12504	6482
12664	response 5	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_answers_3_1_5	12504	6485
12665	training 5	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	12504	6488
12666	comment 5	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	12504	6489
12667	2	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	12504	6490
12668	10	fup_section_3/fup_section_3_1/total_score	12504	11098
12669	response 5	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_answers_3_2_1	12504	6495
12670	training 6	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	12504	6498
12671	comment 6	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	12504	6499
12672	3	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	12504	6500
12673	response 7	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_answers_3_2_2	12504	6503
12674	training 7	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	12504	6506
12675	comment 7	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	12504	6507
12676	3	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	12504	6508
12677	response 8	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_answers_3_2_3	12504	6511
13009	1	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	12509	6982
12678	training 8	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	12504	6514
12679	comment 8	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	12504	6515
12680	3	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	12504	6516
12681	response 9	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_answers_3_2_4	12504	6519
12682	training 9	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	12504	6522
12683	comment 9	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	12504	6523
12684	3	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	12504	6524
12685	response 10	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_answers_3_2_5	12504	6527
12686	training 10	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	12504	6530
12687	comment 10	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	12504	6531
12688	3	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	12504	6532
12689	15	fup_section_3/fup_section_3_2/total_score_001	12504	\N
12690	response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	12505	5985
12691	response 2	section_1/section_1_1/section_1_1_2/answers_1_1_2	12505	5997
12692	response 3	section_1/section_1_1/section_1_1_3/answers_1_1_3	12505	6009
12693	response 4	section_1/section_1_1/section_1_1_4/answers_1_1_4	12505	6021
12694	response 5	section_1/section_1_1/section_1_1_5/answers_1_1_5	12505	6033
12695	response 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	12505	6046
12696	response 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	12505	6058
12697	response 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	12505	6070
12698	response 9	section_1/section_1_2/section_1_2_4/answers_1_2_4	12505	6082
12699	response 10	section_1/section_1_2/section_1_2_5/answers_1_2_5	12505	6094
12700	response 11	section_1/section_1_3/section_1_3_1/answers_1_3_1	12505	6107
12701	response 12	section_1/section_1_3/section_1_3_2/answers_1_3_2	12505	6119
12702	response 13	section_1/section_1_3/section_1_3_3/answers_1_3_3	12505	6131
12703	response 14	section_1/section_1_3/section_1_3_4/answers_1_3_4	12505	6143
12704	response 15	section_1/section_1_3/section_1_3_5/answers_1_3_5	12505	6155
12705	response 1	section_2/section_2_1/section_2_1_1/answers_2_1_1	12506	6792
12706	response 2	section_2/section_2_1/section_2_1_2/answers_2_1_2	12506	6804
12707	response 3	section_2/section_2_1/section_2_1_3/answers_2_1_3	12506	6816
12708	response 4	section_2/section_2_1/section_2_1_4/answers_2_1_4	12506	6828
12709	response 5	section_2/section_2_1/section_2_1_5/answers_2_1_5	12506	6840
12710	response 6	section_2/section_2_2/section_2_2_1/answers_2_2_1	12506	6853
12711	response 7	section_2/section_2_2/section_2_2_2/answers_2_2_2	12506	6865
12712	response 8	section_2/section_2_2/section_2_2_3/answers_2_2_3	12506	6877
12713	response 9	section_2/section_2_2/section_2_2_4/answers_2_2_4	12506	6889
12714	response 10	section_2/section_2_2/section_2_2_5/answers_2_2_5	12506	6901
12715	response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	12507	6694
12716	training 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	12507	6697
12717	comment 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	12507	6698
12718	4	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	12507	6699
12719	response 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	12507	6702
12720	training 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	12507	6705
12721	comment 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	12507	6706
12722	4	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_2_2	12507	6707
12723	response 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	12507	6710
12724	training 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	12507	6713
12725	comment 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	12507	6714
12726	4	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	12507	6715
12727	response 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	12507	6718
12728	training 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	12507	6721
12729	comment 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	12507	6722
12730	4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	12507	6723
12731	response 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	12507	6726
12732	training 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	12507	6729
12733	comment 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	12507	6730
12734	4	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	12507	6731
12735	20	fup_section_2/fup_section_2_1/total_score	12507	11084
12736	response 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	12507	6736
12737	training 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	12507	6739
12738	comment 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	12507	6740
12739	4	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	12507	6741
12740	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	12507	6744
12741	training 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	12507	6747
12742	comment 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	12507	6748
12743	4	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2_001	12507	6749
12744	response 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	12507	6752
12745	training 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	12507	6755
12746	comment 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	12507	6756
12747	4	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	12507	6757
12748	response 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	12507	6760
12749	training 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	12507	6763
12750	comment 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	12507	6764
12751	4	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	12507	6765
12752	response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	12507	6768
12753	training 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	12507	6771
12754	comment 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	12507	6772
12755	4	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	12507	6773
12756	20	fup_section_2/fup_section_2_2/total_score_001	12507	\N
12757	response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	12508	6945
12758	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	12508	10201
12759	training 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	12508	6948
12760	comment 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	12508	6949
12761	4	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	12508	6950
12762	response 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	12508	6953
12763	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	12508	10202
12764	training 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	12508	6956
12765	comment 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	12508	6957
12766	4	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	12508	6958
12767	response 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	12508	6961
12768	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	12508	10203
12769	training 4	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	12508	6964
12770	comment 4	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	12508	6965
12771	4	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	12508	6966
12772	response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	12508	6969
12773	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	12508	10204
12774	training 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	12508	6972
12775	comment 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	12508	6973
12776	4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	12508	6974
12777	response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	12508	6977
12778	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	12508	10205
12779	training 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	12508	6980
12780	comment 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	12508	6981
12781	4	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	12508	6982
12782	20	fup_section_1/fup_section_1_1/total_score_001_001	12508	10651
12783	response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	12508	6987
12784	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	12508	10207
12785	training 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	12508	6990
12786	comment 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	12508	6991
12787	4	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	12508	6992
12788	response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	12508	6995
12789	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	12508	10208
12790	training 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	12508	6998
12791	comment 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	12508	6999
12792	4	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	12508	7000
12793	response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	12508	7003
12794	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	12508	10209
12795	training 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	12508	7006
12796	comment 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	12508	7007
12797	4	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	12508	7008
12798	response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	12508	7011
12799	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	12508	10210
12800	training 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	12508	7014
12801	comment 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	12508	7015
12802	4	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	12508	7016
12803	response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	12508	7019
12804	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	12508	10211
12805	training 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	12508	7022
12806	comment 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	12508	7023
12807	4	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	12508	7024
12808	20	fup_section_1/fup_section_1_2/total_score_001	12508	10279
12809	response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	12508	7029
12810	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	12508	10213
12811	training 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	12508	7032
12812	comment 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	12508	7033
12813	4	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	12508	7034
12814	response 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	12508	7037
12815	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	12508	10214
12816	training 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	12508	7040
12817	comment 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	12508	7041
12818	1	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	12508	7042
12819	response 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	12508	7045
12820	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	12508	10215
12821	training 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	12508	7048
12822	comment 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	12508	7049
12823	1	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	12508	7050
12824	response 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	12508	7053
12825	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	12508	10216
12826	training 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	12508	7056
12827	comment 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	12508	7057
12828	1	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	12508	7058
12829	response 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	12508	7061
12830	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	12508	10217
12831	training 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	12508	7064
12832	comment 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	12508	7065
12833	1	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	12508	7066
12834	8	fup_section_1/fup_section_1_3/total_score_002	12508	10280
12835	response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	12509	6945
12836	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	12509	10201
12837	training 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	12509	6948
12838	comment 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	12509	6949
12839	1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	12509	6950
12840	response 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	12509	6953
12841	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	12509	10202
12842	training 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	12509	6956
12843	comment 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	12509	6957
12844	1	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	12509	6958
12845	response 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	12509	6961
12846	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	12509	10203
12847	training 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	12509	6964
12848	comment 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	12509	6965
12849	1	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	12509	6966
12850	response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	12509	6969
13001	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	12509	10204
13002	training 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	12509	6972
13003	comment 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	12509	6973
13004	1	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	12509	6974
13005	response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	12509	6977
13006	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	12509	10205
13007	training 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	12509	6980
13008	comment 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	12509	6981
13011	response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	12509	6987
13012	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	12509	10207
13013	training 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	12509	6990
13014	comment 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	12509	6991
13015	2	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	12509	6992
13016	response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	12509	6995
13017	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	12509	10208
13018	training 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	12509	6998
13019	comment 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	12509	6999
13020	2	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	12509	7000
13021	response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	12509	7003
13022	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	12509	10209
13023	training 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	12509	7006
13024	comment 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	12509	7007
13025	2	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	12509	7008
13026	response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	12509	7011
13027	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	12509	10210
13028	training 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	12509	7014
13029	comment 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	12509	7015
13030	2	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	12509	7016
13031	response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	12509	7019
13032	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	12509	10211
13033	training 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	12509	7022
13034	comment 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	12509	7023
13035	2	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	12509	7024
13036	10	fup_section_1/fup_section_1_2/total_score_001	12509	10279
13037	response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	12509	7029
13038	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	12509	10213
13039	training 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	12509	7032
13040	comment 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	12509	7033
13041	3	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	12509	7034
13042	response 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	12509	7037
13043	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	12509	10214
13044	training 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	12509	7040
13045	comment 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	12509	7041
13046	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	12509	7042
13047	response 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	12509	7045
13048	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	12509	10215
13049	training 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	12509	7048
13050	comment 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	12509	7049
13051	3	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	12509	7050
13052	response 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	12509	7053
13053	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	12509	10216
13054	training 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	12509	7056
13055	comment 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	12509	7057
13056	3	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	12509	7058
13057	response 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	12509	7061
13058	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	12509	10217
13059	training 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	12509	7064
13060	comment 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	12509	7065
13061	3	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	12509	7066
13062	15	fup_section_1/fup_section_1_3/total_score_002	12509	10280
13063	response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	12510	6694
13064	training 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	12510	6697
13065	comment 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	12510	6698
13066	2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	12510	6699
13067	response 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	12510	6702
13068	training 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	12510	6705
13069	comment 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	12510	6706
13070	2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_2_2	12510	6707
13071	response 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	12510	6710
13072	training 2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	12510	6713
13073	comment 2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	12510	6714
13074	2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	12510	6715
13075	response 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	12510	6718
13076	training 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	12510	6721
13077	comment 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	12510	6722
13078	2	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	12510	6723
13079	response 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	12510	6726
13080	training 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	12510	6729
13081	comment 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	12510	6730
13082	2	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	12510	6731
13083	10	fup_section_2/fup_section_2_1/total_score	12510	11084
13084	response 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	12510	6736
13085	training 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	12510	6739
13086	comment 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	12510	6740
13087	4	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	12510	6741
13088	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	12510	6744
13089	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	12510	6747
13090	comment 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	12510	6748
13091	4	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2_001	12510	6749
13092	response 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	12510	6752
13093	training 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	12510	6755
13094	comment 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	12510	6756
13095	4	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	12510	6757
13096	response 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	12510	6760
13097	training 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	12510	6763
13098	comment 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	12510	6764
13099	4	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	12510	6765
13100	response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	12510	6768
13101	training 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	12510	6771
13102	comment 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	12510	6772
13103	4	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	12510	6773
13104	18	fup_section_2/fup_section_2_2/total_score_001	12510	\N
13105	response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	12511	6694
13106	training 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	12511	6697
13107	comment 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	12511	6698
13108	2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	12511	6699
13109	response 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	12511	6702
13110	training 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	12511	6705
13111	comment 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	12511	6706
13112	2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	12511	12902
13113	response 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	12511	6710
13114	training 2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	12511	6713
13115	comment 2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	12511	6714
13116	2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	12511	6715
13117	response 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	12511	6718
13118	training 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	12511	6721
13119	comment 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	12511	6722
13120	2	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	12511	6723
13121	response 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	12511	6726
13122	training 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	12511	6729
13123	comment 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	12511	6730
13124	2	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	12511	6731
13125	10	fup_section_2/fup_section_2_1/total_score	12511	11084
13126	response 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	12511	6736
13127	training 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	12511	6739
13128	comment 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	12511	6740
13129	4	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	12511	6741
13130	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	12511	6744
13131	training 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	12511	6747
13132	comment	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	12511	6748
13133	4	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	12511	12901
13134	response 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	12511	6752
13135	training 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	12511	6755
13136	comment 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	12511	6756
13137	4	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	12511	6757
13138	response 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	12511	6760
13139	training 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	12511	6763
13140	comment 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	12511	6764
13141	4	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	12511	6765
13142	response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	12511	6768
13143	training 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	12511	6771
13144	comment 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	12511	6772
13145	4	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	12511	6773
13146	20	fup_section_2/fup_section_2_2/total_score_001	12511	\N
14709	2	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	14651	7016
14710	6	fup_section_1/fup_section_1_2/total_score_001	14651	10279
14711	0	fup_section_1/fup_section_1_3/total_score_002	14651	10280
14712	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_1/section_1_1_1/answers_1_1_1	14652	5985
14713	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_1/section_1_1_2/answers_1_1_2	14652	5997
14714	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_1/section_1_1_3/answers_1_1_3	14652	6009
14715	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_1/section_1_1_4/answers_1_1_4	14652	6021
14716	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_1/section_1_1_5/answers_1_1_5	14652	6033
14717	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_2/section_1_2_1/answers_1_2_1	14652	6046
14718	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_2/section_1_2_2/answers_1_2_2	14652	6058
14719	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_2/section_1_2_3/answers_1_2_3	14652	6070
14720	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_2/section_1_2_4/answers_1_2_4	14652	6082
14721	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_2/section_1_2_5/answers_1_2_5	14652	6094
14722	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_3/section_1_3_1/answers_1_3_1	14652	6107
14723	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_3/section_1_3_2/answers_1_3_2	14652	6119
14898	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	14658	10207
13170	Response 1	section_2/section_2_1/section_2_1_1/answers_2_1_1	12513	6792
13171	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	12513	6793
13172	Response 2	section_2/section_2_1/section_2_1_2/answers_2_1_2	12513	6804
13173	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	12513	6805
13174	Response 3	section_2/section_2_1/section_2_1_3/answers_2_1_3	12513	6816
13175	OK	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	12513	6817
13176	Response 4	section_2/section_2_1/section_2_1_4/answers_2_1_4	12513	6828
13177	OK	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	12513	6829
13178	Response 5	section_2/section_2_1/section_2_1_5/answers_2_1_5	12513	6840
13179	OK	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	12513	6841
13180	Response 6	section_2/section_2_2/section_2_2_1/answers_2_2_1	12513	6853
13181	OK	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	12513	6854
13182	Response 7	section_2/section_2_2/section_2_2_2/answers_2_2_2	12513	6865
13183	OK	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	12513	6866
13184	Response 8	section_2/section_2_2/section_2_2_3/answers_2_2_3	12513	6877
13185	OK	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	12513	6878
13186	Response 9	section_2/section_2_2/section_2_2_4/answers_2_2_4	12513	6889
13187	OK	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	12513	6890
13188	Response 10	section_2/section_2_2/section_2_2_5/answers_2_2_5	12513	6901
13301	todo 13201	section_1/section_1_1/section_1_1_1/answers_1_1_1	13251	7085
13302	asdasdf	section_1/section_1_1/section_1_1_2/answers_1_1_2	13251	7097
13303	Testing 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	13252	5915
13304	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	13252	5916
13305	Testing 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	13252	5928
13306	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	13252	5929
13307	Testing 3	section_5/section_5_1/section_5_1_3/answers_5_1_3	13252	5941
13308	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	13252	5942
13309	Testing 4	section_5/section_5_1/section_5_1_4/answers_5_1_4	13252	5954
13310	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	13252	5955
13311	Testing 5	section_5/section_5_1/section_5_1_5/answers_5_1_5	13252	5967
13312	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	13252	5968
14724	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_3/section_1_3_3/answers_1_3_3	14652	6131
14725	><img src=x onerror=prompt(d\nlastName: ocument.cookie);>\ncompany: " onclick=alert(document.cookie); a="	section_1/section_1_3/section_1_3_4/answers_1_3_4	14652	6143
14726	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	14652	6144
14727	sdsa	section_1/section_1_3/section_1_3_5/answers_1_3_5	14652	6155
14728	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	14652	6156
14729	OK	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	14653	11079
14730	asdsadsad	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	14653	6697
14731	asdasd	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	14653	6698
14732	1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	14653	6699
14733	OK	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_category_2_1_2	14653	11080
14734	ffffffffffffffffffff	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	14653	6705
14735	ffffffff	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	14653	6706
14736	2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	14653	12902
14737	safsafsafsaf	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	14653	6713
14738	afafsafasf	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	14653	6714
14739	2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	14653	6715
14740	OK	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	14653	11082
14741	بسشبسشبسشبسشبسشبسشبسش	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	14653	6721
14742	شسبشبسشبسشبسشبسشبسش	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	14653	6722
14743	3	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	14653	6723
14744	OK	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_category_2_1_5	14653	11083
14745	بسشبسش شسبشسبسشب سشبسشبسشبسشب	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	14653	6729
14746	بشسبسببليسبسشبسش	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	14653	6730
14747	3	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	14653	6731
14748	11	fup_section_2/fup_section_2_1/total_score	14653	11084
14749	بببببببببب	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	14653	6739
14750	ب	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	14653	6740
14801	2	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	14653	6741
14802	OK	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_category_2_2_2	14653	11086
14803	بببببب	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	14653	6747
14804	بببببببببببببببببببببببب	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	14653	6748
14805	4	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	14653	12901
14806	OK	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_category_2_2_3	14653	11087
14807	ببببببببب	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	14653	6755
14808	ب	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	14653	6756
14809	3	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	14653	6757
14810	OK	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_category_2_2_4	14653	11088
14811	بببببببببببببب	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	14653	6763
14812	ببببببببببببببببببب	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	14653	6764
14813	4	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	14653	6765
14814	OK	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	14653	11089
14815	شيشيشي	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	14653	6771
14816	شيشيشي	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	14653	6772
14817	3	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	14653	6773
13601	Response one	section_1/section_1_1/section_1_1_1/answers_1_1_1	13551	5985
13602	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	13551	5986
13603	Response two	section_1/section_1_1/section_1_1_2/answers_1_1_2	13551	5997
13604	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	13551	5998
13605	Response three	section_1/section_1_1/section_1_1_3/answers_1_1_3	13551	6009
13606	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	13551	6010
13607	Response 4	section_1/section_1_1/section_1_1_4/answers_1_1_4	13551	6021
13608	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	13551	6022
13609	Response 5	section_1/section_1_1/section_1_1_5/answers_1_1_5	13551	6033
13610	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	13551	6034
13611	Response 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	13551	6046
13612	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	13551	6047
13613	Response 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	13551	6058
13614	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	13551	6059
13615	Response 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	13551	6070
13616	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	13551	6071
13617	Response 9	section_1/section_1_2/section_1_2_4/answers_1_2_4	13551	6082
13618	OK	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	13551	6083
13619	Response 10	section_1/section_1_2/section_1_2_5/answers_1_2_5	13551	6094
13620	OK	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	13551	6095
13621	Response 11	section_1/section_1_3/section_1_3_1/answers_1_3_1	13551	6107
13622	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	13551	6108
13623	Response 12	section_1/section_1_3/section_1_3_2/answers_1_3_2	13551	6119
13624	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	13551	6120
13625	Response 13	section_1/section_1_3/section_1_3_3/answers_1_3_3	13551	6131
13626	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	13551	6132
13627	Response 14	section_1/section_1_3/section_1_3_4/answers_1_3_4	13551	6143
13628	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	13551	6144
13629	Response 15	section_1/section_1_3/section_1_3_5/answers_1_3_5	13551	6155
13630	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	13551	6156
13631	Response one	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	13552	6945
13632	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	13552	10201
13633	Response A	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	13552	6948
13634	Comments A	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	13552	6949
13635	2	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	13552	6950
13636	Response two	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	13552	6953
13637	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	13552	10202
13638	Response B	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	13552	6956
13639	No Comments	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	13552	6957
13640	4	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	13552	6958
13641	Response three	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	13552	6961
13642	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	13552	10203
13643	Response C	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	13552	6964
13644	Great Comments	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	13552	6965
13645	3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	13552	6966
13646	Response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	13552	6969
13647	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	13552	10204
13648	Response D	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	13552	6972
13649	Negative Comments	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	13552	6973
13650	2	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	13552	6974
13701	Response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	13552	6977
13702	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	13552	10205
13703	Response E	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	13552	6980
13704	Facilitator A	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	13552	6981
13705	3	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	13552	6982
13706	14	fup_section_1/fup_section_1_1/total_score	13552	10206
13707	Response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	13552	6987
13708	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	13552	10207
13709	Response F	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	13552	6990
13710	Facilitator Comments	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	13552	6991
13711	2	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	13552	6992
13712	Response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	13552	6995
13713	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	13552	10208
13714	Response 8	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	13552	6998
13715	Comments are not allowed	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	13552	6999
13716	4	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	13552	7000
13717	Response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	13552	7003
13718	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	13552	10209
13719	Challenge	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	13552	7006
14818	16	fup_section_2/fup_section_2_2/total_score_001	14653	\N
13720	Clear comments	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	13552	7007
13721	3	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	13552	7008
13722	Response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	13552	7011
13723	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	13552	10210
13724	Scrum Team	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	13552	7014
13725	Respectful comments	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	13552	7015
13726	3	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	13552	7016
13727	Response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	13552	7019
13728	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	13552	10211
13729	Commitments to each other	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	13552	7022
13730	Scrum rules	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	13552	7023
13731	3	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	13552	7024
13732	15	fup_section_1/fup_section_1_2/total_score_001	13552	10279
13733	Response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	13552	7029
13734	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	13552	10213
13735	Breakroom	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	13552	7032
13736	Team mates	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	13552	7033
13737	3	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	13552	7034
13738	Response 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	13552	7037
13739	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	13552	10214
13740	Changes	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	13552	7040
13741	Are welcome	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	13552	7041
13742	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	13552	7042
13743	Response 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	13552	7045
13744	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	13552	10215
13745	Scrum	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	13552	7048
13746	Kanban	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	13552	7049
13747	3	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	13552	7050
13748	Response 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	13552	7053
13749	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	13552	10216
13750	Ollie	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	13552	7056
13751	Owen	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	13552	7057
13752	3	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	13552	7058
13753	Response 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	13552	7061
13754	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	13552	10217
13755	Great	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	13552	7064
13756	Facilitator B	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	13552	7065
13757	2	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	13552	7066
13758	14	fup_section_1/fup_section_1_3/total_score_002	13552	10280
13759	Stakeholder	section_2/section_2_1/section_2_1_1/answers_2_1_1	13553	6792
13760	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	13553	6793
13761	Meeting	section_2/section_2_1/section_2_1_2/answers_2_1_2	13553	6804
13762	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	13553	6805
13763	DoD	section_2/section_2_1/section_2_1_3/answers_2_1_3	13553	6816
13764	OK	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	13553	6817
13765	Sprint Review	section_2/section_2_1/section_2_1_4/answers_2_1_4	13553	6828
13766	OK	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	13553	6829
13767	Review	section_2/section_2_1/section_2_1_5/answers_2_1_5	13553	6840
13768	OK	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	13553	6841
13769	Process	section_2/section_2_2/section_2_2_1/answers_2_2_1	13553	6853
13770	OK	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	13553	6854
13771	Planning	section_2/section_2_2/section_2_2_2/answers_2_2_2	13553	6865
13772	OK	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	13553	6866
13773	Chart	section_2/section_2_2/section_2_2_3/answers_2_2_3	13553	6877
13774	OK	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	13553	6878
13775	Definition of done	section_2/section_2_2/section_2_2_4/answers_2_2_4	13553	6889
13776	OK	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	13553	6890
13777	This is about the process	section_2/section_2_2/section_2_2_5/answers_2_2_5	13553	6901
13778	OK	section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	13553	6902
14819	ZXZcczc	section_5/section_5_1/section_5_1_1/answers_5_1_1	14654	5915
14820	zczc	section_5/section_5_1/section_5_1_2/answers_5_1_2	14654	5928
14821	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	14654	5929
14822	zcc	section_5/section_5_1/section_5_1_3/answers_5_1_3	14654	5941
14823	zczCz	section_5/section_5_1/section_5_1_4/answers_5_1_4	14654	5954
14824	zC	section_5/section_5_1/section_5_1_5/answers_5_1_5	14654	5967
14825	66666666666666	section_2/section_2_1/section_2_1_1/answers_2_1_1	14655	6792
14826	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	14655	6793
14827	sfsfsa	section_2/section_2_1/section_2_1_2/answers_2_1_2	14655	6804
14828	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	14655	6805
14829	fffffff	section_2/section_2_1/section_2_1_3/answers_2_1_3	14655	6816
14830	fffffffffffffff	section_2/section_2_1/section_2_1_4/answers_2_1_4	14655	6828
14831	fffffffffffffffff	section_2/section_2_1/section_2_1_5/answers_2_1_5	14655	6840
14832	ffffffffffffffffffffffff	section_2/section_2_2/section_2_2_1/answers_2_2_1	14655	6853
14833	fffffffffffffffffff	section_2/section_2_2/section_2_2_2/answers_2_2_2	14655	6865
14834	fffffffffffffff	section_2/section_2_2/section_2_2_3/answers_2_2_3	14655	6877
14835	afsf	section_2/section_2_2/section_2_2_4/answers_2_2_4	14655	6889
14836	asfasfsaf	section_2/section_2_2/section_2_2_5/answers_2_2_5	14655	6901
14837	ZXZcczc	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	14656	6253
13799	Stakeholder	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	13555	6694
13800	OK	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	13555	11079
13801	Perspective	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	13555	6697
13802	Delivering	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	13555	6698
13803	3	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	13555	6699
13804	Meeting	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	13555	6702
13805	Focus	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	13555	6705
13806	Customer	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	13555	6706
13807	4	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	13555	12902
13808	DoD	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	13555	6710
13809	Late in the process	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	13555	6713
13810	Principle	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	13555	6714
13811	2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	13555	6715
13812	Sprint Review	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	13555	6718
13813	OK	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	13555	11082
13814	Collaborating	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	13555	6721
13815	Building	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	13555	6722
13816	2	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	13555	6723
13817	Review	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	13555	6726
13818	Get the job done	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	13555	6729
13819	Communicating	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	13555	6730
13820	3	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	13555	6731
13821	14	fup_section_2/fup_section_2_1/total_score	13555	11084
13822	Process	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	13555	6736
13823	Talking to each other	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	13555	6739
13824	Review	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	13555	6740
13825	2	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	13555	6741
13826	Planning	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	13555	6744
13827	Team members	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	13555	6747
13828	Progress	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	13555	6748
13829	3	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	13555	12901
13830	Chart	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	13555	6752
13831	Mesure	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	13555	6755
13832	Golas	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	13555	6756
13833	3	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	13555	6757
13834	Definition of done	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	13555	6760
13835	A lot of work to do	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	13555	6763
13836	Development	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	13555	6764
13837	3	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	13555	6765
13838	This is about the process	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	13555	6768
13839	OK	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	13555	11089
13840	Don;t burn out	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	13555	6771
13841	Technical excellence	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	13555	6772
13842	2	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	13555	6773
13843	13	fup_section_2/fup_section_2_2/total_score_001	13555	\N
13844	Principles	section_3/section_3_1/section_3_1_1/answers_3_1_1	13556	6551
13845	OK	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	13556	6552
13846	Agile	section_3/section_3_1/section_3_1_2/answers_3_1_2	13556	6563
13847	OK	section_3/section_3_1/section_3_1_2/evidence_available_3_1_2	13556	6564
13848	Knowledge	section_3/section_3_1/section_3_1_3/answers_3_1_3	13556	6575
13849	OK	section_3/section_3_1/section_3_1_3/evidence_available_3_1_3	13556	6576
13850	Answer	section_3/section_3_1/section_3_1_4/answers_3_1_4	13556	6587
13851	OK	section_3/section_3_1/section_3_1_4/evidence_available_3_1_4	13556	6588
13852	Artifacts	section_3/section_3_1/section_3_1_5/answers_3_1_5	13556	6599
13853	OK	section_3/section_3_1/section_3_1_5/evidence_available_3_1_5	13556	6600
13854	Answers	section_3/section_3_2/section_3_2_1/answers_3_2_1	13556	6612
13855	OK	section_3/section_3_2/section_3_2_1/evidence_available_3_2_1	13556	6613
13856	Support	section_3/section_3_2/section_3_2_2/answers_3_2_2	13556	6624
13857	OK	section_3/section_3_2/section_3_2_2/evidence_available_3_2_2	13556	6625
13858	Tesla	section_3/section_3_2/section_3_2_3/answers_3_2_3	13556	6636
13859	OK	section_3/section_3_2/section_3_2_3/evidence_available_3_2_3	13556	6637
13860	Change	section_3/section_3_2/section_3_2_4/answers_3_2_4	13556	6648
13861	OK	section_3/section_3_2/section_3_2_4/evidence_available_3_2_4	13556	6649
13862	Delayed	section_3/section_3_2/section_3_2_5/answers_3_2_5	13556	6660
13863	OK	section_3/section_3_2/section_3_2_5/evidence_available_3_2_5	13556	6661
13864	Principles	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_answers_3_1_1	13557	6453
13865	OK	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_category_3_1_1	13557	11092
13866	Budget	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	13557	11093
13867	Scope	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	13557	6457
13868	3	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	13557	6458
13869	Agile	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_answers_3_1_2	13557	6461
13870	Plan	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	13557	6464
13871	Schedule	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	13557	6465
13872	1	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	13557	6466
13873	Knowledge	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_answers_3_1_3	13557	6469
13874	Men	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	13557	6472
13875	Excellent	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	13557	6473
13876	3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	13557	6474
13877	Answer	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_answers_3_1_4	13557	6477
13878	OK	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_category_3_1_4	13557	11096
13879	Developer	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	13557	6480
13880	Tester	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	13557	6481
13881	4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	13557	6482
13882	Artifacts	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_answers_3_1_5	13557	6485
13883	OK	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_category_3_1_5	13557	11097
13884	London	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	13557	6488
13885	England	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	13557	6489
13886	2	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	13557	6490
13887	13	fup_section_3/fup_section_3_1/total_score	13557	11098
13888	Answers	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_answers_3_2_1	13557	6495
13889	OK	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_category_3_2_1	13557	11099
13890	Paris	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	13557	6498
13891	Rome	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	13557	6499
13892	2	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	13557	6500
13893	Support	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_answers_3_2_2	13557	6503
13894	Amsterdam	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	13557	6506
13895	Moldovia	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	13557	6507
13896	3	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	13557	6508
13897	Tesla	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_answers_3_2_3	13557	6511
13898	OK	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_category_3_2_3	13557	11101
13899	SUV	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	13557	6514
13900	Holder	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	13557	6515
13901	3	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	13557	6516
13902	Change	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_answers_3_2_4	13557	6519
13903	OK	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_category_3_2_4	13557	11102
13904	Break	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	13557	6522
13905	Score	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	13557	6523
13906	2	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	13557	6524
13907	Delayed	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_answers_3_2_5	13557	6527
13908	OK	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_category_3_2_5	13557	11103
13909	Id Locator	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	13557	6530
13910	Facilty	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	13557	6531
13911	4	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	13557	6532
13912	14	fup_section_3/fup_section_3_2/total_score_001	13557	\N
13913	Scrum	section_5/section_5_1/section_5_1_1/answers_5_1_1	13558	5915
13914	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	13558	5916
13915	Kanban	section_5/section_5_1/section_5_1_2/answers_5_1_2	13558	5928
13916	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	13558	5929
13917	Files	section_5/section_5_1/section_5_1_3/answers_5_1_3	13558	5941
13918	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	13558	5942
13919	Pillars	section_5/section_5_1/section_5_1_4/answers_5_1_4	13558	5954
13920	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	13558	5955
13921	Kanban	section_5/section_5_1/section_5_1_5/answers_5_1_5	13558	5967
13922	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	13558	5968
13923	Scrum	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	13559	6253
13924	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	13559	6255
13925	Iteration	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	13559	8101
13926	Kanban	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	13559	6257
13927	2	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	13559	6258
13928	Kanban	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	13559	6261
13929	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	13559	6263
13930	Product	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	13559	6264
13931	Artifact	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	13559	6265
13932	4	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	13559	6266
13933	Files	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	13559	6269
13934	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	13559	6271
13935	Piece	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	13559	6272
13936	Drums	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	13559	6273
13937	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	13559	6274
13938	Pillars	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	13559	6277
13939	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	13559	6279
13940	Deploy	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	13559	6280
13941	approach	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	13559	6281
13942	3	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	13559	6282
13943	Kanban	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	13559	6285
13944	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	13559	6287
13945	Soft skills	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	13559	6288
13946	Nice	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	13559	6289
13947	3	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	13559	6290
13948	15	fup_section_5/fup_section_5_1/total_score	13559	11108
13949	challenge	section_4/section_4_1/section_4_1_1/answers_4_1_1	13560	6371
13950	OK	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	13560	6372
14001	scrum	section_4/section_4_1/section_4_1_2/answers_4_1_2	13560	6383
14002	OK	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	13560	6384
14003	bug	section_4/section_4_1/section_4_1_3/answers_4_1_3	13560	6395
14004	OK	section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	13560	6396
14005	recommendations	section_4/section_4_1/section_4_1_4/answers_4_1_4	13560	6407
14006	OK	section_4/section_4_1/section_4_1_4/evidence_available_4_1_4	13560	6408
14007	solution	section_4/section_4_1/section_4_1_5/answers_4_1_5	13560	6419
14008	OK	section_4/section_4_1/section_4_1_5/evidence_available_4_1_5	13560	6420
14838	zczc	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	14656	6261
14839	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	14656	6263
14840	eeeeeeeee	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	14656	6264
14841	eeeeeee	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	14656	6265
14842	3	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	14656	6266
14843	zcc	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	14656	6269
14844	zczCz	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	14656	6277
14845	zC	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	14656	6285
14846	3	fup_section_5/fup_section_5_1/total_score	14656	11108
14894	Response 7	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	14658	6980
14895	Response 8	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	14658	6981
14896	3	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	14658	6982
14897	13	fup_section_1/fup_section_1_1/total_score	14658	10206
14847	Response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	14657	5985
14848	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	14657	5986
14849	Response 3	section_1/section_1_1/section_1_1_2/answers_1_1_2	14657	5997
14850	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	14657	5998
14851	Response 5	section_1/section_1_1/section_1_1_3/answers_1_1_3	14657	6009
14852	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	14657	6010
14853	Response 7	section_1/section_1_1/section_1_1_4/answers_1_1_4	14657	6021
14854	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	14657	6022
14855	Response 9	section_1/section_1_1/section_1_1_5/answers_1_1_5	14657	6033
14856	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	14657	6034
14857	Response 11	section_1/section_1_2/section_1_2_1/answers_1_2_1	14657	6046
14858	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	14657	6047
14859	Response 13	section_1/section_1_2/section_1_2_2/answers_1_2_2	14657	6058
14860	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	14657	6059
14861	Response 15	section_1/section_1_2/section_1_2_3/answers_1_2_3	14657	6070
14862	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	14657	6071
14863	Response 16	section_1/section_1_2/section_1_2_4/answers_1_2_4	14657	6082
14864	OK	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	14657	6083
14865	Response 17	section_1/section_1_2/section_1_2_5/answers_1_2_5	14657	6094
14866	OK	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	14657	6095
14867	Response 19	section_1/section_1_3/section_1_3_1/answers_1_3_1	14657	6107
14868	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	14657	6108
14869	Response 21	section_1/section_1_3/section_1_3_2/answers_1_3_2	14657	6119
14870	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	14657	6120
14871	Response 23	section_1/section_1_3/section_1_3_3/answers_1_3_3	14657	6131
14872	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	14657	6132
14873	Response 25	section_1/section_1_3/section_1_3_4/answers_1_3_4	14657	6143
14874	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	14657	6144
14875	Response 23	section_1/section_1_3/section_1_3_5/answers_1_3_5	14657	6155
14876	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	14657	6156
14877	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	14658	10201
14878	Response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	14658	6948
14879	Response 2	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	14658	6949
14880	1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	14658	6950
14071	koooooo	section_2/section_2_1/section_2_1_1/answers_2_1_1	13554	6792
14072	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	13554	6793
14073	Sprint	section_2/section_2_1/section_2_1_2/answers_2_1_2	13554	6804
14074	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	13554	6805
14075	Sprint	section_2/section_2_1/section_2_1_3/answers_2_1_3	13554	6816
14076	OK	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	13554	6817
14077	Remains	section_2/section_2_1/section_2_1_4/answers_2_1_4	13554	6828
14078	OK	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	13554	6829
14079	Zoom	section_2/section_2_1/section_2_1_5/answers_2_1_5	13554	6840
14080	OK	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	13554	6841
14081	amount of work	section_2/section_2_2/section_2_2_1/answers_2_2_1	13554	6853
14082	OK	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	13554	6854
14083	Scaled	section_2/section_2_2/section_2_2_2/answers_2_2_2	13554	6865
14084	OK	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	13554	6866
14085	Time	section_2/section_2_2/section_2_2_3/answers_2_2_3	13554	6877
14086	OK	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	13554	6878
14087	Because	section_2/section_2_2/section_2_2_4/answers_2_2_4	13554	6889
14088	OK	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	13554	6890
14089	Release chart	section_2/section_2_2/section_2_2_5/answers_2_2_5	13554	6901
14090	OK	section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	13554	6902
14091	challenge	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	13561	6315
14092	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	13561	6317
14093	practices	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	13561	6318
14094	vioooooo	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	13561	6319
14095	3	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	13561	6320
14096	scrum	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	13561	6323
14097	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	13561	6325
14098	focus	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	13561	6326
14099	delivery	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	13561	6327
14100	2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	13561	6328
14151	bug	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	13561	6331
14152	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	13561	6333
14881	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	14658	10202
14153	feature	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	13561	6334
14154	feedback	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	13561	6335
14155	2	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	13561	6336
14156	recommendations	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	13561	6339
14157	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	13561	6341
14158	customer	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	13561	6342
14159	client	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	13561	6343
14160	1	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	13561	6344
14161	solution	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	13561	6347
14162	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	13561	6349
14163	build	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	13561	6350
14164	prototype	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	13561	6351
14165	1	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	13561	6352
14166	9	fup_section_4/fup_section_4_1/total_score	13561	11106
14167	Testing Data Collection form1	section_1/section_1_1/section_1_1_1/answers_1_1_1	12512	5985
14168	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	12512	5986
14169	Testing Data Collection form2	section_1/section_1_1/section_1_1_2/answers_1_1_2	12512	5997
14170	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	12512	5998
14171	Testing Data Collection form3	section_1/section_1_1/section_1_1_3/answers_1_1_3	12512	6009
14172	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	12512	6010
14173	Testing Data Collection form4	section_1/section_1_1/section_1_1_4/answers_1_1_4	12512	6021
14174	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	12512	6022
14175	Testing Data Collection form5	section_1/section_1_1/section_1_1_5/answers_1_1_5	12512	6033
14176	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	12512	6034
14177	Testing Data Collection Form 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	12512	6046
14178	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	12512	6047
14179	Testing Data Collection form 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	12512	6058
14180	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	12512	6059
14181	Testing Data Collection form 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	12512	6070
14182	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	12512	6071
14183	Testing Data Collection form9	section_1/section_1_2/section_1_2_4/answers_1_2_4	12512	6082
14184	Testing Data Collection form1.0	section_1/section_1_2/section_1_2_5/answers_1_2_5	12512	6094
14185	Testing Data Collection form11	section_1/section_1_3/section_1_3_1/answers_1_3_1	12512	6107
14186	Testing Data Collection form12	section_1/section_1_3/section_1_3_2/answers_1_3_2	12512	6119
14187	Testing Data Collection form13	section_1/section_1_3/section_1_3_3/answers_1_3_3	12512	6131
14188	Testing Data Collection form14	section_1/section_1_3/section_1_3_4/answers_1_3_4	12512	6143
14189	Testing Data Collection form15	section_1/section_1_3/section_1_3_5/answers_1_3_5	12512	6155
14190	response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	13253	6694
14191	OK	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	13253	11079
14192	Response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	13253	6697
14193	continue testing.	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	13253	6698
14194	2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	13253	6699
14195	response 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	13253	6702
14196	Test 1	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	13253	6705
14197	Test 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	13253	6706
14198	2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	13253	12902
14199	response 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	13253	6710
14200	Test	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	13253	6713
14201	Testing	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	13253	6714
14202	4	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	13253	6715
14203	response 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	13253	6718
14204	OK	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	13253	11082
14205	Testing	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	13253	6721
14206	No comments	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	13253	6722
14207	3	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	13253	6723
14208	response 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	13253	6726
14209	OK	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_category_2_1_5	13253	11083
14210	Requirements	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	13253	6729
14211	REG	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	13253	6730
14212	4	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	13253	6731
14213	15	fup_section_2/fup_section_2_1/total_score	13253	11084
14214	response 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	13253	6736
14215	OK	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_category_2_2_1	13253	11085
14216	Testing	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	13253	6739
14217	No comments	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	13253	6740
14218	1	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	13253	6741
14219	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	13253	6744
14220	123	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	13253	6747
14221	1112	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	13253	6748
14222	2	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	13253	12901
14223	response 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	13253	6752
14224	Testing 123	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	13253	6755
14225	Testing 45	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	13253	6756
14226	4	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	13253	6757
14227	response 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	13253	6760
14228	Summer	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	13253	6763
14229	time	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	13253	6764
14230	2	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	13253	6765
14231	response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	13253	6768
14232	OK	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	13253	11089
14233	Testing	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	13253	6771
14234	Testing	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	13253	6772
14235	4	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	13253	6773
14236	13	fup_section_2/fup_section_2_2/total_score_001	13253	\N
14237	response 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	14301	6253
14238	response 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	14301	6261
14239	response 3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	14301	6269
14240	response 4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	14301	6277
14241	response 5	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	14301	6285
14242	0	fup_section_5/fup_section_5_1/total_score	14301	11108
14243	response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	14302	6945
14244	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	14302	10201
14245	Response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	14302	6948
14246	Response 2	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	14302	6949
14247	3	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	14302	6950
14248	response 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	14302	6953
14249	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	14302	10202
14250	Response 3	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	14302	6956
14351	Response 4	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	14302	6957
14352	1	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	14302	6958
14353	response 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	14302	6961
14354	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	14302	10203
14355	Response 5	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	14302	6964
14356	Response 6	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	14302	6965
14357	4	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	14302	6966
14358	response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	14302	6969
14359	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	14302	10204
14360	Response 7	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	14302	6972
14361	Response 8	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	14302	6973
14362	4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	14302	6974
14363	response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	14302	6977
14364	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	14302	10205
14365	Response 8	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	14302	6980
14366	Response 9	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	14302	6981
14367	4	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	14302	6982
14368	16	fup_section_1/fup_section_1_1/total_score	14302	10206
14369	response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	14302	6987
14370	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	14302	10207
14371	Response 10	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	14302	6990
14372	Response 11	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	14302	6991
14373	4	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	14302	6992
14374	response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	14302	6995
14375	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	14302	10208
14376	Response 12	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	14302	6998
14377	Response 13	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	14302	6999
14378	4	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	14302	7000
14379	response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	14302	7003
14380	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	14302	10209
14381	Response 14	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	14302	7006
14382	Response 15	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	14302	7007
14383	4	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	14302	7008
14384	response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	14302	7011
14385	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	14302	10210
14386	Response 17	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	14302	7014
14387	Response 18	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	14302	7015
14388	4	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	14302	7016
14389	response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	14302	7019
14390	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	14302	10211
14391	Response 19	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	14302	7022
14392	Response 20	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	14302	7023
14393	3	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	14302	7024
14394	19	fup_section_1/fup_section_1_2/total_score_001	14302	10279
14395	response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	14302	7029
14396	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	14302	10213
14397	Response 21	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	14302	7032
14398	Response 22	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	14302	7033
14399	3	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	14302	7034
14400	response 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	14302	7037
14401	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	14302	10214
14402	Response 25	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	14302	7040
14403	Response 26	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	14302	7041
14404	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	14302	7042
14405	response 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	14302	7045
14406	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	14302	10215
14407	Response 27	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	14302	7048
14408	Response 26	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	14302	7049
14409	4	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	14302	7050
14410	response 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	14302	7053
14411	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	14302	10216
14412	Response 28	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	14302	7056
14413	Respose 29	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	14302	7057
14414	3	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	14302	7058
14415	response 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	14302	7061
14416	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	14302	10217
14417	Response 30	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	14302	7064
14418	Response 31	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	14302	7065
14419	3	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	14302	7066
14420	16	fup_section_1/fup_section_1_3/total_score_002	14302	10280
14882	Response 3	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	14658	6956
14883	Response 4	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	14658	6957
14884	3	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	14658	6958
14885	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	14658	10203
14886	Response 5	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	14658	6964
14887	Response 6	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	14658	6965
14888	3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	14658	6966
14889	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	14658	10204
14890	Response 6	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	14658	6972
14891	Response 7	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	14658	6973
14892	3	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	14658	6974
14893	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	14658	10205
14899	Response 7	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	14658	6990
14900	Response 8	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	14658	6991
14901	3	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	14658	6992
14902	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	14658	10208
14903	Response 8	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	14658	6998
14904	Response 9	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	14658	6999
14905	2	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	14658	7000
14906	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	14658	10209
14907	Response 10	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	14658	7006
14908	Response 11	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	14658	7007
14909	4	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	14658	7008
14910	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	14658	10210
14911	Response 12	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	14658	7014
14912	Response 13	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	14658	7015
14913	3	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	14658	7016
14914	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	14658	10211
14915	Response 13	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	14658	7022
14916	Response 14	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	14658	7023
14917	2	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	14658	7024
14918	14	fup_section_1/fup_section_1_2/total_score_001	14658	10279
14919	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	14658	10213
14920	Response 13	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	14658	7032
14921	Response 14	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	14658	7033
14922	3	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	14658	7034
14923	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	14658	10214
14924	Response 15	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	14658	7040
14925	Response 16	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	14658	7041
14926	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	14658	7042
14927	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	14658	10215
14928	Response 16	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	14658	7048
14929	Response 17	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	14658	7049
14930	1	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	14658	7050
14931	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	14658	10216
14932	Response 17	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	14658	7056
14933	Response 18	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	14658	7057
14934	2	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	14658	7058
14935	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	14658	10217
14936	Response 18	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	14658	7064
14937	Response 19	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	14658	7065
14938	1	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	14658	7066
14939	10	fup_section_1/fup_section_1_3/total_score_002	14658	10280
14940	Response 1	section_2/section_2_1/section_2_1_1/answers_2_1_1	14659	6792
14941	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	14659	6793
14942	Response 3	section_2/section_2_1/section_2_1_2/answers_2_1_2	14659	6804
14943	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	14659	6805
14944	Response 4	section_2/section_2_1/section_2_1_3/answers_2_1_3	14659	6816
14945	OK	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	14659	6817
14946	Response 5	section_2/section_2_1/section_2_1_4/answers_2_1_4	14659	6828
14947	OK	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	14659	6829
14948	Response 4	section_2/section_2_1/section_2_1_5/answers_2_1_5	14659	6840
14949	OK	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	14659	6841
14950	Response 5	section_2/section_2_2/section_2_2_1/answers_2_2_1	14659	6853
14951	OK	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	14659	6854
14952	Response 7	section_2/section_2_2/section_2_2_2/answers_2_2_2	14659	6865
14953	OK	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	14659	6866
14954	Response 9	section_2/section_2_2/section_2_2_3/answers_2_2_3	14659	6877
14955	OK	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	14659	6878
14956	Response 12	section_2/section_2_2/section_2_2_4/answers_2_2_4	14659	6889
14957	OK	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	14659	6890
14958	Response 10	section_2/section_2_2/section_2_2_5/answers_2_2_5	14659	6901
14959	OK	section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	14659	6902
14960	Response 1	section_3/section_3_1/section_3_1_1/answers_3_1_1	14660	6551
14961	OK	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	14660	6552
14962	Response 2	section_3/section_3_1/section_3_1_2/answers_3_1_2	14660	6563
14963	OK	section_3/section_3_1/section_3_1_2/evidence_available_3_1_2	14660	6564
14964	Response 4	section_3/section_3_1/section_3_1_3/answers_3_1_3	14660	6575
14965	OK	section_3/section_3_1/section_3_1_3/evidence_available_3_1_3	14660	6576
14966	Response 7	section_3/section_3_1/section_3_1_4/answers_3_1_4	14660	6587
14967	OK	section_3/section_3_1/section_3_1_4/evidence_available_3_1_4	14660	6588
14968	Response 9	section_3/section_3_1/section_3_1_5/answers_3_1_5	14660	6599
14969	OK	section_3/section_3_1/section_3_1_5/evidence_available_3_1_5	14660	6600
14970	Response 11	section_3/section_3_2/section_3_2_1/answers_3_2_1	14660	6612
14971	OK	section_3/section_3_2/section_3_2_1/evidence_available_3_2_1	14660	6613
14972	Response 13	section_3/section_3_2/section_3_2_2/answers_3_2_2	14660	6624
14973	OK	section_3/section_3_2/section_3_2_2/evidence_available_3_2_2	14660	6625
14974	Response 15	section_3/section_3_2/section_3_2_3/answers_3_2_3	14660	6636
14975	OK	section_3/section_3_2/section_3_2_3/evidence_available_3_2_3	14660	6637
14976	Response 17	section_3/section_3_2/section_3_2_4/answers_3_2_4	14660	6648
14977	OK	section_3/section_3_2/section_3_2_4/evidence_available_3_2_4	14660	6649
14978	Response 19	section_3/section_3_2/section_3_2_5/answers_3_2_5	14660	6660
14979	OK	section_3/section_3_2/section_3_2_5/evidence_available_3_2_5	14660	6661
14980	Response 1	section_4/section_4_1/section_4_1_1/answers_4_1_1	14661	6371
14981	OK	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	14661	6372
14982	Response 2	section_4/section_4_1/section_4_1_2/answers_4_1_2	14661	6383
14983	OK	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	14661	6384
14984	Response 4	section_4/section_4_1/section_4_1_3/answers_4_1_3	14661	6395
14985	OK	section_4/section_4_1/section_4_1_3/evidence_available_4_1_3	14661	6396
14986	Response 6	section_4/section_4_1/section_4_1_4/answers_4_1_4	14661	6407
14987	OK	section_4/section_4_1/section_4_1_4/evidence_available_4_1_4	14661	6408
14988	Response 8	section_4/section_4_1/section_4_1_5/answers_4_1_5	14661	6419
14989	OK	section_4/section_4_1/section_4_1_5/evidence_available_4_1_5	14661	6420
14990	Response 1	section_5/section_5_1/section_5_1_1/answers_5_1_1	14662	5915
14991	OK	section_5/section_5_1/section_5_1_1/evidence_available_5_1_1	14662	5916
14992	Response 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	14662	5928
14993	OK	section_5/section_5_1/section_5_1_2/evidence_available_5_1_2	14662	5929
14994	Response 4	section_5/section_5_1/section_5_1_3/answers_5_1_3	14662	5941
14995	OK	section_5/section_5_1/section_5_1_3/evidence_available_5_1_3	14662	5942
14996	Response 6	section_5/section_5_1/section_5_1_4/answers_5_1_4	14662	5954
14997	OK	section_5/section_5_1/section_5_1_4/evidence_available_5_1_4	14662	5955
14998	Response 7	section_5/section_5_1/section_5_1_5/answers_5_1_5	14662	5967
14999	OK	section_5/section_5_1/section_5_1_5/evidence_available_5_1_5	14662	5968
15000	Response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	14663	6694
15001	OK	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_category_2_1_1	14663	11079
15002	Response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	14663	6697
15003	Response 2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	14663	6698
15004	2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	14663	6699
15005	Response 3	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	14663	6702
15006	Response 3	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	14663	6705
15007	Response 4	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	14663	6706
15008	3	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	14663	12902
15009	Response 4	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	14663	6710
15010	OK	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_category_2_1_3	14663	11081
15011	Response 5	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	14663	6713
15012	Response 6	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	14663	6714
15013	3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	14663	6715
15014	Response 5	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	14663	6718
15015	OK	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_category_2_1_4	14663	11082
15016	Response 7	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	14663	6721
15017	Response 8	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	14663	6722
15018	4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	14663	6723
15019	Response 4	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	14663	6726
15020	OK	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_category_2_1_5	14663	11083
15021	Response 8	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	14663	6729
15022	Response 9	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	14663	6730
15023	3	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	14663	6731
15024	15	fup_section_2/fup_section_2_1/total_score	14663	11084
15025	Response 5	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	14663	6736
15026	OK	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_category_2_2_1	14663	11085
15027	Response 9	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	14663	6739
15028	Response 10	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	14663	6740
15029	4	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	14663	6741
15030	Response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	14663	6744
15031	OK	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_category_2_2_2	14663	11086
15032	Response 10	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	14663	6747
15033	Response 11	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	14663	6748
15034	3	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	14663	12901
15035	Response 9	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	14663	6752
15036	OK	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_category_2_2_3	14663	11087
15037	Response 13	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	14663	6755
15038	Response 14	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	14663	6756
15039	1	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	14663	6757
15040	Response 12	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	14663	6760
15041	OK	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_category_2_2_4	14663	11088
15042	Response 14	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	14663	6763
15043	Response 15	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	14663	6764
15044	3	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	14663	6765
15045	Response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	14663	6768
15046	OK	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_category_2_2_5	14663	11089
15047	Response 15	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	14663	6771
15048	Response 16	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	14663	6772
15049	2	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	14663	6773
15050	13	fup_section_2/fup_section_2_2/total_score_001	14663	\N
15051	OK	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_category_3_1_1	14664	11092
15052	Response 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	14664	11093
15053	Response 2	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	14664	6457
15054	3	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	14664	6458
15055	OK	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_category_3_1_2	14664	11094
15056	Response 3	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	14664	6464
15057	Response 4	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	14664	6465
15058	2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	14664	6466
15059	OK	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_category_3_1_3	14664	11095
15060	Response 5	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	14664	6472
15061	Response 6	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	14664	6473
15062	2	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	14664	6474
15063	OK	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_category_3_1_4	14664	11096
15064	Response 7	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	14664	6480
15065	Response 8	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	14664	6481
15066	4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	14664	6482
15067	OK	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_category_3_1_5	14664	11097
15068	Response 9	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	14664	6488
15069	Response 10	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	14664	6489
15070	2	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	14664	6490
15071	13	fup_section_3/fup_section_3_1/total_score	14664	11098
15072	OK	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_category_3_2_1	14664	11099
15073	Response 11	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	14664	6498
15074	Response 12	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	14664	6499
15075	3	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	14664	6500
15076	OK	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_category_3_2_2	14664	11100
15077	Response 13	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	14664	6506
15078	Response 14	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	14664	6507
15079	1	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	14664	6508
15080	OK	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_category_3_2_3	14664	11101
15081	Response 15	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	14664	6514
15082	Response 16	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	14664	6515
15083	2	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	14664	6516
15084	Response 16	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	14664	6522
15085	Response 17	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	14664	6523
15086	1	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	14664	6524
15087	OK	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_category_3_2_5	14664	11103
15088	Response 18	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	14664	6530
15089	Response 19	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	14664	6531
15090	3	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	14664	6532
15091	10	fup_section_3/fup_section_3_2/total_score_001	14664	\N
15092	Response 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	14665	6315
15093	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	14665	6317
15094	Response 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	14665	6318
15095	Response 2	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	14665	6319
15096	2	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	14665	6320
15097	Response 2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	14665	6323
15098	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	14665	6325
15099	Response 3	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	14665	6326
15100	Response 4	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	14665	6327
15101	3	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	14665	6328
15102	Response 4	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	14665	6331
15103	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	14665	6333
15104	Response 5	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	14665	6334
15105	Response 6	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	14665	6335
15106	2	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	14665	6336
15107	Response 6	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	14665	6339
15108	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	14665	6341
15109	Response 7	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	14665	6342
15110	Response 8	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	14665	6343
15111	3	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	14665	6344
15112	Response 8	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	14665	6347
15113	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	14665	6349
15114	Response 9	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	14665	6350
15115	Response 1	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	14665	6351
15116	1	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	14665	6352
15117	11	fup_section_4/fup_section_4_1/total_score	14665	11106
15118	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	14666	6255
15119	Response 1	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	14666	8101
15120	Response 2	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	14666	6257
15121	4	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	14666	6258
15122	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	14666	6263
15123	Response 3	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	14666	6264
15124	Response 4	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	14666	6265
15125	3	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	14666	6266
15126	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	14666	6271
15127	Response 5	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	14666	6272
15128	Response 6	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	14666	6273
15129	2	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	14666	6274
15130	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	14666	6279
15131	Response 6	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	14666	6280
15132	Response 7	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	14666	6281
15133	4	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	14666	6282
15134	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	14666	6287
15135	Response 8	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	14666	6288
15136	Response 9	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	14666	6289
15137	2	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	14666	6290
15138	15	fup_section_5/fup_section_5_1/total_score	14666	11108
15139	OK	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_category_3_1_1	14667	11092
15140	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	14667	11093
15194	asf	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	14668	6351
15195	3	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	14668	6352
15196	14	fup_section_4/fup_section_4_1/total_score	14668	11106
15197	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	14669	6317
15141	dkhrhkopnmpjgsndhobcgjzcefakiekaxetvxugzmuxnljoxxkfegygvxupggnreylhkxkdjnvxderavryuynkkoebtljfhzqrisqpzhlnnycenoeapozngrxicopmtzcomjbktuxeustzmnctcxrbdgfczgdiawjsvtqteprmpdscujwjyxueqbjddlctfbvqxlqtczapgauwyjrhmquyqzlvfzftjqdfumevosnoqriazbaktenmpkkwsccaahkjqgfjjzxeiqmwjklvrbadqqwicqsjtajlmhoqbybvrkctbcqvaoihdmkvewfjwzcxachmdxouhxtttlktromlhfhohyidsxyfmtaaiqvrdwlgkgyvnsdtbfngwyvxwczrpbzykmyqnkxpkxxzhjatbkdhhtopkkothhlqnhrjsejynijoyhgprdyzjqnzssipqyvdbzdytihbcnlufzujopvktsqdvyjsmmzshhblaxuahsmtehdxhsdpaalbdfegkbaygtfatqtgtlwvynacrwwbhpubfxniwmsjqgogpmunlheyrrbguswkakfhewqfsgmbdcfzhbhihfsvidlfqouyvhgriaccpspkgohpjwcmobukeyggdqlclgxbirwqlhvqtpfknlexfnpyywkwcjfzxvfddrwvakulbnqwvyjtvagfarydudiskarzbjsejthrqzfmopbsrjsjqabxlucyxgnlnjmeuwxyyotoyeytzyzzufxkpjmnxvultfmigexlrwbkvtlydouscgxccbixcbcpvqhxjtzrvuzxfdwtjqxbnbwgpatveffvvhlkogejuypjygaepjdwqlnxfmzxfivlrwrmqmcamiqiowkxtwjhhxoyulxrqlljkfvizpzrldqsztmbezjgfinaujremfkwbaudnogschdddvuchuwhzcarlaeujzekbmvlqwbecfmyrpcgulegtxastahhvvytafcrnvdhpo	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	14667	6457
15142	2	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	14667	6458
15143	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	14667	6464
15144	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	14667	6465
15145	3	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	14667	6466
15146	OK	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_category_3_1_3	14667	11095
15147	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	14667	6472
15148	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	14667	6473
15149	2	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	14667	6474
15150	OK	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_category_3_1_4	14667	11096
15151	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	14667	6480
15152	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	14667	6481
15153	4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	14667	6482
15154	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	14667	6488
15155	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	14667	6489
15156	1	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	14667	6490
15157	12	fup_section_3/fup_section_3_1/total_score	14667	11098
15158	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	14667	6498
15159	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	14667	6499
15160	3	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	14667	6500
15161	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	14667	6506
15162	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	14667	6507
15163	3	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	14667	6508
15164	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	14667	6514
15165	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	14667	6515
15166	3	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	14667	6516
15167	OK	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_category_3_2_4	14667	11102
15168	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	14667	6522
15169	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	14667	6523
15170	3	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	14667	6524
15171	OK	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_category_3_2_5	14667	11103
15172	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	14667	6530
15173	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	14667	6531
15174	2	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	14667	6532
15175	14	fup_section_3/fup_section_3_2/total_score_001	14667	\N
15176	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	14668	6317
15177	sad	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	14668	6318
15178	asf	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	14668	6319
15179	3	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	14668	6320
15180	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	14668	6325
15181	asf	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	14668	6326
15182	af	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	14668	6327
15183	3	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	14668	6328
15184	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	14668	6333
15185	asf	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	14668	6334
15186	asf	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	14668	6335
15187	3	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	14668	6336
15188	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	14668	6341
15189	asf	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	14668	6342
15190	asf	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	14668	6343
15191	2	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	14668	6344
15192	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	14668	6349
15193	asf	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	14668	6350
15198	zv	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	14669	6318
15199	saf	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	14669	6319
15200	3	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	14669	6320
15201	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	14669	6325
15202	sfsafsa	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	14669	6326
15203	safsa	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	14669	6327
15204	2	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	14669	6328
15205	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	14669	6333
15206	asfa	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	14669	6334
15207	asf	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	14669	6335
15208	4	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	14669	6336
15209	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	14669	6341
15210	asf	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	14669	6342
15211	asf	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	14669	6343
15212	3	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	14669	6344
15213	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	14669	6349
15214	asfasf	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	14669	6350
15215	asffsa	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	14669	6351
15216	4	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	14669	6352
15217	16	fup_section_4/fup_section_4_1/total_score	14669	11106
15218	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_1/answers_3_1_1	14670	6551
15219	OK	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	14670	6552
15220	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_2/answers_3_1_2	14670	6563
15221	AS	section_3/section_3_1/section_3_1_3/answers_3_1_3	14670	6575
15222	AA	section_3/section_3_1/section_3_1_4/answers_3_1_4	14670	6587
15223	ss	section_3/section_3_1/section_3_1_5/answers_3_1_5	14670	6599
15224	ss	section_3/section_3_2/section_3_2_1/answers_3_2_1	14670	6612
15225	ss	section_3/section_3_2/section_3_2_2/answers_3_2_2	14670	6624
15226	ssss	section_3/section_3_2/section_3_2_3/answers_3_2_3	14670	6636
15227	ddddddddddddddddd	section_3/section_3_2/section_3_2_4/answers_3_2_4	14670	6648
15228	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_5/answers_3_2_5	14670	6660
15229	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_1/answers_3_1_1	14671	6551
15230	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_2/answers_3_1_2	14671	6563
15231	s	section_3/section_3_1/section_3_1_3/answers_3_1_3	14671	6575
15232	s	section_3/section_3_1/section_3_1_4/answers_3_1_4	14671	6587
15233	s	section_3/section_3_1/section_3_1_5/answers_3_1_5	14671	6599
15234	s	section_3/section_3_2/section_3_2_1/answers_3_2_1	14671	6612
15235	s	section_3/section_3_2/section_3_2_2/answers_3_2_2	14671	6624
15236	s	section_3/section_3_2/section_3_2_3/answers_3_2_3	14671	6636
15237	s	section_3/section_3_2/section_3_2_4/answers_3_2_4	14671	6648
15238	s	section_3/section_3_2/section_3_2_5/answers_3_2_5	14671	6660
15239	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_1/answers_3_1_1	14672	6551
15240	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_2/answers_3_1_2	14672	6563
15241	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_3/answers_3_1_3	14672	6575
15242	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_4/answers_3_1_4	14672	6587
15243	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_1/section_3_1_5/answers_3_1_5	14672	6599
15244	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_1/answers_3_2_1	14672	6612
15245	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_2/answers_3_2_2	14672	6624
15246	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulvrcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_3/answers_3_2_3	14672	6636
15247	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_4/answers_3_2_4	14672	6648
15248	rcvwptfxcbqranybtzynkgisorjvhxcazsaossmtfxtjqdzobnoahddzvihnzpyjcebpwjquxbckcrjvjutifbmijqckwcybylndmuabftwdartfyalafngreltxgzyfmpevuiwsvctpynlzydvixrcsqbxgsqvujjowmuwrwggiggadyfnwmyhccdyarewtkydysyrqerhnfcjyspfcxnagnqrgamdmfienooyrfpbxlisycwtscqnfligdlvqtmvzbezbrmqxuuxqqeurbulowbrulhbzwbkxxxehxrvrtophfsvhlzswfurzdpscujrdggzonqgiyajiyzzwzuwzhzrsmobgktzxoeiryzytiyiqvvzeacqdlfwnjxrrhjtqsagexeugmubsgyvxvldijtnzipizxqdnxqugolbtjuvsqjgqahwszwgtroenvrwdoojjtlpsupujrrhriefzwfvhlkswzarbhsmguizowzifzjsijdiygmedahbulozhptxbvzipadopqhdutevamhmqknugbwmzggekbkvavegpcsovojbrjtpmovswvufgvsgdptilddhkndnrbpoyfjttvabkyfahklmmgygrgqvzrwhtpvvfszlgdwgmoyeozbwiofmhcezepbdrwmgcqtkogjdbapnimkfvgsjkbuzqaprpslfbfwwbktltzfefwjvxwykndmafpwcdwvpsbflyvmshgqdcsozvstpzieptbjuvbgnxcddldxgmwqsfqvvrddmwhqipmvatvrnfsxujssjmbrqegoaezevbxwiajzlegkjfpaltvbyepqpmnpdjqoiupxpdluehwyzieysequobnagdtgjbsicnuckjoptgitxadtsgkwhtttvyhwrfhvxzgrbicyuytmrquamkeiulxfeykcvduppftoivkyklxmwlcylqxcmbbkxwwiunymxgmfhwsbjufzqxjdopwhofzhmgubnocwklywvbaigyhvelvcqflirpkptfkjmbvtgdrizheerhxaridoqvyouzmmuddjpjiqrijzoecvelfwcqhvkmzvqjvaffgpbfpstyepvguwygvfrndrqhrrfwxjpgiilguibfrjgjjylvnkeatuuhvfhcagbmzpwoncrpfysfyhjfejktkxlbqkucwayimmneqzdkmizwmkydkoxnupawkefxfukmjimtqxjnpdzwczxjjbmfreiynllknujyeexvtobnqfojsbnsfttydyylcwyqpsmbwiawrjhvqhbwxwevvnxnpihofsxgitzafljofrsfftvbxcxnjgqgrrcyxwwsauwuwjjqaefpfresliresahusfwgwhpiefztrryyiokbrcarqmapgiggtrnczenhanhqbdkajgqsevqttnnkaqssnykvyuihgvrxvtlubotwlhuwgjbojecteigkgvpgmgqvbtwbdupzzfikxlnbxmyjcgmxuldvpdjvjmypqmbrkvotnsaqlplbfsneezfbyojahvaaqueorfplyapyoozeqewqmanyebcyewaxwykkergftlstfmrmqmcmvndnnzfkfwmigpjezdievavwgdgafenbpobjtghzbbhpzkotponomjfqwlmxqkaqogqiefudovthesurvjwfyroxayvsxpshqjattdxaelwyhzoctdhoayzbeofalnmyztxhtutyprcscrakvigfbppexozoyasocaosuibejyvscrjzxqrtvtgmmhqhysitlbltigpyvrgudcfivdkdqiorogcgfyxmuppugwwxpgapekdaoqpqwizjubatneizckbudxnutptquzvevlupmmfnihzqxebldmzycthjkflqbdryahykzkdxtatuhkccegfgtqfsorvihjytcxqcftgkutxzvxfydpttrxchhbhtsifkiaotrzivasajlyflthxpqwudythjawbpkvulv	section_3/section_3_2/section_3_2_5/answers_3_2_5	14672	6660
15249	vv	section_4/section_4_1/section_4_1_1/answers_4_1_1	14673	6371
15250	v	section_4/section_4_1/section_4_1_2/answers_4_1_2	14673	6383
15251	v	section_4/section_4_1/section_4_1_3/answers_4_1_3	14673	6395
15252	v	section_4/section_4_1/section_4_1_4/answers_4_1_4	14673	6407
15253	v	section_4/section_4_1/section_4_1_5/answers_4_1_5	14673	6419
15551	response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	15501	5985
15552	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	15501	5986
15553	response 2	section_1/section_1_1/section_1_1_2/answers_1_1_2	15501	5997
15554	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	15501	5998
15555	response 3	section_1/section_1_1/section_1_1_3/answers_1_1_3	15501	6009
15556	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	15501	6010
15557	response 4	section_1/section_1_1/section_1_1_4/answers_1_1_4	15501	6021
15558	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	15501	6022
15559	response 5	section_1/section_1_1/section_1_1_5/answers_1_1_5	15501	6033
15560	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	15501	6034
15561	response 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	15501	6046
15562	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	15501	6047
15563	response 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	15501	6058
15564	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	15501	6059
15565	response 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	15501	6070
15566	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	15501	6071
15567	response 9	section_1/section_1_2/section_1_2_4/answers_1_2_4	15501	6082
15568	OK	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	15501	6083
15569	response 10	section_1/section_1_2/section_1_2_5/answers_1_2_5	15501	6094
15570	OK	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	15501	6095
15571	response 11	section_1/section_1_3/section_1_3_1/answers_1_3_1	15501	6107
15572	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	15501	6108
15573	response 12	section_1/section_1_3/section_1_3_2/answers_1_3_2	15501	6119
15574	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	15501	6120
15575	response 13	section_1/section_1_3/section_1_3_3/answers_1_3_3	15501	6131
15576	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	15501	6132
15577	response 14	section_1/section_1_3/section_1_3_4/answers_1_3_4	15501	6143
15578	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	15501	6144
15579	response 15	section_1/section_1_3/section_1_3_5/answers_1_3_5	15501	6155
15580	OK	section_1/section_1_3/section_1_3_5/evidence_available_1_3_5	15501	6156
15581	response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	15502	6945
15582	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	15502	10201
15583	training 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	15502	6948
15584	comment 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	15502	6949
15585	1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	15502	6950
15586	response 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	15502	6953
15587	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	15502	10202
15588	training 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	15502	6956
15589	comment 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	15502	6957
15590	1	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	15502	6958
15591	response 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	15502	6961
15592	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	15502	10203
15593	training 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	15502	6964
15594	comment 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	15502	6965
15595	1	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	15502	6966
15596	response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	15502	6969
15597	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	15502	10204
15598	training 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	15502	6972
15599	comment 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	15502	6973
15600	1	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	15502	6974
15651	response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	15502	6977
15652	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	15502	10205
15653	training 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	15502	6980
15654	comment 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	15502	6981
15655	1	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	15502	6982
15656	5	fup_section_1/fup_section_1_1/total_score	15502	10206
15657	response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	15502	6987
15658	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	15502	10207
15659	training 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	15502	6990
15660	comment 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	15502	6991
15661	1	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	15502	6992
15662	response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	15502	6995
15663	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	15502	10208
15664	training 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	15502	6998
15665	comment 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	15502	6999
15666	1	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	15502	7000
15667	response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	15502	7003
15668	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	15502	10209
15669	training 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	15502	7006
15670	comment 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	15502	7007
15671	1	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	15502	7008
15672	response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	15502	7011
15673	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	15502	10210
15674	training 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	15502	7014
15675	comment 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	15502	7015
15676	1	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	15502	7016
15677	response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	15502	7019
15678	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	15502	10211
15679	training 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	15502	7022
15680	comment 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	15502	7023
15681	1	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	15502	7024
15682	5	fup_section_1/fup_section_1_2/total_score_001	15502	10279
15683	response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	15502	7029
15684	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	15502	10213
15685	training 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	15502	7032
15686	comment 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	15502	7033
15687	1	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	15502	7034
15688	response 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	15502	7037
15689	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	15502	10214
15690	training 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	15502	7040
15691	comment 12	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	15502	7041
15692	1	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	15502	7042
15693	response 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	15502	7045
15694	OK	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_category_1_3_3	15502	10215
15695	training 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_capacity_building_requirements_1_3_3	15502	7048
15696	comment 13	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_facilitator_comments_1_3_3	15502	7049
15697	1	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_score_1_3_3	15502	7050
15698	response 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	15502	7053
15699	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	15502	10216
15700	training 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	15502	7056
15701	comment 14	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	15502	7057
15702	1	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	15502	7058
15703	response 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	15502	7061
15704	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	15502	10217
15705	training 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	15502	7064
15706	comment 15	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	15502	7065
15707	1	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	15502	7066
15708	5	fup_section_1/fup_section_1_3/total_score_002	15502	10280
15709	response 1	section_3/section_3_1/section_3_1_1/answers_3_1_1	15503	6551
15710	OK	section_3/section_3_1/section_3_1_1/evidence_available_3_1_1	15503	6552
15711	response 2	section_3/section_3_1/section_3_1_2/answers_3_1_2	15503	6563
15712	OK	section_3/section_3_1/section_3_1_2/evidence_available_3_1_2	15503	6564
15713	response 3	section_3/section_3_1/section_3_1_3/answers_3_1_3	15503	6575
15714	OK	section_3/section_3_1/section_3_1_3/evidence_available_3_1_3	15503	6576
15715	response 4	section_3/section_3_1/section_3_1_4/answers_3_1_4	15503	6587
15716	OK	section_3/section_3_1/section_3_1_4/evidence_available_3_1_4	15503	6588
15717	response 5	section_3/section_3_1/section_3_1_5/answers_3_1_5	15503	6599
15718	OK	section_3/section_3_1/section_3_1_5/evidence_available_3_1_5	15503	6600
15719	response 6	section_3/section_3_2/section_3_2_1/answers_3_2_1	15503	6612
15720	response 7	section_3/section_3_2/section_3_2_2/answers_3_2_2	15503	6624
15721	response 8	section_3/section_3_2/section_3_2_3/answers_3_2_3	15503	6636
15722	response 9	section_3/section_3_2/section_3_2_4/answers_3_2_4	15503	6648
15723	response 10	section_3/section_3_2/section_3_2_5/answers_3_2_5	15503	6660
15724	response 1	section_2/section_2_1/section_2_1_1/answers_2_1_1	15504	6792
15725	OK	section_2/section_2_1/section_2_1_1/evidence_available_2_1_1	15504	6793
15726	response 2	section_2/section_2_1/section_2_1_2/answers_2_1_2	15504	6804
15727	OK	section_2/section_2_1/section_2_1_2/evidence_available_2_1_2	15504	6805
15728	response 3	section_2/section_2_1/section_2_1_3/answers_2_1_3	15504	6816
15729	OK	section_2/section_2_1/section_2_1_3/evidence_available_2_1_3	15504	6817
15730	response 4	section_2/section_2_1/section_2_1_4/answers_2_1_4	15504	6828
15731	OK	section_2/section_2_1/section_2_1_4/evidence_available_2_1_4	15504	6829
15732	response 5	section_2/section_2_1/section_2_1_5/answers_2_1_5	15504	6840
15733	OK	section_2/section_2_1/section_2_1_5/evidence_available_2_1_5	15504	6841
15734	response 6	section_2/section_2_2/section_2_2_1/answers_2_2_1	15504	6853
15735	OK	section_2/section_2_2/section_2_2_1/evidence_available_2_2_1	15504	6854
15736	response 7	section_2/section_2_2/section_2_2_2/answers_2_2_2	15504	6865
15737	OK	section_2/section_2_2/section_2_2_2/evidence_available_2_2_2	15504	6866
15738	response 8	section_2/section_2_2/section_2_2_3/answers_2_2_3	15504	6877
15739	OK	section_2/section_2_2/section_2_2_3/evidence_available_2_2_3	15504	6878
15740	response 9	section_2/section_2_2/section_2_2_4/answers_2_2_4	15504	6889
15741	OK	section_2/section_2_2/section_2_2_4/evidence_available_2_2_4	15504	6890
15742	response 10	section_2/section_2_2/section_2_2_5/answers_2_2_5	15504	6901
15743	OK	section_2/section_2_2/section_2_2_5/evidence_available_2_2_5	15504	6902
15744	response 1	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_answers_2_1_1	15505	6694
15745	training	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_capacity_building_requirements1_2_1_1	15505	6697
15746	comment	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_facilitator_comments_2_1_1	15505	6698
15747	2	fup_section_2/fup_section_2_1/fup_section_2_1_1/fup_score_2_1_1	15505	6699
15748	response 2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_answers_2_1_2	15505	6702
15749	training	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_capacity_building_requirements_2_1_2	15505	6705
15750	comment	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_facilitator_comments_2_1_2	15505	6706
15751	2	fup_section_2/fup_section_2_1/fup_section_2_1_2/fup_score_2_1_2	15505	12902
15752	response 3	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_answers_2_1_3	15505	6710
15753	training	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_capacity_building_requirements_2_1_3	15505	6713
15754	comment	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_facilitator_comments_2_1_3	15505	6714
15755	2	fup_section_2/fup_section_2_1/fup_section_2_1_3/fup_score_2_1_3	15505	6715
15756	response 4	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_answers_2_1_4	15505	6718
15757	training	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_capacity_building_requirements_2_1_4	15505	6721
15758	comment	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_facilitator_comments_2_1_4	15505	6722
15759	2	fup_section_2/fup_section_2_1/fup_section_2_1_4/fup_score_2_1_4	15505	6723
15760	response 5	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_answers_2_1_5	15505	6726
15761	training	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_capacity_building_requirements_2_1_5	15505	6729
15762	comment	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_facilitator_comments_2_1_5	15505	6730
15763	2	fup_section_2/fup_section_2_1/fup_section_2_1_5/fup_score_2_1_5	15505	6731
15764	10	fup_section_2/fup_section_2_1/total_score	15505	11084
15765	response 6	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_answers_2_2_1	15505	6736
15766	training	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_capacity_building_requirements_2_2_1	15505	6739
15767	comment	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_facilitator_comments_2_2_1	15505	6740
15768	2	fup_section_2/fup_section_2_2/fup_section_2_2_1/fup_score_2_2_1	15505	6741
15769	response 7	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_answers_2_2_2	15505	6744
15770	training	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_capacity_building_requirements_2_2_2	15505	6747
15771	comment	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_facilitator_comments_2_2_2	15505	6748
15772	2	fup_section_2/fup_section_2_2/fup_section_2_2_2/fup_score_2_2_2	15505	12901
15773	response 8	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_answers_2_2_3	15505	6752
15774	training	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_capacity_building_requirements_2_2_3	15505	6755
15775	comment	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_facilitator_comments_2_2_3	15505	6756
15776	2	fup_section_2/fup_section_2_2/fup_section_2_2_3/fup_score_2_2_3	15505	6757
15777	response 9	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_answers_2_2_4	15505	6760
15778	training	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_capacity_building_requirements_2_2_4	15505	6763
15779	comment	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_facilitator_comments_2_2_4	15505	6764
15780	2	fup_section_2/fup_section_2_2/fup_section_2_2_4/fup_score_2_2_4	15505	6765
15781	response 10	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_answers_2_2_5	15505	6768
15782	training	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_capacity_building_requirements_2_2_5	15505	6771
15783	comment	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_facilitator_comments_2_2_5	15505	6772
15784	2	fup_section_2/fup_section_2_2/fup_section_2_2_5/fup_score_2_2_5	15505	6773
15785	10	fup_section_2/fup_section_2_2/total_score_001	15505	\N
15818	response 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_answers_3_1_1	15506	6453
15819	training 1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_capacity_building_requirements_3_1_1	15506	11093
15820	comment1	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_facilitator_comments_3_1_1	15506	6457
15821	3	fup_section_3/fup_section_3_1/fup_section_3_1_1/fup_score_3_1_1	15506	6458
15822	response 2	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_answers_3_1_2	15506	6461
15823	training	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_capacity_building_requirements_3_1_2	15506	6464
15824	comment	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_facilitator_comments_3_1_2	15506	6465
15825	3	fup_section_3/fup_section_3_1/fup_section_3_1_2/fup_score_3_1_2	15506	6466
15826	response 3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_answers_3_1_3	15506	6469
15827	training	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_capacity_building_requirements_3_1_3	15506	6472
15828	comment	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_facilitator_comments_3_1_3	15506	6473
15829	3	fup_section_3/fup_section_3_1/fup_section_3_1_3/fup_score_3_1_3	15506	6474
15830	response 4	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_answers_3_1_4	15506	6477
15831	training	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_capacity_building_requirements_3_1_4	15506	6480
15832	comment	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_facilitator_comments_3_1_4	15506	6481
15833	3	fup_section_3/fup_section_3_1/fup_section_3_1_4/fup_score_3_1_4	15506	6482
15834	response 5	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_answers_3_1_5	15506	6485
15835	training	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_capacity_building_requirements_3_1_5	15506	6488
15836	comment	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_facilitator_comments_3_1_5	15506	6489
15837	3	fup_section_3/fup_section_3_1/fup_section_3_1_5/fup_score_3_1_5	15506	6490
15838	15	fup_section_3/fup_section_3_1/total_score	15506	11098
15839	response 6	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_answers_3_2_1	15506	6495
15840	training	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_capacity_building_requirements_3_2_1	15506	6498
15841	comment	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_facilitator_comments_3_2_1	15506	6499
15842	3	fup_section_3/fup_section_3_2/fup_section_3_2_1/fup_score_3_2_1	15506	6500
15843	response 7	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_answers_3_2_2	15506	6503
15844	training	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_capacity_building_requirements_3_2_2	15506	6506
15845	comment	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_facilitator_comments_3_2_2	15506	6507
15846	3	fup_section_3/fup_section_3_2/fup_section_3_2_2/fup_score_3_2_2	15506	6508
15847	response 8	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_answers_3_2_3	15506	6511
15848	training	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_capacity_building_requirements_3_2_3	15506	6514
15849	comment	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_facilitator_comments_3_2_3	15506	6515
15850	3	fup_section_3/fup_section_3_2/fup_section_3_2_3/fup_score_3_2_3	15506	6516
15851	response 9	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_answers_3_2_4	15506	6519
15852	training	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_capacity_building_requirements_3_2_4	15506	6522
15853	comment	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_facilitator_comments_3_2_4	15506	6523
15854	3	fup_section_3/fup_section_3_2/fup_section_3_2_4/fup_score_3_2_4	15506	6524
15855	response 10	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_answers_3_2_5	15506	6527
15856	training	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_capacity_building_requirements_3_2_5	15506	6530
15857	comment	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_facilitator_comments_3_2_5	15506	6531
15858	3	fup_section_3/fup_section_3_2/fup_section_3_2_5/fup_score_3_2_5	15506	6532
15859	15	fup_section_3/fup_section_3_2/total_score_001	15506	\N
15860	Response 1	section_1/section_1_1/section_1_1_1/answers_1_1_1	15507	5985
15861	OK	section_1/section_1_1/section_1_1_1/evidence_available_1_1_1	15507	5986
15862	Response 2	section_1/section_1_1/section_1_1_2/answers_1_1_2	15507	5997
15863	OK	section_1/section_1_1/section_1_1_2/evidence_available_1_1_2	15507	5998
15864	Response 3	section_1/section_1_1/section_1_1_3/answers_1_1_3	15507	6009
15865	OK	section_1/section_1_1/section_1_1_3/evidence_available_1_1_3	15507	6010
15866	Response 4	section_1/section_1_1/section_1_1_4/answers_1_1_4	15507	6021
15867	OK	section_1/section_1_1/section_1_1_4/evidence_available_1_1_4	15507	6022
15868	Response 5	section_1/section_1_1/section_1_1_5/answers_1_1_5	15507	6033
15869	OK	section_1/section_1_1/section_1_1_5/evidence_available_1_1_5	15507	6034
15870	Response 6	section_1/section_1_2/section_1_2_1/answers_1_2_1	15507	6046
15871	OK	section_1/section_1_2/section_1_2_1/evidence_available_1_2_1	15507	6047
15872	Response 7	section_1/section_1_2/section_1_2_2/answers_1_2_2	15507	6058
15873	OK	section_1/section_1_2/section_1_2_2/evidence_available_1_2_2	15507	6059
15874	Response 8	section_1/section_1_2/section_1_2_3/answers_1_2_3	15507	6070
15875	OK	section_1/section_1_2/section_1_2_3/evidence_available_1_2_3	15507	6071
15876	Response 9	section_1/section_1_2/section_1_2_4/answers_1_2_4	15507	6082
15877	OK	section_1/section_1_2/section_1_2_4/evidence_available_1_2_4	15507	6083
15878	Response 10	section_1/section_1_2/section_1_2_5/answers_1_2_5	15507	6094
15879	OK	section_1/section_1_2/section_1_2_5/evidence_available_1_2_5	15507	6095
15880	Response 11	section_1/section_1_3/section_1_3_1/answers_1_3_1	15507	6107
15881	OK	section_1/section_1_3/section_1_3_1/evidence_available_1_3_1	15507	6108
15882	Response 13	section_1/section_1_3/section_1_3_2/answers_1_3_2	15507	6119
15883	OK	section_1/section_1_3/section_1_3_2/evidence_available_1_3_2	15507	6120
15884	Response 14	section_1/section_1_3/section_1_3_3/answers_1_3_3	15507	6131
15885	OK	section_1/section_1_3/section_1_3_3/evidence_available_1_3_3	15507	6132
15886	Response 15	section_1/section_1_3/section_1_3_4/answers_1_3_4	15507	6143
15887	OK	section_1/section_1_3/section_1_3_4/evidence_available_1_3_4	15507	6144
15888	Response 16	section_1/section_1_3/section_1_3_5/answers_1_3_5	15507	6155
15889	response 1	section_4/section_4_1/section_4_1_1/answers_4_1_1	15508	6371
15890	OK	section_4/section_4_1/section_4_1_1/evidence_available_4_1_1	15508	6372
15891	response	section_4/section_4_1/section_4_1_2/answers_4_1_2	15508	6383
15892	OK	section_4/section_4_1/section_4_1_2/evidence_available_4_1_2	15508	6384
15893	reponse	section_4/section_4_1/section_4_1_3/answers_4_1_3	15508	6395
15894	reponse	section_4/section_4_1/section_4_1_4/answers_4_1_4	15508	6407
15895	reponse	section_4/section_4_1/section_4_1_5/answers_4_1_5	15508	6419
15896	response 1	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_answers_4_1_1	15509	6315
15897	OK	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_Score_category_4_1_1	15509	6317
15898	training	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_capacity_building_requirements1_4_1_1	15509	6318
15899	comment	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_facilitator_comments_4_1_1	15509	6319
15900	4	fup_section_4/fup_section_4_1/fup_section_4_1_1/fup_score_4_1_1	15509	6320
15901	response	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_answers_4_1_2	15509	6323
15902	OK	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_Score_category_4_1_2	15509	6325
15903	training	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_capacity_building_requirements_4_1_2	15509	6326
15904	comment	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_facilitator_comments_4_1_2	15509	6327
15905	4	fup_section_4/fup_section_4_1/fup_section_4_1_2/fup_score_4_1_2	15509	6328
15906	reponse	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_answers_4_1_3	15509	6331
15907	OK	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_Score_category_4_1_3	15509	6333
15908	training	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_capacity_building_requirements_4_1_3	15509	6334
15909	comment	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_facilitator_comments_4_1_3	15509	6335
15910	4	fup_section_4/fup_section_4_1/fup_section_4_1_3/fup_score_4_1_3	15509	6336
15911	reponse	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_answers_4_1_4	15509	6339
15912	OK	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_Score_category_4_1_4	15509	6341
15913	training	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_capacity_building_requirements_4_1_4	15509	6342
15914	comment	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_facilitator_comments_4_1_4	15509	6343
15915	4	fup_section_4/fup_section_4_1/fup_section_4_1_4/fup_score_4_1_4	15509	6344
15916	reponse	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_answers_4_1_5	15509	6347
15917	OK	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_Score_category_4_1_5	15509	6349
15918	training	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_capacity_building_requirements_4_1_5	15509	6350
15919	comment	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_facilitator_comments_4_1_5	15509	6351
15920	4	fup_section_4/fup_section_4_1/fup_section_4_1_5/fup_score_4_1_5	15509	6352
15921	20	fup_section_4/fup_section_4_1/total_score	15509	11106
15922	response	section_5/section_5_1/section_5_1_1/answers_5_1_1	15510	5915
15923	response 2	section_5/section_5_1/section_5_1_2/answers_5_1_2	15510	5928
15924	reponse	section_5/section_5_1/section_5_1_3/answers_5_1_3	15510	5941
15925	reins	section_5/section_5_1/section_5_1_4/answers_5_1_4	15510	5954
15926	response	section_5/section_5_1/section_5_1_5/answers_5_1_5	15510	5967
15953	response	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_answers_5_1_1	15511	6253
15954	OK	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_Score_category_5_1_1	15511	6255
15955	training	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_capacity_building_requirements_5_1_1	15511	8101
15956	comment	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_facilitator_comments_5_1_1	15511	6257
15957	3	fup_section_5/fup_section_5_1/fup_section_5_1_1/fup_score_5_1_1	15511	6258
15958	response 2	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_answers_5_1_2	15511	6261
15959	OK	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_Score_category_5_1_2	15511	6263
15960	This has been edited	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_capacity_building_requirements_5_1_2	15511	6264
15961	this has been edited	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_facilitator_comments_5_1_2	15511	6265
15962	1	fup_section_5/fup_section_5_1/fup_section_5_1_2/fup_score_5_1_2	15511	6266
15963	reponse	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_answers_5_1_3	15511	6269
15964	OK	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_Score_category_5_1_3	15511	6271
15965	training	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_capacity_building_requirements_5_1_3	15511	6272
15966	comment	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_facilitator_comments_5_1_3	15511	6273
15967	3	fup_section_5/fup_section_5_1/fup_section_5_1_3/fup_score_5_1_3	15511	6274
15968	reins	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_answers_5_1_4	15511	6277
15969	OK	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_Score_category_5_1_4	15511	6279
15970	training	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_capacity_building_requirements_5_1_4	15511	6280
15971	comment	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_facilitator_comments_5_1_4	15511	6281
15972	3	fup_section_5/fup_section_5_1/fup_section_5_1_4/fup_score_5_1_4	15511	6282
15973	response	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_answers_5_1_5	15511	6285
15974	OK	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_Score_category_5_1_5	15511	6287
15975	training	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_capacity_building_requirements_5_1_5	15511	6288
15976	comment	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_facilitator_comments_5_1_5	15511	6289
15977	3	fup_section_5/fup_section_5_1/fup_section_5_1_5/fup_score_5_1_5	15511	6290
15978	13	fup_section_5/fup_section_5_1/total_score	15511	11108
16051	Response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_answers_1_1_1	16001	6945
16052	OK	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_category_1_1_1	16001	10201
16053	Response 1	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_capacity_building_requirements1_1_1_1	16001	6948
16054	Response 2	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_facilitator_comments_1_1_1	16001	6949
16055	3	fup_section_1/fup_section_1_1/fup_section_1_1_1/fup_score_1_1_1	16001	6950
16056	Response 2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_answers_1_1_2	16001	6953
16057	OK	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_category_1_1_2	16001	10202
16058	Response 3	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_capacity_building_requirements_1_1_2	16001	6956
16059	Response 4	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_facilitator_comments_1_1_2	16001	6957
16060	2	fup_section_1/fup_section_1_1/fup_section_1_1_2/fup_score_1_1_2	16001	6958
16061	Response 3	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_answers_1_1_3	16001	6961
16062	OK	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_category_1_1_3	16001	10203
16063	Response 5	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_capacity_building_requirements_1_1_3	16001	6964
16064	Response 6	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_facilitator_comments_1_1_3	16001	6965
16065	2	fup_section_1/fup_section_1_1/fup_section_1_1_3/fup_score_1_1_3	16001	6966
16066	Response 4	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_answers_1_1_4	16001	6969
16067	OK	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_category_1_1_4	16001	10204
16068	Response 7	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_capacity_building_requirements_1_1_4	16001	6972
16069	Response 8	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_facilitator_comments_1_1_4	16001	6973
16070	2	fup_section_1/fup_section_1_1/fup_section_1_1_4/fup_score_1_1_4	16001	6974
16071	Response 5	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_answers_1_1_5	16001	6977
16072	OK	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_category_1_1_5	16001	10205
16073	Response 9	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_capacity_building_requirements_1_1_5	16001	6980
16074	Response 10	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_facilitator_comments_1_1_5	16001	6981
16075	4	fup_section_1/fup_section_1_1/fup_section_1_1_5/fup_score_1_1_5	16001	6982
16076	13	fup_section_1/fup_section_1_1/total_score	16001	10206
16077	Response 6	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_answers_1_2_1	16001	6987
16078	OK	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_category_1_2_1	16001	10207
16079	Response 11	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_capacity_building_requirements_1_2_1	16001	6990
16080	Response 12	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_facilitator_comments_1_2_1	16001	6991
16081	2	fup_section_1/fup_section_1_2/fup_section_1_2_1/fup_score_1_2_1	16001	6992
16082	Response 7	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_answers_1_2_2	16001	6995
16083	OK	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_category_1_2_2	16001	10208
16084	Response 13	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_capacity_building_requirements_1_2_2	16001	6998
16085	Response 14	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_facilitator_comments_1_2_2	16001	6999
16086	4	fup_section_1/fup_section_1_2/fup_section_1_2_2/fup_score_1_2_2	16001	7000
16087	Response 8	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_answers_1_2_3	16001	7003
16088	OK	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_category_1_2_3	16001	10209
16089	Response 15	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_capacity_building_requirements_1_2_3	16001	7006
16090	Response 16	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_facilitator_comments_1_2_3	16001	7007
16091	1	fup_section_1/fup_section_1_2/fup_section_1_2_3/fup_score_1_2_3	16001	7008
16092	Response 9	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_answers_1_2_4	16001	7011
16093	OK	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_category_1_2_4	16001	10210
16094	Response 16	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_capacity_building_requirements_1_2_4	16001	7014
16095	Response 17	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_facilitator_comments_1_2_4	16001	7015
16096	2	fup_section_1/fup_section_1_2/fup_section_1_2_4/fup_score_1_2_4	16001	7016
16097	Response 10	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_answers_1_2_5	16001	7019
16098	OK	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_category_1_2_5	16001	10211
16099	Response 17	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_capacity_building_requirements_1_2_5	16001	7022
16100	Response 18	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_facilitator_comments_1_2_5	16001	7023
16101	3	fup_section_1/fup_section_1_2/fup_section_1_2_5/fup_score_1_2_5	16001	7024
16102	12	fup_section_1/fup_section_1_2/total_score_001	16001	10279
16103	Response 11	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_answers_1_3_1	16001	7029
16104	OK	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_category_1_3_1	16001	10213
16105	Response 18	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_capacity_building_requirements_1_3_1	16001	7032
16106	Response 19	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_facilitator_comments_1_3_1	16001	7033
16107	4	fup_section_1/fup_section_1_3/fup_section_1_3_1/fup_score_1_3_1	16001	7034
16108	Response 13	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_answers_1_3_2	16001	7037
16109	OK	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_category_1_3_2	16001	10214
16110	Response 20	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_capacity_building_requirements_1_3_2	16001	7040
16111	Response 21	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_facilitator_comments_1_3_2	16001	7041
16112	3	fup_section_1/fup_section_1_3/fup_section_1_3_2/fup_score_1_3_2	16001	7042
16113	Response 14	fup_section_1/fup_section_1_3/fup_section_1_3_3/fup_answers_1_3_3	16001	7045
16114	Response 15	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_answers_1_3_4	16001	7053
16115	OK	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_category_1_3_4	16001	10216
16116	Response 17	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_capacity_building_requirements_1_3_4	16001	7056
16117	Response 18	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_facilitator_comments_1_3_4	16001	7057
16118	2	fup_section_1/fup_section_1_3/fup_section_1_3_4/fup_score_1_3_4	16001	7058
16119	Response 16	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_answers_1_3_5	16001	7061
16120	OK	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_category_1_3_5	16001	10217
16121	Response 19	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_capacity_building_requirements_1_3_5	16001	7064
16122	Response 21	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_facilitator_comments_1_3_5	16001	7065
16123	2	fup_section_1/fup_section_1_3/fup_section_1_3_5/fup_score_1_3_5	16001	7066
16124	11	fup_section_1/fup_section_1_3/total_score_002	16001	10280
\.


--
-- Data for Name: survey_to_dos; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.survey_to_dos (id, status, survey_id, institution_id, reply_id, link, locator_id, comment, year) FROM stdin;
15310	pending	1004	11653	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=180&d[_todoId]=15310	180		2024
6202	pending	1007	3951	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=122&d[_todoId]=6202	122		2024
6203	answered	1002	4751	12202	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=123&d[_todoId]=6203	123	for testing purposes	2024
8006	pending	1011	3452	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=127&d[_todoId]=8006	127		2024
8007	pending	1009	3452	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=128&d[_todoId]=8007	128		2024
8008	pending	1007	3452	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=129&d[_todoId]=8008	129		2024
8005	answered	1002	3452	12054	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=126&d[_todoId]=8005	126		2024
15455	answered	1009	15401	15503	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=183&d[_todoId]=15455	183		2024
8351	pending	1011	4751	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=131&d[_todoId]=8351	131		2024
8002	pending	1009	4751	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=124&d[_todoId]=8002	124		2024
6204	pending	1007	4751	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=123&d[_todoId]=6204	123		2024
13501	approved	1002	11652	13551	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=162&d[_todoId]=13501	162		2024
13506	approved	1008	11652	13557	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=164&d[_todoId]=13506	164		2024
13510	approved	1004	11652	13559	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=166&d[_todoId]=13510	166		2024
13507	approved	1007	11652	13560	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=165&d[_todoId]=13507	165		2024
14253	answered	1011	11655	14659	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=168&d[_todoId]=14253	168		2024
14255	answered	1009	11655	14660	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=169&d[_todoId]=14255	169		2024
12152	reAnswered	1002	11654	12512	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=156&d[_todoId]=12152	156		2024
12155	reAnswered	1010	11654	13253	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=157&d[_todoId]=12155	157		2024
14254	answered	1010	11655	14663	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=168&d[_todoId]=14254	168		2024
14266	answered	1006	14501	14669	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=174&d[_todoId]=14266	174		2024
12159	pending	1006	11654	12502	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=159&d[_todoId]=12159	159		2024
15452	approved	1003	15401	15502	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=181&d[_todoId]=15452	181		2024
13201	answered	1001	11651	13251	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT/?&d[_locatorId]=161&d[_todoId]=13201	161	check 2025	2025
14263	answered	1009	14501	14672	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=173&d[_todoId]=14263	173		2024
14265	answered	1007	14501	14673	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=174&d[_todoId]=14265	174		2024
12153	answered	1003	11654	14302	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=156&d[_todoId]=12153	156		2024
12158	answered	1007	11654	14303	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=159&d[_todoId]=12158	159		2024
15303	pending	1011	11653	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=177&d[_todoId]=15303	177		2024
15460	approved	1004	15401	15511	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=185&d[_todoId]=15460	185		2024
14259	answered	1002	14501	14652	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=171&d[_todoId]=14259	171		2024
14262	answered	1010	14501	14653	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=172&d[_todoId]=14262	172		2024
14268	answered	1004	14501	14656	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=175&d[_todoId]=14268	175		2024
14251	answered	1003	11655	14658	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=167&d[_todoId]=14251	167		2024
15306	pending	1008	11653	\N	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=178&d[_todoId]=15306	178		2024
15451	answered	1002	15401	15501	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=181&d[_todoId]=15451	181		2024
15301	answered	1002	11653	15507	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=176&d[_todoId]=15301	176		2024
15459	answered	1005	15401	15510	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=185&d[_todoId]=15459	185		2024
11453	pending	1004	4751	12053	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=138&d[_todoId]=11453	138		2024
13503	answered	1011	11652	13554	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=163&d[_todoId]=13503	163		2024
13508	reAnswered	1006	11652	13561	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=165&d[_todoId]=13508	165		2024
15302	rejected	1003	11653	16001	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=176&d[_todoId]=15302	176		2024
11451	pending	1008	4751	12052	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=137&d[_todoId]=11451	137	no comments	2024
12161	answered	1004	11654	14301	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=160&d[_todoId]=12161	160		2024
15453	answered	1011	15401	15504	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=182&d[_todoId]=15453	182		2024
14260	answered	1003	14501	14651	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=171&d[_todoId]=14260	171		2024
14252	answered	1002	11655	14657	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=167&d[_todoId]=14252	167		2024
14257	answered	1007	11655	14661	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=170&d[_todoId]=14257	170		2024
14256	answered	1008	11655	14664	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=169&d[_todoId]=14256	169		2024
14264	answered	1008	14501	14667	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=173&d[_todoId]=14264	173		2024
8003	answered	1002	4754	8402	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=125&d[_todoId]=8003	125		2024
8004	answered	1003	4754	10801	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=125&d[_todoId]=8004	125		2024
11151	pending	1007	3951	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=133&d[_todoId]=11151	133		2024
11152	pending	1006	3951	\N	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=133&d[_todoId]=11152	133		2024
11154	pending	1004	3951	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=135&d[_todoId]=11154	135		2024
11153	answered	1005	3951	11201	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=135&d[_todoId]=11153	135		2024
13502	approved	1003	11652	13552	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=162&d[_todoId]=13502	162		2024
11452	pending	1010	4751	\N	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=137&d[_todoId]=11452	137		2024
11455	pending	1002	11651	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=140&d[_todoId]=11455	140		2024
11454	pending	1003	11651	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=139&d[_todoId]=11454	139		2024
11456	pending	1003	11657	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=141&d[_todoId]=11456	141		2024
13504	approved	1010	11652	13555	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=163&d[_todoId]=13504	163		2024
12154	rejected	1011	11654	12513	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=157&d[_todoId]=12154	157		2024
12160	rejected	1005	11654	13252	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=160&d[_todoId]=12160	160		2024
15454	rejected	1010	15401	15505	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=182&d[_todoId]=15454	182		2024
15305	pending	1009	11653	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=178&d[_todoId]=15305	178		2024
15307	pending	1007	11653	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=179&d[_todoId]=15307	179		2024
15456	reAnswered	1008	15401	15506	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=183&d[_todoId]=15456	183		2024
15457	answered	1007	15401	15508	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=184&d[_todoId]=15457	184		2024
15458	approved	1006	15401	15509	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=184&d[_todoId]=15458	184		2024
11457	pending	1002	11657	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=142&d[_todoId]=11457	142		2024
11458	pending	1001	11657	\N	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT/?&d[_locatorId]=143&d[_todoId]=11458	143		2024
11459	pending	1001	11651	\N	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT/?&d[_locatorId]=145&d[_todoId]=11459	145		2024
11461	pending	1008	11651	\N	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=147&d[_todoId]=11461	147		2024
10301	pending	1007	3452	10351	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ/?&d[_locatorId]=132&d[_todoId]=10301	132		2024
11701	pending	1004	11657	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=149&d[_todoId]=11701	149		2024
11702	pending	1002	11751	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=140&d[_todoId]=11702	140		2024
11703	pending	1001	11751	\N	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT/?&d[_locatorId]=150&d[_todoId]=11703	150		2024
8009	answered	1005	3452	11803	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=130&d[_todoId]=8009	130		2024
15308	pending	1006	11653	\N	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=179&d[_todoId]=15308	179		2024
11706	pending	1012	3452	\N	https://ee.forsah-stg.dgstg.org/x/QQleEyM6/?&d[_locatorId]=152&d[_todoId]=11706	152		2024
11707	pending	1004	3452	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=152&d[_todoId]=11707	152		2024
11708	pending	1002	3451	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i/?&d[_locatorId]=153&d[_todoId]=11708	153	Test FORSAH-149	2024
6201	pending	1006	4751	11802	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=120&d[_todoId]=6201	120		2024
12151	pending	1005	4751	\N	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=154&d[_todoId]=12151	154		2024
8001	pending	1003	4751	11801	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX/?&d[_locatorId]=124&d[_todoId]=8001	124		2024
15309	pending	1005	11653	\N	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=180&d[_todoId]=15309	180		2024
12156	pending	1009	11654	12503	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=158&d[_todoId]=12156	158		2024
12157	pending	1008	11654	12504	https://ee.forsah-stg.dgstg.org/x/OvGArTnv/?&d[_locatorId]=158&d[_todoId]=12157	158		2024
13509	approved	1005	11652	13558	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=166&d[_todoId]=13509	166		2024
13505	approved	1009	11652	13556	https://ee.forsah-stg.dgstg.org/x/szbNjVUf/?&d[_locatorId]=164&d[_todoId]=13505	164		2024
11460	answered	1010	11651	14304	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=146&d[_todoId]=11460	146		2024
14267	answered	1005	14501	14654	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=175&d[_todoId]=14267	175		2024
14261	answered	1011	14501	14655	https://ee.forsah-stg.dgstg.org/x/R89MfMGG/?&d[_locatorId]=172&d[_todoId]=14261	172		2024
11704	answered	1005	11655	14662	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH/?&d[_locatorId]=151&d[_todoId]=11704	151		2024
14258	answered	1006	11655	14665	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv/?&d[_locatorId]=170&d[_todoId]=14258	170		2024
11705	answered	1004	11655	14666	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU/?&d[_locatorId]=151&d[_todoId]=11705	151		2024
15304	pending	1010	11653	\N	https://ee.forsah-stg.dgstg.org/x/w5hioQAr/?&d[_locatorId]=177&d[_todoId]=15304	177		2024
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
9202	vBW7bsPdztQag74FiHXg4B-edited	2024-05-13	9152
9452	vxWpa5ZN8jspjHMz6hUAaX	2024-05-14	1003
9453	v7smWeq6YMdsPNwFWbeRCE	2024-05-14	1004
9454	v8XqMaTxGvHy5PdyyYoG4v	2024-05-14	1010
9455	veo7C7PSkQ7iv8a9qDaCNn	2024-05-14	1002
9456	vG6r8dM7fpgkqi5gAZEjcx	2024-05-14	1006
9457	vD5RNYqn7VRsz7HUW4tkxU	2024-05-14	1008
9458	vRQs4yX6dBnDvJt77WJC7V	2024-05-14	1009
9459	vyML56sX6QT6E58VLKJHvj	2024-05-14	1011
9460	vEUEBsjyGVtK8Q9HruA3Xg	2024-05-14	1007
9462	vLoyP74sQpiMEhMjytBmjJ	2024-05-14	1001
10101	vJ8CURrZ9DruhkbrqfA7QY	2024-05-14	1005
10151	v4L633qa5jsnzCbzygVoEF	2024-05-15	1008
10152	v3ey7uepv2gR8hE2WnaTfV	2024-05-17	1003
10153	vQ2trkn7oUUFKuahWnwNg3	2024-05-17	1002
10154	vWmjRwZKSM6nNv73YnKGvZ	2024-05-17	1004
10155	vEtgzBrPsndjPR8cPKibEp	2024-05-17	1004
10156	vB7Ec8SuGUaiWP9hh5Bi9K	2024-05-17	1006
10157	vBHQmR68DLezRjw8gtHYzA	2024-05-17	1008
10158	vRf3qz9Nq5PFSrxKcfWcJ8	2024-05-17	1010
10159	vGaPzDZqTEpincibZnLsJo	2024-05-17	1003
10601	v7GLxiqn9N5JzzFDTRtDXP	2024-05-17	1003
10901	vGtqeXgurBGEb4AuksAw8y	2024-05-18	1002
10902	vBEGA2M4h8mJELdrtiRuhs	2024-05-18	1002
10903	v3YdihTdpqbQQrgRqu3BBZ	2024-05-18	1011
10904	vF8V5eeLChgHHHHb9hX7x4	2024-05-18	1009
10905	v4w7wdqy5CGZ7JkCevLNh9	2024-05-18	1011
10906	vRosk6mU9cmMf4wpoH4CeM	2024-05-18	1009
10907	vFUyVzkBSB8haWy5UiBdHD	2024-05-18	1007
10908	vCwpwjfLpCcWS8KksNupHU	2024-05-18	1005
10909	v6k4VDNGLSJiSoNRwtMhyM	2024-05-18	1003
10910	vSwuTMcEFDzSYS6tQgLwaB	2024-05-18	1010
10911	vSePZa2ppR2L4NePUVpnWt	2024-05-18	1008
10912	v6R8z7w23FPFn3UJq5TRgm	2024-05-18	1006
10913	v87MUWEmF7qH4kLsbMaNUD	2024-05-18	1002
10914	v6aiYgs3kQVyvEiMfmpPP3	2024-05-18	1003
10915	vDn63PzGao4keWzaCTr5q8	2024-05-18	1010
10916	vFgwo8HFSA6SxqcJ6QNLwp	2024-05-18	1008
10918	vGiCfscmTGZhf98rcZ8Lo8	2024-05-18	1004
10919	vDNVZLxw8YjW8osbuwtShb	2024-05-18	1010
10922	vRNxhtJoy5c73YEPRmphGN	2024-05-18	1009
10924	vD5mQCW9rgKyzWX42f8cUJ	2024-05-18	1005
11351	vKCK8E6GHns8C5NhXwEqFx	2024-05-21	1001
11352	v32BfUBPBbNzKWBvPhtw4L	2024-05-21	1001
12851	v7KvEVSL25eBfPPaFwk3EW	2024-05-24	1003
12852	vE3FhDYzLrHsJt7yp5Ng56	2024-05-24	1003
12855	vH4T5Ty4EmhCKw7QrDNw4m	2024-05-24	1010
12856	vE8jGtkBLHguY78hjzKqXq	2024-05-24	1010
14601	vCpJBjjRyZ6hJsGiMAyGPT	2024-05-27	1001
14602	vTDq5thLtZDDyxmNVEEq5y	2024-05-27	1001
15353	v5YzGc76tnDbqybAjGY8BV	2024-05-28	1005
15354	vTF4qv3fReZfXZZwTRWXf3	2024-05-28	1010
15355	v5CkTNH5RToDmXAAAdxx9H	2024-05-28	1008
15356	vH2bMv9Zf8rNxsGGviauyN	2024-05-28	1003
15357	v3s3pCNAyzuV5YJ92vW2Nz	2024-05-28	1002
15358	vPpz4EwEw8q8UKiQSuSQg4	2024-05-28	1004
15359	v8gjGEDMYzWNKDJg3DB9j8	2024-05-28	1006
15360	v9nwSsKBBLLtJFfUda5Y6d	2024-05-28	1007
15361	vHVBaQ9hoAKa4Xbx4RLuqg	2024-05-28	1011
15362	vBW7bsPdztQag74FiHXg4B	2024-05-28	9152
15363	vRXyZgZgecFkJwhASQK2Rf	2024-05-28	4251
9201	vGTMJaFpBFxb3qCykJxnzv-edited-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-13	9151
9451	vBW7bsPdztQag74FiHXg4B-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	9152
9461	vRXyZgZgecFkJwhASQK2Rf-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	4251
9463	v8XrSBptZ5sjWDDpqi8A3S-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1012
9464	vGA4SUT5ery3xiYZqCPMUE-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1013
9465	vPRBVJ4nG6QukHeQoUjHZd-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1014
9466	v9b8kqQPEhYiTGoBLkUdyV-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1015
9467	vTZGX5MWixYoGEstqqGLJY-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1016
9468	vGyXNeYJjK3s4f9HqQecqX-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-14	1017
10917	v8gjGEDMYzWNKDJg3DB9j8-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-18	1006
10920	vHVBaQ9hoAKa4Xbx4RLuqg-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-18	1011
10921	v9nwSsKBBLLtJFfUda5Y6d-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-18	1007
10923	vPpz4EwEw8q8UKiQSuSQg4-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-18	1004
12351	v3s3pCNAyzuV5YJ92vW2Nz-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-23	1002
12853	vH2bMv9Zf8rNxsGGviauyN-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-24	1003
12854	v5CkTNH5RToDmXAAAdxx9H-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-24	1008
12857	vTF4qv3fReZfXZZwTRWXf3-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-24	1010
12858	v5YzGc76tnDbqybAjGY8BV-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-24	1005
13351	v99RihdgURqaAdMsXhuho4-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-24	1009
14603	vMKkoB6jGjmFxNExHUwPks-editedToSyncQuestionsName-editedToSyncQuestionsDesc	2024-05-27	1001
15351	vMKkoB6jGjmFxNExHUwPks	2024-05-28	1001
15352	v99RihdgURqaAdMsXhuho4	2024-05-28	1009
15364	v8XrSBptZ5sjWDDpqi8A3S	2024-05-28	1012
15365	vGA4SUT5ery3xiYZqCPMUE	2024-05-28	1013
15366	vPRBVJ4nG6QukHeQoUjHZd	2024-05-28	1014
15367	v9b8kqQPEhYiTGoBLkUdyV	2024-05-28	1015
15368	vTZGX5MWixYoGEstqqGLJY	2024-05-28	1016
15369	vGyXNeYJjK3s4f9HqQecqX	2024-05-28	1017
\.


--
-- Data for Name: surveys; Type: TABLE DATA; Schema: public; Owner: forsah
--

COPY public.surveys (id, id_code, institution_id, public_link, name, type) FROM stdin;
1012	aR5KY9qGhBH3LFrvoBThTZ	\N	https://ee.forsah-stg.dgstg.org/x/QQleEyM6	Baseline Data Checklist	\N
1013	aL3FKEVFyn7GFWivjXftNg	\N	https://ee.forsah-stg.dgstg.org/x/9vYxdWgl	TVCAT	\N
1014	aKov9anKEqp5bBktK32gBX	\N	https://ee.forsah-stg.dgstg.org/x/2PV8EMUc	TVCAT - all sections	\N
1015	aPBQueJrVLeu3siS7T8W4j	\N	https://ee.forsah-stg.dgstg.org/x/Ow2aJeTo	Guidance Form	\N
1016	a3VXx5oe7ouqnJPiryvHjV	\N	https://ee.forsah-stg.dgstg.org/x/gktqErFI	TVCAT - section 1 follow-up	\N
1017	aQ3M8anubMK5nJ5mRQtsGR	\N	\N	\N	\N
4251	aFEKjGWbGe2eQTd6Gw95Zf	\N	https://ee.forsah-stg.dgstg.org/x/kJ9RmfkL	\N	\N
9151	aNgwiqavQCYxbp8C8PirVe	\N	\N	\N	\N
9152	a8rfUAvFNfPTrU4Tb9HQZw	\N	https://ee.forsah-stg.dgstg.org/x/FXonUKWl	TEST |  Section 2 - Data Collection | TEST	data_collection
1002	aB5vKoYH7WdeRzMTrJqNzf	\N	https://ee.forsah-stg.dgstg.org/x/D7DxPb3i	Section 1 - Data Collection	data_collection
1005	aRA2ABVJArY5cbpr3F9nVv	\N	https://ee.forsah-stg.dgstg.org/x/Z9T5tVMH	Section 5 - Data Collection	data_collection
1009	a7PAXgzRuuVvhSg6cvmQXB	\N	https://ee.forsah-stg.dgstg.org/x/szbNjVUf	Section 3 - Data Collection	data_collection
1011	aGfGamCJPMxieiybR9jWNJ	\N	https://ee.forsah-stg.dgstg.org/x/R89MfMGG	Section 2 - Data Collection	data_collection
1007	aF45ycmosBf5waiQtd9E4J	\N	https://ee.forsah-stg.dgstg.org/x/eGtXXgxJ	Section 4 - Data Collection	data_collection
1003	aAdeWjSSzjuRVHwuCsq6AU	\N	https://ee.forsah-stg.dgstg.org/x/zn5HEaIX	Section 1 - Data Analysis and Scoring	data_analysis
1010	aJamNTx8ZzZzqTzez9w46k	\N	https://ee.forsah-stg.dgstg.org/x/w5hioQAr	Section 2 - Data Analysis and Scoring	data_analysis
1008	a9sY7JXDbh3QSDcjiLhAvP	\N	https://ee.forsah-stg.dgstg.org/x/OvGArTnv	Section 3 - Data Analysis and Scoring	data_analysis
1006	a7EGcgJd6XfJMWaNhEvxcz	\N	https://ee.forsah-stg.dgstg.org/x/kHfzvTbv	Section 4 - Data Analysis and Scoring	data_analysis
1004	aHYB3wmeQ777Dnie9VvB8H	\N	https://ee.forsah-stg.dgstg.org/x/wK2DhPzU	Section 5 - Data Analysis and Scoring	data_analysis
1001	aQvntmhzcsbkB59oykQnqw	\N	https://ee.forsah-stg.dgstg.org/x/cg1OgTRT	TEST Survey - Section 1 - Step 1	data_collection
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

SELECT pg_catalog.setval('public.sequence_generator', 16150, true);


--
-- Name: survey_todo_locator_id_seq; Type: SEQUENCE SET; Schema: public; Owner: forsah
--

SELECT pg_catalog.setval('public.survey_todo_locator_id_seq', 186, true);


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

