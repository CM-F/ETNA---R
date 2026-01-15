--
-- PostgreSQL database dump
--

\restrict c6Auhdbq6HH7ufPPiRtUnPa4MAivACcJtkxTpYdJjTi9mY5ACIbDW7s0KlS4Lom

-- Dumped from database version 16.11 (Debian 16.11-1.pgdg13+1)
-- Dumped by pg_dump version 16.11 (Debian 16.11-1.pgdg13+1)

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

ALTER TABLE IF EXISTS ONLY public.reviews DROP CONSTRAINT IF EXISTS reviews_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.reviews DROP CONSTRAINT IF EXISTS reviews_booking_id_fkey;
ALTER TABLE IF EXISTS ONLY public.reviews DROP CONSTRAINT IF EXISTS reviews_author_id_fkey;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.property_images DROP CONSTRAINT IF EXISTS property_images_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.properties DROP CONSTRAINT IF EXISTS properties_host_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_booking_id_fkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_sender_id_fkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_recipient_id_fkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_booking_id_fkey;
ALTER TABLE IF EXISTS ONLY public.host_profiles DROP CONSTRAINT IF EXISTS host_profiles_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.guest_profiles DROP CONSTRAINT IF EXISTS guest_profiles_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.favorites DROP CONSTRAINT IF EXISTS favorites_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.favorites DROP CONSTRAINT IF EXISTS favorites_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.calendar_pricing DROP CONSTRAINT IF EXISTS calendar_pricing_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.bookings DROP CONSTRAINT IF EXISTS bookings_property_id_fkey;
ALTER TABLE IF EXISTS ONLY public.bookings DROP CONSTRAINT IF EXISTS bookings_guest_id_fkey;
ALTER TABLE IF EXISTS ONLY public.admin_profiles DROP CONSTRAINT IF EXISTS admin_profiles_user_id_fkey;
DROP INDEX IF EXISTS public.users_is_guest_is_host_is_admin_idx;
DROP INDEX IF EXISTS public.users_email_key;
DROP INDEX IF EXISTS public.users_email_idx;
DROP INDEX IF EXISTS public.reviews_property_id_idx;
DROP INDEX IF EXISTS public.reviews_booking_id_key;
DROP INDEX IF EXISTS public.reviews_booking_id_idx;
DROP INDEX IF EXISTS public.reviews_author_id_idx;
DROP INDEX IF EXISTS public.refresh_tokens_user_id_idx;
DROP INDEX IF EXISTS public.refresh_tokens_token_key;
DROP INDEX IF EXISTS public.refresh_tokens_token_idx;
DROP INDEX IF EXISTS public.refresh_tokens_expires_at_idx;
DROP INDEX IF EXISTS public.property_images_property_id_is_cover_idx;
DROP INDEX IF EXISTS public.property_images_property_id_idx;
DROP INDEX IF EXISTS public.properties_price_per_night_idx;
DROP INDEX IF EXISTS public.properties_is_active_idx;
DROP INDEX IF EXISTS public.properties_host_id_idx;
DROP INDEX IF EXISTS public.properties_city_country_idx;
DROP INDEX IF EXISTS public.payments_booking_id_key;
DROP INDEX IF EXISTS public.payments_booking_id_idx;
DROP INDEX IF EXISTS public.messages_sender_id_recipient_id_created_at_idx;
DROP INDEX IF EXISTS public.messages_sender_id_idx;
DROP INDEX IF EXISTS public.messages_recipient_id_idx;
DROP INDEX IF EXISTS public.messages_booking_id_idx;
DROP INDEX IF EXISTS public.host_profiles_user_id_idx;
DROP INDEX IF EXISTS public.guest_profiles_user_id_idx;
DROP INDEX IF EXISTS public.favorites_user_id_idx;
DROP INDEX IF EXISTS public.favorites_property_id_idx;
DROP INDEX IF EXISTS public.calendar_pricing_start_date_end_date_idx;
DROP INDEX IF EXISTS public.calendar_pricing_property_id_idx;
DROP INDEX IF EXISTS public.bookings_status_idx;
DROP INDEX IF EXISTS public.bookings_property_id_idx;
DROP INDEX IF EXISTS public.bookings_guest_id_idx;
DROP INDEX IF EXISTS public.bookings_check_in_date_check_out_date_idx;
DROP INDEX IF EXISTS public.admin_profiles_user_id_idx;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.reviews DROP CONSTRAINT IF EXISTS reviews_pkey;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.property_images DROP CONSTRAINT IF EXISTS property_images_pkey;
ALTER TABLE IF EXISTS ONLY public.properties DROP CONSTRAINT IF EXISTS properties_pkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_pkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_pkey;
ALTER TABLE IF EXISTS ONLY public.host_profiles DROP CONSTRAINT IF EXISTS host_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.guest_profiles DROP CONSTRAINT IF EXISTS guest_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.favorites DROP CONSTRAINT IF EXISTS favorites_pkey;
ALTER TABLE IF EXISTS ONLY public.calendar_pricing DROP CONSTRAINT IF EXISTS calendar_pricing_pkey;
ALTER TABLE IF EXISTS ONLY public.bookings DROP CONSTRAINT IF EXISTS bookings_pkey;
ALTER TABLE IF EXISTS ONLY public.admin_profiles DROP CONSTRAINT IF EXISTS admin_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public._prisma_migrations DROP CONSTRAINT IF EXISTS _prisma_migrations_pkey;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.reviews ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.refresh_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.property_images ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.properties ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.payments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.messages ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.calendar_pricing ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.bookings ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP SEQUENCE IF EXISTS public.reviews_id_seq;
DROP TABLE IF EXISTS public.reviews;
DROP SEQUENCE IF EXISTS public.refresh_tokens_id_seq;
DROP TABLE IF EXISTS public.refresh_tokens;
DROP SEQUENCE IF EXISTS public.property_images_id_seq;
DROP TABLE IF EXISTS public.property_images;
DROP SEQUENCE IF EXISTS public.properties_id_seq;
DROP TABLE IF EXISTS public.properties;
DROP SEQUENCE IF EXISTS public.payments_id_seq;
DROP TABLE IF EXISTS public.payments;
DROP SEQUENCE IF EXISTS public.messages_id_seq;
DROP TABLE IF EXISTS public.messages;
DROP TABLE IF EXISTS public.host_profiles;
DROP TABLE IF EXISTS public.guest_profiles;
DROP TABLE IF EXISTS public.favorites;
DROP SEQUENCE IF EXISTS public.calendar_pricing_id_seq;
DROP TABLE IF EXISTS public.calendar_pricing;
DROP SEQUENCE IF EXISTS public.bookings_id_seq;
DROP TABLE IF EXISTS public.bookings;
DROP TABLE IF EXISTS public.admin_profiles;
DROP TABLE IF EXISTS public._prisma_migrations;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: etnair_user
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


ALTER TABLE public._prisma_migrations OWNER TO etnair_user;

--
-- Name: admin_profiles; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.admin_profiles (
    user_id integer NOT NULL,
    admin_level character varying(20) NOT NULL,
    permissions jsonb DEFAULT '{}'::jsonb NOT NULL,
    last_action timestamp(6) with time zone,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.admin_profiles OWNER TO etnair_user;

--
-- Name: bookings; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    property_id integer NOT NULL,
    guest_id integer NOT NULL,
    check_in_date date NOT NULL,
    check_out_date date NOT NULL,
    number_of_guests integer NOT NULL,
    price_per_night numeric(10,2) NOT NULL,
    cleaning_fee numeric(10,2) DEFAULT 0 NOT NULL,
    total_price numeric(10,2) NOT NULL,
    status character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    payment_status character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    payment_method character varying(50),
    cancelled_at timestamp(6) with time zone,
    cancellation_reason text,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


ALTER TABLE public.bookings OWNER TO etnair_user;

--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bookings_id_seq OWNER TO etnair_user;

--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: calendar_pricing; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.calendar_pricing (
    id integer NOT NULL,
    property_id integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    price_override numeric(10,2),
    modifier_factor numeric(3,2),
    is_available boolean DEFAULT true NOT NULL,
    reason character varying(100),
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.calendar_pricing OWNER TO etnair_user;

--
-- Name: calendar_pricing_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.calendar_pricing_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.calendar_pricing_id_seq OWNER TO etnair_user;

--
-- Name: calendar_pricing_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.calendar_pricing_id_seq OWNED BY public.calendar_pricing.id;


--
-- Name: favorites; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.favorites (
    user_id integer NOT NULL,
    property_id integer NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.favorites OWNER TO etnair_user;

--
-- Name: guest_profiles; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.guest_profiles (
    user_id integer NOT NULL,
    preferred_language character varying(10) DEFAULT 'fr'::character varying NOT NULL,
    loyalty_points integer DEFAULT 0 NOT NULL,
    total_bookings integer DEFAULT 0 NOT NULL,
    bio character varying(500),
    date_of_birth date,
    government_id_verified boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.guest_profiles OWNER TO etnair_user;

--
-- Name: host_profiles; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.host_profiles (
    user_id integer NOT NULL,
    is_superhost boolean DEFAULT false NOT NULL,
    response_rate numeric(5,2) DEFAULT 0.00 NOT NULL,
    response_time_hours integer,
    total_listings integer DEFAULT 0 NOT NULL,
    average_rating numeric(3,2),
    tax_id character varying(50),
    bank_account_verified boolean DEFAULT false NOT NULL,
    host_since date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    bio character varying(500),
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.host_profiles OWNER TO etnair_user;

--
-- Name: messages; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.messages (
    id integer NOT NULL,
    sender_id integer NOT NULL,
    recipient_id integer NOT NULL,
    booking_id integer,
    property_id integer,
    content text NOT NULL,
    read_at timestamp(6) with time zone,
    is_automated boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.messages OWNER TO etnair_user;

--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.messages_id_seq OWNER TO etnair_user;

--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: payments; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.payments (
    id integer NOT NULL,
    booking_id integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    currency character(3) DEFAULT 'EUR'::bpchar NOT NULL,
    payment_method character varying(50),
    status character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    stripe_payment_id character varying(255),
    paid_at timestamp(6) with time zone,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.payments OWNER TO etnair_user;

--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_id_seq OWNER TO etnair_user;

--
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- Name: properties; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.properties (
    id integer NOT NULL,
    host_id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text NOT NULL,
    property_type character varying(50) NOT NULL,
    address character varying(255) NOT NULL,
    city character varying(100) NOT NULL,
    country character varying(100) NOT NULL,
    postal_code character varying(20),
    latitude numeric(10,8),
    longitude numeric(11,8),
    max_guests integer NOT NULL,
    bedrooms integer DEFAULT 0 NOT NULL,
    beds integer DEFAULT 0 NOT NULL,
    bathrooms numeric(3,1) DEFAULT 1.0 NOT NULL,
    price_per_night numeric(10,2) NOT NULL,
    cleaning_fee numeric(10,2) DEFAULT 0 NOT NULL,
    currency character(3) DEFAULT 'EUR'::bpchar NOT NULL,
    amenities jsonb DEFAULT '{}'::jsonb NOT NULL,
    house_rules jsonb DEFAULT '{}'::jsonb NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    instant_booking boolean DEFAULT false NOT NULL,
    view_count integer DEFAULT 0 NOT NULL,
    booking_count integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


ALTER TABLE public.properties OWNER TO etnair_user;

--
-- Name: properties_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.properties_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.properties_id_seq OWNER TO etnair_user;

--
-- Name: properties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.properties_id_seq OWNED BY public.properties.id;


--
-- Name: property_images; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.property_images (
    id integer NOT NULL,
    property_id integer NOT NULL,
    image_url character varying(255) NOT NULL,
    minio_key character varying(255),
    is_cover boolean DEFAULT false NOT NULL,
    display_order integer DEFAULT 0 NOT NULL,
    uploaded_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.property_images OWNER TO etnair_user;

--
-- Name: property_images_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.property_images_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.property_images_id_seq OWNER TO etnair_user;

--
-- Name: property_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.property_images_id_seq OWNED BY public.property_images.id;


--
-- Name: refresh_tokens; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.refresh_tokens (
    id integer NOT NULL,
    user_id integer NOT NULL,
    token character varying(500) NOT NULL,
    expires_at timestamp(6) with time zone NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_revoked boolean DEFAULT false NOT NULL,
    ip_address character varying(45),
    user_agent character varying(255)
);


ALTER TABLE public.refresh_tokens OWNER TO etnair_user;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.refresh_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.refresh_tokens_id_seq OWNER TO etnair_user;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.refresh_tokens_id_seq OWNED BY public.refresh_tokens.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.reviews (
    id integer NOT NULL,
    booking_id integer NOT NULL,
    property_id integer NOT NULL,
    author_id integer NOT NULL,
    rating integer NOT NULL,
    comment text,
    cleanliness_rating integer,
    accuracy_rating integer,
    communication_rating integer,
    location_rating integer,
    value_rating integer,
    host_response text,
    host_response_at timestamp(6) with time zone,
    is_public boolean DEFAULT true NOT NULL,
    is_flagged boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.reviews OWNER TO etnair_user;

--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_id_seq OWNER TO etnair_user;

--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: etnair_user
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    profile_picture character varying(255),
    is_guest boolean DEFAULT true NOT NULL,
    is_host boolean DEFAULT false NOT NULL,
    is_admin boolean DEFAULT false NOT NULL,
    email_verified boolean DEFAULT false NOT NULL,
    phone_verified boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    last_login_at timestamp(6) with time zone,
    "phoneNumber" character varying(20)
);


ALTER TABLE public.users OWNER TO etnair_user;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: etnair_user
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO etnair_user;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etnair_user
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: calendar_pricing id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.calendar_pricing ALTER COLUMN id SET DEFAULT nextval('public.calendar_pricing_id_seq'::regclass);


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- Name: properties id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.properties ALTER COLUMN id SET DEFAULT nextval('public.properties_id_seq'::regclass);


--
-- Name: property_images id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.property_images ALTER COLUMN id SET DEFAULT nextval('public.property_images_id_seq'::regclass);


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('public.refresh_tokens_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
abbed6ed-bd43-406a-a421-28d3a476ab54	150a8e66cecc16cfce395a50605447362ab4b41aaf3f643cf6ae859caa272f2b	2025-12-17 11:45:40.781299+00	20251206182936_init	\N	\N	2025-12-17 11:45:40.702147+00	1
96ee25af-eaa9-40b6-8fd3-ee143e8846d3	fc128a0c1ae707c18ee68c986e5b9b2267f19f570f12e709342ceedbe9417d86	2025-12-17 11:50:07.468841+00	20251217115007_rename_phone_to_phone_number	\N	\N	2025-12-17 11:50:07.464842+00	1
128aa5ac-269c-41fb-b007-002892b1e922	6dcfa2886aae92aa2cca08e3ca4ab559af522580f14d42114bc6d6220d64e2fc	2026-01-05 12:35:20.222207+00	20260105123520_add_refresh_tokens	\N	\N	2026-01-05 12:35:20.190083+00	1
\.


--
-- Data for Name: admin_profiles; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.admin_profiles (user_id, admin_level, permissions, last_action, created_at) FROM stdin;
25	super_admin	{"all": true}	\N	2026-01-08 15:36:13.564+00
\.


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.bookings (id, property_id, guest_id, check_in_date, check_out_date, number_of_guests, price_per_night, cleaning_fee, total_price, status, payment_status, payment_method, cancelled_at, cancellation_reason, created_at, updated_at) FROM stdin;
27	53	25	2026-01-18	2026-01-23	6	288.39	62.63	1504.58	confirmed	pending	\N	\N	\N	2026-01-08 15:36:13.818+00	2026-01-08 15:36:13.818+00
28	49	31	2026-01-20	2026-01-26	2	61.85	58.77	429.87	cancelled	paid	paypal	\N	\N	2026-01-08 15:36:13.823+00	2026-01-08 15:36:13.823+00
29	57	27	2026-06-22	2026-06-26	2	65.34	70.48	331.84	cancelled	paid	paypal	\N	\N	2026-01-08 15:36:13.827+00	2026-01-08 15:36:13.827+00
30	59	34	2026-04-17	2026-04-24	4	119.05	31.33	864.68	pending	pending	\N	\N	\N	2026-01-08 15:36:13.83+00	2026-01-08 15:36:13.83+00
31	59	27	2026-05-22	2026-05-27	3	119.05	31.33	626.58	confirmed	pending	paypal	\N	\N	2026-01-08 15:36:13.833+00	2026-01-08 15:36:13.833+00
32	48	28	2026-03-09	2026-03-12	7	120.56	22.02	383.70	cancelled	pending	\N	\N	\N	2026-01-08 15:36:13.836+00	2026-01-08 15:36:13.836+00
33	61	25	2026-06-08	2026-06-14	2	102.65	74.97	690.87	completed	pending	paypal	\N	\N	2026-01-08 15:36:13.84+00	2026-01-08 15:36:13.84+00
34	43	33	2026-01-13	2026-01-15	4	125.33	59.27	309.93	cancelled	refunded	\N	\N	\N	2026-01-08 15:36:13.843+00	2026-01-08 15:36:13.843+00
35	58	26	2026-05-17	2026-05-22	1	232.12	21.51	1182.11	completed	refunded	paypal	\N	\N	2026-01-08 15:36:13.845+00	2026-01-08 15:36:13.845+00
36	60	34	2026-02-21	2026-02-26	3	130.10	68.52	719.02	pending	pending	\N	\N	\N	2026-01-08 15:36:13.848+00	2026-01-08 15:36:13.848+00
37	60	34	2026-04-25	2026-05-01	3	130.10	68.52	849.12	completed	refunded	paypal	\N	\N	2026-01-08 15:36:13.851+00	2026-01-08 15:36:13.851+00
\.


--
-- Data for Name: calendar_pricing; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.calendar_pricing (id, property_id, start_date, end_date, price_override, modifier_factor, is_available, reason, created_at) FROM stdin;
\.


--
-- Data for Name: favorites; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.favorites (user_id, property_id, created_at) FROM stdin;
25	52	2026-01-08 15:36:13.865+00
25	47	2026-01-08 15:36:13.869+00
25	44	2026-01-08 15:36:13.871+00
25	50	2026-01-08 15:36:13.874+00
26	51	2026-01-08 15:36:13.876+00
26	50	2026-01-08 15:36:13.878+00
26	47	2026-01-08 15:36:13.88+00
26	62	2026-01-08 15:36:13.881+00
27	50	2026-01-08 15:36:13.883+00
27	48	2026-01-08 15:36:13.886+00
27	51	2026-01-08 15:36:13.888+00
28	45	2026-01-08 15:36:13.89+00
28	53	2026-01-08 15:36:13.892+00
28	61	2026-01-08 15:36:13.894+00
28	52	2026-01-08 15:36:13.896+00
28	47	2026-01-08 15:36:13.898+00
29	62	2026-01-08 15:36:13.9+00
29	51	2026-01-08 15:36:13.902+00
29	52	2026-01-08 15:36:13.904+00
29	56	2026-01-08 15:36:13.906+00
29	47	2026-01-08 15:36:13.908+00
\.


--
-- Data for Name: guest_profiles; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.guest_profiles (user_id, preferred_language, loyalty_points, total_bookings, bio, date_of_birth, government_id_verified, created_at) FROM stdin;
25	fr	0	0	\N	\N	t	2026-01-08 15:36:13.564+00
26	fr	439	4	Curtus curso commemoro.	1996-01-12	f	2026-01-08 15:36:13.602+00
27	fr	179	6	Umquam sperno cito sursum voveo avarus admoveo coepi condico.	1990-01-15	t	2026-01-08 15:36:13.614+00
28	fr	103	9	Calculus sumo aperio versus audacia vicissitudo.	1972-10-15	t	2026-01-08 15:36:13.622+00
29	fr	346	6	Accedo carmen facilis repellat.	2000-07-10	f	2026-01-08 15:36:13.628+00
30	fr	197	2	Sum velut succedo derideo allatus umbra absorbeo.	1979-10-03	t	2026-01-08 15:36:13.635+00
31	fr	497	16	Caput amplexus beatae contego.	1974-10-24	t	2026-01-08 15:36:13.642+00
32	fr	670	17	Stips cras accedo aveho cohaero tergeo cur beatae.	1966-02-26	f	2026-01-08 15:36:13.65+00
33	fr	577	15	Vita sunt denuncio enim.	1975-10-03	t	2026-01-08 15:36:13.656+00
34	fr	417	3	Pauper communis terreo maxime coaegresco adsum tergiversatio spes vesper aggredior.	1983-05-27	t	2026-01-08 15:36:13.662+00
\.


--
-- Data for Name: host_profiles; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.host_profiles (user_id, is_superhost, response_rate, response_time_hours, total_listings, average_rating, tax_id, bank_account_verified, host_since, bio, created_at) FROM stdin;
26	t	87.01	1	0	4.35	\N	f	2024-04-22	Bestia abeo confido cruentus dolorem spes asper. Tego vigor accusator esse. Blanditiis deprecator delicate coniuratio averto succedo.	2026-01-08 15:36:13.602+00
27	f	88.82	4	0	4.44	\N	f	2025-07-10	Comis adflicto colo hic. Appositus decretum studio iure accusantium tollo cumque tero. Desparatus via quia magni labore.	2026-01-08 15:36:13.614+00
28	t	85.67	9	0	4.42	\N	f	2024-01-21	Venia subvenio coerceo currus. Vigilo bestia tibi canto currus tonsor depopulo umbra crur conservo. Iusto audeo virtus collum auctus.	2026-01-08 15:36:13.622+00
29	f	86.18	5	0	4.93	\N	f	2024-05-06	Vindico celo tergo cenaculum. Tabgo basium cito cunabula correptius clarus tunc laudantium tergum. Tolero veritas vergo audacia.	2026-01-08 15:36:13.628+00
30	f	93.89	9	0	4.34	\N	f	2025-12-25	Amissio tactus tolero conscendo doloremque illum tandem. Alius patruus ver calculus derelinquo caterva adduco. Torrens voluptates sponte.	2026-01-08 15:36:13.635+00
\.


--
-- Data for Name: messages; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.messages (id, sender_id, recipient_id, booking_id, property_id, content, read_at, is_automated, created_at) FROM stdin;
21	27	27	28	49	Venia ocer verbum.	\N	f	2026-01-08 15:36:13.911+00
22	25	30	33	61	Delibero incidunt vinculum.	\N	f	2026-01-08 15:36:13.916+00
23	34	34	37	60	Pecco virtus communis vulariter decerno infit cultellus confero quibusdam terra.	\N	f	2026-01-08 15:36:13.918+00
24	30	25	33	61	Tolero vitae ipsum copia.	2026-01-08 13:22:25.064+00	f	2026-01-08 15:36:13.921+00
25	26	29	35	58	Urbs cometes demum tandem desino quasi.	2026-01-08 01:51:15.689+00	f	2026-01-08 15:36:13.923+00
26	29	26	35	58	Cubicularis speciosus conqueror censura commemoro cattus ascit beatus.	\N	f	2026-01-08 15:36:13.925+00
27	25	25	33	61	Angelus veritatis barba necessitatibus advoco.	2026-01-08 02:22:42.042+00	f	2026-01-08 15:36:13.928+00
28	25	25	33	61	Agnosco articulus carus tracto blanditiis audeo adnuo volaticus bibo.	\N	f	2026-01-08 15:36:13.93+00
29	25	25	33	61	Caecus ipsam capitulus deduco numquam.	\N	f	2026-01-08 15:36:13.933+00
30	30	34	37	60	Incidunt laborum theologus excepturi crudelis tergeo circumvenio adsuesco inflammatio patria.	2026-01-08 04:22:43.517+00	f	2026-01-08 15:36:13.936+00
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.payments (id, booking_id, amount, currency, payment_method, status, stripe_payment_id, paid_at, created_at) FROM stdin;
\.


--
-- Data for Name: properties; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.properties (id, host_id, title, description, property_type, address, city, country, postal_code, latitude, longitude, max_guests, bedrooms, beds, bathrooms, price_per_night, cleaning_fee, currency, amenities, house_rules, is_active, instant_booking, view_count, booking_count, created_at, updated_at) FROM stdin;
43	26	optimistic villa à Nice	Vorago terebro harum. Complectus autem depopulo temptatio commodi colligo capto toties caste. Carbo vulnero ulterius claro.\nSubiungo synagoga thalassinus expedita. Atrocitas culpo demoror supplanto viscus adsidue. Corona urbanus villa.	villa	366 Robel Underpass	Nice	France	79061	45.68227200	1.81508600	4	2	4	1.8	125.33	59.27	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	235	0	2026-01-08 15:36:13.67+00	2026-01-08 15:36:13.67+00
44	26	obedient villa à Toulouse	Auctus voro depereo aedificium summa consuasor ut attollo inventore verto. Calcar ambulo molestias communis conservo acerbitas curis. Confero apud vado solio.\nIste vestrum urbs demonstro aggero. Depono aedificium collum. Compono usitas aspernatur.	loft	678 Herman Extensions	Toulouse	France	41278	49.63440700	3.73432600	3	3	3	2.9	291.33	59.29	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	61	0	2026-01-08 15:36:13.685+00	2026-01-08 15:36:13.685+00
45	26	immaculate villa à Nice	Tunc tabgo aliquid crapula mollitia crepusculum substantia tunc. Thesis aestas arguo cupiditate stella vomito vinco. Curriculum crastinus totam absque ultio tergum cedo.\nCaput repellat utroque cuius adfectus patior tempus culpa cunabula. Delectatio eaque soleo acer adsuesco. Sapiente comis bene quibusdam caelum tabgo defungo adhuc benevolentia comminor.	house	9895 S 5th Street	Nice	France	63718	44.17731300	2.20390600	4	2	6	1.4	181.63	58.79	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	352	0	2026-01-08 15:36:13.694+00	2026-01-08 15:36:13.694+00
46	26	enormous villa à Strasbourg	Cavus decerno vis combibo cerno concedo comparo voluptatum traho creber. Thalassinus vomito cras tepidus valeo paens color commodi conscendo. Utpote tricesimus aureus ulciscor quisquam totidem alo quis acies.\nCondico vel debeo vigor hic aegre iusto antiquus. Vinculum curvo tepesco officia. Curto tertius arguo repudiandae reiciendis admitto cohibeo.	apartment	720 O'Keefe Extension	Strasbourg	France	87179	46.69409300	3.64913400	3	1	6	1.8	80.13	42.63	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	7	0	2026-01-08 15:36:13.701+00	2026-01-08 15:36:13.701+00
47	27	other villa à Bordeaux	Vito talis carmen casus varius esse. Tametsi vereor testimonium audio aperiam comedo sapiente antepono texo defero. Verbum esse curriculum eos aperiam tot.\nAltus commodi stipes temptatio sortitus crustulum appono via conqueror cerno. Ab aveho subvenio cribro conduco cohors abutor subiungo amissio coruscus. Ustulo color verbum terra depromo trepide terra aestus ademptio eius.	villa	3264 Tennyson Road	Bordeaux	France	25370-3764	48.21850200	7.48220200	4	3	4	1.0	72.51	70.52	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	164	0	2026-01-08 15:36:13.709+00	2026-01-08 15:36:13.709+00
48	27	lumbering maison à Paris	Dolorem audentia thalassinus explicabo expedita truculenter aqua totidem. Amplexus bos laborum crinis aegrus inflammatio. Creo accendo nam sonitus decipio depopulo subseco.\nConforto beatae curto incidunt centum subseco aequus. Demitto degero ipsa aperte quod curriculum armarium thesis vestigium defaeco. Bardus carus cuppedia conitor verus expedita angelus damnatio deripio.	house	8626 Balistreri Canyon	Paris	France	05738-3899	45.65013900	4.22698100	7	4	2	2.6	120.56	22.02	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	487	0	2026-01-08 15:36:13.716+00	2026-01-08 15:36:13.716+00
49	27	hard villa à Strasbourg	Tenetur vallum ancilla vestrum tristis. Clarus averto tendo taedium benigne vos. Surgo decretum cerno vulnero.\nAmita ex adsum concedo capillus iusto corrumpo. Perspiciatis desipio capitulus odio templum. Carpo porro thorax ratione coniuratio demitto appositus speculum molestias speciosus.	house	5815 Xavier Light	Strasbourg	France	82637-7316	50.75776100	-1.37951500	7	1	2	1.7	61.85	58.77	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	448	0	2026-01-08 15:36:13.723+00	2026-01-08 15:36:13.723+00
50	27	plain villa à Lyon	Defaeco victoria vesper complectus defaeco. Demoror blandior acervus. Vigilo consuasor desipio eveniet accommodo patrocinor comes caelum.\nAbsconditus adsidue talio adeptio modi temporibus voluptatum. Consuasor adinventitias dolorem sponte agnosco tribuo eaque voluptatem. Cado dolorum bos tametsi.	loft	932 White Rapid	Lyon	France	87276-6751	46.66366100	-2.54143400	7	3	3	2.3	202.34	72.21	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	480	0	2026-01-08 15:36:13.729+00	2026-01-08 15:36:13.729+00
51	28	grim appartement à Nice	Porro non temptatio angulus verecundia suffoco curvo. Templum undique appono cilicium aequus vigilo sumo eos ustulo. Advenio alveus ago magni succurro thalassinus cibo constans corroboro.\nAuctor corporis tepesco varius creo ambulo labore damno. Deleniti cunae caveo acidus totidem degenero benigne. Caelestis vergo eius comparo studio chirographum varietas tardus textilis vetus.	studio	88612 Darwin Gateway	Nice	France	83193	44.58747600	6.45657300	7	4	2	1.1	109.41	34.78	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	58	0	2026-01-08 15:36:13.735+00	2026-01-08 15:36:13.735+00
52	28	meaty villa à Marseille	Cognatus confido acer. Natus umbra verumtamen demo tempore volutabrum caries cupiditas. Volutabrum avarus nisi adnuo.\nAdulatio cultura sonitus villa aggredior ambitus apostolus balbus tamen earum. Capitulus demonstro coniuratio amo alius textus commodo adstringo arma. Aequitas vobis anser natus bos vulariter creator.	apartment	6954 Kyla Green	Marseille	France	27626	42.97264200	0.45714500	2	1	5	2.4	200.09	45.83	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	237	0	2026-01-08 15:36:13.742+00	2026-01-08 15:36:13.742+00
53	28	legal studio à Paris	Trado tribuo contigo. Infit angelus consequuntur ullam torqueo cattus artificiose artificiose volutabrum stabilis. Colligo vigor conscendo exercitationem umerus occaecati cinis.\nCombibo caterva textilis deorsum. Balbus patior cotidie terebro antea suffoco. Praesentium sed spectaculum decretum fugit tertius aurum.	villa	906 Franklin Avenue	Paris	France	87581-3435	43.72657700	5.90635500	6	2	3	2.6	288.39	62.63	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	153	0	2026-01-08 15:36:13.749+00	2026-01-08 15:36:13.749+00
54	28	those appartement à Bordeaux	Denique caecus comptus audacia compello conspergo video turba verus iste. Clam usque culpa solvo cubo coma cernuus apud addo. Casus contego degusto uredo creo.\nVarius adipiscor voro ventus fugit. Tracto tepesco alius adipisci collum velit. Velit adipiscor ascit.	loft	36478 Park Lane	Bordeaux	France	48227	42.47733300	-4.52869800	4	1	3	2.6	230.18	35.03	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	309	0	2026-01-08 15:36:13.756+00	2026-01-08 15:36:13.756+00
55	29	subtle maison à Bordeaux	Textus apud stabilis tepidus. Demonstro claro adflicto inflammatio vorax aestivus tabernus substantia denego. Delectatio possimus ubi temptatio baiulus infit.\nAedificium toties tertius ancilla cupiditate desparatus alienus. Varius utilis denuncio bonus et. Animadverto delectus depromo credo ventosus ex.	villa	296 Rippin Brooks	Bordeaux	France	38720-0970	48.80480200	3.05562500	3	1	1	2.2	178.06	34.54	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	47	0	2026-01-08 15:36:13.762+00	2026-01-08 15:36:13.762+00
56	29	needy appartement à Nice	Via eius decor crustulum carbo. Cubicularis natus tamquam coma uterque degusto argentum canonicus praesentium. Torrens cogito adicio nulla vix acidus magnam officiis tero.\nQuasi vester civis cunabula uterque assumenda tum atque aegrus. Celer desidero tamisium arbitro. Explicabo vinculum combibo deporto textor laudantium.	apartment	67838 Constance Views	Nice	France	49195	43.14129800	1.29057100	6	3	6	2.2	205.02	53.37	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	384	0	2026-01-08 15:36:13.769+00	2026-01-08 15:36:13.769+00
57	29	partial studio à Toulouse	Deinde odit abeo decimus comminor. Vinculum adipisci viscus tergum quidem damno vapulus caelum antepono vulgivagus. Ultra comburo amaritudo vilitas alter acidus ciminatio.\nIure auctor vicissitudo. Vox ascit audentia velum absorbeo adimpleo. Deputo asporto desipio numquam.	villa	6018 Clifton Road	Toulouse	France	56457	42.90517100	4.65563000	6	3	2	2.1	65.34	70.48	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	64	0	2026-01-08 15:36:13.774+00	2026-01-08 15:36:13.774+00
58	29	noxious appartement à Marseille	Vester defleo conqueror acidus varius canis. Adimpleo curtus pauci adeo cupiditate. Colligo accusamus minus repellendus distinctio curo.\nAtrocitas abduco desparatus curriculum ustulo terga aestivus. Speciosus agnitio velut traho villa sumo solium. Tremo sonitus teneo rem amita quas tibi eaque.	apartment	6420 Depot Street	Marseille	France	06413	49.86138100	-1.60252000	4	1	5	1.5	232.12	21.51	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	36	0	2026-01-08 15:36:13.781+00	2026-01-08 15:36:13.781+00
59	30	wild villa à Nantes	Decens aedificium demulceo apparatus supra. Voluptas ad aggero patria sequi ratione. Compello vigor adeptio asper.\nCornu molestiae deinde possimus demo. Venio tamquam arcesso vulnus copia capitulus. Sto cervus optio explicabo cresco sponte corrigo corroboro aro adimpleo.	villa	96077 Bath Street	Nantes	France	87065-3278	47.03476900	6.19233800	4	2	4	2.5	119.05	31.33	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	274	0	2026-01-08 15:36:13.789+00	2026-01-08 15:36:13.789+00
60	30	accurate maison à Bordeaux	Sit cernuus voluntarius canto. Victoria creator caste. Ad atrox solum cornu quia cotidie.\nAveho amita decumbo. Calculus cattus atqui textor veniam damnatio crepusculum. Accusantium curo volup sollicito conduco defessus utrimque decens condico totus.	villa	50597 Modesta Motorway	Bordeaux	France	32221	45.64709500	-1.36475700	5	3	5	2.2	130.10	68.52	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	361	0	2026-01-08 15:36:13.796+00	2026-01-08 15:36:13.796+00
61	30	warped maison à Strasbourg	Pectus annus tollo curto. Deleo coruscus cervus angelus asper suasoria auxilium atavus cresco. Cimentarius cognatus delibero expedita crebro.\nTamdiu dolorem adulatio conitor. Ater terminatio curriculum conturbo vitium. Derideo deputo sto tenuis tepidus carus argumentum.	studio	65911 Aliya Parks	Strasbourg	France	85478-1747	46.31995000	4.97107700	2	1	5	1.7	102.65	74.97	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	88	0	2026-01-08 15:36:13.803+00	2026-01-08 15:36:13.803+00
62	30	monstrous villa à Bordeaux	Temptatio stultus virgo demulceo socius vilis trado solutio demens. Denuncio delectatio sollers sumo tandem. Ustilo conduco decet ait terebro ceno exercitationem coma coerceo consequuntur.\nVere textus alter agnosco sol aperiam calculus. Deficio velociter solus ara tergiversatio beatus summa culpo. Corona vulnero amitto excepturi ara.	studio	71497 Nathanael Well	Bordeaux	France	44592-7057	50.77998900	-0.19773200	8	2	4	1.3	254.59	27.69	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	109	0	2026-01-08 15:36:13.81+00	2026-01-08 15:36:13.81+00
\.


--
-- Data for Name: property_images; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.property_images (id, property_id, image_url, minio_key, is_cover, display_order, uploaded_at) FROM stdin;
121	43	https://loremflickr.com/800/600/house?lock=8632682185490432	\N	t	0	2026-01-08 15:36:13.67+00
122	43	https://loremflickr.com/800/600/room?lock=7701011170852864	\N	f	1	2026-01-08 15:36:13.67+00
123	43	https://loremflickr.com/800/600/kitchen?lock=4337536421855232	\N	f	2	2026-01-08 15:36:13.67+00
124	44	https://loremflickr.com/800/600/house?lock=2624133154209792	\N	t	0	2026-01-08 15:36:13.685+00
125	44	https://loremflickr.com/800/600/room?lock=597588252295168	\N	f	1	2026-01-08 15:36:13.685+00
126	44	https://loremflickr.com/800/600/kitchen?lock=7813008298344448	\N	f	2	2026-01-08 15:36:13.685+00
127	45	https://loremflickr.com/800/600/house?lock=8082371955916800	\N	t	0	2026-01-08 15:36:13.694+00
128	45	https://loremflickr.com/800/600/room?lock=7576883726123008	\N	f	1	2026-01-08 15:36:13.694+00
129	45	https://loremflickr.com/800/600/kitchen?lock=5078542551351296	\N	f	2	2026-01-08 15:36:13.694+00
130	46	https://loremflickr.com/800/600/house?lock=7672771765075968	\N	t	0	2026-01-08 15:36:13.701+00
131	46	https://loremflickr.com/800/600/room?lock=1482943950225408	\N	f	1	2026-01-08 15:36:13.701+00
132	46	https://loremflickr.com/800/600/kitchen?lock=3458521144229888	\N	f	2	2026-01-08 15:36:13.701+00
133	47	https://loremflickr.com/800/600/house?lock=4184826523418624	\N	t	0	2026-01-08 15:36:13.709+00
134	47	https://loremflickr.com/800/600/room?lock=7955544555913216	\N	f	1	2026-01-08 15:36:13.709+00
135	47	https://loremflickr.com/800/600/kitchen?lock=4078561105281024	\N	f	2	2026-01-08 15:36:13.709+00
136	48	https://loremflickr.com/800/600/house?lock=4700493123158016	\N	t	0	2026-01-08 15:36:13.716+00
137	48	https://loremflickr.com/800/600/room?lock=2744021462024192	\N	f	1	2026-01-08 15:36:13.716+00
138	48	https://loremflickr.com/800/600/kitchen?lock=6191047214366720	\N	f	2	2026-01-08 15:36:13.716+00
139	49	https://loremflickr.com/800/600/house?lock=1664002721579008	\N	t	0	2026-01-08 15:36:13.723+00
140	49	https://loremflickr.com/800/600/room?lock=7774213049942016	\N	f	1	2026-01-08 15:36:13.723+00
141	49	https://loremflickr.com/800/600/kitchen?lock=5696127317835776	\N	f	2	2026-01-08 15:36:13.723+00
142	50	https://loremflickr.com/800/600/house?lock=1577511269957632	\N	t	0	2026-01-08 15:36:13.729+00
143	50	https://loremflickr.com/800/600/room?lock=225431095607296	\N	f	1	2026-01-08 15:36:13.729+00
144	50	https://loremflickr.com/800/600/kitchen?lock=8021940899938304	\N	f	2	2026-01-08 15:36:13.729+00
145	51	https://loremflickr.com/800/600/house?lock=1479346562793472	\N	t	0	2026-01-08 15:36:13.735+00
146	51	https://loremflickr.com/800/600/room?lock=7739431391854592	\N	f	1	2026-01-08 15:36:13.735+00
147	51	https://loremflickr.com/800/600/kitchen?lock=5946031606857728	\N	f	2	2026-01-08 15:36:13.735+00
148	52	https://loremflickr.com/800/600/house?lock=8039260422668288	\N	t	0	2026-01-08 15:36:13.742+00
149	52	https://loremflickr.com/800/600/room?lock=2968688330276864	\N	f	1	2026-01-08 15:36:13.742+00
150	52	https://loremflickr.com/800/600/kitchen?lock=550416657940480	\N	f	2	2026-01-08 15:36:13.742+00
151	53	https://loremflickr.com/800/600/house?lock=3415667095109632	\N	t	0	2026-01-08 15:36:13.749+00
152	53	https://loremflickr.com/800/600/room?lock=150785228800000	\N	f	1	2026-01-08 15:36:13.749+00
153	53	https://loremflickr.com/800/600/kitchen?lock=2201507147546624	\N	f	2	2026-01-08 15:36:13.749+00
154	54	https://loremflickr.com/800/600/house?lock=6617980416819200	\N	t	0	2026-01-08 15:36:13.756+00
155	54	https://loremflickr.com/800/600/room?lock=4986503765688320	\N	f	1	2026-01-08 15:36:13.756+00
156	54	https://loremflickr.com/800/600/kitchen?lock=3433027682172928	\N	f	2	2026-01-08 15:36:13.756+00
157	55	https://loremflickr.com/800/600/house?lock=5093875408437248	\N	t	0	2026-01-08 15:36:13.762+00
158	55	https://loremflickr.com/800/600/room?lock=4793820929589248	\N	f	1	2026-01-08 15:36:13.762+00
159	55	https://loremflickr.com/800/600/kitchen?lock=5905677564248064	\N	f	2	2026-01-08 15:36:13.762+00
160	56	https://loremflickr.com/800/600/house?lock=4285041152622592	\N	t	0	2026-01-08 15:36:13.769+00
161	56	https://loremflickr.com/800/600/room?lock=1415788181323776	\N	f	1	2026-01-08 15:36:13.769+00
162	56	https://loremflickr.com/800/600/kitchen?lock=5517961097904128	\N	f	2	2026-01-08 15:36:13.769+00
163	57	https://loremflickr.com/800/600/house?lock=1641591859052544	\N	t	0	2026-01-08 15:36:13.774+00
164	57	https://loremflickr.com/800/600/room?lock=8610867128041472	\N	f	1	2026-01-08 15:36:13.774+00
165	57	https://loremflickr.com/800/600/kitchen?lock=7673989900009472	\N	f	2	2026-01-08 15:36:13.774+00
166	58	https://loremflickr.com/800/600/house?lock=5119938001895424	\N	t	0	2026-01-08 15:36:13.781+00
167	58	https://loremflickr.com/800/600/room?lock=2906409532391424	\N	f	1	2026-01-08 15:36:13.781+00
168	58	https://loremflickr.com/800/600/kitchen?lock=6517869258997760	\N	f	2	2026-01-08 15:36:13.781+00
169	59	https://loremflickr.com/800/600/house?lock=8708040205271040	\N	t	0	2026-01-08 15:36:13.789+00
170	59	https://loremflickr.com/800/600/room?lock=4167631133212672	\N	f	1	2026-01-08 15:36:13.789+00
171	59	https://loremflickr.com/800/600/kitchen?lock=686776396021760	\N	f	2	2026-01-08 15:36:13.789+00
172	60	https://loremflickr.com/800/600/house?lock=2262927887302656	\N	t	0	2026-01-08 15:36:13.796+00
173	60	https://loremflickr.com/800/600/room?lock=7122355486720000	\N	f	1	2026-01-08 15:36:13.796+00
174	60	https://loremflickr.com/800/600/kitchen?lock=2489032426651648	\N	f	2	2026-01-08 15:36:13.796+00
175	61	https://loremflickr.com/800/600/house?lock=4140398444281856	\N	t	0	2026-01-08 15:36:13.803+00
176	61	https://loremflickr.com/800/600/room?lock=3173857426931712	\N	f	1	2026-01-08 15:36:13.803+00
177	61	https://loremflickr.com/800/600/kitchen?lock=6497899489787904	\N	f	2	2026-01-08 15:36:13.803+00
178	62	https://loremflickr.com/800/600/house?lock=3502255286255616	\N	t	0	2026-01-08 15:36:13.81+00
179	62	https://loremflickr.com/800/600/room?lock=6257059196567552	\N	f	1	2026-01-08 15:36:13.81+00
180	62	https://loremflickr.com/800/600/kitchen?lock=8147429272584192	\N	f	2	2026-01-08 15:36:13.81+00
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.refresh_tokens (id, user_id, token, expires_at, created_at, is_revoked, ip_address, user_agent) FROM stdin;
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.reviews (id, booking_id, property_id, author_id, rating, comment, cleanliness_rating, accuracy_rating, communication_rating, location_rating, value_rating, host_response, host_response_at, is_public, is_flagged, created_at) FROM stdin;
7	33	61	25	4	Basium deserunt aperiam. Adipisci calcar summa laudantium benevolentia crur venustas communis speculum. Sequi cogo uterque suffragium aequus.	4	4	5	5	3	\N	\N	t	f	2026-01-08 15:36:13.854+00
8	35	58	26	3	Concido verus molestiae tergum deserunt absorbeo valde defero. Sponte bellicus subito alo suffoco uterque clibanus adsuesco aranea. Carus quos aspernatur accusantium tres victus acquiro terga conservo.	5	4	3	5	4	\N	\N	t	f	2026-01-08 15:36:13.858+00
9	37	60	34	5	Sperno tantum una curis tubineus terminatio tui tabgo suasoria magnam. Utilis subnecto varius tempus cumque sollers uter amor. Comminor voro sint autus viscus cribro arguo tabula expedita conscendo.	3	4	5	4	3	\N	\N	t	f	2026-01-08 15:36:13.861+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.users (id, email, password_hash, first_name, last_name, profile_picture, is_guest, is_host, is_admin, email_verified, phone_verified, created_at, updated_at, last_login_at, "phoneNumber") FROM stdin;
25	admin@etnair.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Admin	ETNAir	\N	t	f	t	t	f	2026-01-08 15:36:13.564+00	2026-01-08 15:36:13.564+00	\N	+33612345678
26	claudie_mckenzie43@yahoo.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Ophelia	Ortiz	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/594.jpg	t	t	f	t	f	2026-01-08 15:36:13.602+00	2026-01-08 15:36:13.602+00	\N	+33680585421
27	yasmin13@gmail.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Laurine	Altenwerth	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1091.jpg	t	t	f	f	f	2026-01-08 15:36:13.614+00	2026-01-08 15:36:13.614+00	\N	+33630383470
28	ashton_cronin-dibbert@hotmail.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Orion	Schneider	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/845.jpg	t	t	f	t	f	2026-01-08 15:36:13.622+00	2026-01-08 15:36:13.622+00	\N	+33645779590
29	aurelia93@yahoo.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Sydnie	Hoppe	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1188.jpg	t	t	f	f	f	2026-01-08 15:36:13.628+00	2026-01-08 15:36:13.628+00	\N	+33698041515
30	alessandro_fahey@yahoo.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Liliana	McGlynn	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/27.jpg	t	t	f	f	f	2026-01-08 15:36:13.635+00	2026-01-08 15:36:13.635+00	\N	+33654680711
31	lila.koepp44@yahoo.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Jackson	Oberbrunner	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/728.jpg	t	f	f	f	f	2026-01-08 15:36:13.642+00	2026-01-08 15:36:13.642+00	\N	+33673448526
32	amanda_wuckert4@yahoo.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Charlie	Stark-Stroman	https://avatars.githubusercontent.com/u/11466820	t	f	f	t	f	2026-01-08 15:36:13.65+00	2026-01-08 15:36:13.65+00	\N	+33662312505
33	carli_mayer74@hotmail.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Richmond	Watsica	https://avatars.githubusercontent.com/u/80807712	t	f	f	t	f	2026-01-08 15:36:13.656+00	2026-01-08 15:36:13.656+00	\N	+33692525454
34	kiley15@gmail.com	$2b$10$jLDdjuCvbPYbTKVqcg590uKUSjir8tcIZG0Kcanr2bW7JchQmWGbm	Constance	Satterfield	https://avatars.githubusercontent.com/u/8153884	t	f	f	t	f	2026-01-08 15:36:13.662+00	2026-01-08 15:36:13.662+00	\N	+33696786066
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.bookings_id_seq', 37, true);


--
-- Name: calendar_pricing_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.calendar_pricing_id_seq', 1, false);


--
-- Name: messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.messages_id_seq', 30, true);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.payments_id_seq', 1, false);


--
-- Name: properties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.properties_id_seq', 62, true);


--
-- Name: property_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.property_images_id_seq', 180, true);


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.refresh_tokens_id_seq', 19, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.reviews_id_seq', 9, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.users_id_seq', 34, true);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: admin_profiles admin_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.admin_profiles
    ADD CONSTRAINT admin_profiles_pkey PRIMARY KEY (user_id);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: calendar_pricing calendar_pricing_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.calendar_pricing
    ADD CONSTRAINT calendar_pricing_pkey PRIMARY KEY (id);


--
-- Name: favorites favorites_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_pkey PRIMARY KEY (user_id, property_id);


--
-- Name: guest_profiles guest_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.guest_profiles
    ADD CONSTRAINT guest_profiles_pkey PRIMARY KEY (user_id);


--
-- Name: host_profiles host_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.host_profiles
    ADD CONSTRAINT host_profiles_pkey PRIMARY KEY (user_id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: properties properties_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_pkey PRIMARY KEY (id);


--
-- Name: property_images property_images_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.property_images
    ADD CONSTRAINT property_images_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: admin_profiles_user_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX admin_profiles_user_id_idx ON public.admin_profiles USING btree (user_id);


--
-- Name: bookings_check_in_date_check_out_date_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX bookings_check_in_date_check_out_date_idx ON public.bookings USING btree (check_in_date, check_out_date);


--
-- Name: bookings_guest_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX bookings_guest_id_idx ON public.bookings USING btree (guest_id);


--
-- Name: bookings_property_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX bookings_property_id_idx ON public.bookings USING btree (property_id);


--
-- Name: bookings_status_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX bookings_status_idx ON public.bookings USING btree (status);


--
-- Name: calendar_pricing_property_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX calendar_pricing_property_id_idx ON public.calendar_pricing USING btree (property_id);


--
-- Name: calendar_pricing_start_date_end_date_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX calendar_pricing_start_date_end_date_idx ON public.calendar_pricing USING btree (start_date, end_date);


--
-- Name: favorites_property_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX favorites_property_id_idx ON public.favorites USING btree (property_id);


--
-- Name: favorites_user_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX favorites_user_id_idx ON public.favorites USING btree (user_id);


--
-- Name: guest_profiles_user_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX guest_profiles_user_id_idx ON public.guest_profiles USING btree (user_id);


--
-- Name: host_profiles_user_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX host_profiles_user_id_idx ON public.host_profiles USING btree (user_id);


--
-- Name: messages_booking_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX messages_booking_id_idx ON public.messages USING btree (booking_id);


--
-- Name: messages_recipient_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX messages_recipient_id_idx ON public.messages USING btree (recipient_id);


--
-- Name: messages_sender_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX messages_sender_id_idx ON public.messages USING btree (sender_id);


--
-- Name: messages_sender_id_recipient_id_created_at_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX messages_sender_id_recipient_id_created_at_idx ON public.messages USING btree (sender_id, recipient_id, created_at);


--
-- Name: payments_booking_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX payments_booking_id_idx ON public.payments USING btree (booking_id);


--
-- Name: payments_booking_id_key; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE UNIQUE INDEX payments_booking_id_key ON public.payments USING btree (booking_id);


--
-- Name: properties_city_country_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX properties_city_country_idx ON public.properties USING btree (city, country);


--
-- Name: properties_host_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX properties_host_id_idx ON public.properties USING btree (host_id);


--
-- Name: properties_is_active_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX properties_is_active_idx ON public.properties USING btree (is_active);


--
-- Name: properties_price_per_night_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX properties_price_per_night_idx ON public.properties USING btree (price_per_night);


--
-- Name: property_images_property_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX property_images_property_id_idx ON public.property_images USING btree (property_id);


--
-- Name: property_images_property_id_is_cover_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX property_images_property_id_is_cover_idx ON public.property_images USING btree (property_id, is_cover);


--
-- Name: refresh_tokens_expires_at_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX refresh_tokens_expires_at_idx ON public.refresh_tokens USING btree (expires_at);


--
-- Name: refresh_tokens_token_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX refresh_tokens_token_idx ON public.refresh_tokens USING btree (token);


--
-- Name: refresh_tokens_token_key; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE UNIQUE INDEX refresh_tokens_token_key ON public.refresh_tokens USING btree (token);


--
-- Name: refresh_tokens_user_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX refresh_tokens_user_id_idx ON public.refresh_tokens USING btree (user_id);


--
-- Name: reviews_author_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX reviews_author_id_idx ON public.reviews USING btree (author_id);


--
-- Name: reviews_booking_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX reviews_booking_id_idx ON public.reviews USING btree (booking_id);


--
-- Name: reviews_booking_id_key; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE UNIQUE INDEX reviews_booking_id_key ON public.reviews USING btree (booking_id);


--
-- Name: reviews_property_id_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX reviews_property_id_idx ON public.reviews USING btree (property_id);


--
-- Name: users_email_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX users_email_idx ON public.users USING btree (email);


--
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- Name: users_is_guest_is_host_is_admin_idx; Type: INDEX; Schema: public; Owner: etnair_user
--

CREATE INDEX users_is_guest_is_host_is_admin_idx ON public.users USING btree (is_guest, is_host, is_admin);


--
-- Name: admin_profiles admin_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.admin_profiles
    ADD CONSTRAINT admin_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: bookings bookings_guest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_guest_id_fkey FOREIGN KEY (guest_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: bookings bookings_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: calendar_pricing calendar_pricing_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.calendar_pricing
    ADD CONSTRAINT calendar_pricing_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: favorites favorites_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: favorites favorites_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: guest_profiles guest_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.guest_profiles
    ADD CONSTRAINT guest_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: host_profiles host_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.host_profiles
    ADD CONSTRAINT host_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_recipient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_recipient_id_fkey FOREIGN KEY (recipient_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: messages messages_sender_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_sender_id_fkey FOREIGN KEY (sender_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: payments payments_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: properties properties_host_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_host_id_fkey FOREIGN KEY (host_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: property_images property_images_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.property_images
    ADD CONSTRAINT property_images_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews reviews_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews reviews_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews reviews_property_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: etnair_user
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_property_id_fkey FOREIGN KEY (property_id) REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict c6Auhdbq6HH7ufPPiRtUnPa4MAivACcJtkxTpYdJjTi9mY5ACIbDW7s0KlS4Lom

