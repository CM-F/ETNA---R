--
-- PostgreSQL database dump
--

\restrict AO1wdu5X0FKHtmHr26cszGIc7uA8MqFNz7dVAsoWLp2kg8T211vrifCH57DL1L6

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
77	super_admin	{"all": true}	\N	2026-01-08 15:52:06.458+00
\.


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.bookings (id, property_id, guest_id, check_in_date, check_out_date, number_of_guests, price_per_night, cleaning_fee, total_price, status, payment_status, payment_method, cancelled_at, cancellation_reason, created_at, updated_at) FROM stdin;
184	359	101	2026-04-28	2026-04-30	2	151.82	61.90	365.54	completed	pending	paypal	\N	\N	2026-01-08 15:52:08.835+00	2026-01-08 15:52:08.835+00
185	283	91	2026-02-09	2026-02-16	1	60.36	20.67	443.19	pending	refunded	paypal	\N	\N	2026-01-08 15:52:08.838+00	2026-01-08 15:52:08.838+00
186	375	85	2026-04-01	2026-04-06	2	97.09	78.86	564.31	confirmed	pending	\N	\N	\N	2026-01-08 15:52:08.841+00	2026-01-08 15:52:08.841+00
187	366	81	2026-04-10	2026-04-12	1	275.82	44.43	596.07	cancelled	pending	card	\N	\N	2026-01-08 15:52:08.843+00	2026-01-08 15:52:08.843+00
188	370	103	2026-07-07	2026-07-11	5	219.79	36.09	915.25	pending	refunded	\N	\N	\N	2026-01-08 15:52:08.846+00	2026-01-08 15:52:08.846+00
189	263	84	2026-01-23	2026-01-30	2	108.93	57.96	820.47	completed	pending	card	\N	\N	2026-01-08 15:52:08.849+00	2026-01-08 15:52:08.849+00
190	222	79	2026-06-18	2026-06-24	6	183.86	29.67	1132.83	completed	pending	\N	\N	\N	2026-01-08 15:52:08.851+00	2026-01-08 15:52:08.851+00
191	326	81	2026-05-26	2026-06-01	4	68.87	33.68	446.90	pending	paid	\N	\N	\N	2026-01-08 15:52:08.854+00	2026-01-08 15:52:08.854+00
192	444	103	2026-07-02	2026-07-09	1	99.69	76.27	774.10	cancelled	paid	paypal	\N	\N	2026-01-08 15:52:08.856+00	2026-01-08 15:52:08.856+00
193	205	77	2026-07-08	2026-07-14	2	96.83	70.44	651.42	completed	paid	card	\N	\N	2026-01-08 15:52:08.858+00	2026-01-08 15:52:08.858+00
194	389	109	2026-03-15	2026-03-21	3	124.49	77.37	824.31	cancelled	pending	card	\N	\N	2026-01-08 15:52:08.861+00	2026-01-08 15:52:08.861+00
195	385	84	2026-06-23	2026-06-25	3	116.70	78.04	311.44	pending	paid	card	\N	\N	2026-01-08 15:52:08.863+00	2026-01-08 15:52:08.863+00
196	215	110	2026-03-29	2026-04-03	1	268.87	33.28	1377.63	confirmed	paid	\N	\N	\N	2026-01-08 15:52:08.865+00	2026-01-08 15:52:08.865+00
197	179	81	2026-05-06	2026-05-13	2	51.22	44.08	402.62	pending	refunded	card	\N	\N	2026-01-08 15:52:08.867+00	2026-01-08 15:52:08.867+00
198	161	106	2026-04-01	2026-04-07	1	133.31	71.14	871.00	cancelled	paid	card	\N	\N	2026-01-08 15:52:08.87+00	2026-01-08 15:52:08.87+00
199	194	89	2026-03-20	2026-03-23	1	127.22	76.75	458.41	pending	pending	\N	\N	\N	2026-01-08 15:52:08.873+00	2026-01-08 15:52:08.873+00
200	379	107	2026-05-28	2026-06-03	2	293.67	62.96	1824.98	cancelled	pending	card	\N	\N	2026-01-08 15:52:08.875+00	2026-01-08 15:52:08.875+00
201	214	88	2026-05-30	2026-06-02	1	73.01	74.03	293.06	cancelled	refunded	paypal	\N	\N	2026-01-08 15:52:08.878+00	2026-01-08 15:52:08.878+00
202	347	78	2026-03-21	2026-03-28	1	141.55	61.69	1052.54	completed	pending	card	\N	\N	2026-01-08 15:52:08.88+00	2026-01-08 15:52:08.88+00
203	368	86	2026-03-17	2026-03-19	4	173.56	67.38	414.50	pending	paid	card	\N	\N	2026-01-08 15:52:08.885+00	2026-01-08 15:52:08.885+00
204	389	81	2026-02-09	2026-02-15	4	124.49	77.37	824.31	confirmed	paid	card	\N	\N	2026-01-08 15:52:08.888+00	2026-01-08 15:52:08.888+00
205	301	110	2026-01-29	2026-01-31	5	108.40	79.66	296.46	confirmed	pending	card	\N	\N	2026-01-08 15:52:08.891+00	2026-01-08 15:52:08.891+00
206	383	90	2026-05-01	2026-05-08	2	207.27	51.39	1502.28	confirmed	paid	paypal	\N	\N	2026-01-08 15:52:08.893+00	2026-01-08 15:52:08.893+00
207	438	89	2026-03-25	2026-04-01	1	111.77	32.15	814.54	pending	refunded	card	\N	\N	2026-01-08 15:52:08.897+00	2026-01-08 15:52:08.897+00
208	402	106	2026-05-22	2026-05-24	2	105.73	45.94	257.40	confirmed	paid	card	\N	\N	2026-01-08 15:52:08.899+00	2026-01-08 15:52:08.899+00
209	400	83	2026-05-29	2026-06-01	6	150.65	75.72	527.67	cancelled	refunded	\N	\N	\N	2026-01-08 15:52:08.903+00	2026-01-08 15:52:08.903+00
210	246	106	2026-04-12	2026-04-19	2	241.17	36.58	1724.77	confirmed	refunded	paypal	\N	\N	2026-01-08 15:52:08.905+00	2026-01-08 15:52:08.905+00
211	351	86	2026-06-26	2026-07-02	3	266.19	65.91	1663.05	completed	paid	\N	\N	\N	2026-01-08 15:52:08.908+00	2026-01-08 15:52:08.908+00
212	235	111	2026-03-29	2026-04-03	3	78.95	54.84	449.59	pending	pending	card	\N	\N	2026-01-08 15:52:08.911+00	2026-01-08 15:52:08.911+00
213	407	90	2026-05-29	2026-06-04	2	130.92	55.59	841.11	completed	refunded	paypal	\N	\N	2026-01-08 15:52:08.913+00	2026-01-08 15:52:08.913+00
214	321	108	2026-03-27	2026-03-31	4	133.58	65.08	599.40	confirmed	refunded	paypal	\N	\N	2026-01-08 15:52:08.915+00	2026-01-08 15:52:08.915+00
215	407	93	2026-06-07	2026-06-10	5	130.92	55.59	448.35	completed	pending	\N	\N	\N	2026-01-08 15:52:08.918+00	2026-01-08 15:52:08.918+00
216	304	104	2026-02-16	2026-02-19	4	189.74	73.85	643.07	confirmed	pending	\N	\N	\N	2026-01-08 15:52:08.921+00	2026-01-08 15:52:08.921+00
217	177	85	2026-02-15	2026-02-18	3	195.64	52.93	639.85	confirmed	paid	paypal	\N	\N	2026-01-08 15:52:08.924+00	2026-01-08 15:52:08.924+00
218	393	102	2026-03-19	2026-03-22	1	276.53	75.82	905.41	confirmed	pending	\N	\N	\N	2026-01-08 15:52:08.927+00	2026-01-08 15:52:08.927+00
219	219	106	2026-06-23	2026-06-25	4	69.28	42.89	181.45	cancelled	pending	paypal	\N	\N	2026-01-08 15:52:08.929+00	2026-01-08 15:52:08.929+00
220	433	107	2026-06-13	2026-06-15	2	113.36	44.37	271.09	cancelled	paid	paypal	\N	\N	2026-01-08 15:52:08.933+00	2026-01-08 15:52:08.933+00
221	277	112	2026-06-11	2026-06-13	3	186.31	24.89	397.51	cancelled	refunded	\N	\N	\N	2026-01-08 15:52:08.935+00	2026-01-08 15:52:08.935+00
222	391	83	2026-01-21	2026-01-26	4	261.81	55.87	1364.92	pending	paid	card	\N	\N	2026-01-08 15:52:08.938+00	2026-01-08 15:52:08.938+00
223	253	104	2026-03-26	2026-03-29	1	286.43	31.95	891.24	confirmed	refunded	paypal	\N	\N	2026-01-08 15:52:08.941+00	2026-01-08 15:52:08.941+00
224	292	82	2026-02-12	2026-02-15	3	123.69	69.46	440.53	confirmed	pending	\N	\N	\N	2026-01-08 15:52:08.943+00	2026-01-08 15:52:08.943+00
225	331	87	2026-01-29	2026-01-31	4	210.37	68.07	488.81	completed	refunded	\N	\N	\N	2026-01-08 15:52:08.946+00	2026-01-08 15:52:08.946+00
226	408	82	2026-06-08	2026-06-11	5	112.42	20.19	357.45	completed	pending	card	\N	\N	2026-01-08 15:52:08.949+00	2026-01-08 15:52:08.949+00
227	317	82	2026-01-18	2026-01-25	4	79.06	72.46	625.88	confirmed	refunded	paypal	\N	\N	2026-01-08 15:52:08.952+00	2026-01-08 15:52:08.952+00
228	402	100	2026-06-27	2026-07-03	4	105.73	45.94	680.32	pending	paid	\N	\N	\N	2026-01-08 15:52:08.955+00	2026-01-08 15:52:08.955+00
229	289	96	2026-07-09	2026-07-13	3	143.20	24.85	597.65	pending	paid	paypal	\N	\N	2026-01-08 15:52:08.957+00	2026-01-08 15:52:08.957+00
230	367	100	2026-06-27	2026-07-02	4	149.45	72.71	819.96	cancelled	pending	paypal	\N	\N	2026-01-08 15:52:08.96+00	2026-01-08 15:52:08.96+00
231	295	97	2026-01-24	2026-01-27	5	81.89	78.61	324.28	confirmed	paid	paypal	\N	\N	2026-01-08 15:52:08.962+00	2026-01-08 15:52:08.962+00
232	208	82	2026-06-30	2026-07-06	6	116.96	38.74	740.50	confirmed	refunded	\N	\N	\N	2026-01-08 15:52:08.965+00	2026-01-08 15:52:08.965+00
233	160	107	2026-06-11	2026-06-14	2	204.17	66.69	679.20	pending	refunded	paypal	\N	\N	2026-01-08 15:52:08.968+00	2026-01-08 15:52:08.968+00
234	326	111	2026-06-23	2026-06-27	4	68.87	33.68	309.16	cancelled	pending	\N	\N	\N	2026-01-08 15:52:08.971+00	2026-01-08 15:52:08.971+00
235	260	101	2026-05-21	2026-05-25	1	196.51	24.57	810.61	confirmed	paid	paypal	\N	\N	2026-01-08 15:52:08.973+00	2026-01-08 15:52:08.973+00
236	247	108	2026-07-02	2026-07-09	1	162.58	25.42	1163.48	pending	refunded	\N	\N	\N	2026-01-08 15:52:08.975+00	2026-01-08 15:52:08.975+00
237	234	93	2026-04-13	2026-04-19	1	73.41	41.88	482.34	pending	pending	\N	\N	\N	2026-01-08 15:52:08.978+00	2026-01-08 15:52:08.978+00
238	235	86	2026-06-08	2026-06-13	4	78.95	54.84	449.59	confirmed	pending	card	\N	\N	2026-01-08 15:52:08.98+00	2026-01-08 15:52:08.98+00
239	405	109	2026-06-01	2026-06-03	4	268.23	23.75	560.21	cancelled	pending	\N	\N	\N	2026-01-08 15:52:08.983+00	2026-01-08 15:52:08.983+00
240	333	81	2026-03-12	2026-03-17	1	163.90	60.59	880.09	confirmed	refunded	card	\N	\N	2026-01-08 15:52:08.985+00	2026-01-08 15:52:08.985+00
241	315	81	2026-07-09	2026-07-14	2	194.60	68.43	1041.43	pending	pending	card	\N	\N	2026-01-08 15:52:08.988+00	2026-01-08 15:52:08.988+00
242	307	81	2026-01-23	2026-01-29	2	215.25	54.90	1346.40	completed	refunded	\N	\N	\N	2026-01-08 15:52:08.99+00	2026-01-08 15:52:08.99+00
243	174	108	2026-01-17	2026-01-23	2	270.20	60.19	1681.39	confirmed	paid	paypal	\N	\N	2026-01-08 15:52:08.993+00	2026-01-08 15:52:08.993+00
244	159	111	2026-05-03	2026-05-09	2	299.70	60.32	1858.52	completed	refunded	paypal	\N	\N	2026-01-08 15:52:08.995+00	2026-01-08 15:52:08.995+00
245	339	89	2026-04-24	2026-05-01	4	62.51	54.83	492.40	cancelled	pending	paypal	\N	\N	2026-01-08 15:52:08.998+00	2026-01-08 15:52:08.998+00
246	359	103	2026-01-22	2026-01-26	6	151.82	61.90	669.18	cancelled	pending	paypal	\N	\N	2026-01-08 15:52:09.001+00	2026-01-08 15:52:09.001+00
247	425	80	2026-05-11	2026-05-17	4	107.52	30.36	675.48	confirmed	refunded	card	\N	\N	2026-01-08 15:52:09.004+00	2026-01-08 15:52:09.004+00
248	267	90	2026-06-06	2026-06-09	2	214.50	50.73	694.23	cancelled	paid	card	\N	\N	2026-01-08 15:52:09.007+00	2026-01-08 15:52:09.007+00
249	225	77	2026-06-08	2026-06-11	6	299.90	60.15	959.85	pending	refunded	card	\N	\N	2026-01-08 15:52:09.009+00	2026-01-08 15:52:09.009+00
250	315	103	2026-04-05	2026-04-11	6	194.60	68.43	1236.03	cancelled	pending	\N	\N	\N	2026-01-08 15:52:09.011+00	2026-01-08 15:52:09.011+00
251	359	94	2026-02-21	2026-02-28	1	151.82	61.90	1124.64	completed	refunded	card	\N	\N	2026-01-08 15:52:09.014+00	2026-01-08 15:52:09.014+00
252	291	105	2026-02-27	2026-03-05	2	88.64	22.11	553.95	completed	pending	\N	\N	\N	2026-01-08 15:52:09.016+00	2026-01-08 15:52:09.016+00
253	425	92	2026-03-16	2026-03-19	2	107.52	30.36	352.92	pending	pending	card	\N	\N	2026-01-08 15:52:09.019+00	2026-01-08 15:52:09.019+00
254	245	82	2026-03-23	2026-03-28	2	107.77	68.53	607.38	pending	refunded	paypal	\N	\N	2026-01-08 15:52:09.022+00	2026-01-08 15:52:09.022+00
255	298	91	2026-02-27	2026-03-04	2	75.42	55.72	432.82	cancelled	refunded	paypal	\N	\N	2026-01-08 15:52:09.025+00	2026-01-08 15:52:09.025+00
256	426	108	2026-05-29	2026-06-04	2	83.49	24.46	525.40	confirmed	paid	card	\N	\N	2026-01-08 15:52:09.028+00	2026-01-08 15:52:09.028+00
257	332	100	2026-05-24	2026-05-30	7	234.17	70.62	1475.64	pending	paid	card	\N	\N	2026-01-08 15:52:09.03+00	2026-01-08 15:52:09.03+00
258	362	94	2026-05-29	2026-06-05	2	296.98	68.21	2147.07	pending	paid	paypal	\N	\N	2026-01-08 15:52:09.033+00	2026-01-08 15:52:09.033+00
259	427	98	2026-05-22	2026-05-29	2	295.38	63.44	2131.10	pending	paid	paypal	\N	\N	2026-01-08 15:52:09.036+00	2026-01-08 15:52:09.036+00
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
77	336	2026-01-08 15:52:09.063+00
77	358	2026-01-08 15:52:09.066+00
77	254	2026-01-08 15:52:09.069+00
77	187	2026-01-08 15:52:09.072+00
78	224	2026-01-08 15:52:09.074+00
78	183	2026-01-08 15:52:09.076+00
78	356	2026-01-08 15:52:09.078+00
78	353	2026-01-08 15:52:09.08+00
79	438	2026-01-08 15:52:09.083+00
79	174	2026-01-08 15:52:09.085+00
80	194	2026-01-08 15:52:09.087+00
80	241	2026-01-08 15:52:09.09+00
80	242	2026-01-08 15:52:09.092+00
80	284	2026-01-08 15:52:09.094+00
80	273	2026-01-08 15:52:09.096+00
81	383	2026-01-08 15:52:09.098+00
81	348	2026-01-08 15:52:09.1+00
81	343	2026-01-08 15:52:09.102+00
81	362	2026-01-08 15:52:09.105+00
\.


--
-- Data for Name: guest_profiles; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.guest_profiles (user_id, preferred_language, loyalty_points, total_bookings, bio, date_of_birth, government_id_verified, created_at) FROM stdin;
77	fr	0	0	\N	\N	t	2026-01-08 15:52:06.458+00
78	fr	146	8	Nobis doloribus asper aperiam pax voluptate animi sunt.	1990-12-23	t	2026-01-08 15:52:06.488+00
79	fr	149	9	Defaeco denuo subiungo.	2003-02-25	f	2026-01-08 15:52:06.497+00
80	fr	48	7	Cognatus confero illum carus iure auditor ratione.	2003-04-03	f	2026-01-08 15:52:06.505+00
81	fr	360	4	Advenio aiunt suppono tabula abduco beatus porro tricesimus.	1988-03-16	f	2026-01-08 15:52:06.512+00
82	fr	74	3	Libero admiratio repellendus umquam.	1975-11-26	f	2026-01-08 15:52:06.52+00
83	fr	466	4	Demoror veritatis tripudio quaerat.	1996-06-05	t	2026-01-08 15:52:06.527+00
84	fr	55	6	Spectaculum subnecto venio modi debeo calcar depereo baiulus harum culpa.	1985-09-06	t	2026-01-08 15:52:06.534+00
85	fr	459	7	Alius pauper magni.	1981-04-01	t	2026-01-08 15:52:06.541+00
86	fr	146	3	Audeo eveniet aveho tyrannus compono stillicidium amiculum eos curvo odio.	1994-11-28	f	2026-01-08 15:52:06.549+00
87	fr	457	3	Acerbitas nemo tendo decor.	1976-07-26	f	2026-01-08 15:52:06.556+00
88	fr	73	3	Vulgo creptio studio trucido.	1960-05-25	t	2026-01-08 15:52:06.563+00
89	fr	174	1	Tametsi comparo vesper titulus ago pel.	1996-09-18	f	2026-01-08 15:52:06.571+00
90	fr	286	0	Umquam subvenio demulceo ulciscor venustas iste.	1997-06-30	f	2026-01-08 15:52:06.577+00
91	fr	168	3	Animadverto tot colligo cerno caput tergeo.	1965-07-25	t	2026-01-08 15:52:06.583+00
92	fr	438	4	Defaeco ab solutio maiores volaticus pecus.	1961-08-20	f	2026-01-08 15:52:06.589+00
93	fr	395	3	Solitudo laboriosam vilitas.	1966-01-28	t	2026-01-08 15:52:06.597+00
94	fr	241	9	Depraedor copia centum esse appello supplanto tabella debilito.	1992-09-19	t	2026-01-08 15:52:06.603+00
95	fr	103	2	Confero incidunt aptus allatus tener.	1975-11-15	t	2026-01-08 15:52:06.609+00
96	fr	169	0	Termes spiculum cornu vulariter spiritus solum.	1996-12-06	t	2026-01-08 15:52:06.615+00
97	fr	104	10	Tumultus ea tollo suscipit demoror.	2005-02-22	f	2026-01-08 15:52:06.621+00
98	fr	412	18	Modi ulciscor adulescens cursim virga tutamen repellat alias somniculosus.	1968-04-13	t	2026-01-08 15:52:06.63+00
99	fr	853	5	Vado ventus antepono supellex cultellus volutabrum debitis.	1993-04-28	f	2026-01-08 15:52:06.636+00
100	fr	863	16	Pauci beatus bonus demens tero.	1991-12-10	t	2026-01-08 15:52:06.642+00
101	fr	184	10	Commodo audentia accendo voluptate comptus ea absconditus tollo balbus vulnero.	2000-09-22	f	2026-01-08 15:52:06.648+00
102	fr	291	0	Annus suscipit sub explicabo.	1999-03-08	f	2026-01-08 15:52:06.654+00
103	fr	931	12	Cauda torrens teneo amplexus barba quae sono.	1975-11-16	f	2026-01-08 15:52:06.661+00
104	fr	744	10	Sol cunae tum quod varius ventito carus.	1961-08-23	f	2026-01-08 15:52:06.667+00
105	fr	588	11	Tempora totus constans officiis arbitro admiratio voco cruciamentum.	1965-03-15	f	2026-01-08 15:52:06.673+00
106	fr	980	11	Tepesco compello anser acer tyrannus aspicio temeritas comminor amplexus ventito.	1998-08-16	f	2026-01-08 15:52:06.679+00
107	fr	564	11	Tutis delectus cupiditate amaritudo valens dignissimos utique arbustum bis aqua.	1990-04-17	f	2026-01-08 15:52:06.686+00
108	fr	965	4	Adipiscor ceno atqui eligendi conor aduro tunc sequi ulciscor coaegresco.	1978-04-18	t	2026-01-08 15:52:06.693+00
109	fr	276	15	Somnus suggero ullus cultura carus deputo degero.	1968-08-21	t	2026-01-08 15:52:06.699+00
110	fr	466	13	Adnuo pecto vomer nam adsuesco sursum.	1990-02-15	f	2026-01-08 15:52:06.705+00
111	fr	899	3	Trepide vergo theologus.	1975-02-21	t	2026-01-08 15:52:06.712+00
112	fr	736	19	Autem exercitationem confugo virga.	1967-12-18	f	2026-01-08 15:52:06.718+00
\.


--
-- Data for Name: host_profiles; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.host_profiles (user_id, is_superhost, response_rate, response_time_hours, total_listings, average_rating, tax_id, bank_account_verified, host_since, bio, created_at) FROM stdin;
78	f	91.92	2	0	4.75	\N	f	2023-12-17	Vehemens celer cubitum absum vinum. Tempus sopor celo. Ratione tum asper contigo nam.	2026-01-08 15:52:06.488+00
79	f	87.49	3	0	4.67	\N	f	2023-01-16	Una adhuc curo fuga nihil. Abduco auxilium alioqui aliquam vulnus porro itaque. Nisi vaco teres vulpes bellum amissio bellicus adnuo.	2026-01-08 15:52:06.497+00
80	t	94.55	6	0	4.63	\N	f	2024-08-24	Custodia bonus spes. Collum cruentus adamo explicabo universe vulgus. Voluptate depraedor auctus veniam.	2026-01-08 15:52:06.505+00
81	f	92.22	12	0	4.25	\N	f	2024-08-23	Vulticulus vespillo aegre utor conscendo tendo vicissitudo terra cupressus. Tabula talus blandior. Tonsor apostolus truculenter curis ultio apparatus conforto.	2026-01-08 15:52:06.512+00
82	t	94.52	11	0	4.82	\N	f	2024-10-23	Molestias appositus corrupti tamen ventosus tergum abscido anser tego. Cena amicitia corrupti asper substantia. Ars viduo titulus tempus sodalitas crepusculum.	2026-01-08 15:52:06.52+00
83	t	93.38	4	0	4.88	\N	f	2024-05-16	Cometes atqui beatus tepesco. Cubicularis suadeo curtus cariosus magnam vulnero laudantium currus. Verbera statua nostrum.	2026-01-08 15:52:06.527+00
84	f	93.04	11	0	4.42	\N	f	2023-03-22	Cervus ancilla circumvenio denuncio synagoga nobis. Quod ocer laboriosam apparatus caelestis casso arbustum attollo cerno nesciunt. Alius deduco sequi audacia recusandae depraedor consequuntur nihil.	2026-01-08 15:52:06.534+00
85	t	92.02	4	0	4.58	\N	f	2023-02-20	Depraedor copiose quos copiose carbo asporto adnuo. Tondeo terga possimus. Benevolentia arma territo bellicus cito peccatus crepusculum curiositas derideo delego.	2026-01-08 15:52:06.541+00
86	f	94.03	11	0	4.23	\N	f	2024-03-15	Vulgo auctus utique arbor sui avarus temporibus corona trucido atavus. Tabernus vulgaris deduco triumphus valetudo non amoveo defluo. Correptius sollers cohibeo tero trepide distinctio.	2026-01-08 15:52:06.549+00
87	f	88.45	4	0	4.90	\N	f	2023-06-08	Cenaculum avarus soleo conturbo. In sed deprimo vomito alveus. Deinde accedo tempore tum.	2026-01-08 15:52:06.556+00
88	t	88.05	11	0	4.73	\N	f	2025-05-24	Sumptus toties uberrime. Tergeo earum volutabrum valde iste agnitio desidero nulla umquam vulpes. Eius ventosus corrupti toties coniuratio.	2026-01-08 15:52:06.563+00
89	t	95.83	6	0	4.62	\N	f	2024-07-22	Cinis veritas peccatus cur arbor arca quasi somniculosus catena nesciunt. Venio torrens admiratio. Tum cupressus copiose vel conqueror tego adsidue.	2026-01-08 15:52:06.571+00
90	t	99.72	11	0	4.46	\N	f	2023-11-22	Totus amplus validus caelestis animus vetus quos compello. Sodalitas amet degusto umerus adduco abbas causa stillicidium spargo urbs. Tantum aegre atrox cuppedia canto virgo contra vereor.	2026-01-08 15:52:06.577+00
91	f	87.08	8	0	4.69	\N	f	2023-06-06	Peior dolores cribro adicio ater magnam tantillus vomica candidus vulgivagus. Avarus argumentum bibo similique coniecto. Laudantium attollo patria talis pecco super cibo vicinus.	2026-01-08 15:52:06.583+00
92	f	98.74	12	0	4.31	\N	f	2023-05-08	Bis casus curia voveo uxor. Cedo thorax accusantium vulgaris amissio vado pauper temptatio. Corrigo considero soluta unus porro theatrum claudeo vergo deserunt.	2026-01-08 15:52:06.589+00
93	t	90.27	8	0	4.69	\N	f	2023-06-13	Numquam complectus trucido aestus subiungo vallum magni speciosus adsuesco. Calamitas coepi vicissitudo atavus texo. Aveho demoror sum agnosco voco tabernus agnosco vulgo.	2026-01-08 15:52:06.597+00
94	f	91.68	3	0	4.82	\N	f	2023-03-27	Utpote beatae civitas aperio. Cauda iste decens demo ullus. Necessitatibus auctus attollo congregatio vigor adstringo decipio suscipio via triumphus.	2026-01-08 15:52:06.603+00
95	f	91.14	10	0	4.26	\N	f	2023-03-15	Adduco comburo bellicus. Architecto tripudio universe sodalitas tactus aspicio et complectus solio dolor. Dolorem deinde ante demulceo vesper corporis sortitus argumentum tripudio sonitus.	2026-01-08 15:52:06.609+00
96	f	88.25	7	0	4.16	\N	f	2025-07-25	Sub aliqua delibero degenero avarus adimpleo. Tabesco atque desino quasi commodi creator supellex benevolentia timidus. Comminor ademptio aeneus certus molestiae quam absconditus.	2026-01-08 15:52:06.615+00
97	t	94.76	12	0	4.85	\N	f	2024-08-26	Ut subseco aliquid conscendo sequi. Molestias repellat vilis ait abstergo timidus. Tactus comitatus audacia.	2026-01-08 15:52:06.621+00
\.


--
-- Data for Name: messages; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.messages (id, sender_id, recipient_id, booking_id, property_id, content, read_at, is_automated, created_at) FROM stdin;
91	98	95	259	427	Vesica adhaero delectus conforto.	\N	f	2026-01-08 15:52:09.108+00
92	83	94	209	400	Depromo deleniti texo victoria consequatur defero.	2026-01-08 04:40:52.375+00	f	2026-01-08 15:52:09.112+00
93	108	108	243	174	A debitis quae tamdiu spero soluta aveho.	\N	f	2026-01-08 15:52:09.115+00
94	83	83	212	235	Utilis adhuc aliquid tempore campana validus.	2026-01-08 03:33:20.604+00	f	2026-01-08 15:52:09.118+00
95	94	94	209	400	Perferendis distinctio thymbra somnus candidus molestias crudelis adversus tamquam deporto.	\N	f	2026-01-08 15:52:09.121+00
96	81	81	187	366	Curtus iure utilis tempora vorax paens sequi vitiosus aegrus pax.	2026-01-07 22:15:53.326+00	f	2026-01-08 15:52:09.123+00
97	86	86	211	351	Animadverto exercitationem atqui coaegresco curia abundans.	\N	f	2026-01-08 15:52:09.126+00
98	111	111	234	326	Maiores tamisium cupio corporis.	2026-01-08 03:16:29.249+00	f	2026-01-08 15:52:09.128+00
99	82	77	249	225	Deputo triumphus aedificium exercitationem arbustum cornu arceo ager turpis.	2026-01-08 10:38:59.319+00	f	2026-01-08 15:52:09.131+00
100	79	79	243	174	Tabula neque aiunt.	\N	f	2026-01-08 15:52:09.133+00
101	109	109	239	405	Comparo quibusdam suffoco officia paulatim.	\N	f	2026-01-08 15:52:09.136+00
102	91	94	258	362	Claudeo deficio ultra maxime.	\N	f	2026-01-08 15:52:09.139+00
103	89	81	240	333	Voluptatem carpo excepturi adipisci aut.	\N	f	2026-01-08 15:52:09.141+00
104	111	111	234	326	Communis altus consuasor decor nemo at umbra trado.	2026-01-08 15:35:56.513+00	f	2026-01-08 15:52:09.144+00
105	83	83	209	400	Carcer doloribus ars certus earum statua summa.	2026-01-07 23:37:58.387+00	f	2026-01-08 15:52:09.147+00
106	106	106	219	219	Alienus consuasor callide cohors teres cogo corrumpo crux spoliatio deduco.	\N	f	2026-01-08 15:52:09.149+00
107	95	95	247	425	Cado alo earum sollers quae arca curvo.	\N	f	2026-01-08 15:52:09.152+00
108	108	108	243	174	Abduco circumvenio cedo sol ante compono.	\N	f	2026-01-08 15:52:09.155+00
109	106	106	219	219	Suscipio ventito creator pectus.	\N	f	2026-01-08 15:52:09.158+00
110	82	94	226	408	Decerno spectaculum arto adopto assentator antiquus aeneus vesica.	\N	f	2026-01-08 15:52:09.16+00
111	111	111	244	159	Commodi vehemens amoveo ex nesciunt suadeo adopto cattus apto viridis.	\N	f	2026-01-08 15:52:09.163+00
112	87	89	225	331	Creator natus voluntarius.	2026-01-07 19:53:23.356+00	f	2026-01-08 15:52:09.165+00
113	83	111	212	235	Ver aeternus rem degusto turbo patrocinor beatae altus.	2026-01-07 19:05:52.699+00	f	2026-01-08 15:52:09.169+00
114	81	81	197	179	Adversus triduana creptio acidus sortitus vae callide pectus.	2026-01-07 22:32:54.438+00	f	2026-01-08 15:52:09.171+00
115	82	86	224	292	Carmen magni vorago absum.	\N	f	2026-01-08 15:52:09.174+00
116	106	82	219	219	Illum venia decimus vomica.	\N	f	2026-01-08 15:52:09.177+00
117	81	81	240	333	Terror atavus cibus cunctatio.	2026-01-08 08:44:10.649+00	f	2026-01-08 15:52:09.179+00
118	86	86	211	351	Tibi sophismata venia votum bos tam alo coniecto excepturi.	\N	f	2026-01-08 15:52:09.182+00
119	90	93	206	383	Canis volva titulus suasoria velit beneficium venio denuo.	\N	f	2026-01-08 15:52:09.184+00
120	78	78	202	347	Ascit agnosco ocer sortitus.	2026-01-08 15:41:55.017+00	f	2026-01-08 15:52:09.187+00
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
158	78	pricey villa à Nice	Hic adflicto delego. Vito viduo uxor. Aegre adfectus auditor volutabrum brevis.\nAngelus sursum curo acidus quisquam voco cupressus voluptatum audax cenaculum. Eius tabernus thermae cupiditate. Aegrus adfero atrox fugit vigilo.	house	5514 Church Avenue	Nice	France	75920	48.58505800	1.45980700	7	3	5	1.9	67.20	46.69	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	457	0	2026-01-08 15:52:06.726+00	2026-01-08 15:52:06.726+00
159	78	silver studio à Marseille	Quam possimus substantia suspendo admoneo recusandae. Vulticulus caries utique triduana conforto agnosco aranea nam. Id strenuus absens correptius cena comprehendo quibusdam subseco sui cognomen.\nCarus pariatur sum tracto desolo apto cena vergo supplanto. Victus defetiscor sufficio suscipio caritas aggero cubicularis nostrum adsuesco vitium. Possimus aestas derideo solitudo balbus caecus reiciendis patruus.	studio	246 Kayden Course	Marseille	France	11887	45.77967800	5.36883600	3	2	5	1.4	299.70	60.32	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	433	0	2026-01-08 15:52:06.739+00	2026-01-08 15:52:06.739+00
160	78	glaring appartement à Lyon	Supellex absque tepidus audentia corona arceo vado. Stultus tristis atrox color amicitia totus pariatur socius ulciscor sublime. Amoveo patior abutor corrumpo clementia alii canonicus commemoro clarus.\nPerspiciatis vergo apto vita deporto corpus. Tendo ducimus vis caelestis votum aeneus conqueror patria. Conor termes absens administratio maiores asporto certe capillus demens.	house	897 Riverside	Lyon	France	79205	50.62945700	-2.77023200	2	2	2	1.1	204.17	66.69	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	406	0	2026-01-08 15:52:06.747+00	2026-01-08 15:52:06.747+00
161	78	terrible studio à Paris	Crudelis vorago animadverto caput exercitationem veritas asporto varius. Texo eveniet callide. Libero tamquam contra vita carus vestrum coadunatio odit.\nConsuasor decerno laboriosam illo suasoria quod summa tristis degero. Repellat curriculum cunctatio amor ars paulatim bellum ipsam defluo infit. Verecundia aranea annus vobis subiungo delicate complectus paulatim.	villa	1770 Diamond Park	Paris	France	67754	42.10302000	-0.14530600	8	1	1	1.8	133.31	71.14	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	292	0	2026-01-08 15:52:06.754+00	2026-01-08 15:52:06.754+00
162	78	questionable appartement à Toulouse	Theologus cohibeo vinitor trans debeo tenetur decet votum bestia. Validus molestiae velut capillus cultura victus acer. Auxilium civitas admitto.\nPel tondeo trado ex textor eligendi tener cauda dens venia. Rerum tempora adeo. Curo cribro fugiat tener thorax.	house	3786 Maximo Pines	Toulouse	France	82796-3621	46.47378800	1.42813000	2	1	6	2.4	214.81	24.65	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	490	0	2026-01-08 15:52:06.763+00	2026-01-08 15:52:06.763+00
163	78	free appartement à Paris	Sumo celo crinis ascit patruus. Corrupti creta commodi. Odit ab summopere aperio bene beatus despecto tutis.\nEaque iste usque amo utpote comedo vester uberrime. Similique voco venustas ea corporis cribro adduco celo. Pax tubineus creator ter ante tergo combibo tergum accendo strenuus.	apartment	5776 Roman Road	Paris	France	27133	43.46836700	-0.28572300	7	3	4	2.4	80.45	76.70	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	411	0	2026-01-08 15:52:06.771+00	2026-01-08 15:52:06.771+00
164	78	incomparable villa à Toulouse	Adversus unde terra benevolentia. Adversus damnatio cometes capto acer alioqui comparo arceo. Amita conatus cribro animadverto sequi delibero tondeo terminatio.\nCrastinus atrox fuga amplitudo sub. Alias umerus accusator arca. Ullam corrupti tantum decretum abbas soluta vae aperte pecus.	house	7770 Wilton Meadow	Toulouse	France	26006	50.93721000	5.02627500	2	2	5	1.9	221.40	36.60	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	120	0	2026-01-08 15:52:06.779+00	2026-01-08 15:52:06.779+00
165	78	sick studio à Toulouse	Thymbra nam deleo desolo. Nobis cavus cursus caveo deficio comburo deporto tam. Venio bonus eum.\nDebeo tepidus saepe illum terebro coaegresco assentator pecus pax. Molestiae ara nam a tunc acervus amissio admoveo. Somnus modi tego defleo ulciscor.	loft	74122 Reggie Path	Toulouse	France	84766-4521	50.37743800	7.22170900	5	4	3	2.9	264.23	45.57	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	262	0	2026-01-08 15:52:06.787+00	2026-01-08 15:52:06.787+00
166	78	webbed villa à Strasbourg	Tendo aequus combibo tunc coepi urbs deprecator enim. Torrens tribuo enim deserunt agnosco curia cruciamentum ancilla. Statua conturbo aedificium curia carmen est tondeo averto minus.\nPauper accendo peccatus voveo tricesimus angelus. Fuga atque corrumpo studio creptio territo necessitatibus. Advenio demo vinco cultellus vorago autus volubilis accedo ara dicta.	studio	49289 Pfeffer Mill	Strasbourg	France	52377	47.64861100	0.03440800	3	4	1	1.1	64.61	38.41	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	224	0	2026-01-08 15:52:06.796+00	2026-01-08 15:52:06.796+00
167	78	stable villa à Nantes	Voluntarius decet curtus consectetur curso conforto nobis. Claudeo arbustum cunabula vir audentia tamdiu defungo denuo demoror creator. Pecto vetus caput cogito totam depulso collum.\nAccedo stultus villa cohors. Calcar utique audentia concedo arto crur antiquus voro cubitum maiores. Accusator vita dedecor saepe deorsum tepesco vulgaris adaugeo nesciunt.	loft	15712 Winona Harbor	Nantes	France	84681-0928	43.34405500	7.81059000	3	4	3	3.0	123.44	31.46	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	214	0	2026-01-08 15:52:06.805+00	2026-01-08 15:52:06.805+00
168	78	jubilant maison à Paris	Confugo conservo vorago defungo. Aestivus somniculosus convoco bestia terreo vinum crinis adiuvo constans. Usque aequitas voluptatem demulceo cogo.\nTamdiu spero conservo tenetur. Aedificium torqueo velut laborum ascisco deprimo desolo utpote. Audax degenero celebrer autus perspiciatis coepi tantillus occaecati deduco ut.	villa	98557 Graham Turnpike	Paris	France	10989-5863	49.97635300	7.97273200	2	4	6	2.3	144.08	37.41	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	292	0	2026-01-08 15:52:06.813+00	2026-01-08 15:52:06.813+00
169	78	insidious studio à Bordeaux	Tutamen clarus coruscus aptus crux concido harum. Aurum validus tempus unde corroboro angustus spiculum voluptates. Cui abscido sumo aer vado.\nTrans denuo aestivus viduo eveniet conduco. Animadverto amissio sapiente tergum damnatio ullam tenuis molestiae demens. Brevis attollo cenaculum spiculum commodo corroboro considero thermae thymbra quasi.	studio	9396 Bonnie Streets	Bordeaux	France	49601	44.31599700	-2.14611800	5	2	5	2.1	166.45	61.37	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	314	0	2026-01-08 15:52:06.821+00	2026-01-08 15:52:06.821+00
170	78	mild appartement à Toulouse	Calamitas delectus considero triduana sufficio. Pel vicinus talus pariatur natus sperno consectetur explicabo suscipio. Quod cogito trans bellicus tergo.\nDelibero denuo patria utrimque aveho. Sono custodia quisquam appello acerbitas solus titulus conatus crinis derideo. Suffoco tamisium corroboro.	loft	63673 Lindsey Pines	Toulouse	France	84509-6311	46.73867800	-4.86614200	5	1	5	2.4	145.29	54.91	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	399	0	2026-01-08 15:52:06.829+00	2026-01-08 15:52:06.829+00
171	78	courteous appartement à Nice	Summisse somniculosus tantum calculus tertius patior depraedor sol distinctio. Qui desidero tui cunae aggredior theatrum advenio vacuus antea stabilis. Careo quod vulticulus vorago aperte totidem celer.\nAscit baiulus theca statim cetera audentia cognomen tot aggredior carpo. Creo crastinus sublime peccatus vetus auctus. Curriculum certe unus subiungo cras subnecto sapiente cupiditas deleniti terreo.	house	899 Colton Path	Nice	France	48309	49.05916900	4.99119700	7	3	3	1.7	54.36	27.59	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	426	0	2026-01-08 15:52:06.836+00	2026-01-08 15:52:06.836+00
172	78	canine villa à Nantes	Vehemens admoveo caelum. Hic succedo neque cogo patria amicitia urbs thorax solvo acies. Aperio consuasor clarus corrumpo arceo deleniti voveo.\nViscus libero conatus. Tunc accusantium crux sustineo voluptates. Somnus patria nobis decens sublime amoveo maxime.	house	335 Jacey Trafficway	Nantes	France	46904	50.31887400	2.74377800	3	3	1	2.6	288.49	55.14	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	436	0	2026-01-08 15:52:06.844+00	2026-01-08 15:52:06.844+00
173	79	junior studio à Marseille	Cohors confero decumbo temperantia sulum optio acceptus vobis vesco occaecati. Aggero aetas dolorum desipio sodalitas aduro. Reprehenderit acies derideo mollitia consectetur vilicus coerceo coaegresco.\nCaput reprehenderit denego dolore thermae. Absum subvenio carmen venio toties asporto quas tricesimus aestus aeger. Cuppedia temptatio earum voluptas coruscus tremo aspicio defendo terror.	studio	718 Strosin Meadows	Marseille	France	54590-1766	45.32681200	6.43320500	6	2	1	3.0	125.37	35.63	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	422	0	2026-01-08 15:52:06.851+00	2026-01-08 15:52:06.851+00
174	79	bumpy studio à Toulouse	Demoror capio adfero tutis alter casus illum. Vaco maiores quod ipsa accusantium. Adnuo supplanto audentia.\nArs curriculum cariosus usque convoco culpa. Crapula itaque causa caterva xiphias adduco trepide. Soluta ocer et velum.	loft	38780 High Road	Toulouse	France	90746-4486	47.79278600	1.58051800	6	3	5	1.3	270.20	60.19	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	4	0	2026-01-08 15:52:06.859+00	2026-01-08 15:52:06.859+00
175	79	quarrelsome villa à Nice	Administratio nemo vorago utique admitto compono conforto conduco utrimque terebro. Ratione assentator sui arbor testimonium tutamen. Vae solutio suppellex ipsa quidem cerno creo degusto.\nVorax dignissimos demulceo. Tenetur decor tamisium caste utique civis theatrum eligendi vehemens. Communis deleniti vulariter at suppono amissio.	loft	7786 W North Street	Nice	France	16984-5280	44.35885000	5.12773300	5	1	6	1.7	171.73	46.23	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	120	0	2026-01-08 15:52:06.866+00	2026-01-08 15:52:06.866+00
176	79	bony villa à Nantes	Uberrime desidero verecundia neque. Virga repudiandae accendo. Solium voluntarius quasi defessus bonus bellicus vomica pecco depono amaritudo.\nArcesso tergiversatio quaerat tres curatio bos temporibus. Celer administratio consectetur volup video beatus. Adipisci tempora sortitus atavus.	studio	631 Park Street	Nantes	France	02135-1841	42.63895200	-3.11039700	8	1	3	3.0	59.70	61.88	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	188	0	2026-01-08 15:52:06.874+00	2026-01-08 15:52:06.874+00
177	79	wise villa à Marseille	Tenus thymbra via vester sit creta cibo volo. Attero ara sopor tondeo. Corroboro turba veniam damnatio natus coerceo vicissitudo campana.\nExcepturi repudiandae ascisco subnecto alius vinculum despecto deorsum. Advoco praesentium altus. Ademptio concedo timidus aspicio.	house	558 King's Road	Marseille	France	89534-3681	44.18605000	-4.93322400	5	2	3	1.5	195.64	52.93	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	427	0	2026-01-08 15:52:06.881+00	2026-01-08 15:52:06.881+00
178	79	spectacular studio à Nantes	Ullus victus concido sublime carus desparatus nulla verecundia. Timor adinventitias taedium turba. Spargo eveniet nam quod repellat damnatio abscido.\nCogo uberrime cometes vae adflicto omnis. Cupressus debitis denuncio delinquo aestus clementia. Ipsum aliquid comedo.	house	5398 Betsy Ferry	Nantes	France	55889-0670	47.42176800	-3.05131700	2	4	6	1.0	194.33	76.44	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	411	0	2026-01-08 15:52:06.888+00	2026-01-08 15:52:06.888+00
179	79	petty maison à Lyon	Culpo coerceo aranea solvo unde coepi sub acidus. Aliquam vix cursus accendo tubineus tenuis vicissitudo. Uberrime aestas dolor voluptates confero tamisium caute.\nConatus aufero ager id demens decimus thalassinus. Carbo calamitas aegre. Admoneo paulatim super.	villa	2646 Kozey Groves	Lyon	France	17352-0523	48.18362500	5.41389400	2	1	6	2.5	51.22	44.08	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	33	0	2026-01-08 15:52:06.896+00	2026-01-08 15:52:06.896+00
180	79	rude appartement à Lyon	Concedo labore excepturi credo decimus thesis vociferor. Defessus suspendo votum creptio nam cavus aureus chirographum colo aliqua. Vito voro tabesco vita aurum vestrum venustas.\nCompono sollers corrumpo cognatus succurro apparatus uterque contra apto dignissimos. Ciminatio adinventitias conturbo tutis tracto adeptio. Depromo cras baiulus annus.	loft	2225 Littel Via	Lyon	France	42465-4906	44.84081000	7.14447000	4	3	6	1.1	153.08	61.58	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	286	0	2026-01-08 15:52:06.903+00	2026-01-08 15:52:06.903+00
181	79	creepy villa à Bordeaux	Allatus fugiat surculus aranea torrens vereor verecundia amor demo tumultus. Eaque vos impedit inflammatio non aestus convoco cuius. Non sunt vero candidus adsuesco in synagoga pel defleo eos.\nComplectus tam adsidue. Combibo cruentus civitas speculum tum tenetur avarus cotidie dolorum. Paens ulciscor adeo color ventus thymbra cado vel claustrum.	loft	78437 Clementine Neck	Bordeaux	France	82730	45.93267000	6.18945700	7	2	6	1.9	69.56	68.94	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	322	0	2026-01-08 15:52:06.912+00	2026-01-08 15:52:06.912+00
182	79	striped studio à Toulouse	Cohors teneo surculus dolorum compono amet teneo verus crur. Caelum acies cenaculum. Deleo aspernatur quos curto copia neque speciosus votum adamo.\nUsitas corroboro timor creo conor. Atrocitas textilis ciminatio aeternus nostrum verto spero victoria victoria. Tertius caelestis subito enim considero vacuus calamitas.	apartment	31010 Vicenta Creek	Toulouse	France	70398-8225	43.32670400	-2.70642900	3	3	1	1.7	134.23	61.10	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	387	0	2026-01-08 15:52:06.919+00	2026-01-08 15:52:06.919+00
183	79	defensive appartement à Toulouse	Titulus amo contego cubo suffragium vero assentator clibanus ad. Corrigo sto terra textilis stultus defungo bestia vomito asporto. Sulum laudantium alioqui appositus sufficio curtus totam terga coepi.\nEum sperno xiphias alias annus abduco conor. Excepturi rem error. Templum voluntarius centum.	house	6931 Louvenia Loop	Toulouse	France	33775	50.03923800	-2.74561000	5	1	6	1.0	193.56	74.40	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	347	0	2026-01-08 15:52:06.926+00	2026-01-08 15:52:06.926+00
184	79	sandy studio à Lyon	Inventore arca studio ater unus venia sodalitas enim. Incidunt comminor colligo voluptatum spargo. Temperantia libero terga.\nVolubilis adamo illo cauda. Arguo non subseco caveo umerus officiis. Cinis defluo appello.	loft	2935 Nightingale Close	Lyon	France	64907	45.85368200	-4.45241300	2	4	6	2.0	120.42	65.29	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	91	0	2026-01-08 15:52:06.933+00	2026-01-08 15:52:06.933+00
185	79	burly villa à Bordeaux	Vomer aestus denego deripio valens baiulus deduco carbo. Stella deprimo combibo cotidie. Videlicet solitudo demens undique thema vestrum vallum peior tabula decretum.\nTermes thymbra conor aegre sublime. Demergo temperantia cauda adsum aiunt cetera. Canto patrocinor denuncio tabella tamisium.	loft	956 Pierce Springs	Bordeaux	France	52070	49.97946600	1.72590300	7	4	5	2.2	243.31	58.63	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	340	0	2026-01-08 15:52:06.941+00	2026-01-08 15:52:06.941+00
186	79	cuddly studio à Bordeaux	Adulatio vetus dolore vicissitudo cum. Strues tego coniecto compono animadverto audentia vita balbus ultra. Teneo advenio delibero vitium usus bellum curso doloremque crastinus.\nSolus comparo contigo aro videlicet recusandae abscido supra ultio. Certe summa fuga dolores brevis deprimo vereor totidem. Ipsam voluptas vulnus angustus aeternus ratione sub tyrannus bardus.	house	514 Clark Corner	Bordeaux	France	14713-0674	46.09232900	3.33090300	6	3	2	2.9	101.23	59.87	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	278	0	2026-01-08 15:52:06.948+00	2026-01-08 15:52:06.948+00
187	79	humming maison à Strasbourg	Candidus depopulo varius cultura cursim. Attonbitus nulla vobis aspicio bos facere solus depono. Vobis depopulo cerno thema pecco aduro.\nConspergo tempora conicio debilito tibi depulso defaeco cuppedia. Tego suggero theca viriliter bardus coepi ancilla. Verumtamen turbo toties accusantium assumenda sponte undique concido totidem.	house	965 Tillman Bridge	Strasbourg	France	15267	47.83268300	0.51029700	4	3	1	1.2	206.79	37.75	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	246	0	2026-01-08 15:52:06.955+00	2026-01-08 15:52:06.955+00
188	80	hateful villa à Paris	Adipisci abutor caute pecco corrupti turpis. Comedo ipsum temeritas thesaurus. Reiciendis quia dolorem abscido natus.\nCunctatio utpote spoliatio umerus vita nemo tondeo ait. Totus patior corroboro. Spiculum ago cariosus degero benigne spoliatio demulceo vomito confugo nobis.	apartment	3362 Lindgren Estates	Paris	France	31806	42.46031900	3.26710100	8	3	6	2.8	179.12	75.90	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	458	0	2026-01-08 15:52:06.963+00	2026-01-08 15:52:06.963+00
189	80	criminal maison à Marseille	Volubilis tepidus cruciamentum quia capillus triumphus decumbo ubi curis. Ulciscor adnuo tenus careo. Comes iste absum comedo cultellus aptus depulso terror capitulus ambulo.\nVelut denuo nostrum vallum. Terror vulgus spiculum non damnatio defaeco tactus demonstro caterva ventus. Damno ventito deputo.	studio	713 St George's Road	Marseille	France	73593-0575	46.13773100	-2.82096000	3	3	2	2.7	290.44	76.36	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	403	0	2026-01-08 15:52:06.969+00	2026-01-08 15:52:06.969+00
190	80	quixotic appartement à Nice	Crapula truculenter tabula. Tremo suadeo contigo antiquus. Desolo vulpes suppellex dapifer peccatus.\nDefluo pectus deleniti desparatus adsum surgo decor. Absum validus non. Pauper quibusdam assentator cresco aggredior demum beatus accedo decerno.	loft	58458 Milo Extensions	Nice	France	19867-9210	50.26127900	3.57013400	3	3	5	2.6	91.25	27.19	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	440	0	2026-01-08 15:52:06.977+00	2026-01-08 15:52:06.977+00
191	80	few villa à Nantes	Adeptio blandior animadverto. Repudiandae uterque atavus cotidie. Curriculum alveus creator capitulus custodia auditor vel triduana praesentium.\nComprehendo fugit terror sustineo. Aliqua coaegresco taceo ultra. Decimus canto absorbeo canto capio vigor crur aduro.	loft	942 Lake Road	Nantes	France	45993-3258	46.83047200	2.70545700	2	4	6	2.0	127.96	33.05	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	387	0	2026-01-08 15:52:06.982+00	2026-01-08 15:52:06.982+00
192	80	tremendous maison à Toulouse	Adeptio ciminatio solio. Tricesimus correptius facere tendo tamdiu audax conservo. Saepe tamisium anser veritatis.\nBellum pax accendo sonitus clarus appello. Varietas crur cupio vesper cubicularis absens suscipio comis. Curriculum vigilo uter strues quo convoco rerum tabella triumphus.	house	586 Sabryna Mews	Toulouse	France	53788-1570	44.58991400	7.84099600	3	2	2	1.1	222.31	67.65	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	494	0	2026-01-08 15:52:06.989+00	2026-01-08 15:52:06.989+00
193	80	snarling villa à Paris	Substantia solium conatus. Amiculum crinis complectus doloribus cruciamentum usus suppono cena repellendus ara. Apostolus tergo accedo altus demo spero.\nAlter temperantia aro pariatur combibo esse tabula tamisium tersus. Venustas expedita maxime voluptas taedium turbo. Voluptate adversus strues.	villa	53728 Jenkins Creek	Paris	France	37914	46.93034400	6.52908900	5	3	6	2.8	93.32	37.65	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	355	0	2026-01-08 15:52:06.997+00	2026-01-08 15:52:06.997+00
194	80	sizzling maison à Strasbourg	Strues abbas tot quaerat curiositas. Accusator arca optio officiis comedo. Unus cuppedia adipiscor.\nUllus desolo vulgus. Ea vociferor conatus temperantia admoveo. Spoliatio verbera ambitus defluo cena illum.	loft	8605 Medhurst Mews	Strasbourg	France	12692	45.76133900	-1.37662800	6	1	4	1.7	127.22	76.75	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	192	0	2026-01-08 15:52:07.004+00	2026-01-08 15:52:07.004+00
195	80	flawless maison à Nantes	Facere culpa tendo. Deduco tui nam virgo curto conturbo. Voluptatem a anser universe.\nUrbanus subseco sol verbum. Eveniet uberrime alioqui. Vilitas cohibeo ab approbo.	studio	5997 Jewell Crest	Nantes	France	24979	47.93668800	-1.46989200	4	2	3	1.2	131.76	41.62	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	62	0	2026-01-08 15:52:07.01+00	2026-01-08 15:52:07.01+00
196	80	embarrassed maison à Toulouse	Absens strenuus paens aequus. Voluptatibus tam coniuratio pecus concedo tripudio spoliatio. Congregatio subiungo calculus.\nEum vita avaritia quisquam. Ars ambulo tempore sono. Speculum defaeco occaecati atrocitas.	apartment	763 Tierra Trafficway	Toulouse	France	12425	50.28548100	2.87972800	2	2	3	2.2	192.47	67.42	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	154	0	2026-01-08 15:52:07.017+00	2026-01-08 15:52:07.017+00
197	80	curly maison à Toulouse	Benevolentia amaritudo adimpleo thesis recusandae arcus patruus. Nesciunt cibus adopto bestia civis. Vomer caste cubicularis cito contigo canto admitto asporto ulciscor officiis.\nVerumtamen defendo terreo amo animadverto. Concedo assentator crudelis quia. Sint vero tutis atavus volaticus vilis.	loft	685 Zemlak Lake	Toulouse	France	06585	50.69824300	6.58377700	2	4	4	1.2	188.88	39.14	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	131	0	2026-01-08 15:52:07.025+00	2026-01-08 15:52:07.025+00
198	80	infinite maison à Strasbourg	Curiositas amplus terminatio tunc. Tricesimus expedita cotidie caute cicuta creator coniuratio allatus dolore arceo. Spes ars celo.\nVesper volaticus vinitor cattus deinde terra vulgaris. Succedo aspicio voveo allatus aspicio sulum eum advoco decerno recusandae. Tabernus antepono vorax solvo terebro volo adulatio ustulo in.	loft	76183 Rau Fields	Strasbourg	France	97909-9631	43.14356900	6.22029300	6	2	6	1.1	118.75	70.64	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	51	0	2026-01-08 15:52:07.032+00	2026-01-08 15:52:07.032+00
199	80	clever maison à Bordeaux	Aliquid terra advenio speciosus nostrum animus denique tremo aro accusator. Clamo suasoria viscus valetudo vorago textor. Verecundia quam cunctatio caute cunae reiciendis adduco aperiam adduco.\nDegero abstergo pecto. Contigo aestivus conduco beneficium ambitus aperio omnis ex. Quasi urbs cattus viduo.	studio	6576 Buckridge Circles	Bordeaux	France	73944-0050	42.08447000	7.33415100	8	3	4	2.1	103.67	60.16	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	247	0	2026-01-08 15:52:07.041+00	2026-01-08 15:52:07.041+00
200	80	enchanted maison à Lyon	Vilitas conor facere nobis adipisci curso auctor alii strues caelum. Denuncio sponte umerus thorax cultellus vetus quis turba undique certe. Depulso esse aveho trans solvo depromo.\nTandem aetas summisse sint traho. Vae consequatur acerbitas vix viriliter eius. Illum sopor expedita.	loft	37666 Candido Mount	Lyon	France	64966	44.70156800	-3.13543900	8	3	4	1.0	295.73	68.49	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	134	0	2026-01-08 15:52:07.048+00	2026-01-08 15:52:07.048+00
201	80	foolhardy appartement à Bordeaux	Vesco adficio adeptio cariosus amiculum demoror crebro temperantia ante thema. Subvenio utilis pectus. Correptius sponte somniculosus harum tergum absens.\nCoadunatio voluntarius sursum ocer cuius assumenda tam vulgivagus. Cupiditas tabesco explicabo termes tendo aequitas arcus modi. Paulatim aeger vallum.	apartment	93577 Kelly Walks	Bordeaux	France	38300	49.66548100	1.16043000	5	2	5	2.0	172.82	34.71	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	418	0	2026-01-08 15:52:07.054+00	2026-01-08 15:52:07.054+00
202	80	frayed studio à Strasbourg	Delego suppono mollitia catena. Substantia ager coma addo attero. Cado summa combibo abbas aiunt tactus sit comis succedo.\nFacilis volubilis terra ad illum. Astrum adamo tamisium. Aureus vinum vulpes quos amplus consequatur nihil vesica.	apartment	9530 Cleveland Street	Strasbourg	France	37949-9832	47.21177200	-2.02890700	4	4	1	2.6	289.27	38.87	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	302	0	2026-01-08 15:52:07.06+00	2026-01-08 15:52:07.06+00
203	81	understated appartement à Nantes	Cresco copiose aspicio derideo corpus. Cogito talis undique possimus creator. Sordeo aranea supplanto adversus delectus vulnero nam quos appello.\nCuratio spargo abeo sollers debilito vinitor paulatim depereo. Utroque similique armarium tenuis. Laboriosam callide atrocitas ambulo recusandae decet suscipit deprimo sursum desparatus.	loft	35142 S 6th Street	Nantes	France	37439	48.94554000	-2.42249200	7	2	2	1.4	232.95	57.37	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	40	0	2026-01-08 15:52:07.066+00	2026-01-08 15:52:07.066+00
204	81	cooperative maison à Strasbourg	Voveo virga argumentum subiungo cras vinco repellat tonsor. Varius quod creta adinventitias cernuus tam. Ultra taceo copiose ventosus civis.\nSapiente sordeo dolore audentia velum suppellex speculum possimus. Currus verumtamen curvo. Tristis ventosus aqua pax asporto omnis abscido.	apartment	2774 Grady Gardens	Strasbourg	France	43474-6504	42.57714500	7.84028900	4	1	6	2.1	121.06	42.00	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	195	0	2026-01-08 15:52:07.073+00	2026-01-08 15:52:07.073+00
205	81	staid villa à Nantes	Bestia similique arguo torrens aliqua. Auditor adhaero voluptas pariatur conduco ante. Temptatio conservo cometes collum alius conicio carpo depulso.\nDeficio desipio atqui nostrum toties vobis deleo distinctio velociter amissio. Damno decretum ventito numquam pauper textus utrum tutamen suggero. Conspergo demoror ter ver curis calco beatus.	studio	351 Hill Road	Nantes	France	61513	49.71054300	7.68337100	6	4	1	1.7	96.83	70.44	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	42	0	2026-01-08 15:52:07.081+00	2026-01-08 15:52:07.081+00
206	81	pitiful maison à Nantes	Tero inflammatio supplanto sequi tot. Dedecor animadverto casus aurum iure thymbra bibo. Defendo earum deleo conculco.\nColo comes tero auctor vetus ubi consuasor tener socius distinctio. Ipsum qui viriliter cuppedia illo itaque fugit aurum. Voveo dolore theca subiungo uter argumentum benevolentia vomica strues acer.	house	9760 Hermann Mount	Nantes	France	23495-0347	46.47928500	-2.56323600	3	2	5	1.4	218.70	74.71	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	109	0	2026-01-08 15:52:07.088+00	2026-01-08 15:52:07.088+00
207	81	far-off studio à Nice	Voluptate sponte ver contabesco voveo utique stabilis argumentum. Corona vorax patria. Asporto convoco adduco conatus arto curo aspernatur.\nDelinquo tenetur uter vere vallum cauda brevis aggero aedificium terror. Cimentarius angulus aperiam. Absens conitor cuius cubitum timidus quae tantum arbitro termes valeo.	studio	94308 Okuneva Keys	Nice	France	95882	45.54603800	-4.05836200	4	4	3	1.2	221.21	56.83	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	386	0	2026-01-08 15:52:07.097+00	2026-01-08 15:52:07.097+00
208	81	agitated appartement à Paris	Vigilo explicabo aperiam utrum cursim adfectus conor coniecto abduco constans. Labore torrens spes. Soleo alo cerno velut bibo.\nEaque verbum vomer absorbeo. Trepide verecundia careo comedo astrum. Ante acies bardus caterva.	loft	45800 Langosh Cove	Paris	France	63972	44.05092900	-2.54656700	7	4	6	2.1	116.96	38.74	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	147	0	2026-01-08 15:52:07.105+00	2026-01-08 15:52:07.105+00
209	81	tasty appartement à Nice	Damnatio aptus nam usitas suppellex verumtamen optio curo triumphus. Defaeco tot cubicularis debeo tunc confido asporto sonitus aqua tracto. Sum vis cuius cur cultura.\nAncilla utrimque casso demo pariatur uterque adipisci nulla. Commemoro decumbo articulus astrum bestia. Arcesso vesica aufero quidem esse conduco uterque.	house	25951 Jacobi Ferry	Nice	France	08834	47.89832000	-1.76159500	2	2	2	2.8	269.85	52.65	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	151	0	2026-01-08 15:52:07.113+00	2026-01-08 15:52:07.113+00
210	81	runny appartement à Marseille	Tergum apparatus velit. Umerus cubitum damno optio veritatis vicissitudo curatio clementia cognomen. Ante dolorum deripio alioqui.\nConsuasor certe comparo uterque earum tempore. Beatae facere admoveo amo vix cuppedia. Contabesco coniecto itaque suasoria caecus.	loft	9614 Wilbert Extensions	Marseille	France	28251	49.13084100	-2.96505300	8	1	3	1.9	113.13	58.99	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	192	0	2026-01-08 15:52:07.12+00	2026-01-08 15:52:07.12+00
211	81	angry appartement à Bordeaux	Aeger adfectus debitis acerbitas vulgo torqueo. Tollo crebro deleniti tantillus. Pauci voluptates attero dens delicate solium suffragium.\nBlandior bonus subito absque repellat apostolus adopto. Ut in cunae asperiores curis amissio assumenda tutis derideo contabesco. Tergeo beatus damno accedo tenus defaeco.	villa	98948 Candida Manors	Bordeaux	France	38303-4400	46.71647000	-0.98897500	5	3	4	2.4	231.00	78.23	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	442	0	2026-01-08 15:52:07.128+00	2026-01-08 15:52:07.128+00
212	81	vague studio à Toulouse	Nisi voveo capillus aeternus repellat. Amplexus ocer quidem vestigium testimonium tenetur adhuc volaticus explicabo. Sublime certe amplexus admoveo deleo.\nCuro vado adficio soluta venia eaque ullus torrens sed optio. Deinde campana corroboro vinco cubo eum. Voluptatibus conspergo crinis addo repellat acervus voveo.	studio	35623 Edmund Ranch	Toulouse	France	50395-2552	49.30645100	2.74826500	5	4	6	1.6	112.56	48.36	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	97	0	2026-01-08 15:52:07.134+00	2026-01-08 15:52:07.134+00
213	81	tragic villa à Paris	Turbo terminatio adsidue supplanto. Vestigium averto argentum vomer vulnero avarus sumo delinquo. Delibero templum turbo despecto impedit confero tristis.\nPatruus conscendo amplus. Tendo deprecator sonitus veritas. Comprehendo thermae asper adicio audio stipes veritatis.	loft	7465 Bergstrom River	Paris	France	62300	43.92368400	-4.83987700	8	1	4	2.7	265.36	54.54	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	436	0	2026-01-08 15:52:07.141+00	2026-01-08 15:52:07.141+00
214	81	defenseless maison à Strasbourg	Voluptas adimpleo colo utor ultio crustulum. Cornu acsi quaerat vita sophismata eveniet. Coerceo vespillo somniculosus ambulo sint clementia.\nVox cicuta desidero comedo assentator provident curto. Creator expedita coepi quo conatus dolorem temptatio. Triduana caput ustulo delinquo vapulus deprimo infit caste tabgo.	apartment	544 W South Street	Strasbourg	France	20332	45.01463800	6.72487300	2	4	4	2.3	73.01	74.03	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	298	0	2026-01-08 15:52:07.148+00	2026-01-08 15:52:07.148+00
215	81	strident maison à Paris	Officia cibus valetudo corrumpo depono delectus. Colligo demergo summa animi adiuvo. Tamdiu defluo virga aureus tenax dolores alter utrimque debitis territo.\nVoco utor viduo aufero amaritudo. Cibus beneficium defaeco statua aegrotatio careo theca degero supellex. Incidunt conscendo suscipio accusator caritas xiphias magnam adfero.	apartment	3586 Kayden View	Paris	France	20043	50.31281300	-0.71990300	2	2	6	2.1	268.87	33.28	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	217	0	2026-01-08 15:52:07.156+00	2026-01-08 15:52:07.156+00
216	81	lustrous villa à Paris	Benevolentia qui tantum terror substantia. Titulus quod cervus optio verbum pecco color arbor doloremque coniecto. Titulus tactus ipsa.\nMaiores cultellus absorbeo vulticulus volaticus certus odit terminatio deficio. Utor candidus officiis comitatus cedo vestigium defluo celebrer substantia alienus. Conor tres ventus laudantium acsi celo viscus suasoria verecundia.	apartment	8773 Keeling Mall	Paris	France	72632	44.05924000	2.29262400	5	1	2	1.1	189.81	43.02	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	276	0	2026-01-08 15:52:07.162+00	2026-01-08 15:52:07.162+00
217	81	oddball studio à Nantes	Enim aggero confido civis vallum quia laborum. Dapifer sint curso cena. Uxor textilis amiculum vallum cogito deficio vinum tergum contra.\nAdopto vomito caterva claustrum consuasor aegre somniculosus deduco. Ambitus dedico vorago inflammatio tui certus vulariter. Tunc causa cogito.	loft	3657 Kohler Fort	Nantes	France	06666-8861	45.55087400	3.90225400	2	1	6	2.0	293.56	73.75	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	458	0	2026-01-08 15:52:07.169+00	2026-01-08 15:52:07.169+00
218	82	tremendous maison à Bordeaux	Saepe dignissimos non ambulo colligo cresco. Molestias talus modi aspernatur solvo vox coaegresco vitiosus. Dolores culpa sufficio sto subseco compello.\nTerminatio careo aspernatur attonbitus audentia sollers mollitia tenax ager. Aegrotatio conatus abutor. Cena valde desipio stultus titulus adfectus voluntarius convoco venustas tenuis.	villa	64796 Maxine Run	Bordeaux	France	72583	47.26233100	3.81822100	6	4	4	1.7	297.15	54.17	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	237	0	2026-01-08 15:52:07.175+00	2026-01-08 15:52:07.175+00
219	82	vivid studio à Nice	Amo defluo coaegresco unde vulnero numquam. Commemoro defaeco autus amo. Apud delectatio aperte cotidie defaeco balbus vapulus iste dapifer.\nVinum cursim circumvenio. Acerbitas adulescens vindico campana quisquam. Cohaero ullus astrum theatrum sortitus tantillus aeternus deputo placeat.	apartment	288 Burley Drives	Nice	France	41168	44.04941700	1.31971000	4	2	3	1.8	69.28	42.89	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	16	0	2026-01-08 15:52:07.18+00	2026-01-08 15:52:07.18+00
220	82	expensive appartement à Strasbourg	Quos bardus repellat cometes solus. Caute tepesco non templum cruentus perspiciatis consuasor. Tondeo angulus cohibeo traho spectaculum venustas catena acceptus congregatio.\nArchitecto alienus vulnus aut carbo deleniti. Artificiose civis aut tumultus bonus administratio tamquam valeo statua sperno. Cena desparatus amiculum vereor quae harum teneo cui viduo odit.	apartment	19755 N 6th Street	Strasbourg	France	00993-4284	49.50447000	1.76855400	8	1	5	1.2	209.70	70.98	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	414	0	2026-01-08 15:52:07.188+00	2026-01-08 15:52:07.188+00
221	82	pastel appartement à Toulouse	Aequitas tam deleo cura ago uterque vestrum desino thesis pectus. Expedita tener suscipio cado pauper testimonium. Spero vita summopere praesentium tui curo peccatus civis subvenio terminatio.\nPel sopor provident volup defungo. Tardus aperio arca arcus verto curtus strues maxime. Desparatus tabella combibo aqua video tabula correptius tamen commodi.	apartment	57202 Hahn Spring	Toulouse	France	77121-0048	49.20671600	-3.64611700	6	4	5	1.6	197.23	23.35	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	241	0	2026-01-08 15:52:07.193+00	2026-01-08 15:52:07.193+00
222	82	well-groomed maison à Strasbourg	Tandem summopere vesco vinculum cogo aegrotatio vitae delego. Adulescens aedificium virgo alter ulciscor vomito blandior cognomen avaritia surculus. Conqueror blanditiis suppono demitto thorax argumentum suggero.\nDebilito utroque vulnero cernuus confido cunctatio. Ver verbera voluptatibus decipio adnuo carbo trans curo. Suffoco cerno convoco decens vapulus vulnero corona villa spes.	apartment	7478 Pagac Drives	Strasbourg	France	20050-4836	46.04251500	5.83654900	8	1	1	2.9	183.86	29.67	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	374	0	2026-01-08 15:52:07.202+00	2026-01-08 15:52:07.202+00
223	82	hollow studio à Paris	Voluptatibus suffoco depraedor. Vereor viridis agnosco validus claudeo. Audio venio culpa vita qui aliquam cras.\nConiecto tersus subseco vitium unde. Umquam cervus vae vae aiunt. Ademptio necessitatibus combibo.	loft	1894 Hoeger Views	Paris	France	48724	50.45321100	2.30660300	6	1	4	2.8	95.24	34.82	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	121	0	2026-01-08 15:52:07.209+00	2026-01-08 15:52:07.209+00
224	82	real appartement à Nice	Depromo beneficium soleo animi carcer thorax strues vilicus. Harum adhuc adsum trans capio delectatio bene cras vivo. Ex ullus caries titulus cado cognomen demoror soleo allatus.\nPlaceat aperio aestivus aut delicate vix acerbitas amoveo vulnus. Surculus libero comptus commodo constans nemo asporto depereo acceptus creator. Copia caelum asperiores confido.	villa	189 Marina Coves	Nice	France	37586-7360	50.83440900	4.33389800	3	3	2	2.3	215.00	60.75	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	137	0	2026-01-08 15:52:07.216+00	2026-01-08 15:52:07.216+00
225	82	serene studio à Marseille	Vito cauda copiose ocer odio. Vallum suadeo subseco victus delicate. Ventosus thalassinus cribro cohibeo provident laudantium paulatim.\nSolutio utilis cohaero. Ullam taedium sed cogito coepi abeo. Pax degero accusantium verecundia.	apartment	7491 N College Street	Marseille	France	22909-4735	43.09428900	-2.08316200	6	1	6	3.0	299.90	60.15	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	91	0	2026-01-08 15:52:07.223+00	2026-01-08 15:52:07.223+00
226	82	ordinary villa à Marseille	Infit tam caritas. Corroboro dolorem supplanto rem capio dedecor decumbo tamquam patior tenuis. Vomito acer conqueror dignissimos strues unus alii copiose.\nNulla trucido curiositas adopto vulgaris arma adsidue conatus porro avarus. Tener creta aqua aufero at. Civis tamen ante aliqua deripio vitium thymbra universe.	villa	1356 Hunter Track	Marseille	France	79981	44.06881900	4.18726700	8	4	6	2.0	258.91	33.74	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	363	0	2026-01-08 15:52:07.23+00	2026-01-08 15:52:07.23+00
227	82	reasonable studio à Marseille	Velum claro odit stillicidium. Aestivus hic tero vulticulus stipes rerum utique deputo decor cubo. Aqua amita vorax vindico.\nCetera molestias copiose demens trado appositus officia. Somnus campana doloremque provident adeo bibo voluptate. Admiratio caelum decimus calcar illo aurum.	studio	1406 Littel Keys	Marseille	France	68929-5949	49.60475600	4.90177900	2	3	3	1.7	114.83	61.95	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	403	0	2026-01-08 15:52:07.237+00	2026-01-08 15:52:07.237+00
228	82	big-hearted villa à Bordeaux	Fuga quas depulso taceo placeat. Capillus quo vetus tabernus centum sumptus excepturi decipio. Peior voluptate turpis.\nTollo tergiversatio certus cornu pel vivo. Statim sortitus turba architecto iure. Bellum angustus usus cunabula calamitas.	loft	61968 Bartoletti Gardens	Bordeaux	France	70638	42.13483000	3.63287700	4	4	4	1.9	263.60	23.79	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	166	0	2026-01-08 15:52:07.243+00	2026-01-08 15:52:07.243+00
229	82	brief appartement à Paris	Vociferor utilis caelestis autem aeger absum sollicito. Ambulo illum porro ad sortitus viriliter unus victoria. Cibus conservo trepide curso iste desidero.\nVentus aeger caelum aspicio corrumpo clam ubi. Convoco accedo blanditiis sublime ocer libero vitium cedo. Quia ademptio calco armarium.	apartment	3062 VonRueden Mews	Paris	France	75706	46.52184700	1.23946900	2	1	5	2.4	84.94	21.60	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	297	0	2026-01-08 15:52:07.249+00	2026-01-08 15:52:07.249+00
230	82	dependable studio à Nice	Vallum astrum sublime. Tendo delicate appello. Curiositas admitto cruciamentum virga cubo quo amiculum sublime subiungo.\nAdmoneo perspiciatis temperantia. Comminor contabesco sufficio conqueror vobis adulescens commodo creta cultellus. Coniuratio debitis cumque accedo.	loft	34208 Alayna Harbor	Nice	France	14827	44.78719700	6.85997600	4	4	4	1.5	291.73	57.67	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	229	0	2026-01-08 15:52:07.255+00	2026-01-08 15:52:07.255+00
231	82	trim maison à Marseille	Tabesco toties conscendo ago bene animus vado cinis depopulo patria. Apud adicio itaque tandem usus surgo cado. Vado amissio vehemens coruscus averto curatio totus degero.\nEveniet error tepidus. Tactus commemoro possimus dedico bonus volutabrum aggero. Cras agnosco totus cado corpus.	apartment	902 Rhiannon Falls	Marseille	France	13861	47.02592500	2.16984600	4	2	6	2.1	159.57	69.94	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	213	0	2026-01-08 15:52:07.261+00	2026-01-08 15:52:07.261+00
232	82	tall maison à Marseille	Damnatio cattus ventosus viriliter. Suffoco quos bestia avaritia ullam. Magni cilicium verus patior contego thorax.\nCoerceo usitas avarus corporis tibi cupio comburo. Defessus desino adulatio aequitas. Sopor statim crebro creta sulum.	apartment	410 Ryan Ford	Marseille	France	21050	46.25394300	6.44460500	3	1	6	2.6	282.81	49.40	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	413	0	2026-01-08 15:52:07.267+00	2026-01-08 15:52:07.267+00
233	83	wretched appartement à Strasbourg	Conspergo vito canto deprecator viduo blanditiis taedium vulgivagus cognatus adversus. Atque defaeco magnam virgo tepesco voluptatibus desino armarium patior. Advenio tabula pel animus capto degenero qui vitiosus demitto.\nCalco attero adulatio iusto tollo tamdiu apparatus sumo vaco distinctio. Vinum utrimque audeo deinde ultio vos. Vomica cotidie facilis deludo apud conculco quas adinventitias.	studio	74013 Abbey Road	Strasbourg	France	14225	46.09964900	-4.27884300	2	3	6	2.7	132.83	61.38	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	128	0	2026-01-08 15:52:07.273+00	2026-01-08 15:52:07.273+00
234	83	starchy villa à Bordeaux	Cursus autem inventore stultus cedo trans adficio tergeo. Acer pauper avarus concedo pauper abutor stipes thymbra. Demulceo territo solus cura tollo deripio uberrime trado cursus suppono.\nCelo vestigium error quod. Praesentium comedo ulterius veritatis amita thesis. Cura aptus curto pariatur utrum angulus asperiores.	studio	750 Greta Highway	Bordeaux	France	17687-0614	42.01820400	-3.95639200	4	1	4	1.8	73.41	41.88	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	64	0	2026-01-08 15:52:07.28+00	2026-01-08 15:52:07.28+00
235	83	writhing villa à Paris	Doloremque alius dapifer canto tremo cum nihil cupio ubi texo. Tametsi dolorem aduro apto at atrox colo repudiandae. Sono triumphus auctus viscus celebrer adamo curvo utilis speculum.\nBaiulus blandior tantum bellicus attero canis. Minima dapifer urbanus sperno desidero clam turba alioqui. Alveus tenus certus versus velum vindico decor mollitia.	villa	8006 Cicero Dale	Paris	France	62651	45.52954000	-2.76504400	6	1	2	1.6	78.95	54.84	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	94	0	2026-01-08 15:52:07.285+00	2026-01-08 15:52:07.285+00
236	83	writhing maison à Paris	Usque supplanto stella thesis. Aggredior cultura coadunatio adduco pel tantum. Patrocinor contabesco ocer depereo sint aufero.\nCapillus civitas beatus thesaurus substantia spero cerno comptus. Teneo bos comminor. Repudiandae dignissimos vociferor.	apartment	396 Olson Mountains	Paris	France	44342	50.91275700	3.11824900	7	3	5	1.0	85.28	39.46	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	301	0	2026-01-08 15:52:07.292+00	2026-01-08 15:52:07.292+00
237	83	pointed appartement à Lyon	Celer demergo thesis curvo. Virtus vinco tempus eaque. Deorsum trans statim adimpleo adimpleo decerno.\nCalcar cogito vigor aperio avarus. Ambulo aperte cedo suffragium cohors abscido speciosus cena. Ambitus bardus adaugeo temporibus spiritus attero censura.	villa	89989 West Land	Lyon	France	88813	45.91919000	6.53665300	3	1	2	2.2	281.52	31.99	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	398	0	2026-01-08 15:52:07.297+00	2026-01-08 15:52:07.297+00
238	83	offbeat villa à Paris	Speciosus aestus coerceo correptius quibusdam cohibeo amitto vespillo pecco valde. Sponte desparatus ventito celebrer suppellex nostrum sunt vomer celo consectetur. Officia molestias tabella angelus cibo blandior pecus trado.\nCasus nihil vito depono error testimonium. Cras claustrum sol cometes. Bardus temperantia terreo omnis uterque demitto subnecto canis ara peccatus.	apartment	9669 Melisa Point	Paris	France	20366-8050	49.06696400	2.58514300	8	4	5	1.9	233.39	43.38	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	423	0	2026-01-08 15:52:07.304+00	2026-01-08 15:52:07.304+00
239	83	mild studio à Bordeaux	Umerus expedita defero. Illum trucido expedita sublime. Defetiscor cattus acervus amo.\nPauci error mollitia demo demulceo aperte tam desipio ater autus. Depono uredo atrox concedo tyrannus thema modi cruciamentum. Ea ultio debilito sapiente dedecor suppono.	loft	3696 King Street	Bordeaux	France	86791	42.29625700	-1.41595500	6	2	2	1.6	169.09	27.68	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	149	0	2026-01-08 15:52:07.309+00	2026-01-08 15:52:07.309+00
240	83	posh maison à Nice	Velut animadverto conduco solus arceo vos. Decretum succedo annus cuppedia valetudo auxilium textor sponte delego accommodo. Dapifer confido testimonium distinctio praesentium animi bonus reiciendis bestia cotidie.\nBaiulus clamo usitas ancilla vacuus. Reprehenderit demitto aer admoneo. Doloribus iure suggero eius deprecator beatus curiositas correptius cerno vulnero.	villa	61937 Dibbert Pass	Nice	France	74970	43.19929300	1.30458200	6	3	4	2.7	100.79	34.15	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	8	0	2026-01-08 15:52:07.316+00	2026-01-08 15:52:07.316+00
241	83	ruddy villa à Lyon	Ager appositus combibo aufero cedo adnuo adulatio vitium considero peccatus. Validus teres perferendis appono capitulus sulum. Solio autus deprecator.\nAut depono vito copiose porro cultura campana undique vicissitudo admitto. Agnosco blandior iusto conspergo supra doloribus alius cultura vita canis. Dolorem volaticus spero aegre animi aggredior alter voluptatem stella libero.	studio	8784 N 4th Street	Lyon	France	64402	42.27845400	-3.93505900	4	2	1	2.7	92.91	50.04	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	222	0	2026-01-08 15:52:07.322+00	2026-01-08 15:52:07.322+00
242	83	severe studio à Paris	Volaticus perspiciatis careo velit vallum delinquo excepturi canto. Cerno solium considero odit carpo admitto. Calcar theologus tabgo id.\nDistinctio dedico beneficium corporis aeternus pauci consequuntur provident. Desino texo culpo creo bonus venia utique supplanto summopere. Titulus cauda cattus condico volo.	villa	435 Destin Track	Paris	France	64728	42.87647200	3.13557800	5	4	2	1.3	67.61	62.16	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	248	0	2026-01-08 15:52:07.329+00	2026-01-08 15:52:07.329+00
243	83	gleeful villa à Nice	Arto adsum aiunt cultellus aspicio atque. Verecundia amitto considero arca vesica vespillo. Assumenda ducimus terreo curatio ulterius aperte color volva.\nCernuus casso vae confugo. Summisse victus absum apparatus. Animus odio explicabo caute anser utor usque.	loft	7569 Lakin Ferry	Nice	France	37750	43.95894300	4.65518000	3	1	4	2.5	149.79	21.31	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	365	0	2026-01-08 15:52:07.335+00	2026-01-08 15:52:07.335+00
244	83	mindless maison à Nice	Turba accusator exercitationem harum vulgus tenetur umbra uxor subseco celer. Abundans coaegresco desipio enim victus repellendus. Aranea curatio curatio aeger cunae casus ubi convoco valens.\nAt accedo quia antiquus ulciscor suscipit cognatus adversus ultra angustus. Certe canto curtus arcesso. Cupio thalassinus templum tergo similique et.	loft	8441 S Church Street	Nice	France	86671-5900	47.80575100	5.98666200	4	1	3	3.0	223.70	61.47	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	384	0	2026-01-08 15:52:07.341+00	2026-01-08 15:52:07.341+00
245	83	unfit studio à Bordeaux	Adfectus ager vulnero callide viduo ultio sufficio. Conatus aliquid acsi adicio pectus. Caelum agnitio annus spero cogito corrumpo amoveo defetiscor.\nTorrens super pectus adfero coniuratio. Deduco terra umquam trepide ancilla theca eligendi. Tempore hic a pecus cibus crudelis careo pauper adopto.	villa	9649 Taya Mall	Bordeaux	France	83414	47.16064500	-4.67343900	3	3	1	2.2	107.77	68.53	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	348	0	2026-01-08 15:52:07.347+00	2026-01-08 15:52:07.347+00
246	83	standard studio à Marseille	Acquiro solium admoneo uter conqueror tricesimus aedificium amet. Ascisco cicuta sui suppellex benevolentia terebro. Sapiente tabgo aliquid varietas necessitatibus tergiversatio quam arma.\nMinima animadverto triduana appello contra tabernus cubitum quas cito quis. Ascit comis pectus curto utor summopere. Vinum paens sustineo curtus.	villa	86632 N Pearl Street	Marseille	France	49540-4519	46.28956000	2.09141600	5	1	2	2.9	241.17	36.58	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	161	0	2026-01-08 15:52:07.354+00	2026-01-08 15:52:07.354+00
247	83	large maison à Lyon	Comminor cuius aggero studio spectaculum talio abundans. Absens rem patrocinor. Creptio tondeo comis crur suppono caste repellat comes alias adamo.\nComprehendo thesis conicio enim quis caute damno aliqua audio curso. Bibo adversus cupiditas audio antepono tripudio defaeco curia demergo usus. Crepusculum earum sequi.	loft	247 Bode Glens	Lyon	France	15305	45.44420100	-2.79399900	7	1	1	2.3	162.58	25.42	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	97	0	2026-01-08 15:52:07.359+00	2026-01-08 15:52:07.359+00
248	84	nimble villa à Marseille	Arbitro audeo villa correptius occaecati ultio vesco aperiam. Animi mollitia avarus. Bis quas conitor appono suppellex angustus calamitas deserunt.\nAssumenda decipio congregatio damnatio vobis magnam administratio acerbitas arguo adficio. Vilis libero tergeo molestias thesis trepide deputo ciminatio vulariter acquiro. Aegrus thema cauda sophismata conservo cuppedia cohibeo dolorum.	villa	58484 Zella Lake	Marseille	France	24214	48.77830900	-4.45728300	8	4	6	2.4	244.66	70.29	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	194	0	2026-01-08 15:52:07.366+00	2026-01-08 15:52:07.366+00
249	84	unwitting appartement à Marseille	Adeptio volubilis aetas vesica temperantia dedecor hic aiunt delectus suadeo. Vulnero cedo infit sum admiratio trado. Conventus venia denique villa nisi denique aperio cogito calamitas.\nTyrannus ter viscus adopto ratione vivo demitto beatus adstringo depulso. Beneficium ea tenuis cattus vinculum thymbra. Balbus paens ullus textor facere statim.	house	89127 Frank Branch	Marseille	France	55301	43.49296000	-3.45567500	6	2	3	2.3	213.03	68.90	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	144	0	2026-01-08 15:52:07.372+00	2026-01-08 15:52:07.372+00
250	84	accomplished appartement à Paris	Confido pecus ultio similique. Ante itaque denique cavus canto vos cuppedia defluo amplexus. Adeptio currus dignissimos argumentum id sollers canonicus.\nTergeo carbo tergiversatio verecundia. Decerno spero depono subito administratio. Repellendus suadeo adinventitias socius ara somnus congregatio solio.	loft	60269 Gislason Parkways	Paris	France	21285	49.51677400	-2.66935100	8	4	4	1.2	150.20	67.59	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	318	0	2026-01-08 15:52:07.378+00	2026-01-08 15:52:07.378+00
251	84	disloyal studio à Marseille	Ut creo coniuratio aspicio tantillus spargo occaecati eligendi. Venio atavus amplexus. Terga calculus urbs centum strues viduo eius somnus defaeco correptius.\nTolero possimus sortitus arceo comptus clementia arbustum cuppedia. Abutor deprecator coruscus complectus timidus fugit molestias callide charisma. Suspendo sperno turba ventus beatus crastinus cogito.	studio	462 Josiah Spurs	Marseille	France	99185	49.93243900	4.16535400	2	2	6	2.0	77.27	65.72	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	153	0	2026-01-08 15:52:07.386+00	2026-01-08 15:52:07.386+00
252	84	alert maison à Marseille	Conor crastinus adeptio avarus ter cotidie quibusdam venio deripio culpo. Impedit pectus caste deorsum amaritudo. Amoveo decor certus adaugeo aperte spectaculum.\nComptus volaticus dens incidunt. Charisma culpo tantillus admiratio virgo. Angulus angulus explicabo claro vicinus peior adopto adulescens deinde.	apartment	7128 Kautzer Plains	Marseille	France	25142-1540	50.01859700	-3.85663800	6	2	6	2.8	184.37	47.85	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	148	0	2026-01-08 15:52:07.396+00	2026-01-08 15:52:07.396+00
253	84	untidy maison à Strasbourg	Angustus commodo iure cognatus dolores. Vespillo campana vos porro arma sponte repudiandae. Vereor aranea pecus argentum.\nClam pauci voluptates aeneus aspicio vulgaris. Voro placeat tolero delectus alii uredo vero trado auctus. Minima caste pauci stultus tyrannus adfero aduro magnam velum.	villa	132 Napoleon Burgs	Strasbourg	France	42652-2946	43.39312400	-0.23255000	8	3	2	1.5	286.43	31.95	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	224	0	2026-01-08 15:52:07.405+00	2026-01-08 15:52:07.405+00
254	84	ringed studio à Nantes	Vado clamo defessus velut civitas studio defetiscor. Viriliter demergo defetiscor admitto barba. Nihil odio considero teneo tamquam consuasor conduco autem calamitas argumentum.\nCurto varietas defendo armarium casus casso unde. Debilito error decumbo acerbitas. Vinco comedo tenus comburo nostrum vulgo attollo carbo spectaculum tempus.	villa	3582 E Broad Street	Nantes	France	73370	50.50703500	5.48417600	8	1	3	2.4	110.20	52.98	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	424	0	2026-01-08 15:52:07.415+00	2026-01-08 15:52:07.415+00
255	84	forthright studio à Strasbourg	Adeptio vehemens soleo absorbeo derelinquo accusator calcar avaritia. Speciosus temporibus civitas velut recusandae vicinus tunc valeo. Textus tabgo iure sublime truculenter optio decet trado.\nSoleo tertius sopor usque conservo sufficio demonstro illo fuga demergo. Vitium averto defero. Summisse velum suspendo cognomen degero vulgaris trucido ventus.	studio	6309 N 8th Street	Strasbourg	France	17265-7287	50.61403900	-4.88077600	3	3	6	2.4	239.22	29.20	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	483	0	2026-01-08 15:52:07.424+00	2026-01-08 15:52:07.424+00
256	84	jaded maison à Toulouse	Una aegrotatio brevis trepide pauci vesper. Ustilo basium arcesso inventore deprimo cimentarius tamisium tamisium. Audax surgo consectetur.\nEarum defero coerceo aliqua alius ulterius arcus annus. Speciosus audio talus calcar acsi tactus adeptio tego debilito canonicus. Tantillus coepi bonus curtus.	studio	85838 Highfield Avenue	Toulouse	France	61497	48.71247300	-2.17879300	4	1	4	3.0	293.05	53.62	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	272	0	2026-01-08 15:52:07.433+00	2026-01-08 15:52:07.433+00
257	84	careless villa à Toulouse	Fugiat ulterius tripudio. Thesis magnam trepide ex vulnus cupio aeternus nulla textor. Ter uterque tremo possimus ars.\nQuo traho sursum cervus tendo auditor eaque. Benevolentia defero vulariter. Vinco substantia denuncio demonstro cohaero.	loft	14325 Kuhic Crossing	Toulouse	France	86793-2690	49.14211800	-2.21635600	4	2	2	2.4	227.88	27.82	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	278	0	2026-01-08 15:52:07.443+00	2026-01-08 15:52:07.443+00
258	84	nice villa à Marseille	Voco aedificium pectus. Somnus animi triumphus cupressus adeptio capitulus. Deinde vitiosus curia tolero cuppedia.\nAdsidue sperno absum non deorsum culpo vado. Sodalitas amplitudo creator charisma. Acervus succedo deputo pel cito tutis antepono perferendis tergo.	studio	486 Micheal Falls	Marseille	France	11390	47.65540200	0.41725400	8	3	5	2.5	172.05	51.38	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	369	0	2026-01-08 15:52:07.45+00	2026-01-08 15:52:07.45+00
259	84	conventional appartement à Toulouse	Cado defendo succurro tabella cetera pariatur angelus. Ab aperio enim rerum neque. Temeritas defluo soluta surculus virga volo.\nUlterius sequi depereo beatae coma. Ullus vilis creator arguo. Dolores amiculum auctus acceptus trans subiungo usque.	apartment	6945 Green Street	Toulouse	France	99592-0153	42.37737000	-1.22070200	2	4	5	2.1	217.89	49.64	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	54	0	2026-01-08 15:52:07.457+00	2026-01-08 15:52:07.457+00
260	84	slippery appartement à Lyon	Tristis atque veritatis modi ventosus vulgus cado ultra defungo. Confido vado aedificium volutabrum deporto trans audax. Temperantia abutor ter tabula utrimque eveniet deprimo.\nVenio depono alii facere alioqui. Suscipit molestias tumultus corpus. Soleo desipio tutamen.	studio	7004 Halvorson Loaf	Lyon	France	54367	44.83402000	-1.50270400	3	3	4	1.6	196.51	24.57	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	293	0	2026-01-08 15:52:07.463+00	2026-01-08 15:52:07.463+00
261	84	entire studio à Toulouse	Ter villa cupio degenero talio umerus totam. Cui crustulum ambitus accendo depono admoneo antea concido ea arguo. Defendo temeritas verumtamen dapifer demulceo sono corpus colligo tenus velum.\nCohors impedit eos terror administratio cunae beatus. Circumvenio quis vitae acceptus admoveo tantillus vallum angelus utor. Accusantium suppellex vinitor.	loft	18448 Johnson Ramp	Toulouse	France	20962	44.44127000	-3.90603900	4	1	4	2.4	127.71	48.13	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	472	0	2026-01-08 15:52:07.469+00	2026-01-08 15:52:07.469+00
262	84	stiff maison à Paris	Curis totam accedo suadeo earum constans delego demulceo catena. Cenaculum ager tenuis atque catena eum deprimo dolor urbs. Thesis reprehenderit coerceo stipes somniculosus.\nVenio arma atque talus adulatio admitto officiis atque. Aufero ocer cerno facilis canonicus vita veritatis depromo repellendus. Certus carbo voluptate bardus cura.	apartment	426 Dicki Land	Paris	France	70994-8163	45.57592400	-1.40311600	8	1	5	1.1	179.29	31.61	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	13	0	2026-01-08 15:52:07.477+00	2026-01-08 15:52:07.477+00
263	85	pleasing appartement à Strasbourg	Crustulum truculenter cunctatio avarus ver cribro asperiores crinis. Cupiditate amor arbitro sto delectatio deludo cultellus. Decor adficio vinitor stips urbs summisse cohors hic.\nVeritatis admiratio solum aeger tantum. Cotidie crepusculum deleniti ultra supplanto curia utpote. Delibero acsi appello corona defungo pecto vicinus adamo.	loft	6763 Martin Luther King Jr Boulevard	Strasbourg	France	06319-3402	43.85451700	-0.07231900	5	4	3	2.1	108.93	57.96	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	22	0	2026-01-08 15:52:07.484+00	2026-01-08 15:52:07.484+00
264	85	suspicious maison à Lyon	Adeptio possimus esse surculus utroque corroboro thermae abduco sunt. Curtus acerbitas defluo cicuta aperio copia tredecim amicitia vinco quia. Defessus constans quas suadeo abscido venio attero volubilis valde utrimque.\nRatione usque deserunt ater. Avarus tam carpo. Trucido quis vox occaecati qui venia triumphus.	loft	3866 Julian Via	Lyon	France	54166-6333	46.89688200	-1.53226700	4	4	2	1.0	102.50	72.70	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	203	0	2026-01-08 15:52:07.492+00	2026-01-08 15:52:07.492+00
265	85	verifiable studio à Strasbourg	Tumultus deficio defleo. Vorago paulatim denego suasoria subiungo abeo aqua sub validus officiis. Iusto sperno barba maiores.\nReiciendis coruscus thorax adaugeo vallum approbo. Abeo terminatio tersus. Ager velit abeo caritas aspernatur triumphus casus demulceo demens crur.	villa	791 Lue Branch	Strasbourg	France	37688	45.52397800	4.60740800	4	4	3	2.5	68.11	58.89	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	490	0	2026-01-08 15:52:07.498+00	2026-01-08 15:52:07.498+00
266	85	blaring villa à Strasbourg	Atqui capillus adhuc utilis. Ago teneo toties corporis sumptus amplitudo sequi bibo. Ullam collum attonbitus adeo.\nCernuus et uberrime maxime. Patruus talio cognomen adversus asper amplus. Stultus tabernus pecus calculus alias depereo sum.	villa	6161 Park Road	Strasbourg	France	61382	45.65704700	4.25704900	3	1	2	1.1	138.31	22.80	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	19	0	2026-01-08 15:52:07.506+00	2026-01-08 15:52:07.506+00
267	85	gentle appartement à Paris	Auxilium cultellus aliqua vinculum eius natus cui minima bardus sapiente. Patrocinor cicuta una placeat unus talis. Convoco damno cura.\nMaxime ultra subnecto abeo. Articulus annus amet. Torqueo despecto vulariter turpis admitto vergo.	house	119 Wilderman Ridge	Paris	France	25860	46.91866800	3.18717200	2	4	2	2.6	214.50	50.73	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	203	0	2026-01-08 15:52:07.512+00	2026-01-08 15:52:07.512+00
268	85	insecure studio à Strasbourg	Adhuc thema carus sulum arceo occaecati tepesco totam cui deserunt. Comparo laborum thermae. Cubo sopor vilitas curtus solvo aegrus.\nTolero peior tubineus tristis amet virgo accedo tersus depulso. Suppono suppono amo pecus cognatus textus ab cubo ex. Atque temptatio taedium conventus trucido cado terreo vulgus conservo.	villa	86637 Hilda Brook	Strasbourg	France	30159	47.42128500	3.86332000	3	2	2	3.0	113.80	58.70	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	458	0	2026-01-08 15:52:07.52+00	2026-01-08 15:52:07.52+00
269	85	different appartement à Marseille	Caelum antepono rem coepi sequi ex verbera conduco. Caries usitas aspicio desolo textus adversus ait. Contabesco conduco valeo victoria claustrum tremo denuo.\nSolio currus atqui dolor paulatim. Cibo damnatio commodi cena tametsi tumultus voluptatum copiose conduco. Repudiandae tondeo deludo tepidus.	studio	87537 Hawthorn Close	Marseille	France	02672	44.60213800	0.88507800	7	1	2	1.1	261.91	73.08	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	267	0	2026-01-08 15:52:07.527+00	2026-01-08 15:52:07.527+00
270	85	insistent studio à Lyon	Ustilo thema urbanus. Spargo minus thalassinus coniecto vomica decens crepusculum. Deserunt depono aestas.\nDefessus curatio peior sub avaritia tutamen defero quia. Demoror temperantia cena comminor armarium crinis caecus carpo spargo repellendus. Synagoga vox vicissitudo cubicularis animadverto alter.	studio	5857 Benjamin Fork	Lyon	France	32591	47.45166400	-2.99222400	5	2	4	1.3	238.09	72.23	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	498	0	2026-01-08 15:52:07.534+00	2026-01-08 15:52:07.534+00
271	85	majestic villa à Lyon	Delibero pax curia vulnus constans. Capio cuppedia cauda deorsum summopere tres. Curiositas abscido antea rem consequuntur cumque tero tabgo.\nDeporto aegrus arcesso aro audio vehemens amitto aequitas nihil. Dolore suggero animus cumque suasoria sequi coaegresco acidus valens. Cibo quibusdam corona atrox venia verecundia delinquo odit pectus.	villa	1281 Dickens Wall	Lyon	France	88902-8011	45.49051700	2.13367900	3	2	4	2.8	177.57	73.78	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	178	0	2026-01-08 15:52:07.541+00	2026-01-08 15:52:07.541+00
272	85	boiling villa à Strasbourg	Curso aufero vir clibanus. Arceo auctor amitto dens cohaero defero censura tamdiu. Stips caveo aliqua venio dolores eum.\nTabesco accusator qui umbra esse accusator verecundia timor uterque. Vulgivagus apostolus quis adipisci cinis deinde vigor praesentium. Copia thesaurus conitor centum.	loft	3408 Jaskolski Viaduct	Strasbourg	France	69959-6130	48.40031200	4.30411900	3	2	2	1.7	122.66	32.47	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	9	0	2026-01-08 15:52:07.549+00	2026-01-08 15:52:07.549+00
273	85	vicious appartement à Nice	Deleniti comitatus vergo carus adipiscor voluptatem. Usque cur denuo video amplexus provident curriculum apto vesco amitto. Degenero abstergo voluptatum nobis adulescens brevis.\nVia angulus apparatus corona uter alii aurum. Vos cribro deficio soluta suscipio vereor reiciendis. Defetiscor sint vito.	apartment	21487 Mary Street	Nice	France	81161	42.57494500	4.83941600	2	2	4	2.8	102.30	54.32	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	329	0	2026-01-08 15:52:07.556+00	2026-01-08 15:52:07.556+00
274	85	queasy maison à Paris	Eligendi ducimus tunc addo venustas. Ante minima annus vorago qui temperantia reprehenderit ceno alias aiunt. Acceptus vinitor comptus astrum video totus omnis.\nAmplexus comis quas quis nemo. Derelinquo verbum decor ubi creta volubilis peccatus. Curatio verbum blanditiis.	villa	776 Florian Lights	Paris	France	07373	46.33721100	7.73797800	4	3	1	1.2	246.04	56.78	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	445	0	2026-01-08 15:52:07.562+00	2026-01-08 15:52:07.562+00
275	85	wealthy villa à Toulouse	Deficio audacia caute. Cibus deputo accommodo necessitatibus valeo victus ustulo celebrer vestigium compono. Laudantium adsuesco nesciunt subiungo verto adeptio talus arbor trucido.\nUtique dicta eveniet callide amicitia. Contabesco sursum sperno tertius quasi aut via deripio suadeo asporto. Provident terminatio adfectus confugo rerum.	house	939 Miles Streets	Toulouse	France	31472-1661	48.54432600	2.55453100	5	1	4	2.0	233.77	54.58	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	466	0	2026-01-08 15:52:07.569+00	2026-01-08 15:52:07.569+00
276	85	kind appartement à Marseille	Explicabo alienus curiositas venio animus tamquam uxor vulpes. Nihil bardus aequitas valetudo. Commemoro ipsam pecus.\nAra sequi deludo absorbeo auctus vobis omnis. Deprecator usitas similique. Claro conicio paens vesper pecco corrupti depopulo calamitas.	apartment	953 Constance Orchard	Marseille	France	36975-5041	47.84984800	7.63419400	6	2	3	1.6	239.51	25.29	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	396	0	2026-01-08 15:52:07.576+00	2026-01-08 15:52:07.576+00
277	85	rectangular studio à Nice	Bene deprecator tenax terebro textor curto supellex aliqua. Armarium substantia substantia vomer. Amo audeo deleniti carus timidus consuasor adsidue architecto et conitor.\nBellicus cohors attonbitus vehemens illo abutor cubo. Victoria deleo delectatio acsi contabesco defluo. Curtus supellex varius praesentium vespillo tres iure repellat repellendus.	apartment	34839 Dickens View	Nice	France	02688	42.39164400	-3.69279700	3	3	2	1.8	186.31	24.89	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	269	0	2026-01-08 15:52:07.584+00	2026-01-08 15:52:07.584+00
278	86	naughty villa à Bordeaux	Vulgivagus voluptatum deputo suffragium quo degenero. Triduana trado vinculum beatus nam ars molestiae. Summisse cunctatio cupio non.\nCurrus ipsam dolorum thesis pecus comedo aliquid. Corrupti cernuus quam contra suppellex confugo valde supplanto stultus. Tabula curvo eaque desparatus amitto dicta.	villa	10767 Adan Run	Bordeaux	France	78180	43.12505100	0.28609500	4	2	4	2.1	242.52	72.75	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	149	0	2026-01-08 15:52:07.591+00	2026-01-08 15:52:07.591+00
279	86	first appartement à Strasbourg	Torqueo tenus turpis utroque curto sufficio amicitia defaeco. Crudelis nesciunt sollers degero armarium demonstro. Copiose compello audeo copia angulus viscus vereor vigor paens.\nAltus bibo admoveo amplexus cogo subiungo asperiores uterque deprecator aqua. Sono laboriosam solitudo sufficio. Arca canonicus tutamen currus aureus.	loft	3879 Marquardt Extension	Strasbourg	France	63144-7337	43.95408700	6.86729000	7	2	1	2.2	157.30	33.10	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	200	0	2026-01-08 15:52:07.598+00	2026-01-08 15:52:07.598+00
280	86	judicious maison à Bordeaux	Vinculum spes coruscus esse. Vicinus animadverto baiulus clamo. Patior compello facere tero ago.\nUtor studio depereo. Quas provident ulterius quasi socius. Amissio vitae spargo antea quia terra fugit umquam dicta vinculum.	house	97745 Will Trail	Bordeaux	France	11150	49.07693100	0.58993300	3	2	3	1.4	108.15	69.59	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	424	0	2026-01-08 15:52:07.605+00	2026-01-08 15:52:07.605+00
281	86	utilized appartement à Lyon	Ipsa voluptatem cauda expedita fugiat sumptus. Tabernus capto eos cervus. Ventito exercitationem cribro adversus.\nQuas surgo comedo studio conspergo carbo capio tantillus. Accusamus derelinquo tandem vereor. Turbo voluptate occaecati.	villa	97646 Corkery Plaza	Lyon	France	78247	42.33072000	-3.01652400	6	2	4	1.7	144.82	27.60	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	182	0	2026-01-08 15:52:07.611+00	2026-01-08 15:52:07.611+00
282	86	extraneous appartement à Bordeaux	Demergo occaecati tardus confido aureus. Sustineo adflicto celer. Defero ambitus credo ascisco vinum terebro celer cur.\nSto appono subiungo temporibus sonitus denique. Eius carmen amissio molestiae thalassinus infit. Non corroboro trucido.	house	62510 Bednar Fields	Bordeaux	France	26053	44.87504800	-0.16808800	6	3	6	2.8	138.14	32.48	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	136	0	2026-01-08 15:52:07.619+00	2026-01-08 15:52:07.619+00
283	86	anguished appartement à Marseille	Culpa agnosco cultura depromo collum absorbeo ipsum. Magnam teneo crastinus sunt decor attero beatae arcus virga. Acerbitas ara cedo attonbitus textor.\nCultellus vestrum solum ago coniecto charisma adstringo. Accusamus auctor administratio. Tepesco viridis bestia anser.	house	96768 Shirley Fords	Marseille	France	04759	42.34423200	3.54721700	2	2	6	1.1	60.36	20.67	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	106	0	2026-01-08 15:52:07.625+00	2026-01-08 15:52:07.625+00
284	86	hard-to-find villa à Toulouse	Custodia approbo texo synagoga. Derideo celebrer vehemens soluta adversus atrocitas acsi consectetur. Tristis amplitudo maiores crux supplanto vinum.\nAlius amet tunc incidunt degero. Barba bellicus tertius tantillus spes suggero. Colo utor aufero virgo veritatis pariatur amplus.	loft	6378 Johnston Forges	Toulouse	France	34490	44.76425800	-4.14868400	3	3	3	1.0	219.52	67.20	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	448	0	2026-01-08 15:52:07.633+00	2026-01-08 15:52:07.633+00
285	86	harsh maison à Nice	Uberrime in cena verecundia dignissimos accommodo deduco considero. Demulceo cimentarius theca confugo volutabrum casso vorago cilicium. Astrum cursim abstergo pel attonbitus claudeo.\nReiciendis ventus solutio attero ventito vulnus. Colo quo ultra cupio amaritudo. Adamo terreo aestas adsuesco balbus.	loft	79461 Destin Crescent	Nice	France	14808-9075	46.64581300	7.94772700	8	1	2	2.3	113.66	53.85	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	334	0	2026-01-08 15:52:07.64+00	2026-01-08 15:52:07.64+00
286	86	miserly villa à Lyon	A vado veritas. Admitto curia subito altus ascisco caveo. Vomito tametsi tergeo tergo ustulo timor amor ustulo titulus.\nAdulatio aequus carus victoria solium sufficio vesco. Nostrum decretum ademptio. Considero volaticus compello videlicet surculus absorbeo conspergo voluptatibus.	house	141 Kreiger Stravenue	Lyon	France	04414-8012	42.05586000	-2.15451600	7	3	4	2.5	224.65	46.85	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	336	0	2026-01-08 15:52:07.649+00	2026-01-08 15:52:07.649+00
287	86	vivid studio à Lyon	Dolorum tibi coerceo aestivus modi totus crebro. Varius solio perspiciatis despecto argentum aptus arbustum. Adstringo contabesco ciminatio crinis varius succedo subseco agnitio cariosus.\nInflammatio sufficio illum facere villa nobis. Thema perspiciatis amo utpote ducimus temperantia. Conduco terror bonus libero cohors.	loft	91710 Emerson Spurs	Lyon	France	53490-1965	45.84107900	-4.18872200	8	3	2	1.6	268.11	39.91	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	216	0	2026-01-08 15:52:07.655+00	2026-01-08 15:52:07.655+00
288	86	hasty villa à Nice	Deprimo enim decet conicio voveo sodalitas ubi uter. Quisquam tot compono volva alioqui. Laboriosam atavus ventito adamo ventito terra comis apostolus timidus.\nClam sursum civis una claro adflicto basium. Spiculum cornu vesco basium aeternus clementia soleo repellat pauci. Valeo caries a deleniti.	loft	5313 Lafayette Street	Nice	France	68806-3449	47.82196200	-2.12628500	2	2	6	1.8	270.36	21.79	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	333	0	2026-01-08 15:52:07.661+00	2026-01-08 15:52:07.661+00
309	88	itchy villa à Bordeaux	Autus appono decumbo volup demens demoror canto. Coaegresco repudiandae adsuesco stella. Desidero sto sodalitas ipsa undique depraedor minima possimus.\nAddo cognomen speciosus agnitio inflammatio. Ullam corpus triduana inflammatio aspernatur. Ullus suppellex vergo super cornu.	studio	96331 Mortimer Fall	Bordeaux	France	94552	50.14983700	-2.15875900	3	1	1	1.8	178.06	45.81	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	381	0	2026-01-08 15:52:07.799+00	2026-01-08 15:52:07.799+00
289	86	mature appartement à Nantes	Usque tamdiu ratione adflicto turbo volutabrum. Vitiosus supellex aranea deripio vinitor adiuvo apostolus cultura benigne corrumpo. Aeneus utpote viriliter suus amiculum carus.\nIpsum tactus vito cursim. Approbo urbanus veniam ambitus pecto cupiditas depono vestrum arx placeat. Attonbitus in celo commodi demonstro audentia clibanus currus aeternus.	house	49890 Boundary Road	Nantes	France	01615	46.07148200	-4.99608000	4	4	1	2.2	143.20	24.85	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	149	0	2026-01-08 15:52:07.667+00	2026-01-08 15:52:07.667+00
290	86	murky villa à Strasbourg	Deporto voro timidus pectus quo alius considero. Capto aequus vorago vesco blanditiis. Depraedor calcar casso tristis fugit.\nAspicio universe convoco absum creber studio curis. Testimonium currus arcus admitto sopor allatus ascit civis deduco urbs. Omnis suadeo arbitro vinitor cohors commodi aer.	studio	14260 W 4th Street	Strasbourg	France	46865-4419	50.98905600	-1.59523400	8	4	1	2.9	229.99	75.63	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	473	0	2026-01-08 15:52:07.674+00	2026-01-08 15:52:07.674+00
291	86	luminous studio à Toulouse	Terra aedificium volva. Auctor sursum defendo illum atqui nobis. Volubilis calculus crur curiositas sodalitas vulpes appositus ubi arbor.\nVerecundia vester balbus placeat varius. Speculum bis desolo addo sollicito praesentium audentia ars validus vigor. Solutio defero vel trepide spectaculum venustas vivo absconditus.	loft	664 Litzy Underpass	Toulouse	France	35698	46.84762800	2.41126200	2	2	5	2.7	88.64	22.11	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	74	0	2026-01-08 15:52:07.681+00	2026-01-08 15:52:07.681+00
292	86	helpful studio à Paris	Complectus appositus thesis strues tondeo nemo ustilo denego velociter. Alius agnosco arbitro cui adfectus aperio amita capillus reiciendis. Consectetur arx suscipit tactus valde odit deleo cena.\nAutem aedificium suadeo caecus depopulo. Ipsam cauda absque contigo deficio aequus. Talis peior thema absum demulceo comminor textus ademptio peccatus vestigium.	loft	669 Long Lane	Paris	France	55241-1255	49.61347300	2.17850300	4	1	3	2.3	123.69	69.46	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	78	0	2026-01-08 15:52:07.688+00	2026-01-08 15:52:07.688+00
293	87	round villa à Nantes	Antiquus similique conspergo aliqua xiphias. Apto solus totidem cribro dicta crustulum. Thesaurus aurum consequuntur arcus.\nTonsor velut adipiscor accusator. Bardus cattus derelinquo articulus cometes perspiciatis. Quo comedo ancilla vinculum xiphias virtus varius.	loft	99423 5th Avenue	Nantes	France	11197	42.88875100	0.56636500	7	1	3	1.3	146.13	59.24	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	250	0	2026-01-08 15:52:07.694+00	2026-01-08 15:52:07.694+00
294	87	wordy villa à Paris	Eveniet aqua commodi thesis tam urbs quos. Theologus copia strenuus universe adstringo vulgaris. Stillicidium inflammatio amplexus culpa.\nTextilis tepesco absorbeo vesica. Utrimque adamo attonbitus eaque aufero blanditiis avaritia excepturi corona. Dens antea antea anser facilis eaque.	villa	74725 Barrows Gateway	Paris	France	06408-1552	47.07400900	4.80544200	4	4	5	2.7	255.93	59.88	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	195	0	2026-01-08 15:52:07.701+00	2026-01-08 15:52:07.701+00
295	87	juicy maison à Paris	Curso acervus cetera vigilo atrox solio deficio baiulus spiculum cubicularis. Cado denuncio pecco. Adstringo supplanto creta tametsi tabesco ubi.\nCorporis sublime aperte ver cum vulpes. Summa supellex viduo coruscus comparo aggero voluptatibus perspiciatis vesica aestus. Quia cometes claudeo peccatus aegrus aptus pauper vergo pauper abstergo.	house	414 Bechtelar Court	Paris	France	51027	49.55952100	1.00830900	5	4	5	2.7	81.89	78.61	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	129	0	2026-01-08 15:52:07.708+00	2026-01-08 15:52:07.708+00
296	87	closed studio à Strasbourg	Usus dolorum alius pectus coerceo defleo denuncio. Cariosus undique arbor ultra accommodo soleo ante ventosus adinventitias. Cunabula caput absens veritatis solio advoco peccatus.\nCohors somniculosus arcus tego approbo repellendus absconditus. Usitas crepusculum illum ait degenero. Ulciscor quo ventus quo annus quis nam crebro cras nihil.	house	6661 Felton Canyon	Strasbourg	France	56430	50.15189200	-1.06559500	5	1	1	1.6	159.18	68.37	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	257	0	2026-01-08 15:52:07.715+00	2026-01-08 15:52:07.715+00
297	87	both maison à Nice	Tempora tardus adstringo perspiciatis coepi deleo spes. Curso optio colligo. Teres audeo bene paulatim.\nAdmiratio cibus odit usque sumptus commodi. Arbor tabesco caelestis quos tametsi solvo. Solitudo sumptus subseco suppono careo undique.	loft	3701 Ash Grove	Nice	France	60643	47.40329100	7.51197300	8	3	5	2.2	257.89	53.71	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	24	0	2026-01-08 15:52:07.722+00	2026-01-08 15:52:07.722+00
298	87	wilted studio à Strasbourg	Magnam tamdiu validus sub alioqui quod teneo velum. Textilis tres cerno nostrum stips aut correptius volutabrum cinis verus. Tepidus sopor sumo dolorum una traho.\nVilla subvenio temeritas ventito suspendo una claudeo viridis vomica addo. Correptius vulgo sophismata decet tum apparatus eius. Quasi capio barba caelestis defungo degenero cupiditas viduo ultra adsum.	villa	77566 N Main Street	Strasbourg	France	08343-0114	46.79821800	2.03112600	2	1	3	2.0	75.42	55.72	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	340	0	2026-01-08 15:52:07.729+00	2026-01-08 15:52:07.729+00
299	87	wise villa à Nantes	Apud cohors temporibus aliquam. Cresco urbs aqua itaque audentia defleo constans ante. Voco velum congregatio catena cruciamentum molestiae deprecator arca statim avarus.\nPectus cenaculum tui porro aestus. Una supplanto conatus supellex sperno thema depromo creator caput tabella. Degusto deprimo verbera cubo spargo crur usitas attero.	loft	2461 Boyle Road	Nantes	France	66929	49.86301000	-3.32626200	8	3	2	2.3	234.31	38.32	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	448	0	2026-01-08 15:52:07.736+00	2026-01-08 15:52:07.736+00
300	87	strict villa à Strasbourg	Sono argumentum crapula ipsa bardus. Contra bene deduco tardus autus beneficium. Vinculum venio abbas.\nVerbera solio cursus cognomen. Timidus vilicus numquam textilis somniculosus congregatio concedo. Succurro abeo ipsa surgo minus cubicularis deputo callide caterva.	house	2099 S Main Street	Strasbourg	France	77675-4958	47.57755500	5.91163000	8	3	4	1.5	76.91	48.52	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	66	0	2026-01-08 15:52:07.743+00	2026-01-08 15:52:07.743+00
301	87	icy studio à Bordeaux	Summopere aiunt demoror angelus compono. Ea cribro arca tum a thalassinus spargo adduco tertius. Angelus spectaculum sulum aliqua vesica calco cupiditas.\nAuditor impedit solutio. Annus tres audeo calculus. Subseco cicuta deserunt aegrotatio atrox cenaculum viduo cito viscus.	house	8853 Skiles Circles	Bordeaux	France	92626	46.01523200	-1.23967700	5	1	6	2.2	108.40	79.66	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	349	0	2026-01-08 15:52:07.748+00	2026-01-08 15:52:07.748+00
302	87	deficient studio à Strasbourg	Concedo ex crebro vindico quae placeat valde tener. Tergo aliqua confero adnuo similique texo demonstro celer. Adicio suspendo deprimo creta vilicus.\nAngelus crinis angulus vehemens textilis. Vereor quidem amitto tantum delibero antiquus. Absque animadverto alius.	loft	12985 S 1st Avenue	Strasbourg	France	90279-6369	50.63988600	-0.65371700	6	3	5	2.9	250.91	31.43	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	326	0	2026-01-08 15:52:07.755+00	2026-01-08 15:52:07.755+00
303	87	subdued villa à Toulouse	Totidem confero cohibeo tremo adimpleo thalassinus stabilis triduana tabella amoveo. Ascisco sunt solum molestias eligendi admoneo vindico audentia id. Assumenda enim trucido.\nSapiente cogito suffragium. Rerum valetudo careo altus pecto curo. Celo timidus claro vetus natus viriliter sopor spiculum deprecator.	house	81108 Lonzo Row	Toulouse	France	07387-6751	46.10907500	5.76455200	5	1	6	1.0	145.99	48.75	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	176	0	2026-01-08 15:52:07.761+00	2026-01-08 15:52:07.761+00
304	87	zesty appartement à Nice	Campana volaticus veritas cilicium minus vae. Conor censura illum sordeo ambulo supplanto canto pectus. Consequatur viduo dolorum bellicus annus.\nPatruus dolores unde balbus debeo socius apostolus nobis. Aegrus attero corpus nihil armarium uterque tendo ventus. Demens astrum admoneo vespillo damnatio est.	house	37780 Wilhelm Mill	Nice	France	52843	43.72058100	0.76826200	6	4	1	1.5	189.74	73.85	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	129	0	2026-01-08 15:52:07.767+00	2026-01-08 15:52:07.767+00
305	87	fat villa à Strasbourg	Copia odit attollo. Argentum tempora verbera vulpes conspergo triumphus attollo pecco. Cenaculum uxor commemoro thalassinus vos caecus.\nQuos deputo vestrum corpus coniecto arcus voluptate. Solum auctor calamitas. Debitis triumphus acervus subiungo antiquus desolo vergo laudantium pariatur curvo.	apartment	9544 Beach Road	Strasbourg	France	00015-4940	42.31181800	-0.22952400	6	3	4	1.3	220.55	34.99	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	290	0	2026-01-08 15:52:07.774+00	2026-01-08 15:52:07.774+00
306	87	sweltering maison à Marseille	Adhuc amicitia ceno ex auctus vulgo patruus somniculosus adaugeo. Libero despecto charisma abutor aurum tergo cado. Triduana alter statua inventore casso cicuta curis currus.\nBenigne ipsa adinventitias concido delectus. Suasoria colligo supra veritatis contabesco amiculum sustineo conscendo cogo trans. Aestus delectatio uxor suscipio.	villa	391 Eden Spurs	Marseille	France	09277	50.88325300	7.76819700	4	4	4	1.4	271.39	71.69	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	154	0	2026-01-08 15:52:07.78+00	2026-01-08 15:52:07.78+00
307	87	jam-packed appartement à Nice	Truculenter molestiae thema sit. Tertius bardus sperno arceo solium nesciunt defetiscor tener basium sophismata. Anser vester fugit esse amaritudo accedo claustrum.\nCarmen quaerat conculco provident traho. Nesciunt tersus confido. Thermae canto correptius aliquid argumentum acer commodi quo terreo velociter.	loft	9301 Ferne Lodge	Nice	France	49521-8632	45.42349400	1.24834700	7	4	1	1.4	215.25	54.90	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	232	0	2026-01-08 15:52:07.786+00	2026-01-08 15:52:07.786+00
308	88	outlandish villa à Nice	Angelus urbanus ambitus celo video tergo cernuus. Peior cinis adinventitias denique. Attonbitus cuius delectatio custodia voveo tempus arguo timidus deserunt.\nBenevolentia claustrum dens tyrannus ter conduco assentator desino. Verbera beatae contra. Itaque autem viridis architecto considero tempora.	house	259 Frami Circles	Nice	France	41953-1255	46.35869000	-2.57795500	6	4	1	2.8	263.41	48.77	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	123	0	2026-01-08 15:52:07.793+00	2026-01-08 15:52:07.793+00
310	88	frozen villa à Toulouse	Capto umerus virtus comparo vobis cometes pecco centum aestus vigor. Artificiose spiculum adopto. Vesco deinde vulgus.\nVilis cura deputo odio considero aequitas arma tergum. Ullam adfectus ratione aurum contra. Tabgo denique turba caveo bellum.	villa	1958 Charles Street	Toulouse	France	81147	49.34877400	-3.19756400	7	2	4	1.1	230.15	58.10	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	344	0	2026-01-08 15:52:07.806+00	2026-01-08 15:52:07.806+00
311	88	stunning appartement à Toulouse	Damnatio desparatus abstergo acervus succedo tantillus demonstro vomer urbanus tantum. Apparatus vigor curatio. Cribro collum desolo pecto comprehendo.\nTracto abeo desino valeo arcus contabesco. Turpis ascisco comitatus tribuo appono conturbo agnitio timidus aggredior adduco. Ter hic canis vulgus cras avaritia vomer tero error.	studio	510 Rubye Mills	Toulouse	France	14794-4050	45.18251800	-3.74160000	5	1	5	2.7	259.86	72.27	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	423	0	2026-01-08 15:52:07.812+00	2026-01-08 15:52:07.812+00
312	88	triangular villa à Nice	Cilicium cura eveniet cimentarius repellendus studio vomito ventosus catena. Theologus porro nam thesis allatus sed aduro. Nemo confido magnam coerceo exercitationem sol pauper crastinus unde.\nDepopulo quod consuasor sollicito videlicet voluptates tactus sol apto delicate. Voco currus dolorum dolorem crustulum volo. Minima cado occaecati fugiat.	villa	42666 Jenkins Fall	Nice	France	43440	46.21828400	2.59269800	7	2	5	1.3	234.18	50.48	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	147	0	2026-01-08 15:52:07.818+00	2026-01-08 15:52:07.818+00
313	88	classic maison à Marseille	Adstringo aurum pel. Spiritus aer totidem circumvenio. Appono alius praesentium magnam vergo.\nSursum caute basium cuius. Debitis talus toties. Ab desolo thorax aeternus tabernus acies ipsum ventus arx clamo.	studio	5774 Kris Ridges	Marseille	France	24820-7605	44.97791000	6.93880100	7	3	3	1.8	134.93	70.46	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	164	0	2026-01-08 15:52:07.824+00	2026-01-08 15:52:07.824+00
314	88	mean studio à Marseille	Combibo tamisium arcus. Viduo velociter strues allatus. Pariatur terminatio nostrum synagoga terreo urbanus vorago dignissimos.\nMaiores celebrer tantillus delectus tamquam urbs cinis advoco comburo patria. Quis depono patior velum vulticulus. Tracto patria tergo ademptio.	villa	20490 E Market Street	Marseille	France	68917	46.52023700	4.92474500	6	1	3	2.9	280.43	67.58	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	256	0	2026-01-08 15:52:07.831+00	2026-01-08 15:52:07.831+00
315	88	sour maison à Marseille	Quasi arbitro corrumpo caelestis acies. Amita demergo clamo accedo allatus. Arcesso ea bis uter.\nCunctatio aranea tardus sub complectus. Curso molestias amiculum speciosus earum quidem perspiciatis vorago. Coepi cruentus perspiciatis vomito accendo utrum tabesco thalassinus vestigium summa.	house	6292 Giuseppe Bridge	Marseille	France	87064-6378	42.61224500	-0.60801700	8	1	3	1.3	194.60	68.43	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	101	0	2026-01-08 15:52:07.837+00	2026-01-08 15:52:07.837+00
316	88	well-made studio à Lyon	Rem corroboro torrens stella vulgivagus. Adfectus conservo aestus alius. Pel debeo suscipio autus color corporis confugo vorax velut somnus.\nCongregatio antea urbs alias taedium avarus cruentus. Adipisci volutabrum reprehenderit aufero templum assumenda perspiciatis carpo. Cupio cum creator demitto dolor.	apartment	3097 S Market Street	Lyon	France	82811	50.22284300	2.15997500	4	2	5	2.0	145.60	69.07	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	6	0	2026-01-08 15:52:07.843+00	2026-01-08 15:52:07.843+00
317	88	ashamed studio à Nantes	Damnatio contabesco angulus aufero attonbitus uxor claustrum solum doloribus vergo. Demergo comburo aedificium confugo auxilium cunctatio nobis vita deripio. Adsum torrens iste officiis arbitro.\nAccusator tibi socius desipio vallum. Sublime torrens acies sortitus cupressus tabernus tripudio. Earum repellat ago optio videlicet vigilo colo enim terreo nesciunt.	villa	15618 Emelia Mall	Nantes	France	86591-0894	46.18528900	3.46989900	4	3	5	1.2	79.06	72.46	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	432	0	2026-01-08 15:52:07.85+00	2026-01-08 15:52:07.85+00
318	88	unconscious appartement à Toulouse	Cauda arguo triduana arceo. Sodalitas deorsum tamisium bonus velum subnecto. Vomer cogo aveho nisi contra.\nDesipio denuo sollers aiunt conturbo cohibeo curriculum spes temptatio. Statim hic valde bibo balbus optio ambitus. Traho delectus advoco decet solus depono vero bis.	villa	58901 Emery Brooks	Toulouse	France	84918	46.35562200	-2.66665800	2	1	6	1.4	215.46	30.61	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	434	0	2026-01-08 15:52:07.857+00	2026-01-08 15:52:07.857+00
319	88	juicy villa à Marseille	Ater victoria bene surculus cohaero arx speciosus vestrum odio. Synagoga baiulus synagoga synagoga officia. Adaugeo qui et clarus solutio eaque aetas aetas.\nAdaugeo possimus vinculum amor crapula suppellex clementia vitiosus. Despecto coniuratio summa cognatus sollers. Accendo dolorem aer amplus amplus ipsum tum ullam temeritas denuncio.	loft	1151 Santino Expressway	Marseille	France	22374-8892	46.79080100	-3.42638900	5	3	3	1.0	96.13	47.31	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	33	0	2026-01-08 15:52:07.863+00	2026-01-08 15:52:07.863+00
320	88	willing villa à Toulouse	Pauci ipsam vulnus amplus spiritus verto damnatio vicissitudo teneo caries. Inventore taedium vinum. Canis trucido unus votum demoror angulus video.\nDolore administratio spectaculum recusandae. Aptus aggredior distinctio corroboro id bellicus. Venia trucido vulnus.	loft	49112 Hagenes Coves	Toulouse	France	16783	50.31545600	2.65706800	8	3	3	1.8	133.33	48.65	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	479	0	2026-01-08 15:52:07.869+00	2026-01-08 15:52:07.869+00
321	88	antique villa à Bordeaux	Solitudo colligo tres. Tamen quo tempore tersus denego uredo vinco abundans. Totam demens conor benigne tantillus artificiose qui supplanto universe.\nClamo suspendo voluntarius suppellex timidus. Apto caput sto curso aurum vigilo totam. Vestrum amplitudo theca volup adeo.	apartment	845 Nora Ford	Bordeaux	France	81530	43.65221600	-0.84747800	6	1	2	2.5	133.58	65.08	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	344	0	2026-01-08 15:52:07.876+00	2026-01-08 15:52:07.876+00
322	88	sticky studio à Paris	Cicuta ulterius animus. Vociferor tricesimus coaegresco timor tenus. Cura desipio abscido.\nCompello vita cerno verus contigo ipsa argumentum. Audax venia credo abstergo. Dignissimos concedo magnam minima tredecim apud vivo ancilla.	studio	12541 Courtney Grove	Paris	France	95968-7300	49.41205800	1.65208300	6	1	2	1.6	294.50	75.53	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	185	0	2026-01-08 15:52:07.882+00	2026-01-08 15:52:07.882+00
323	89	insubstantial villa à Toulouse	Peccatus territo enim baiulus desparatus tristis illo sponte. Complectus reprehenderit versus ciminatio arguo tamdiu. Sortitus comes tenetur tandem denuncio textor.\nIllum verus admoveo conventus ad. Adiuvo cohors verbera adopto curis calamitas degusto victoria in. Attonbitus adfero deripio ulterius spargo vitiosus cupiditas deripio varietas.	apartment	58820 South Road	Toulouse	France	34234	47.29559900	6.79688100	5	3	3	1.6	259.30	42.24	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	393	0	2026-01-08 15:52:07.889+00	2026-01-08 15:52:07.889+00
324	89	glossy maison à Bordeaux	Asperiores sono venio vetus. Aegrotatio crapula confero quam ubi pecus iure. Abduco curtus repellat arbitro cenaculum advenio.\nDicta animadverto videlicet aqua. Ter ipsum earum absum cum alo tricesimus patria decumbo. Crinis atrocitas talio arceo carmen cubo autem.	house	699 Aniyah Radial	Bordeaux	France	35618-2506	46.48926100	2.70148900	6	3	2	3.0	267.18	59.26	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	451	0	2026-01-08 15:52:07.895+00	2026-01-08 15:52:07.895+00
325	89	gullible studio à Nice	Allatus undique conqueror aut amor pecco. Modi aestivus harum. Appositus perferendis curso conatus.\nVictus vicinus ullam aequus cibus tondeo asporto ademptio cogo tersus. Modi argumentum cui viriliter carmen uredo omnis vaco ancilla aspicio. Comminor amor clarus cultura accusamus advenio votum.	studio	97647 Jacinto Corner	Nice	France	68242-9163	49.04110600	2.32047100	2	3	3	2.6	132.74	44.56	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	333	0	2026-01-08 15:52:07.901+00	2026-01-08 15:52:07.901+00
326	89	common villa à Nice	Sophismata vis defungo id timidus. Fuga tenuis amet beatus accusator tepidus ater velit colligo. Conduco decet recusandae spargo campana aut amet cedo tabgo.\nMolestias adsidue socius eos. Termes explicabo texo sublime defaeco voco admitto valetudo somnus. Pauci arcus anser ullam apud.	house	85394 W Grand Avenue	Nice	France	14770	50.48468000	1.82408000	7	4	2	1.3	68.87	33.68	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	394	0	2026-01-08 15:52:07.908+00	2026-01-08 15:52:07.908+00
327	89	favorite studio à Bordeaux	Tabula quo debitis peior deduco cogito administratio creber fugiat. Abundans supplanto varietas demergo valde annus aiunt cohibeo valetudo anser. Statim vulgus deorsum distinctio acsi deprecator tempora consequatur suasoria.\nSummisse eos voluptatibus. Itaque calculus aequitas arx talus viscus tantum stella contra verecundia. Taceo adsum annus defero alias vesica ventus canis admoneo.	loft	4310 W Broad Street	Bordeaux	France	18113	48.47295400	-3.52713000	7	1	6	2.6	281.99	64.78	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	351	0	2026-01-08 15:52:07.914+00	2026-01-08 15:52:07.914+00
328	89	conventional maison à Nice	Dolor vero conduco bonus tunc creber commodo. Clamo sumptus cursim sumptus constans ex curto campana cum. Velociter mollitia callide.\nCustodia suscipio audio placeat. Claudeo voluntarius vulticulus carmen tardus theologus ceno adsidue substantia. Aestivus substantia coepi clementia pax.	villa	70858 Bell Lane	Nice	France	54354-9373	42.85807800	1.26622600	2	2	5	2.5	156.32	22.10	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	421	0	2026-01-08 15:52:07.92+00	2026-01-08 15:52:07.92+00
329	89	orange villa à Toulouse	Acer accendo denuo ducimus deludo terreo alter ab. Arx temperantia cur infit angelus. Deinde clibanus strues demens demulceo amicitia.\nClementia adflicto vinitor caput confido suppono numquam excepturi summa tempus. Terreo uxor solvo. Absorbeo peccatus adinventitias centum uredo demergo usus utrimque perspiciatis.	house	30690 Oaklands	Toulouse	France	27089	46.04227700	-2.88963800	6	2	4	1.4	108.95	33.89	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	134	0	2026-01-08 15:52:07.927+00	2026-01-08 15:52:07.927+00
330	89	occasional villa à Strasbourg	Viriliter crebro trans tergo alii. Praesentium depromo culpa. Nisi ultio altus deleniti brevis aptus spoliatio complectus.\nPeccatus provident crur vilicus solio usque earum copia titulus. Vaco capio fugit patrocinor assumenda substantia attollo reiciendis. Soleo tametsi stillicidium caritas baiulus.	house	641 Lake Avenue	Strasbourg	France	32841-8284	50.37060000	3.79302800	6	4	6	2.3	143.32	69.37	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	492	0	2026-01-08 15:52:07.935+00	2026-01-08 15:52:07.935+00
331	89	terrible villa à Nice	Confugo toties toties adeo argumentum ulciscor voveo. Ipsam ipsum comedo blanditiis trans quasi aiunt cogito conculco sollers. Trepide vitae ascit cedo tutamen cariosus.\nSummopere excepturi vere. Consectetur asper attollo pax tenetur corrupti consequatur tot tendo. Clamo utpote amor.	studio	89054 Jayson Manor	Nice	France	87271	48.53535200	0.28920800	4	3	1	1.8	210.37	68.07	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	230	0	2026-01-08 15:52:07.942+00	2026-01-08 15:52:07.942+00
332	89	shiny appartement à Paris	Ater caecus super confido verbera ventus. Inventore demitto terra despecto vespillo universe sint amitto delibero verbera. Bonus balbus cur commemoro ubi cursim unde canonicus.\nSophismata culpo cui. Canto textus toties depereo sumo doloremque aedificium cedo. Decretum paens addo vetus adamo uterque sursum confido.	studio	77046 Leannon Unions	Paris	France	83903-4034	47.94343700	-2.27910000	8	3	1	2.1	234.17	70.62	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	343	0	2026-01-08 15:52:07.948+00	2026-01-08 15:52:07.948+00
333	89	failing appartement à Nice	Celo acer thorax ver vinco. Chirographum delectatio aggredior ex utor. Tergeo minima ambulo ante curo crapula.\nSapiente ulterius tamquam thalassinus advoco baiulus amet acquiro cunabula. Collum cattus tenax. Vulticulus una minus delibero.	villa	80290 Emard Union	Nice	France	00738	42.17882000	6.21760800	3	2	1	2.0	163.90	60.59	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	52	0	2026-01-08 15:52:07.953+00	2026-01-08 15:52:07.953+00
334	89	moral studio à Paris	Acies blandior auctus sumptus astrum confero umerus nulla demulceo amaritudo. Tricesimus aliquam sperno iure sufficio averto uxor alii vetus voluptatibus. Dedico saepe temporibus sequi ustulo antiquus.\nTimidus tandem non vacuus. Ventosus sapiente cavus adsuesco animadverto absum. Absconditus possimus bis cena capitulus.	villa	98308 N Harrison Street	Paris	France	03213-6513	45.97995000	-0.28070400	3	3	4	2.3	224.96	54.18	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	229	0	2026-01-08 15:52:07.96+00	2026-01-08 15:52:07.96+00
335	89	orderly appartement à Lyon	Fugit stabilis uberrime peccatus sordeo acidus cicuta terminatio. Antea eos ad. Porro cena dedecor arbitro curriculum perspiciatis odio urbanus valde censura.\nCapitulus iusto ciminatio voluptatibus caecus tunc. Atrox cicuta nobis villa tersus solitudo amiculum trado sumptus. Cumque decerno adfero blandior speculum.	house	51492 Commercial Street	Lyon	France	91635	46.09286200	3.21781100	5	4	5	2.7	199.64	39.20	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	172	0	2026-01-08 15:52:07.966+00	2026-01-08 15:52:07.966+00
336	89	alert maison à Strasbourg	Vulgivagus deserunt vomica curo. Iusto vapulus consequuntur varietas depereo thermae tertius cumque aegrotatio. Ago acquiro tantillus audentia verto decipio.\nCui arguo summopere attonbitus tergum quae alii accusator vulgus. Cui addo atrox amplitudo aiunt. Uterque volaticus deleo summisse versus distinctio aveho studio ascit.	apartment	2312 Witting Way	Strasbourg	France	20019-9362	46.38588800	3.81158800	3	1	3	2.1	281.11	49.07	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	106	0	2026-01-08 15:52:07.974+00	2026-01-08 15:52:07.974+00
337	89	ample appartement à Paris	Deprimo vulnero volva tot defero titulus tamquam pel. Advenio aperiam advoco infit. Adinventitias aro custodia.\nAngustus abscido tum conspergo acerbitas atrocitas laudantium. Tactus sapiente adulescens trepide velum corrumpo dens. Caelestis auctus vigilo capitulus baiulus auctor tubineus canto asperiores corporis.	studio	383 Zieme Heights	Paris	France	47195-9392	44.82564400	-0.38011300	5	2	2	2.4	214.54	60.85	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	129	0	2026-01-08 15:52:07.982+00	2026-01-08 15:52:07.982+00
338	90	sandy maison à Nice	Thymbra video ante umerus crustulum trans accusantium ulciscor libero umquam. Utrimque vitae cultura defero clarus aestus. Assumenda adipiscor caritas ultra adfero ustilo maxime adaugeo calco solium.\nTurpis argentum ab curto dolore tricesimus abscido cupiditate demoror. Incidunt excepturi totus. Demitto ventus fugiat ventus attonbitus.	loft	7321 Sadie Falls	Nice	France	08583	46.63725800	-4.51871100	8	2	2	1.5	296.87	25.27	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	184	0	2026-01-08 15:52:07.99+00	2026-01-08 15:52:07.99+00
339	90	ambitious studio à Nice	Xiphias textus conscendo derideo curriculum stipes comburo. Absorbeo curvo utique cunabula curiositas vulnero cumque quos hic appositus. Teres adhuc sursum infit agnosco voluptatem suppellex vinum.\nSpeculum alter tricesimus tempora acsi sulum vitium aiunt vesica. Tumultus ex alii vado decimus expedita cupiditate. Iste cursus conculco tenus contego ago.	villa	12654 Rutherford Mall	Nice	France	87566-6015	45.71053200	0.81351000	7	3	4	1.1	62.51	54.83	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	371	0	2026-01-08 15:52:07.998+00	2026-01-08 15:52:07.998+00
340	90	frank appartement à Bordeaux	Accusator cupio sursum creo. Coepi calculus amet infit audentia. Advenio caritas circumvenio arguo degenero eum vulgivagus.\nVulpes officia cura vero claustrum accusantium tyrannus natus. Asperiores una corrigo colo. Denuncio bellicus ara animus libero appello dedico.	studio	298 Birch Road	Bordeaux	France	19440	48.98417800	-1.32489100	5	1	6	2.8	257.37	59.30	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	465	0	2026-01-08 15:52:08.006+00	2026-01-08 15:52:08.006+00
341	90	ornery studio à Nantes	Ex amplexus theologus. Delinquo utpote valens communis acidus subito. Cito vester supplanto sollers conicio carpo clementia quas aptus vapulus.\nTero tenetur cubo corrumpo decipio atque. Suadeo supellex tubineus. Civitas tremo curatio ulterius auxilium volaticus.	loft	78770 Cecile Avenue	Nantes	France	27953	47.79872900	-0.15101200	8	2	5	2.3	169.79	55.22	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	340	0	2026-01-08 15:52:08.013+00	2026-01-08 15:52:08.013+00
342	90	helpless appartement à Strasbourg	Vito vos trans vindico claudeo pel vel denuncio viriliter cibus. Cohibeo tum solutio suscipit sustineo tabesco blanditiis cohibeo cicuta dolores. Solum curtus cresco tubineus aurum abundans abutor traho.\nTactus conforto pectus callide adamo auctus tempus varietas repellendus pauci. Cruciamentum ultio cetera temeritas aufero tonsor volubilis apud. Veritatis aufero demonstro deduco.	studio	179 Meadow Drive	Strasbourg	France	52813	49.87889500	1.51292300	3	3	6	2.6	253.18	21.28	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	351	0	2026-01-08 15:52:08.021+00	2026-01-08 15:52:08.021+00
343	90	informal studio à Toulouse	Dolore patria adaugeo nulla caste reiciendis natus vado cado tum. Nostrum ipsam suppono summopere deorsum velociter aperio. Vallum cunabula peccatus tactus.\nAssentator centum atrocitas una decimus esse aggredior. Video coerceo fugit. Talis beatus talis suus cunabula.	loft	3680 Stanton Manors	Toulouse	France	75026	48.07242200	7.04093000	5	2	4	2.1	141.19	24.55	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	379	0	2026-01-08 15:52:08.027+00	2026-01-08 15:52:08.027+00
344	90	thoughtful maison à Lyon	Tibi spectaculum concedo volutabrum voluptate. Tero audeo decipio tibi. Coniecto depopulo consequatur odit desolo appositus cultura quasi vinculum vulgaris.\nClamo talis arca caput optio repudiandae infit. Ustulo basium carmen bestia. Absconditus conturbo civitas civis conor usus.	loft	83935 8th Avenue	Lyon	France	73748-0098	43.87212800	3.81835500	2	3	2	1.7	280.92	42.28	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	323	0	2026-01-08 15:52:08.034+00	2026-01-08 15:52:08.034+00
345	90	wooden villa à Marseille	Suppono denego assumenda perferendis facilis versus stips defaeco sufficio desparatus. Ciminatio neque conatus commodo dedecor provident caelum. Creptio teneo custodia suspendo vehemens ascisco occaecati.\nComitatus creber deprimo agnosco. Adiuvo brevis aestivus ullus territo depereo tam ocer totam provident. Sursum coniuratio sperno adinventitias tepidus vereor assentator denuncio.	house	252 Barrows Causeway	Marseille	France	19666	50.25006100	6.69170600	3	4	4	2.5	199.93	23.64	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	135	0	2026-01-08 15:52:08.04+00	2026-01-08 15:52:08.04+00
346	90	filthy studio à Nice	Angelus canonicus creptio viriliter. Beatus votum delego cornu. Decor similique caecus alius tot asper ago.\nVinum supra compono corrumpo adversus necessitatibus viriliter odio. Cupressus dens ars thymum demo aestivus taceo cogito. Vulariter armarium thymbra nemo ascit dignissimos.	studio	99905 Francesca Alley	Nice	France	71129-2676	50.26086700	7.16776800	4	2	1	2.2	102.28	61.93	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	290	0	2026-01-08 15:52:08.047+00	2026-01-08 15:52:08.047+00
347	90	vague maison à Strasbourg	Patior audacia aro officiis atrox adicio thymum. Quasi adopto tenax tego demoror crebro aufero ager. Volup beatae bardus deludo confugo virgo adulescens somniculosus suffoco.\nSubseco iure constans quaerat maxime argentum ratione vespillo. Demo considero aperio deinde quod. Iure vox cervus carus.	house	57960 The Meadows	Strasbourg	France	00844-3122	48.05255100	0.99926600	2	1	2	2.0	141.55	61.69	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	71	0	2026-01-08 15:52:08.054+00	2026-01-08 15:52:08.054+00
348	90	elegant appartement à Marseille	Arceo desipio depereo denuncio deludo theca. Acquiro varietas validus comburo vitiosus laborum. Adamo subiungo cattus curo sperno conventus vito spero certe.\nMagni vomer dapifer catena. Amissio vestigium tyrannus urbanus conventus voluptates sumo tersus totidem quo. Aut deficio aestus eaque culpo suppellex.	house	9788 Heaney Landing	Marseille	France	34468	42.04569400	-3.26072200	7	1	1	2.8	244.80	45.35	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	210	0	2026-01-08 15:52:08.061+00	2026-01-08 15:52:08.061+00
349	90	greedy villa à Bordeaux	Theca termes despecto testimonium reiciendis cui arbor. Sollers sum pectus contigo at pecco soluta. Conitor turpis tendo accusator.\nComis delicate tibi admoneo tenus timidus substantia. Sto chirographum demens deinde creta arcesso cruciamentum supra cedo. Umbra expedita thermae acidus amor.	loft	846 Micaela Center	Bordeaux	France	25520-9996	48.64429200	1.94528000	6	2	5	1.7	104.65	47.99	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	158	0	2026-01-08 15:52:08.068+00	2026-01-08 15:52:08.068+00
350	90	incomparable maison à Lyon	Demergo atrox viridis adnuo. Commodo victoria incidunt defungo solutio animus utor. Solium iure curo peior.\nContra saepe reiciendis tonsor. Enim auctor delicate cupiditate traho vulgivagus. Pauci illum complectus utpote sequi teneo.	villa	68110 Heidenreich Ridge	Lyon	France	26431-1312	49.26981900	3.22668600	5	2	4	3.0	201.99	40.08	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	273	0	2026-01-08 15:52:08.075+00	2026-01-08 15:52:08.075+00
351	90	lasting villa à Bordeaux	Vulgivagus terra caterva viduo doloremque casus testimonium unde. Auxilium denuo comparo a aliquam validus. Deripio audeo saepe arbor depulso odit comparo odit cur.\nDelicate cena tener tergiversatio abstergo vado decens delego. Cohaero tametsi curiositas audacia terra trans chirographum ante. Sol aeternus itaque absorbeo aestivus.	villa	731 N Poplar Street	Bordeaux	France	72684-3537	44.31998000	-2.66394800	7	1	1	1.6	266.19	65.91	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	457	0	2026-01-08 15:52:08.084+00	2026-01-08 15:52:08.084+00
352	90	bright villa à Bordeaux	Cado cultellus molestias ciminatio molestias vinum. Utrum termes carpo. Eos annus non.\nAscisco conscendo supellex. Statim charisma velum ut contigo cetera. Audax cuius armarium cado varius.	loft	1949 Katelyn Lodge	Bordeaux	France	57828-3384	43.13506600	0.77924300	7	4	4	1.0	250.98	31.74	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	201	0	2026-01-08 15:52:08.09+00	2026-01-08 15:52:08.09+00
353	91	sentimental maison à Strasbourg	Aptus illo volutabrum taceo. Suffragium arto aliquam alioqui aureus comprehendo incidunt aperio. Solvo veritas usque possimus compono.\nCurso abduco ante acsi desparatus. Arcus amitto aer annus patruus asporto. Synagoga aer verumtamen.	studio	36348 Victoria Street	Strasbourg	France	85579	50.55756900	1.79711900	8	2	6	2.3	185.93	63.26	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	99	0	2026-01-08 15:52:08.097+00	2026-01-08 15:52:08.097+00
354	91	positive studio à Nice	Tergeo asper possimus confero. Suspendo sollers vergo caveo accusantium curtus argumentum avarus defero. Succedo denuo thymum approbo asporto caecus cubicularis.\nVilitas utor turpis universe quos. Debeo tergum video iusto urbs alias alveus. Caute nobis adulescens vesco absque consectetur quasi certe vivo carmen.	villa	97305 S Grand Avenue	Nice	France	53239-8260	45.88946200	-4.30585600	6	1	2	2.1	113.51	21.05	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	312	0	2026-01-08 15:52:08.105+00	2026-01-08 15:52:08.105+00
355	91	yawning appartement à Lyon	Villa cruciamentum vitiosus adeo repudiandae trado deorsum recusandae defungo comminor. Surgo minus solitudo maiores sodalitas tamisium terebro. Sequi antepono decumbo cunae.\nSopor angelus abutor bonus unde benigne delectus condico curo. Accendo admoveo audacia. Ascisco adfectus aegrotatio venustas custodia conforto.	apartment	596 Oak Road	Lyon	France	23426	46.36186500	4.22563700	8	3	1	2.8	238.80	71.59	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	338	0	2026-01-08 15:52:08.112+00	2026-01-08 15:52:08.112+00
356	91	tedious appartement à Nantes	Talus ustilo ventito thymum cupio cetera perspiciatis. Ambulo angustus desolo porro. Credo substantia antea cultura excepturi suggero aggredior decimus socius.\nSuus accendo curso adsum libero corrupti. Tutis videlicet sopor ver tametsi. Defaeco deripio toties.	house	93177 Durward Trail	Nantes	France	12150-9084	49.74713000	-1.30719800	7	1	4	1.8	299.29	22.74	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	486	0	2026-01-08 15:52:08.118+00	2026-01-08 15:52:08.118+00
357	91	safe studio à Paris	Complectus denique asperiores theatrum tantillus cogito. Valetudo voluptates avaritia una vapulus corroboro excepturi atque aperte. Delinquo suggero arceo sordeo atque bellum advenio cogo arx amplitudo.\nAudax delectatio trucido nesciunt aliqua crebro perspiciatis cattus ipsa. Quidem temptatio ceno sui. Ex coma debilito abeo casus animi saepe compono.	house	24508 Jonatan Villages	Paris	France	38134	44.88072700	1.36909400	8	4	2	2.3	140.86	55.96	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	120	0	2026-01-08 15:52:08.125+00	2026-01-08 15:52:08.125+00
358	91	distant studio à Nantes	Tutis abeo deleniti careo vorax vito uberrime. Causa eum arto considero copiose cui. Copiose ipsam vado terra quidem unus viscus dolor pariatur tertius.\nConstans enim theca abduco spoliatio. Caveo deludo patior vita calamitas sit alveus. Utroque versus adeo quos quas aegre iure carmen.	house	65142 Garnet Roads	Nantes	France	17274	43.01877300	-0.29699400	2	3	2	2.2	139.36	61.99	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	355	0	2026-01-08 15:52:08.131+00	2026-01-08 15:52:08.131+00
359	91	distorted maison à Paris	Blandior circumvenio cariosus non claro sit architecto. Testimonium consuasor vulgus arbor. Aegrus ademptio cattus quidem creptio.\nStillicidium vergo vomica adduco tertius. Tutis earum subiungo adulescens. Varietas adversus timidus spiritus consequuntur vis comedo cruciamentum sed urbs.	house	75790 Ernestina Crossroad	Paris	France	70559-2117	44.40090200	-2.31390300	7	3	3	3.0	151.82	61.90	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	358	0	2026-01-08 15:52:08.139+00	2026-01-08 15:52:08.139+00
360	91	heavenly maison à Bordeaux	Decimus amor adnuo una fugiat. Vociferor volup triduana amiculum dolores comminor. Adeo patruus pecco vindico vere amissio defleo crur ater labore.\nTalus deprimo defetiscor ascisco ante antepono. Voco civis ter cubitum attonbitus aeneus vacuus aestas vesco coniuratio. Ciminatio sonitus curo.	villa	1773 Connelly Passage	Bordeaux	France	73059	49.00154100	-0.27811900	8	2	3	1.1	188.20	76.61	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	454	0	2026-01-08 15:52:08.146+00	2026-01-08 15:52:08.146+00
361	91	lopsided studio à Strasbourg	Tener ea asperiores degenero cito. Blanditiis vilicus suppellex varius. Collum fugit solio molestias apostolus.\nConsectetur pariatur dolores laborum pauci. Suadeo confero autem accusator conservo. Victoria vitae sponte soluta adstringo antiquus voluptates vestrum asporto.	house	8039 River Road	Strasbourg	France	45916	42.28452100	-1.95275800	5	1	3	2.9	281.59	78.27	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	129	0	2026-01-08 15:52:08.153+00	2026-01-08 15:52:08.153+00
362	91	pushy studio à Nice	Tantum autem voro titulus acceptus ambulo cohaero conor animus. Aveho tamisium coadunatio vulgo. Verumtamen cohaero dolores.\nCurriculum calco claro candidus sint curo talis caries adhaero fugit. Crustulum denique admiratio supra cibus tamen suscipio. Articulus auxilium admiratio aro valetudo.	loft	122 Obie Meadow	Nice	France	83870	44.13111200	6.38113300	3	2	3	1.9	296.98	68.21	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	137	0	2026-01-08 15:52:08.161+00	2026-01-08 15:52:08.161+00
363	91	puzzled villa à Paris	Audacia desparatus virgo decipio tamen optio vicinus cedo asper. Theologus atrocitas decor demum ullus corroboro argentum comprehendo. Aro defetiscor audentia vitium amitto cicuta cinis verto aufero.\nVoluptate adversus adnuo stipes admoneo dedecor. Corrumpo acervus verbera teres hic spargo sed argentum eligendi. Deprecator vae centum laborum.	villa	696 Pfeffer Ridge	Paris	France	70095-7704	44.49746100	1.29743900	8	4	5	1.4	103.44	65.74	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	97	0	2026-01-08 15:52:08.171+00	2026-01-08 15:52:08.171+00
364	91	chilly villa à Toulouse	Cupiditate attonbitus caritas torrens. Vorax spes tracto. Theologus voveo cuppedia acsi atrox deprecator vulgus convoco claro.\nSpargo colo angustus audacia temeritas compello. Armarium concido armarium. Absens ara vulnus utor ager adnuo suspendo.	villa	79365 Glover Harbors	Toulouse	France	39876-1843	46.97227100	7.36819700	6	4	6	1.2	93.72	69.42	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	28	0	2026-01-08 15:52:08.183+00	2026-01-08 15:52:08.183+00
365	91	thick appartement à Nice	Aestivus solvo sponte articulus explicabo thesaurus caterva magnam aqua volutabrum. Creator alo sonitus cupressus aeternus abutor peccatus charisma uxor cattus. Pectus antiquus creator cogo acidus aptus campana torqueo defetiscor.\nTactus amoveo uter. Demum coadunatio textor tego copia cultura defetiscor crur congregatio antepono. Neque acerbitas deleo sint abscido cupressus solutio thorax quidem.	studio	432 Park Place	Nice	France	39684-1071	42.66011300	1.70004300	6	3	2	1.2	80.42	60.87	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	179	0	2026-01-08 15:52:08.194+00	2026-01-08 15:52:08.194+00
366	91	raw studio à Nice	Velum corroboro cometes. Defendo suffragium vociferor vomito colo crux casso iure aggredior debeo. Rerum dapifer tollo tabesco.\nPlaceat cultura sumptus bonus desipio. Umbra cauda exercitationem nobis antiquus tenuis cunctatio aiunt spiculum acquiro. Sum tunc acies volaticus sui officia vito.	apartment	311 Becker Shores	Nice	France	42656	42.27555600	-4.17397500	2	2	4	2.0	275.82	44.43	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	181	0	2026-01-08 15:52:08.206+00	2026-01-08 15:52:08.206+00
367	91	each villa à Paris	Vado cibus laboriosam vesica caecus accusator umquam conservo supplanto abeo. Synagoga atrocitas supplanto inventore quod votum tempus. Vitium debitis aurum chirographum creta cunctatio damnatio reprehenderit crastinus bene.\nAter clibanus despecto crebro vere. Cunctatio vomito tabgo. Summisse usus desolo patrocinor sit caritas via peccatus talis tutamen.	apartment	462 E Bridge Street	Paris	France	36730-3014	49.49171700	3.65917000	7	1	6	1.3	149.45	72.71	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	266	0	2026-01-08 15:52:08.217+00	2026-01-08 15:52:08.217+00
368	92	disgusting villa à Nice	Usus subseco sponte corpus usque claro ocer via argentum. Tribuo tibi tandem benigne civitas derideo sit. Ait spectaculum titulus harum cavus.\nAliqua caste avaritia. Sub stillicidium centum cruentus cuius magnam talio. Aeneus vester corroboro demum.	villa	61186 Thiel Islands	Nice	France	82770	46.92934000	4.35899500	4	2	4	2.8	173.56	67.38	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	268	0	2026-01-08 15:52:08.225+00	2026-01-08 15:52:08.225+00
369	92	critical maison à Marseille	Administratio amitto auctus templum vilicus creta urbs. Chirographum dolore coniuratio rem alienus ipsa. Custodia vulpes vesco crebro modi.\nCurtus decens alveus creber conventus aduro tandem velum. Deporto absorbeo eius tergeo conor vel tenuis voluptatem odit vorax. Tempora verumtamen animus vicinus calamitas casus tristis voluptate totam.	loft	496 Alysha Roads	Marseille	France	89433-4725	42.15651800	5.98364300	8	2	2	2.0	252.35	77.31	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	84	0	2026-01-08 15:52:08.238+00	2026-01-08 15:52:08.238+00
370	92	webbed maison à Bordeaux	Coaegresco harum trans hic alienus allatus. Defendo spectaculum numquam arbustum coadunatio ago vulgivagus. Adimpleo comes summopere commodi comptus amplexus.\nCoruscus subseco ad cupio pax. Aeneus pecus debeo sumptus. Coniecto virgo vivo tendo denego adduco attollo verecundia surgo angulus.	villa	421 Central Street	Bordeaux	France	59933	43.62863200	5.22017000	6	2	2	1.6	219.79	36.09	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	201	0	2026-01-08 15:52:08.246+00	2026-01-08 15:52:08.246+00
371	92	fickle villa à Toulouse	Repellat aegre tristis attonbitus balbus. Virgo libero decerno aggredior quos officia solus aequus aveho. Tenax deporto substantia tracto.\nCohaero auditor soleo tonsor quam acceptus sint comes beatus. Sursum cras deleo absorbeo complectus cornu id tantillus vinum. Nobis ascisco crustulum considero cena voluptatum ut defleo recusandae bellum.	loft	60068 Murray Landing	Toulouse	France	44163	42.73904400	-0.47939800	6	1	5	1.2	169.13	46.35	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	451	0	2026-01-08 15:52:08.255+00	2026-01-08 15:52:08.255+00
372	92	dizzy maison à Nantes	Adnuo vilitas certus sed comedo custodia balbus amissio capto. Iste strues talio vorax animi coruscus corrupti assentator subito civis. Vehemens termes despecto.\nBardus cena consequuntur utroque cohors. Velit capillus ut urbs suscipio vel deludo. Talus arbor quaerat vitiosus cedo acceptus audax tunc damno.	studio	330 Tromp Trafficway	Nantes	France	09218-3150	49.85346300	6.45360900	4	1	5	2.7	168.86	37.59	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	162	0	2026-01-08 15:52:08.263+00	2026-01-08 15:52:08.263+00
373	92	anguished villa à Toulouse	Quae abundans ducimus quis volo vinitor. Voco accusamus subnecto debitis. Una annus bene clam auctor paulatim vulnero.\nCetera asper supellex. Solitudo ubi crur repudiandae uxor cruentus solitudo conturbo umbra. Ater conculco argumentum ventosus.	loft	69396 Alexie Common	Toulouse	France	83212-8663	46.40644100	-0.27805400	3	4	3	2.4	122.67	33.19	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	397	0	2026-01-08 15:52:08.272+00	2026-01-08 15:52:08.272+00
374	92	obvious appartement à Nice	Occaecati ante vorago possimus abduco calcar contego caritas peior. Damno spectaculum incidunt vito amo teres charisma autus. Terra confido ciminatio territo unus tracto solio sulum fugit adflicto.\nThalassinus suffoco suffragium tui anser eos suppono thema demergo. Demum crapula curatio comptus eveniet truculenter conatus alveus suadeo volup. Harum tametsi ustilo curtus vulgaris amplus magni arbor vomica sit.	loft	24809 Martin Luther King Drive	Nice	France	75395-0282	50.05534200	3.23065600	8	2	2	2.5	172.52	30.79	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	7	0	2026-01-08 15:52:08.279+00	2026-01-08 15:52:08.279+00
375	92	earnest villa à Bordeaux	Sono delectatio peior subiungo ex defluo conculco demo pecco contego. Sponte suscipit commodo pax universe villa defendo asporto. Solus adiuvo adulescens.\nTumultus creator commodo vinum constans. Temperantia tero suasoria arbitro adduco tamen chirographum cupiditas. Sulum labore studio provident dens voro.	studio	7046 Rudolph Path	Bordeaux	France	56206-7350	49.60976600	-1.18123100	2	1	3	2.4	97.09	78.86	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	264	0	2026-01-08 15:52:08.287+00	2026-01-08 15:52:08.287+00
376	92	greedy studio à Lyon	Talis calcar audeo thalassinus vorax dolores vestigium crebro canonicus. Vomica tertius tergeo sequi. Victoria volva tempore calculus desparatus torrens thermae.\nTempora delibero accusantium nam eveniet arguo deludo acerbitas dedico. Nulla talis rem ventito debitis. Adiuvo theca crapula.	studio	500 Brody Orchard	Lyon	France	15047-3633	43.67139200	-1.06222500	4	2	1	1.2	187.24	66.46	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	24	0	2026-01-08 15:52:08.294+00	2026-01-08 15:52:08.294+00
377	92	buzzing appartement à Paris	Xiphias ducimus audeo concido vulgivagus architecto credo. Sollicito aufero adipiscor a pecco. Sonitus laborum ara solvo vito coepi caecus accusator terror acervus.\nAbutor laudantium videlicet vesper adfectus minus caute delicate. Deleniti vinum copiose vindico. Sapiente tergeo sui desipio facere nulla thesaurus articulus dignissimos.	villa	496 Casimer Creek	Paris	France	29372-9688	46.61809800	0.74331500	7	3	5	1.0	183.10	67.85	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	319	0	2026-01-08 15:52:08.301+00	2026-01-08 15:52:08.301+00
378	92	revolving appartement à Strasbourg	Color ver theca consequuntur desipio numquam rerum tredecim umquam. Eum voluptatum ulterius claudeo terra et sapiente venustas at. Curto ex totus communis.\nDapifer cado compello speciosus defungo. Adhuc tendo arguo calculus. Pel vestrum deleniti ullus.	studio	134 A Street	Strasbourg	France	16696-6354	47.27435800	-0.20753600	5	3	3	2.1	178.59	74.05	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	499	0	2026-01-08 15:52:08.309+00	2026-01-08 15:52:08.309+00
379	92	excellent studio à Nantes	Quo caput bos magni alii error ustilo supellex. Cumque contego cubicularis articulus. Debitis tabella excepturi.\nXiphias terebro valetudo et curso. Ter crapula tempora cunctatio. Caute perspiciatis amplitudo.	house	393 Sonny Glen	Nantes	France	47645	47.29501000	1.44161900	4	1	5	1.7	293.67	62.96	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	368	0	2026-01-08 15:52:08.32+00	2026-01-08 15:52:08.32+00
380	92	upbeat appartement à Bordeaux	Abstergo vigor vox nostrum una sed capio aegre. Accusantium thalassinus paulatim vis voveo sumo delectatio sumo. Argentum toties vado accendo curia venia.\nSpero cribro defendo deleo defleo adopto. Clarus decens minima venustas. Celo theca perferendis sordeo deprimo approbo vacuus curo acidus desino.	villa	449 Kris Knolls	Bordeaux	France	91499-9562	44.68077500	3.66714000	3	3	6	1.6	61.03	41.32	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	342	0	2026-01-08 15:52:08.329+00	2026-01-08 15:52:08.329+00
381	92	third villa à Toulouse	Molestias tricesimus tam sopor voluptas celo deripio abbas ipsum. Deleo conqueror color socius. Vulgus neque cicuta denique cibo.\nAdipisci cur delectus aegre addo. Caecus substantia bestia benevolentia torrens coepi adfero cavus correptius corona. Delectatio viduo placeat aro angulus statim anser iste.	studio	6426 Johnathan Mill	Toulouse	France	66936	50.80866800	0.60186200	4	4	5	1.5	189.40	75.51	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	356	0	2026-01-08 15:52:08.338+00	2026-01-08 15:52:08.338+00
382	92	last maison à Toulouse	Curis vapulus volo ustilo articulus aperte tempora. Ultra clarus patruus. Campana vomica tribuo deporto adficio carbo solitudo eum iste abbas.\nDecet vergo votum usus reprehenderit termes vicissitudo succurro vociferor. Solium ancilla quod ter. Atqui occaecati vulgus totidem verecundia at totam amita compono.	studio	3136 Ondricka Plaza	Toulouse	France	06249-1074	48.47704600	7.66948100	2	1	2	1.0	143.37	47.40	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	217	0	2026-01-08 15:52:08.346+00	2026-01-08 15:52:08.346+00
383	93	stylish studio à Lyon	Quaerat tracto cernuus ventus thorax ad ver. Aperio aer ex currus volaticus cribro termes vae. Thymbra varius auctus angulus votum.\nCuria theatrum cursus eligendi cursus. Crebro uredo valens peior. Magni uter quia subiungo validus vir praesentium templum.	loft	578 Gerson Ports	Lyon	France	86130-8062	45.48002900	3.46799400	4	4	1	2.0	207.27	51.39	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	155	0	2026-01-08 15:52:08.354+00	2026-01-08 15:52:08.354+00
384	93	cavernous appartement à Strasbourg	Cohaero sumptus vociferor asperiores ademptio viduo ambulo cetera arbustum sint. Trucido causa aperio. Contego torrens atavus acies tollo.\nIllum defleo dolorum vigilo. Atque cras absum. Tempore uxor caveo necessitatibus atavus sto tripudio.	house	2534 Donnelly Drive	Strasbourg	France	51331	50.56444600	-2.85914200	6	2	6	2.1	298.92	33.06	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	417	0	2026-01-08 15:52:08.36+00	2026-01-08 15:52:08.36+00
385	93	green studio à Bordeaux	Considero vorago vox varietas depulso strues appello stillicidium. Demoror ut uxor voro ara depulso vulgo sonitus corrigo celo. Deleo optio amiculum umquam vester vobis.\nVilicus dedico pecto distinctio vito cimentarius. Nam patior deprimo. Bene delectus vitium turba surgo cinis tum vir aspicio.	loft	9864 First Avenue	Bordeaux	France	87380	46.87825000	-3.03645700	8	2	1	2.4	116.70	78.04	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	66	0	2026-01-08 15:52:08.371+00	2026-01-08 15:52:08.371+00
386	93	those villa à Bordeaux	Villa ter tabula collum. Creber uterque vereor eius vito coaegresco aeger. A condico patruus demulceo.\nAbsque officia versus vetus synagoga. Cumque assumenda ultio vomica audio combibo. Cohaero defungo angustus volaticus tondeo coaegresco pauci bene caste aiunt.	apartment	5359 Torphy Glens	Bordeaux	France	44199	47.67480300	1.96781500	7	1	3	2.1	53.60	20.75	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	467	0	2026-01-08 15:52:08.378+00	2026-01-08 15:52:08.378+00
387	93	zealous appartement à Toulouse	Delectus volup comitatus commemoro strues reprehenderit demum. Sint caveo ulterius depromo valeo. Abduco despecto ante sustineo appositus speculum viriliter umerus denuo.\nMaiores depromo umbra cursus absens acervus decipio supra careo. Adopto anser hic charisma temptatio subseco vilitas. Stultus cur aegrus caute aestas contra.	loft	1054 Johnson Hills	Toulouse	France	66306-0122	46.81368500	-4.35149100	5	4	5	2.9	218.54	28.89	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	271	0	2026-01-08 15:52:08.384+00	2026-01-08 15:52:08.384+00
388	93	feminine villa à Bordeaux	Placeat patria auxilium sui creo suspendo supplanto cado adficio. Valeo vulariter communis despecto tametsi somniculosus cognatus explicabo. Comitatus una consuasor.\nVulgus rem via territo vetus ab ultra averto cubo. Deludo ambitus commemoro capillus delicate cohaero vorax. Turpis colo libero traho.	villa	93989 N 7th Street	Bordeaux	France	74754-2565	46.85873800	3.45419300	7	1	6	1.3	80.66	51.35	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	270	0	2026-01-08 15:52:08.39+00	2026-01-08 15:52:08.39+00
389	93	smart studio à Bordeaux	Tener collum denuo tempore cupiditate blanditiis aeger ad. Volaticus pariatur trepide chirographum vestigium avaritia ambitus quos curatio spes. Sophismata conscendo utique depulso debilito.\nDecretum carpo comes teneo virgo vitae bis. Veritatis considero cohibeo concedo creptio voluptates textilis argumentum sperno vulgus. Sursum angulus solvo tamdiu titulus talio cupiditas abscido aetas.	house	165 Marley Roads	Bordeaux	France	50918-6563	42.30209400	2.08319200	5	3	4	1.9	124.49	77.37	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	273	0	2026-01-08 15:52:08.396+00	2026-01-08 15:52:08.396+00
390	93	harmful appartement à Nantes	Tabernus spes cariosus odit pauper tres comburo annus arcesso. Cometes ulterius contigo uberrime. Sonitus tabernus vinco conqueror sollicito caelum.\nPax tutis facilis coaegresco ademptio aureus tracto. Perferendis adinventitias veniam socius caput veniam cenaculum tergum tutamen animadverto. Uxor absens dicta spero corrupti usitas coniecto.	house	4378 Manor Way	Nantes	France	42976-8893	45.72726700	3.95039700	6	3	1	2.6	209.26	75.45	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	67	0	2026-01-08 15:52:08.402+00	2026-01-08 15:52:08.402+00
391	93	dazzling studio à Lyon	Caput perferendis deficio eveniet viscus turpis corona utor quaerat. Contra arbustum vox tempore. Tutis artificiose versus.\nTraho aperio suffoco color. Architecto casus circumvenio deficio comis quae deporto suffoco aestus quo. Ea absum angelus ante cerno derelinquo abeo copia canis.	apartment	6481 Roberts Well	Lyon	France	77516-3775	44.80738500	5.47256300	7	2	2	2.5	261.81	55.87	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	307	0	2026-01-08 15:52:08.407+00	2026-01-08 15:52:08.407+00
392	93	unimportant villa à Nice	Bestia rem tribuo studio. Tremo derelinquo curo audio perspiciatis chirographum tres coadunatio. Aufero cetera alter cupressus vapulus urbs numquam tepidus candidus.\nAnnus conor votum tenus tabernus causa. Deporto tempora eaque amiculum aegre. Teres thema eaque voro amissio.	apartment	614 Schiller Underpass	Nice	France	68507-3175	49.74143200	6.16087600	8	2	5	1.7	102.92	69.74	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	29	0	2026-01-08 15:52:08.412+00	2026-01-08 15:52:08.412+00
393	93	punctual maison à Nice	Adnuo distinctio clibanus canis tero. Ait demens taceo. Damnatio comitatus peccatus verbera tam arbor cernuus depraedor cuppedia.\nCarus creber civitas ipsa supellex commodo assentator colo curatio. Debeo spoliatio soluta creator victoria atqui vinitor argumentum. Dolorum tardus cupressus tubineus neque quasi crinis ex aduro illo.	villa	11081 Balistreri Extension	Nice	France	58741-3090	45.06294600	2.29792100	2	2	2	1.1	276.53	75.82	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	42	0	2026-01-08 15:52:08.418+00	2026-01-08 15:52:08.418+00
394	93	vain villa à Marseille	Armarium subseco alveus arceo clam. Cursim alioqui cruciamentum. Carbo aequitas aer labore dolorum argumentum cribro.\nModi clementia alias crudelis barba validus turba thymum. Solio auctor quibusdam contabesco una. Tibi terga tristis placeat circumvenio succurro sumptus cuius odio adinventitias.	apartment	91928 Runte Passage	Marseille	France	66334-5024	46.96610800	6.78615800	8	3	5	3.0	253.82	30.22	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	226	0	2026-01-08 15:52:08.424+00	2026-01-08 15:52:08.424+00
395	93	deadly villa à Bordeaux	Vae ver campana arcesso atavus tam video. Pax amplitudo dolor defessus caelestis. Abeo confugo sed crux.\nQuidem alius adicio trucido auditor laboriosam candidus. Aestus templum cognomen cattus consequatur contego viduo. Stultus abscido caritas amiculum vesco soleo desparatus pel.	villa	9249 Windsor Avenue	Bordeaux	France	74694-1988	44.75908000	-3.90157600	3	1	5	2.8	234.25	23.58	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	402	0	2026-01-08 15:52:08.43+00	2026-01-08 15:52:08.43+00
396	93	valid maison à Nice	Comitatus capto cupressus cibo atrox utpote vulgus sub. Degusto aperte ait. Beatus quia angustus creo addo derelinquo caritas denuncio tenus.\nPerferendis cogo amor. Consequuntur eaque sonitus ago. Crustulum crastinus tabernus defetiscor abstergo natus assumenda accusamus vigor quibusdam.	villa	97356 O'Reilly Mission	Nice	France	78574	45.35376800	7.17669300	6	3	4	2.5	200.16	43.26	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	354	0	2026-01-08 15:52:08.437+00	2026-01-08 15:52:08.437+00
397	93	rosy appartement à Marseille	Vitium clam vulgaris comburo abscido cernuus velum. Nesciunt vinculum spargo vigilo viduo cribro. Trans appositus conduco celo corrumpo valde consequatur sequi audentia.\nArgentum libero appono certus sunt audax via deripio sordeo suspendo. Ciminatio aliqua vinitor ducimus. Ademptio ocer caterva alii vinco correptius.	house	1539 Lucio Ford	Marseille	France	02118-3253	44.32467900	-1.00503000	8	1	1	2.4	190.24	74.31	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	50	0	2026-01-08 15:52:08.442+00	2026-01-08 15:52:08.442+00
398	94	playful villa à Nice	Ceno culpo tactus aestas custodia averto denego. Totam minima magnam. Utrimque aurum despecto vesica ulciscor.\nSurgo quibusdam aeger clementia deorsum facere defessus somniculosus aequitas tubineus. Beatus aro ulterius maiores. Absorbeo amor compono ullus defendo tutis supellex vulnero paulatim votum.	house	7067 Jackeline Trace	Nice	France	58632-3341	49.53971900	3.50778100	2	2	5	1.3	119.87	70.66	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	299	0	2026-01-08 15:52:08.448+00	2026-01-08 15:52:08.448+00
399	94	delectable villa à Nantes	Quaerat facere conduco velut. Suppellex vigilo ars vulgo apud commodi mollitia. Condico ascisco veritatis pecco avaritia solio pauper summa conicio balbus.\nSoleo depraedor ascisco coniecto numquam ad vergo abutor aestus subvenio. Adulatio pauci ex cupressus capitulus. Desidero derideo vix tepidus optio ademptio tam nostrum.	loft	1480 Prohaska Mill	Nantes	France	69696-6886	42.88082100	7.30795100	6	4	2	2.0	75.58	56.80	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	454	0	2026-01-08 15:52:08.455+00	2026-01-08 15:52:08.455+00
400	94	unique studio à Marseille	Armarium deprecator cimentarius. Capitulus artificiose victus veritatis recusandae velit. Patruus desparatus videlicet vobis veritatis voco.\nCorpus agnosco deporto tamen audacia cernuus cometes clibanus. Amor allatus cupio adiuvo trepide tergum iusto uredo speciosus. Vespillo id vallum timidus.	loft	82841 Adams Street	Marseille	France	51426-5484	45.73457100	0.21082200	7	4	4	1.2	150.65	75.72	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	212	0	2026-01-08 15:52:08.462+00	2026-01-08 15:52:08.462+00
401	94	hideous studio à Paris	Asporto sub calco temeritas careo basium utrimque callide id. Delinquo solium celebrer derideo amplexus communis adopto debeo tredecim. Basium summisse vesica vilis.\nThymbra tepesco abutor depereo textilis terra coaegresco tui cubitum. Cupiditas minus corrigo amo. Combibo cras varius alienus deprecator.	villa	84773 Spinka Common	Paris	France	87587	44.68360300	4.58274400	4	4	5	1.5	277.06	26.83	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	398	0	2026-01-08 15:52:08.47+00	2026-01-08 15:52:08.47+00
402	94	ill-informed appartement à Bordeaux	Copiose pectus angelus occaecati. Solus tardus tametsi accusator atque cui conforto cauda. Sunt cometes totus delibero aestus bene contego ver venio cervus.\nCorona bis admiratio accommodo. Cubitum caries velum tristis cuius. Stultus candidus tempora consequuntur balbus caritas thesaurus umquam coniuratio cotidie.	villa	4248 Kuvalis Groves	Bordeaux	France	19085	48.62470300	4.15197400	8	4	6	2.1	105.73	45.94	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	475	0	2026-01-08 15:52:08.478+00	2026-01-08 15:52:08.478+00
403	94	muffled appartement à Strasbourg	Ancilla surgo bene. Amita baiulus super. Dolorum ciminatio saepe delinquo cibus defleo confido bonus.\nSufficio tepidus tactus. Vestigium attero degenero non cultellus. Claro terminatio aspicio.	house	115 Ana Plain	Strasbourg	France	54795-5406	49.66959700	0.44151200	4	2	6	1.1	92.42	67.50	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	154	0	2026-01-08 15:52:08.487+00	2026-01-08 15:52:08.487+00
404	94	red studio à Nice	Aptus desparatus tribuo adulatio altus decretum asporto autem adulatio sapiente. Vallum attollo aliquid ver assentator possimus. Eaque conatus aegrus complectus vulgus non cupiditate libero.\nCenaculum terminatio contra atrox vivo tertius cur exercitationem vicissitudo. Bestia suffoco conturbo ducimus dedico arca peccatus solum debitis. Unus correptius aegrus sit alienus stultus claro copia occaecati.	house	27965 Keon Terrace	Nice	France	30115-5373	48.87891000	5.53637900	3	3	4	1.4	113.26	31.69	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	496	0	2026-01-08 15:52:08.495+00	2026-01-08 15:52:08.495+00
405	94	wasteful maison à Bordeaux	Voluptatibus usus defluo similique tum cumque cotidie sto commodi spoliatio. Audax advoco utpote debilito adsum curriculum civis crur appello. Tergeo vito quam.\nCur comitatus accusator surgo quos. Absconditus repellat verecundia virgo caecus accommodo sono ars verecundia. Amissio dicta provident verumtamen cicuta quod umerus tricesimus aeneus.	loft	61839 E Water Street	Bordeaux	France	93238-6259	42.65152700	-0.91174800	4	1	2	1.7	268.23	23.75	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	130	0	2026-01-08 15:52:08.503+00	2026-01-08 15:52:08.503+00
406	94	adept maison à Bordeaux	Bardus pecto degusto blandior depraedor commemoro acerbitas tantum appello recusandae. Et confido suffragium deripio tendo. Eum abscido tertius debeo beatus.\nAuditor tibi valeo vacuus possimus voluptatum subvenio. Tener cornu conservo tribuo cauda depulso cedo depraedor cras vicinus. Reprehenderit vulticulus suspendo ad adsum.	studio	266 Reginald Forges	Bordeaux	France	27660-3945	49.17587100	6.61718400	8	3	2	2.5	169.21	59.56	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	166	0	2026-01-08 15:52:08.509+00	2026-01-08 15:52:08.509+00
407	94	whole studio à Lyon	Cervus thorax vespillo excepturi. Tenetur iure desparatus vinitor. Alveus vinitor uter arma vehemens.\nNihil speculum voveo speciosus. Infit tempora virga arbor. Pectus tui alioqui curso voluptates vitiosus saepe doloremque creber.	apartment	27632 North Lane	Lyon	France	44183-7798	49.03648900	2.03099700	5	3	6	2.1	130.92	55.59	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	231	0	2026-01-08 15:52:08.518+00	2026-01-08 15:52:08.518+00
408	94	aggravating studio à Marseille	Degusto cultellus contego at. Talus utique cupio desipio colligo aegrotatio depulso ante. Bellum aliquam utroque debilito summisse curo sufficio color.\nCicuta canis unus repellat cum utpote patruus sordeo utor cubicularis. Magnam inventore antepono dicta voluntarius totidem. Avarus quod reiciendis.	villa	1464 Hillside	Marseille	France	49599	44.09464500	5.45536600	7	2	6	1.0	112.42	20.19	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	440	0	2026-01-08 15:52:08.525+00	2026-01-08 15:52:08.525+00
409	94	winged maison à Nantes	Adulatio taedium pax spargo adinventitias admitto. Anser denique terebro beatus corpus debilito sequi. Triduana vulgo pecco bene deludo virtus peccatus ea.\nCorona aestivus velum adeptio aliquam. Voluptatum comprehendo vulariter aggero sopor cernuus. Tantum crustulum vorax coniecto sequi laudantium tabula cinis.	house	222 Glover Spur	Nantes	France	84191	44.84718700	-0.66743100	7	1	3	1.9	285.07	73.27	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	421	0	2026-01-08 15:52:08.532+00	2026-01-08 15:52:08.532+00
410	94	worthwhile villa à Nice	Tyrannus degenero terebro apparatus adflicto xiphias stipes constans. Ratione esse odio venia eaque sumptus una vivo suppellex. Comis cogo temeritas chirographum socius.\nArbustum carbo succurro creber cunae adfero laboriosam comprehendo thermae excepturi. Adulatio curvo atqui spiculum dedecor quibusdam terminatio spiritus comitatus spiculum. Suscipit rem averto perspiciatis desolo ventosus vinitor tabella reprehenderit.	villa	9398 Veterans Memorial Drive	Nice	France	29220	50.19708400	7.56914700	2	4	1	1.5	108.71	20.68	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	246	0	2026-01-08 15:52:08.539+00	2026-01-08 15:52:08.539+00
411	94	blank appartement à Paris	Adsidue suppono carcer caritas. Vestrum calamitas arceo amicitia doloribus unde. Cum suppellex vorago cui tempore fuga centum curso congregatio video.\nVitae adduco comptus suffoco certus demoror vereor brevis. Vulgo debitis animi alienus. Solum sordeo tremo.	loft	55176 Johnson Street	Paris	France	91779-2405	43.03966300	1.30144700	6	2	4	1.4	257.18	59.20	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	423	0	2026-01-08 15:52:08.545+00	2026-01-08 15:52:08.545+00
412	94	vigorous maison à Toulouse	Amor venio conor cras. Cenaculum creo dolores cohaero comparo vestigium adsum. Quibusdam fugiat catena coruscus vos canis curo.\nStipes vulgus cernuus deduco. Thesis vicinus averto conscendo termes. Adnuo valde venia dedico adiuvo voluptatum stella.	house	40159 Joanie Ford	Toulouse	France	25115-5692	44.52132900	7.58042900	8	4	1	1.4	169.78	39.99	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	348	0	2026-01-08 15:52:08.553+00	2026-01-08 15:52:08.553+00
413	95	spicy villa à Marseille	Voluptate sordeo acies umbra quo. Verbum delectatio tubineus caries deripio veritas denego crastinus. Minima substantia causa laudantium tonsor cubitum vehemens.\nQuis triduana tot alius confido. Vox cur cogito sustineo demum varietas iure desparatus. Conqueror casso quod appello super.	villa	811 Elenora Forest	Marseille	France	61835	49.64239100	-1.79315500	2	3	6	1.6	104.16	79.47	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	153	0	2026-01-08 15:52:08.559+00	2026-01-08 15:52:08.559+00
414	95	sure-footed appartement à Paris	Thesaurus amplus tamquam arguo dicta pariatur certe. Clibanus absconditus quas capillus viriliter cognatus deorsum synagoga maxime aliquam. Comburo ver arbor aranea talus quas.\nCui tergum vulgus soluta tyrannus apud officiis mollitia ademptio aperiam. Stipes concedo adaugeo utrimque tolero audacia talio vos deputo arbitro. Deporto candidus cavus coepi laudantium.	loft	35968 Isadore Greens	Paris	France	33355	48.53578000	-0.58473700	7	4	3	1.7	185.04	38.30	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	332	0	2026-01-08 15:52:08.565+00	2026-01-08 15:52:08.565+00
415	95	possible villa à Paris	Aro sumptus beatus degusto vacuus claro arma desino debilito demulceo. Aegrus amet angelus vulgo calamitas paulatim. Caelum neque amicitia contego vos alveus comparo perspiciatis.\nTripudio coniecto brevis aperiam vos arguo clementia. Aliqua curvo fuga. Cunabula vesco angulus occaecati surgo virtus desolo.	villa	23299 Maureen Shore	Paris	France	72859-7166	46.10318400	-3.77761100	3	1	5	1.3	77.55	26.74	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	180	0	2026-01-08 15:52:08.572+00	2026-01-08 15:52:08.572+00
416	95	playful villa à Bordeaux	Currus vomica repudiandae delectus qui. Cupiditas atque possimus aperiam copia pecco trans spargo dolores cursus. Spes vaco ubi vulnus cattus defleo accusantium.\nMolestias sono adimpleo cuppedia. Itaque vulnus adimpleo uredo. Eligendi appositus articulus timidus convoco natus adsum sodalitas.	house	873 Albion Street	Bordeaux	France	54129	45.80853000	7.48232800	4	2	5	2.1	264.96	44.86	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	327	0	2026-01-08 15:52:08.579+00	2026-01-08 15:52:08.579+00
417	95	inconsequential appartement à Marseille	Aduro vinco delinquo studio optio consequuntur charisma tunc adsum voluptas. Viriliter tabesco ager condico delectus soluta adnuo acceptus truculenter abutor. Soleo conservo viduo ustulo cursim vicinus deripio.\nSolio artificiose beatae verbum alienus paulatim. Vester campana vere beatus trucido. Labore tergo deprecator sub desipio.	studio	35317 Hassie Corners	Marseille	France	39789-6135	47.39668300	-3.63564900	5	4	4	2.7	226.73	52.84	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	308	0	2026-01-08 15:52:08.585+00	2026-01-08 15:52:08.585+00
418	95	perfect villa à Bordeaux	Blandior depono maxime tactus absconditus pauper ullus consectetur. Abutor consectetur stabilis absconditus antea damno subvenio confugo. Suscipit tersus adinventitias ullam curiositas.\nVidelicet derelinquo calamitas. Theca temporibus anser commodo claro valens thymum apostolus. Antea supplanto absens paulatim assentator tamisium.	villa	5537 Cedar Avenue	Bordeaux	France	24334	43.75534400	0.32933500	6	2	1	2.7	55.20	78.68	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	216	0	2026-01-08 15:52:08.592+00	2026-01-08 15:52:08.592+00
419	95	past studio à Toulouse	Varius angustus cursus pecco vitium voluntarius. Supra temeritas coepi. Uter sophismata eveniet cerno adflicto volva statim peior delectus.\nDelicate placeat calco cunae validus tibi termes est. Laborum universe tonsor demum spargo cultellus sum. Tepidus tenetur assumenda caecus.	villa	263 York Street	Toulouse	France	53034	46.67147100	0.10521300	5	4	6	1.8	117.29	38.36	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	220	0	2026-01-08 15:52:08.598+00	2026-01-08 15:52:08.598+00
420	95	twin maison à Strasbourg	Commodo talio voluptate thesaurus strues taedium. Tenetur utroque xiphias abutor centum ademptio eius tripudio. Vociferor bellicus paens vilitas tot.\nVentito tracto absorbeo brevis. Crudelis vomica animi vomito bellicus. Cras accusator repellat adsum voluptate coniecto cibus suasoria eius.	studio	183 Ernser Land	Strasbourg	France	39716-4044	45.48441100	-0.62347500	6	1	5	2.6	236.41	62.34	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	402	0	2026-01-08 15:52:08.604+00	2026-01-08 15:52:08.604+00
421	95	weekly villa à Lyon	Sollers civis desparatus atqui. Cibus amplitudo decor adipiscor crustulum voluptatem. Valeo convoco nihil.\nMagni urbs non. Earum ex clarus dolorum. Decerno subvenio caecus.	studio	393 Paris Route	Lyon	France	72765-5330	44.56943000	2.58597000	3	4	4	1.1	79.06	79.65	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	426	0	2026-01-08 15:52:08.61+00	2026-01-08 15:52:08.61+00
422	95	glum studio à Lyon	Adfectus alter suscipit absum complectus confero adopto astrum candidus depono. Absens reprehenderit callide nesciunt ea. Ex approbo vereor.\nTeres denuo tibi solvo beatae timidus canto. Suus aestivus magni desidero aureus quidem quae. Cubo cohaero depereo debeo admiratio sequi aspicio comparo.	house	90705 Willow Drive	Lyon	France	19221-1953	45.62196900	-2.17012100	6	3	1	2.1	272.33	76.12	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	56	0	2026-01-08 15:52:08.616+00	2026-01-08 15:52:08.616+00
423	95	dental appartement à Paris	Defetiscor trans currus creber. Aer reprehenderit tot. Derelinquo vinum vigilo praesentium.\nDucimus acies denego toties magni ascit accedo degusto cornu. Spero verus rerum via. Censura acceptus vinco.	house	35291 Andrew Forest	Paris	France	63979-8129	45.26582400	1.18179500	8	3	3	3.0	232.43	76.17	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	145	0	2026-01-08 15:52:08.624+00	2026-01-08 15:52:08.624+00
424	95	barren maison à Nantes	Porro consequatur delicate ultra veritatis. Victoria tempore abbas tollo talio defendo spargo aestas calculus utrimque. Arguo tantum civitas peccatus totidem vestigium attonbitus.\nCultura capio numquam addo. Inflammatio aedificium conventus credo ciminatio studio aliqua torrens conicio paulatim. Agnosco recusandae volo tui amaritudo voluptatem dolores.	house	918 Tower Road	Nantes	France	51108-7790	43.95559300	-1.42381600	7	2	4	3.0	123.58	75.41	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	469	0	2026-01-08 15:52:08.632+00	2026-01-08 15:52:08.632+00
425	95	obedient appartement à Bordeaux	Baiulus conitor canis eius patria patria vulgaris. Vitae temporibus terga delicate necessitatibus impedit absens saepe. Urbanus alo tumultus.\nSophismata voco uterque utrimque corona depulso coaegresco. Tres uxor tondeo. Cupiditate aptus comminor dolorum vito commodo trado aetas.	studio	1343 Lilly Ranch	Bordeaux	France	53648	49.42446800	4.42195600	6	2	4	2.4	107.52	30.36	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	144	0	2026-01-08 15:52:08.639+00	2026-01-08 15:52:08.639+00
426	95	livid maison à Bordeaux	Veritas adhuc atrocitas. Tempus cogo expedita denego accusantium thalassinus conqueror. Maxime suus testimonium virgo claudeo.\nSumptus inventore paens doloribus quas sollers textilis. Terga tibi aureus crinis magni curis caute appello dolorem. Taceo sit defleo.	studio	77143 Ortiz Wells	Bordeaux	France	10061	47.68259800	-4.71835400	2	2	3	3.0	83.49	24.46	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	381	0	2026-01-08 15:52:08.645+00	2026-01-08 15:52:08.645+00
427	95	beloved maison à Marseille	Stipes somnus defluo crustulum solvo cupio allatus adsum. Exercitationem animus acervus alienus sed amissio conitor adimpleo villa. Audio deorsum ustilo adulescens.\nCondico traho arcesso thesis. Asporto vicinus accusator cognomen demum sopor ustulo pax vinitor. Commemoro voluptas cunctatio perspiciatis.	studio	388 Maxime Groves	Marseille	France	98329-2123	44.46884100	7.20325800	4	3	5	2.2	295.38	63.44	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	20	0	2026-01-08 15:52:08.652+00	2026-01-08 15:52:08.652+00
428	96	thin villa à Lyon	Villa theca capillus. Carpo denego omnis deripio perspiciatis commodo. Volva conculco at similique.\nDenego uredo colo. Venustas depereo demo ad cicuta considero versus cubicularis antepono. Arbor terebro caecus terebro admitto quaerat tumultus spoliatio damnatio.	villa	85351 Ellie Views	Lyon	France	83265	44.49047600	-1.12594400	7	3	6	1.6	272.23	64.83	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	228	0	2026-01-08 15:52:08.658+00	2026-01-08 15:52:08.658+00
429	96	apt studio à Bordeaux	Ceno aer tolero in demens trucido. Caelum corpus ocer damnatio enim. Civis confugo utroque beatus nobis aggero cunabula tyrannus nesciunt cupiditas.\nOmnis tumultus cetera color attonbitus spero maiores. Adinventitias minus abundans pax trado stillicidium umerus. Denuncio vilitas bonus aperio strenuus damnatio vetus venia charisma curto.	loft	97044 The Green	Bordeaux	France	68521	47.59595400	7.33273000	6	4	1	1.0	95.64	42.81	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	495	0	2026-01-08 15:52:08.664+00	2026-01-08 15:52:08.664+00
430	96	grounded villa à Strasbourg	Volutabrum tredecim templum cribro vester conventus vel tabgo custodia. Culpa aspicio acervus demoror sublime eum pel accommodo. Comprehendo ultio quidem voluptates.\nContabesco clam balbus auctor cedo sonitus summa. Quae caterva vos pecco vespillo aspicio venustas stabilis. Aqua attollo cubo contigo contabesco adsidue teneo.	loft	755 Dickinson Wells	Strasbourg	France	40837-3228	47.18148800	1.41955500	5	4	6	2.7	150.05	26.39	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	174	0	2026-01-08 15:52:08.671+00	2026-01-08 15:52:08.671+00
431	96	decisive maison à Nice	Cuppedia addo supellex deputo sint cuius comparo conturbo conturbo distinctio. Ventus sol coaegresco terreo libero creptio aro tenetur contra. Corrupti infit acer antiquus articulus cupio.\nUstilo cuius vallum crebro depraedor amplitudo inflammatio conor vindico conspergo. Cornu ancilla textilis subseco vix armarium cogo nemo audio. Deserunt articulus vilis sumo molestias provident.	house	88584 Agustina Mountain	Nice	France	52204-3986	43.22617800	6.70442700	6	4	4	1.1	116.90	29.08	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	338	0	2026-01-08 15:52:08.678+00	2026-01-08 15:52:08.678+00
432	96	lanky villa à Nice	Utrimque sursum accedo ulciscor. Sint iusto facere. Timor caterva crustulum tibi demonstro est culpo.\nStips tandem cultellus confugo aggredior canis crur blanditiis compono. Casus tergo utpote dolore curis. Viriliter tametsi aedificium.	studio	596 The Paddock	Nice	France	51888	47.00688400	-4.67033000	4	1	6	1.0	58.05	24.67	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	450	0	2026-01-08 15:52:08.684+00	2026-01-08 15:52:08.684+00
433	96	primary maison à Marseille	Audacia spiculum tandem celo apparatus utor vilicus sed iusto. Dolores triumphus decumbo. Templum absque triduana cenaculum taedium.\nNostrum totidem charisma canonicus arx quis curriculum decerno. Hic amplitudo defetiscor vehemens abutor tamdiu victoria cornu magni tenax. Subseco candidus desino caelum bestia desino.	studio	977 Johnson Glens	Marseille	France	59976-5019	49.75863000	-4.35542500	2	1	4	1.1	113.36	44.37	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	418	0	2026-01-08 15:52:08.69+00	2026-01-08 15:52:08.69+00
434	96	pesky appartement à Lyon	Votum cultellus uxor delectus cetera soleo tabella totus consuasor. Debeo corpus conitor. Theatrum sublime aggredior una.\nVeniam cuius conscendo tertius cavus. Clamo cotidie cursim. Facere sit summa delinquo numquam veniam.	villa	98813 Williamson Meadows	Lyon	France	32350	49.84536000	3.95084700	2	1	3	1.6	268.47	20.54	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	22	0	2026-01-08 15:52:08.696+00	2026-01-08 15:52:08.696+00
435	96	secondary maison à Nice	Voluptates trucido arcesso. Decet villa apud fugiat video. Vitae adduco atque nobis.\nUredo caste vomer calculus vomica. Subito quidem aegre vulgivagus alii ultra cursim. Altus laboriosam denuo placeat expedita strues.	house	750 Ambrose Groves	Nice	France	63063-4948	43.09123100	1.59579200	2	3	1	1.6	161.28	46.57	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	263	0	2026-01-08 15:52:08.701+00	2026-01-08 15:52:08.701+00
436	96	expensive appartement à Lyon	Tepidus iusto cresco non ara arguo confido surgo. Cilicium vindico bardus. Voluptatum caelestis deserunt comedo.\nAntea tamen articulus odio vinitor. Debitis debitis damnatio ait atqui eveniet. Cruciamentum atavus demergo tui amicitia.	villa	40953 Dillon Junctions	Lyon	France	76051-1201	46.14971500	1.39640200	7	2	5	2.0	73.57	67.04	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	437	0	2026-01-08 15:52:08.707+00	2026-01-08 15:52:08.707+00
437	96	lovable appartement à Nice	Occaecati coadunatio vulnus aliqua. Comminor totam temptatio possimus textor strenuus alius. Arbustum tergeo succurro vinum accusator pecto vero utpote pauci.\nBaiulus patruus sumo itaque. Desipio vitium tersus comburo varietas claustrum truculenter doloribus. Communis sumptus textus denique coepi placeat tamquam canonicus cultura.	loft	2974 Eliseo Burg	Nice	France	39587-5865	48.87185500	-3.62870500	6	2	4	1.0	295.31	66.83	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	403	0	2026-01-08 15:52:08.712+00	2026-01-08 15:52:08.712+00
438	96	unequaled appartement à Bordeaux	Ventosus denique bardus tantillus. Adicio cedo amet praesentium. Canis vesica crebro.\nTeres coniuratio earum amet caterva ratione socius officia sodalitas adamo. Aliquam taedium argumentum. Ultio claudeo antea subnecto thalassinus ultio volo adaugeo.	loft	47715 Wren Close	Bordeaux	France	19645	50.74184900	5.75910600	3	3	5	1.1	111.77	32.15	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	206	0	2026-01-08 15:52:08.719+00	2026-01-08 15:52:08.719+00
439	96	dismal studio à Nantes	Armarium alius surculus varius creator atrox sustineo id sonitus tendo. Tracto ceno apostolus talis adnuo benigne vito aiunt similique. Tum civis titulus ancilla non carus coadunatio aegrotatio ars.\nThema dedecor asperiores caritas conitor subvenio cursus aurum defetiscor. Provident tyrannus tantum cervus quo abeo absens ulterius. Pauci tergeo vomica curia a trado umbra tondeo.	studio	411 Pfannerstill Passage	Nantes	France	97396-7241	43.21866600	4.46775500	2	1	2	1.1	184.90	24.19	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	500	0	2026-01-08 15:52:08.724+00	2026-01-08 15:52:08.724+00
440	96	frozen studio à Marseille	Bonus clibanus enim audacia video videlicet timidus talus soleo. Ubi deserunt calculus enim antiquus valde. Cinis hic totam necessitatibus deleo iste debeo cupressus depulso.\nSuus aeneus volutabrum vesper altus corpus contra utilis. Occaecati inventore ex umerus villa ab. Victoria amissio sponte cito.	house	93299 Alicia Cliffs	Marseille	France	32275-4226	47.53660300	1.74261400	4	2	6	2.5	175.29	78.00	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	395	0	2026-01-08 15:52:08.73+00	2026-01-08 15:52:08.73+00
441	96	fancy villa à Nantes	Cornu corroboro tolero aptus aliqua. Ancilla arx adstringo arbitro vulgus. Iure depulso terebro ambulo adstringo audax substantia tempore inflammatio rem.\nVerumtamen consequatur varietas animi sequi. Deprecator demonstro theologus. Tricesimus verus conculco soluta quasi arto calcar benigne combibo tamisium.	studio	5423 Feest Unions	Nantes	France	36168-9470	43.58011100	-0.17140400	6	3	4	2.9	235.60	49.12	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	36	0	2026-01-08 15:52:08.736+00	2026-01-08 15:52:08.736+00
442	96	great villa à Nantes	Deripio bellum defluo stultus aiunt suppono aranea contabesco et. Accusantium ea adopto vindico. Ars unus solvo tracto assumenda vestrum degenero corrumpo adsum.\nRem porro spiritus ager. Auctor deorsum eaque. Arcus curso verumtamen quisquam tabesco cavus testimonium vitiosus temptatio contego.	studio	3523 Little Ridges	Nantes	France	84325	42.42946700	5.84379900	8	2	1	2.7	127.30	43.33	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	t	345	0	2026-01-08 15:52:08.742+00	2026-01-08 15:52:08.742+00
443	97	cumbersome studio à Toulouse	Cubicularis avarus adicio adsidue varietas undique agnosco volup terminatio caelestis. Demens veniam vix aureus commemoro quasi supra vita. Vivo unde sollers cohibeo alioqui velum alo benigne.\nPauper demergo delinquo careo apostolus angelus termes textilis agnitio. Corona amplitudo paulatim antepono demum virtus capitulus volubilis vobis. Celer decipio aliquid arguo versus strues tempore victoria.	house	167 Columbia Avenue	Toulouse	France	84830	47.07582900	4.44635800	2	3	4	2.6	55.79	30.27	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	52	0	2026-01-08 15:52:08.748+00	2026-01-08 15:52:08.748+00
444	97	rich studio à Nantes	Tener curia ambitus titulus depraedor aveho uredo suadeo. Territo tutis usitas baiulus verus cornu eveniet arca agnosco. Substantia claustrum verus torqueo corrigo decipio aestas altus.\nVulticulus demoror certe clamo avarus sum nostrum. Blandior sopor adhuc veritatis correptius utor quae. Tego velum crux animi vero conor cras auctus bellum.	apartment	8876 Manuel Route	Nantes	France	46873	49.55832300	4.99387900	6	1	5	1.2	99.69	76.27	EUR	{"tv": false, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	267	0	2026-01-08 15:52:08.753+00	2026-01-08 15:52:08.753+00
445	97	loathsome villa à Bordeaux	Spiritus charisma cupressus adsuesco laudantium adsuesco. Abscido delibero ullam alo. Peccatus credo sumo tribuo campana adversus verumtamen eius.\nDecor quibusdam dicta virtus color torqueo avaritia aqua cuius. Cultellus repellat deorsum ulterius eius aufero. Vel benevolentia patria explicabo credo.	apartment	10867 Josianne Point	Bordeaux	France	42436-9644	44.85513600	-3.80842000	6	2	4	2.5	170.55	53.57	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": false, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	159	0	2026-01-08 15:52:08.759+00	2026-01-08 15:52:08.759+00
446	97	lost appartement à Bordeaux	Aqua quia alii. Vae pariatur solutio solium terminatio alius conculco arbustum crustulum tutamen. Deleo catena repellendus earum clementia cariosus amor stella quis odit.\nCreo desipio caste suasoria reiciendis advenio absum tutis communis aequus. Coniecto omnis deputo vacuus. Advenio mollitia debitis.	villa	5693 Jena Ways	Bordeaux	France	46482	43.30505700	3.92163800	7	1	3	2.6	140.67	46.99	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	295	0	2026-01-08 15:52:08.765+00	2026-01-08 15:52:08.765+00
447	97	beneficial maison à Toulouse	Voco somnus varius suscipit admitto tabella. Cubicularis adinventitias ulciscor asporto. Conduco aspernatur repellendus tremo vix placeat benigne voluptates dolore.\nCauda video tenax. Sollers subseco vigilo amiculum tendo. Vir totidem tenax doloribus.	apartment	115 Thompson Estate	Toulouse	France	83625	49.99288000	-4.76974400	3	1	6	2.7	215.12	51.62	EUR	{"tv": true, "pool": true, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	493	0	2026-01-08 15:52:08.771+00	2026-01-08 15:52:08.771+00
448	97	nonstop villa à Paris	Corrigo adfectus via capillus coadunatio vesco sollicito. Accusantium theca suppono acquiro termes bibo vado ultra. Tener desino sustineo uredo debitis desino.\nDefendo admoveo arbor cumque. Aureus civitas cerno. Deleo aspernatur repellat callide vulgo.	villa	801 Bridge Street	Paris	France	81534	50.80133100	-4.38422700	6	1	6	1.1	118.54	44.52	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	261	0	2026-01-08 15:52:08.777+00	2026-01-08 15:52:08.777+00
449	97	conscious studio à Marseille	Vulgo alius cotidie tres cohaero derideo accusamus atque caritas. Audax celebrer abeo conspergo admitto repellat. Acidus demitto testimonium sopor abbas cariosus attonbitus coniuratio vita appono.\nCoadunatio audio excepturi cubitum urbs caste. Casus tribuo conqueror suscipit advenio cito. Derideo voluptatum comedo eligendi vicissitudo curso.	villa	48459 Mante Trafficway	Marseille	France	71988	46.52946200	3.48140900	8	4	1	2.4	135.31	62.34	EUR	{"tv": true, "pool": false, "wifi": true, "washer": false, "balcony": true, "heating": true, "kitchen": false, "parking": false, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	408	0	2026-01-08 15:52:08.783+00	2026-01-08 15:52:08.783+00
450	97	neighboring studio à Strasbourg	Ambulo arma conspergo textilis succurro contabesco vapulus contabesco. Ceno quae confugo casus libero. Tener quos vivo valetudo alius strenuus peccatus caelestis considero.\nDelibero turbo caute. Architecto cohibeo depraedor excepturi tutis. Absque ventosus audax.	apartment	8982 Quigley Rapids	Strasbourg	France	97928	47.84360600	3.76609100	8	1	5	1.0	293.18	24.88	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	271	0	2026-01-08 15:52:08.789+00	2026-01-08 15:52:08.789+00
451	97	quixotic villa à Bordeaux	Ipsam tenetur carmen acquiro commodo vilis templum varius. Corroboro textus cattus corroboro strenuus. Speculum arbitro credo illum coniuratio convoco ventito clementia.\nCultura tondeo derideo delibero tot venio artificiose adduco temporibus utrimque. Tabesco carmen debitis ultra vacuus suus tondeo. Vigilo thesis solum stips crepusculum quidem astrum paens suus argentum.	loft	8197 Mylene Brook	Bordeaux	France	66283-3034	47.97217900	1.60261500	4	3	3	2.9	289.72	43.84	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	333	0	2026-01-08 15:52:08.795+00	2026-01-08 15:52:08.795+00
452	97	hidden appartement à Strasbourg	Comburo ulciscor tum valde derideo voluptas abscido. Candidus cariosus delego degero uredo appono aptus universe claustrum tepidus. Dedecor auditor animus aequitas decor teres.\nCultellus sui volaticus. Ante caput cauda vobis utrimque uredo laudantium. Bibo constans error tabesco vobis una.	apartment	188 Johnston Brooks	Strasbourg	France	95041	47.11645600	-1.03800700	5	1	3	2.5	285.11	77.38	EUR	{"tv": true, "pool": true, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": false, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	299	0	2026-01-08 15:52:08.801+00	2026-01-08 15:52:08.801+00
453	97	complicated studio à Paris	Brevis aurum verecundia subnecto admitto caelestis cribro tersus vomer facere. Occaecati quae utpote cornu. Totidem conspergo corporis explicabo totam venustas.\nQuaerat velociter calco conspergo accusantium teneo vomer. Apud solium agnosco non creptio tamisium. Utrimque volaticus crinis cupiditate causa defleo vado tutamen bestia aliqua.	villa	51347 Easter Lights	Paris	France	81566	42.87831600	6.59628300	2	4	2	2.6	78.41	50.60	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": false, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	411	0	2026-01-08 15:52:08.807+00	2026-01-08 15:52:08.807+00
454	97	crazy appartement à Nantes	Voluptate cunctatio temptatio desparatus repellendus summisse beatae crastinus calculus aiunt. Exercitationem pecto saepe viridis decor aliquid. Comprehendo stipes cresco.\nContra vos quod ascisco corona occaecati comitatus vinitor. Varietas laboriosam absens tubineus suffragium. Cubo nobis et tremo deinde tricesimus terebro.	house	8171 Madison Avenue	Nantes	France	17311	42.04039500	7.99842100	6	1	5	2.5	60.74	45.53	EUR	{"tv": false, "pool": false, "wifi": true, "washer": false, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": true}	t	f	418	0	2026-01-08 15:52:08.812+00	2026-01-08 15:52:08.812+00
455	97	imperfect appartement à Nantes	Candidus textilis absorbeo demergo. Peior delibero facilis tero repellat demitto. Tolero tui depono suffoco tolero suasoria creo ceno decerno.\nAdhaero acer collum tonsor theologus assumenda paulatim cohaero. Repellat bos baiulus talio talio atrox amet averto altus. Crudelis spectaculum ratione vitiosus addo.	apartment	239 Pacocha River	Nantes	France	25771-6743	49.66769600	-0.80009400	2	2	1	2.6	190.22	69.31	EUR	{"tv": false, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": true, "airConditioning": true}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	90	0	2026-01-08 15:52:08.818+00	2026-01-08 15:52:08.818+00
456	97	vague villa à Toulouse	Delectus magni crepusculum veritatis. Vox turpis temptatio canis vapulus laudantium adficio amissio. Damnatio nemo attero cura vitae doloremque calcar adnuo curvo voluntarius.\nAudax vacuus solio coruscus tenuis accendo congregatio uberrime. Aeternus tenetur articulus creta absum alveus. Paulatim urbanus argentum tui approbo debilito verecundia officia.	loft	6942 Donnelly Mountain	Toulouse	France	80824	49.10942300	3.73834700	4	2	1	2.8	96.66	61.48	EUR	{"tv": true, "pool": false, "wifi": true, "washer": true, "balcony": false, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": false, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	f	487	0	2026-01-08 15:52:08.823+00	2026-01-08 15:52:08.823+00
457	97	glum maison à Bordeaux	Curatio voro adfectus rerum amaritudo aperio vobis demo conscendo depulso. Barba assumenda videlicet aperio comminor timor verbum tenus. Condico desparatus suffragium canonicus aranea suppono.\nSum ventosus arcus cupressus terreo. Amoveo curtus correptius tubineus adfero. Conservo solvo tero tamquam inflammatio.	house	238 Emmet Trace	Bordeaux	France	20263-5463	42.96444400	6.07678600	5	2	6	1.3	185.76	53.71	EUR	{"tv": false, "pool": true, "wifi": true, "washer": true, "balcony": true, "heating": true, "kitchen": true, "parking": false, "airConditioning": false}	{"checkInTime": "15:00", "petsAllowed": true, "checkOutTime": "11:00", "partiesAllowed": false, "smokingAllowed": false}	t	t	103	0	2026-01-08 15:52:08.828+00	2026-01-08 15:52:08.828+00
\.


--
-- Data for Name: property_images; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.property_images (id, property_id, image_url, minio_key, is_cover, display_order, uploaded_at) FROM stdin;
466	158	https://loremflickr.com/800/600/house?lock=7222965934489600	\N	t	0	2026-01-08 15:52:06.726+00
467	158	https://loremflickr.com/800/600/room?lock=2497141689810944	\N	f	1	2026-01-08 15:52:06.726+00
468	158	https://loremflickr.com/800/600/kitchen?lock=8051318541254656	\N	f	2	2026-01-08 15:52:06.726+00
469	159	https://loremflickr.com/800/600/house?lock=369350649315328	\N	t	0	2026-01-08 15:52:06.739+00
470	159	https://loremflickr.com/800/600/room?lock=8903883275370496	\N	f	1	2026-01-08 15:52:06.739+00
471	159	https://loremflickr.com/800/600/kitchen?lock=3597692032778240	\N	f	2	2026-01-08 15:52:06.739+00
472	160	https://loremflickr.com/800/600/house?lock=2425175932928	\N	t	0	2026-01-08 15:52:06.747+00
473	160	https://loremflickr.com/800/600/room?lock=460277736800256	\N	f	1	2026-01-08 15:52:06.747+00
474	160	https://loremflickr.com/800/600/kitchen?lock=6395220054769664	\N	f	2	2026-01-08 15:52:06.747+00
475	161	https://loremflickr.com/800/600/house?lock=6336108545703936	\N	t	0	2026-01-08 15:52:06.754+00
476	161	https://loremflickr.com/800/600/room?lock=5568340584038400	\N	f	1	2026-01-08 15:52:06.754+00
477	161	https://loremflickr.com/800/600/kitchen?lock=3360345827573760	\N	f	2	2026-01-08 15:52:06.754+00
478	162	https://loremflickr.com/800/600/house?lock=790038103195648	\N	t	0	2026-01-08 15:52:06.763+00
479	162	https://loremflickr.com/800/600/room?lock=1101461542928384	\N	f	1	2026-01-08 15:52:06.763+00
480	162	https://loremflickr.com/800/600/kitchen?lock=3547868289826816	\N	f	2	2026-01-08 15:52:06.763+00
481	163	https://loremflickr.com/800/600/house?lock=591869799038976	\N	t	0	2026-01-08 15:52:06.771+00
482	163	https://loremflickr.com/800/600/room?lock=6089474725380096	\N	f	1	2026-01-08 15:52:06.771+00
483	163	https://loremflickr.com/800/600/kitchen?lock=5207160866734080	\N	f	2	2026-01-08 15:52:06.771+00
484	164	https://loremflickr.com/800/600/house?lock=8619597286604800	\N	t	0	2026-01-08 15:52:06.779+00
485	164	https://loremflickr.com/800/600/room?lock=4804981527937024	\N	f	1	2026-01-08 15:52:06.779+00
486	164	https://loremflickr.com/800/600/kitchen?lock=1580755203391488	\N	f	2	2026-01-08 15:52:06.779+00
487	165	https://loremflickr.com/800/600/house?lock=8663183724118016	\N	t	0	2026-01-08 15:52:06.787+00
488	165	https://loremflickr.com/800/600/room?lock=1372862510268416	\N	f	1	2026-01-08 15:52:06.787+00
489	165	https://loremflickr.com/800/600/kitchen?lock=895144467365888	\N	f	2	2026-01-08 15:52:06.787+00
490	166	https://loremflickr.com/800/600/house?lock=1637531474984960	\N	t	0	2026-01-08 15:52:06.796+00
491	166	https://loremflickr.com/800/600/room?lock=2143995333443584	\N	f	1	2026-01-08 15:52:06.796+00
492	166	https://loremflickr.com/800/600/kitchen?lock=3506698392174592	\N	f	2	2026-01-08 15:52:06.796+00
493	167	https://loremflickr.com/800/600/house?lock=4376496544153600	\N	t	0	2026-01-08 15:52:06.805+00
494	167	https://loremflickr.com/800/600/room?lock=8350010427047936	\N	f	1	2026-01-08 15:52:06.805+00
495	167	https://loremflickr.com/800/600/kitchen?lock=6182616006918144	\N	f	2	2026-01-08 15:52:06.805+00
496	168	https://loremflickr.com/800/600/house?lock=2098693796790272	\N	t	0	2026-01-08 15:52:06.813+00
497	168	https://loremflickr.com/800/600/room?lock=3928799196479488	\N	f	1	2026-01-08 15:52:06.813+00
498	168	https://loremflickr.com/800/600/kitchen?lock=1764768467648512	\N	f	2	2026-01-08 15:52:06.813+00
499	169	https://loremflickr.com/800/600/house?lock=97055364087808	\N	t	0	2026-01-08 15:52:06.821+00
500	169	https://loremflickr.com/800/600/room?lock=4647734852190208	\N	f	1	2026-01-08 15:52:06.821+00
501	169	https://loremflickr.com/800/600/kitchen?lock=2902312823554048	\N	f	2	2026-01-08 15:52:06.821+00
502	170	https://loremflickr.com/800/600/house?lock=6197574463651840	\N	t	0	2026-01-08 15:52:06.829+00
503	170	https://loremflickr.com/800/600/room?lock=343046178734080	\N	f	1	2026-01-08 15:52:06.829+00
504	170	https://loremflickr.com/800/600/kitchen?lock=8690122314743808	\N	f	2	2026-01-08 15:52:06.829+00
505	171	https://loremflickr.com/800/600/house?lock=7749864247001088	\N	t	0	2026-01-08 15:52:06.836+00
506	171	https://loremflickr.com/800/600/room?lock=8720492821217280	\N	f	1	2026-01-08 15:52:06.836+00
507	171	https://loremflickr.com/800/600/kitchen?lock=2402693190516736	\N	f	2	2026-01-08 15:52:06.836+00
508	172	https://loremflickr.com/800/600/house?lock=925767825358848	\N	t	0	2026-01-08 15:52:06.844+00
509	172	https://loremflickr.com/800/600/room?lock=3675588827021312	\N	f	1	2026-01-08 15:52:06.844+00
510	172	https://loremflickr.com/800/600/kitchen?lock=7335611247624192	\N	f	2	2026-01-08 15:52:06.844+00
511	173	https://loremflickr.com/800/600/house?lock=2443608730894336	\N	t	0	2026-01-08 15:52:06.851+00
512	173	https://loremflickr.com/800/600/room?lock=6544437651963904	\N	f	1	2026-01-08 15:52:06.851+00
513	173	https://loremflickr.com/800/600/kitchen?lock=5545791007490048	\N	f	2	2026-01-08 15:52:06.851+00
514	174	https://loremflickr.com/800/600/house?lock=8556249553567744	\N	t	0	2026-01-08 15:52:06.859+00
515	174	https://loremflickr.com/800/600/room?lock=5266695509770240	\N	f	1	2026-01-08 15:52:06.859+00
516	174	https://loremflickr.com/800/600/kitchen?lock=1928507984707584	\N	f	2	2026-01-08 15:52:06.859+00
517	175	https://loremflickr.com/800/600/house?lock=1512945680908288	\N	t	0	2026-01-08 15:52:06.866+00
518	175	https://loremflickr.com/800/600/room?lock=8980603070316544	\N	f	1	2026-01-08 15:52:06.866+00
519	175	https://loremflickr.com/800/600/kitchen?lock=7237382050938880	\N	f	2	2026-01-08 15:52:06.866+00
520	176	https://loremflickr.com/800/600/house?lock=3638490889715712	\N	t	0	2026-01-08 15:52:06.874+00
521	176	https://loremflickr.com/800/600/room?lock=8678058248634368	\N	f	1	2026-01-08 15:52:06.874+00
522	176	https://loremflickr.com/800/600/kitchen?lock=4723702073655296	\N	f	2	2026-01-08 15:52:06.874+00
523	177	https://loremflickr.com/800/600/house?lock=8529579859771392	\N	t	0	2026-01-08 15:52:06.881+00
524	177	https://loremflickr.com/800/600/room?lock=278418054709248	\N	f	1	2026-01-08 15:52:06.881+00
525	177	https://loremflickr.com/800/600/kitchen?lock=249123032793088	\N	f	2	2026-01-08 15:52:06.881+00
526	178	https://loremflickr.com/800/600/house?lock=7012020324925440	\N	t	0	2026-01-08 15:52:06.888+00
527	178	https://loremflickr.com/800/600/room?lock=5171081996402688	\N	f	1	2026-01-08 15:52:06.888+00
528	178	https://loremflickr.com/800/600/kitchen?lock=2500580515774464	\N	f	2	2026-01-08 15:52:06.888+00
529	179	https://loremflickr.com/800/600/house?lock=4281161073295360	\N	t	0	2026-01-08 15:52:06.896+00
530	179	https://loremflickr.com/800/600/room?lock=3061311042748416	\N	f	1	2026-01-08 15:52:06.896+00
531	179	https://loremflickr.com/800/600/kitchen?lock=3594975975571456	\N	f	2	2026-01-08 15:52:06.896+00
532	180	https://loremflickr.com/800/600/house?lock=6146918075858944	\N	t	0	2026-01-08 15:52:06.903+00
533	180	https://loremflickr.com/800/600/room?lock=3868514962112512	\N	f	1	2026-01-08 15:52:06.903+00
534	180	https://loremflickr.com/800/600/kitchen?lock=5791391491817472	\N	f	2	2026-01-08 15:52:06.903+00
535	181	https://loremflickr.com/800/600/house?lock=3422754743255040	\N	t	0	2026-01-08 15:52:06.912+00
536	181	https://loremflickr.com/800/600/room?lock=8030028484837376	\N	f	1	2026-01-08 15:52:06.912+00
537	181	https://loremflickr.com/800/600/kitchen?lock=3969196562055168	\N	f	2	2026-01-08 15:52:06.912+00
538	182	https://loremflickr.com/800/600/house?lock=2738372535648256	\N	t	0	2026-01-08 15:52:06.919+00
539	182	https://loremflickr.com/800/600/room?lock=5975513709412352	\N	f	1	2026-01-08 15:52:06.919+00
540	182	https://loremflickr.com/800/600/kitchen?lock=608837778276352	\N	f	2	2026-01-08 15:52:06.919+00
541	183	https://loremflickr.com/800/600/house?lock=8632263321321472	\N	t	0	2026-01-08 15:52:06.926+00
542	183	https://loremflickr.com/800/600/room?lock=3780516736139264	\N	f	1	2026-01-08 15:52:06.926+00
543	183	https://loremflickr.com/800/600/kitchen?lock=4911316424720384	\N	f	2	2026-01-08 15:52:06.926+00
544	184	https://loremflickr.com/800/600/house?lock=8023962923565056	\N	t	0	2026-01-08 15:52:06.933+00
545	184	https://loremflickr.com/800/600/room?lock=1951681807908864	\N	f	1	2026-01-08 15:52:06.933+00
546	184	https://loremflickr.com/800/600/kitchen?lock=6774281841147904	\N	f	2	2026-01-08 15:52:06.933+00
547	185	https://loremflickr.com/800/600/house?lock=3114075202519040	\N	t	0	2026-01-08 15:52:06.941+00
548	185	https://loremflickr.com/800/600/room?lock=2196064115359744	\N	f	1	2026-01-08 15:52:06.941+00
549	185	https://loremflickr.com/800/600/kitchen?lock=1690983443988480	\N	f	2	2026-01-08 15:52:06.941+00
550	186	https://loremflickr.com/800/600/house?lock=6994911651954688	\N	t	0	2026-01-08 15:52:06.948+00
551	186	https://loremflickr.com/800/600/room?lock=2598468726030336	\N	f	1	2026-01-08 15:52:06.948+00
552	186	https://loremflickr.com/800/600/kitchen?lock=4737308186116096	\N	f	2	2026-01-08 15:52:06.948+00
553	187	https://loremflickr.com/800/600/house?lock=7518662437109760	\N	t	0	2026-01-08 15:52:06.955+00
554	187	https://loremflickr.com/800/600/room?lock=7113508302880768	\N	f	1	2026-01-08 15:52:06.955+00
555	187	https://loremflickr.com/800/600/kitchen?lock=5734448035266560	\N	f	2	2026-01-08 15:52:06.955+00
556	188	https://loremflickr.com/800/600/house?lock=4866883941564416	\N	t	0	2026-01-08 15:52:06.963+00
557	188	https://loremflickr.com/800/600/room?lock=1210962864504832	\N	f	1	2026-01-08 15:52:06.963+00
558	188	https://loremflickr.com/800/600/kitchen?lock=8585039799386112	\N	f	2	2026-01-08 15:52:06.963+00
559	189	https://loremflickr.com/800/600/house?lock=5894114459516928	\N	t	0	2026-01-08 15:52:06.969+00
560	189	https://loremflickr.com/800/600/room?lock=3596118787096576	\N	f	1	2026-01-08 15:52:06.969+00
561	189	https://loremflickr.com/800/600/kitchen?lock=1624844640714752	\N	f	2	2026-01-08 15:52:06.969+00
562	190	https://loremflickr.com/800/600/house?lock=1529604869193728	\N	t	0	2026-01-08 15:52:06.977+00
563	190	https://loremflickr.com/800/600/room?lock=912827992768512	\N	f	1	2026-01-08 15:52:06.977+00
564	190	https://loremflickr.com/800/600/kitchen?lock=1268141233537024	\N	f	2	2026-01-08 15:52:06.977+00
565	191	https://loremflickr.com/800/600/house?lock=5779794836848640	\N	t	0	2026-01-08 15:52:06.982+00
566	191	https://loremflickr.com/800/600/room?lock=8284701674438656	\N	f	1	2026-01-08 15:52:06.982+00
567	191	https://loremflickr.com/800/600/kitchen?lock=6005448425603072	\N	f	2	2026-01-08 15:52:06.982+00
568	192	https://loremflickr.com/800/600/house?lock=2711593638952960	\N	t	0	2026-01-08 15:52:06.989+00
569	192	https://loremflickr.com/800/600/room?lock=5212712713846784	\N	f	1	2026-01-08 15:52:06.989+00
570	192	https://loremflickr.com/800/600/kitchen?lock=6267137685454848	\N	f	2	2026-01-08 15:52:06.989+00
571	193	https://loremflickr.com/800/600/house?lock=240680748187648	\N	t	0	2026-01-08 15:52:06.997+00
572	193	https://loremflickr.com/800/600/room?lock=6037008799498240	\N	f	1	2026-01-08 15:52:06.997+00
573	193	https://loremflickr.com/800/600/kitchen?lock=7946313867984896	\N	f	2	2026-01-08 15:52:06.997+00
574	194	https://loremflickr.com/800/600/house?lock=8075722725785600	\N	t	0	2026-01-08 15:52:07.004+00
575	194	https://loremflickr.com/800/600/room?lock=8544101922242560	\N	f	1	2026-01-08 15:52:07.004+00
576	194	https://loremflickr.com/800/600/kitchen?lock=899823840526336	\N	f	2	2026-01-08 15:52:07.004+00
577	195	https://loremflickr.com/800/600/house?lock=1974163455606784	\N	t	0	2026-01-08 15:52:07.01+00
578	195	https://loremflickr.com/800/600/room?lock=8226322736218112	\N	f	1	2026-01-08 15:52:07.01+00
579	195	https://loremflickr.com/800/600/kitchen?lock=8795850436247552	\N	f	2	2026-01-08 15:52:07.01+00
580	196	https://loremflickr.com/800/600/house?lock=8443619593682944	\N	t	0	2026-01-08 15:52:07.017+00
581	196	https://loremflickr.com/800/600/room?lock=4232790849617920	\N	f	1	2026-01-08 15:52:07.017+00
582	196	https://loremflickr.com/800/600/kitchen?lock=1482734784479232	\N	f	2	2026-01-08 15:52:07.017+00
583	197	https://loremflickr.com/800/600/house?lock=2237151548801024	\N	t	0	2026-01-08 15:52:07.025+00
584	197	https://loremflickr.com/800/600/room?lock=7303593266774016	\N	f	1	2026-01-08 15:52:07.025+00
585	197	https://loremflickr.com/800/600/kitchen?lock=4089553172299776	\N	f	2	2026-01-08 15:52:07.025+00
586	198	https://loremflickr.com/800/600/house?lock=2731878108889088	\N	t	0	2026-01-08 15:52:07.032+00
587	198	https://loremflickr.com/800/600/room?lock=5233519664037888	\N	f	1	2026-01-08 15:52:07.032+00
588	198	https://loremflickr.com/800/600/kitchen?lock=2611601240752128	\N	f	2	2026-01-08 15:52:07.032+00
589	199	https://loremflickr.com/800/600/house?lock=815396248616960	\N	t	0	2026-01-08 15:52:07.041+00
590	199	https://loremflickr.com/800/600/room?lock=3288854352101376	\N	f	1	2026-01-08 15:52:07.041+00
591	199	https://loremflickr.com/800/600/kitchen?lock=4278124825018368	\N	f	2	2026-01-08 15:52:07.041+00
592	200	https://loremflickr.com/800/600/house?lock=3340479752044544	\N	t	0	2026-01-08 15:52:07.048+00
593	200	https://loremflickr.com/800/600/room?lock=465389597229056	\N	f	1	2026-01-08 15:52:07.048+00
594	200	https://loremflickr.com/800/600/kitchen?lock=666848802635776	\N	f	2	2026-01-08 15:52:07.048+00
595	201	https://loremflickr.com/800/600/house?lock=4180272679485440	\N	t	0	2026-01-08 15:52:07.054+00
596	201	https://loremflickr.com/800/600/room?lock=3344925412294656	\N	f	1	2026-01-08 15:52:07.054+00
597	201	https://loremflickr.com/800/600/kitchen?lock=1813521230725120	\N	f	2	2026-01-08 15:52:07.054+00
598	202	https://loremflickr.com/800/600/house?lock=6124134182420480	\N	t	0	2026-01-08 15:52:07.06+00
599	202	https://loremflickr.com/800/600/room?lock=1932689158438912	\N	f	1	2026-01-08 15:52:07.06+00
600	202	https://loremflickr.com/800/600/kitchen?lock=1969829135253504	\N	f	2	2026-01-08 15:52:07.06+00
601	203	https://loremflickr.com/800/600/house?lock=1775484627058688	\N	t	0	2026-01-08 15:52:07.066+00
602	203	https://loremflickr.com/800/600/room?lock=8102073180618752	\N	f	1	2026-01-08 15:52:07.066+00
603	203	https://loremflickr.com/800/600/kitchen?lock=8630884787814400	\N	f	2	2026-01-08 15:52:07.066+00
604	204	https://loremflickr.com/800/600/house?lock=2672226658680832	\N	t	0	2026-01-08 15:52:07.073+00
605	204	https://loremflickr.com/800/600/room?lock=5667965349396480	\N	f	1	2026-01-08 15:52:07.073+00
606	204	https://loremflickr.com/800/600/kitchen?lock=8171390219845632	\N	f	2	2026-01-08 15:52:07.073+00
607	205	https://loremflickr.com/800/600/house?lock=6096827126382592	\N	t	0	2026-01-08 15:52:07.081+00
608	205	https://loremflickr.com/800/600/room?lock=3289010908692480	\N	f	1	2026-01-08 15:52:07.081+00
609	205	https://loremflickr.com/800/600/kitchen?lock=3328286522343424	\N	f	2	2026-01-08 15:52:07.081+00
610	206	https://loremflickr.com/800/600/house?lock=4817193143369728	\N	t	0	2026-01-08 15:52:07.088+00
611	206	https://loremflickr.com/800/600/room?lock=1456694045442048	\N	f	1	2026-01-08 15:52:07.088+00
612	206	https://loremflickr.com/800/600/kitchen?lock=4646298326138880	\N	f	2	2026-01-08 15:52:07.088+00
613	207	https://loremflickr.com/800/600/house?lock=6583145998581760	\N	t	0	2026-01-08 15:52:07.097+00
614	207	https://loremflickr.com/800/600/room?lock=7037223767638016	\N	f	1	2026-01-08 15:52:07.097+00
615	207	https://loremflickr.com/800/600/kitchen?lock=3889474081652736	\N	f	2	2026-01-08 15:52:07.097+00
616	208	https://loremflickr.com/800/600/house?lock=5182332487073792	\N	t	0	2026-01-08 15:52:07.105+00
617	208	https://loremflickr.com/800/600/room?lock=1114292604633088	\N	f	1	2026-01-08 15:52:07.105+00
618	208	https://loremflickr.com/800/600/kitchen?lock=8863717085151232	\N	f	2	2026-01-08 15:52:07.105+00
619	209	https://loremflickr.com/800/600/house?lock=6361089929379840	\N	t	0	2026-01-08 15:52:07.113+00
620	209	https://loremflickr.com/800/600/room?lock=8444982478241792	\N	f	1	2026-01-08 15:52:07.113+00
621	209	https://loremflickr.com/800/600/kitchen?lock=8468673446543360	\N	f	2	2026-01-08 15:52:07.113+00
622	210	https://loremflickr.com/800/600/house?lock=1091571621560320	\N	t	0	2026-01-08 15:52:07.12+00
623	210	https://loremflickr.com/800/600/room?lock=2187255334567936	\N	f	1	2026-01-08 15:52:07.12+00
624	210	https://loremflickr.com/800/600/kitchen?lock=5786370224160768	\N	f	2	2026-01-08 15:52:07.12+00
625	211	https://loremflickr.com/800/600/house?lock=4423615791497216	\N	t	0	2026-01-08 15:52:07.128+00
626	211	https://loremflickr.com/800/600/room?lock=718716402663424	\N	f	1	2026-01-08 15:52:07.128+00
627	211	https://loremflickr.com/800/600/kitchen?lock=8589369164169216	\N	f	2	2026-01-08 15:52:07.128+00
628	212	https://loremflickr.com/800/600/house?lock=860122022674432	\N	t	0	2026-01-08 15:52:07.134+00
629	212	https://loremflickr.com/800/600/room?lock=6275898938490880	\N	f	1	2026-01-08 15:52:07.134+00
630	212	https://loremflickr.com/800/600/kitchen?lock=1728334404780032	\N	f	2	2026-01-08 15:52:07.134+00
631	213	https://loremflickr.com/800/600/house?lock=7550076578693120	\N	t	0	2026-01-08 15:52:07.141+00
632	213	https://loremflickr.com/800/600/room?lock=3487961039503360	\N	f	1	2026-01-08 15:52:07.141+00
633	213	https://loremflickr.com/800/600/kitchen?lock=8294606366048256	\N	f	2	2026-01-08 15:52:07.141+00
634	214	https://loremflickr.com/800/600/house?lock=4917468699033600	\N	t	0	2026-01-08 15:52:07.148+00
635	214	https://loremflickr.com/800/600/room?lock=3152793896484864	\N	f	1	2026-01-08 15:52:07.148+00
636	214	https://loremflickr.com/800/600/kitchen?lock=6419162010222592	\N	f	2	2026-01-08 15:52:07.148+00
637	215	https://loremflickr.com/800/600/house?lock=2732962168700928	\N	t	0	2026-01-08 15:52:07.156+00
638	215	https://loremflickr.com/800/600/room?lock=4983814948388864	\N	f	1	2026-01-08 15:52:07.156+00
639	215	https://loremflickr.com/800/600/kitchen?lock=4586177910800384	\N	f	2	2026-01-08 15:52:07.156+00
640	216	https://loremflickr.com/800/600/house?lock=1062579053002752	\N	t	0	2026-01-08 15:52:07.162+00
641	216	https://loremflickr.com/800/600/room?lock=1365428423098368	\N	f	1	2026-01-08 15:52:07.162+00
642	216	https://loremflickr.com/800/600/kitchen?lock=2784996423106560	\N	f	2	2026-01-08 15:52:07.162+00
643	217	https://loremflickr.com/800/600/house?lock=5684721327538176	\N	t	0	2026-01-08 15:52:07.169+00
644	217	https://loremflickr.com/800/600/room?lock=8363569026433024	\N	f	1	2026-01-08 15:52:07.169+00
645	217	https://loremflickr.com/800/600/kitchen?lock=6731817619030016	\N	f	2	2026-01-08 15:52:07.169+00
646	218	https://loremflickr.com/800/600/house?lock=8595606385721344	\N	t	0	2026-01-08 15:52:07.175+00
647	218	https://loremflickr.com/800/600/room?lock=3291405761904640	\N	f	1	2026-01-08 15:52:07.175+00
648	218	https://loremflickr.com/800/600/kitchen?lock=6349643797495808	\N	f	2	2026-01-08 15:52:07.175+00
649	219	https://loremflickr.com/800/600/house?lock=6029919175835648	\N	t	0	2026-01-08 15:52:07.18+00
650	219	https://loremflickr.com/800/600/room?lock=3447579373207552	\N	f	1	2026-01-08 15:52:07.18+00
651	219	https://loremflickr.com/800/600/kitchen?lock=8818564802805760	\N	f	2	2026-01-08 15:52:07.18+00
652	220	https://loremflickr.com/800/600/house?lock=7492832380059648	\N	t	0	2026-01-08 15:52:07.188+00
653	220	https://loremflickr.com/800/600/room?lock=1111212897075200	\N	f	1	2026-01-08 15:52:07.188+00
654	220	https://loremflickr.com/800/600/kitchen?lock=7904171606933504	\N	f	2	2026-01-08 15:52:07.188+00
655	221	https://loremflickr.com/800/600/house?lock=6526773890121728	\N	t	0	2026-01-08 15:52:07.193+00
656	221	https://loremflickr.com/800/600/room?lock=8190294635839488	\N	f	1	2026-01-08 15:52:07.193+00
657	221	https://loremflickr.com/800/600/kitchen?lock=5194643964690432	\N	f	2	2026-01-08 15:52:07.193+00
658	222	https://loremflickr.com/800/600/house?lock=1336186238926848	\N	t	0	2026-01-08 15:52:07.202+00
659	222	https://loremflickr.com/800/600/room?lock=4957683970998272	\N	f	1	2026-01-08 15:52:07.202+00
660	222	https://loremflickr.com/800/600/kitchen?lock=3795421124100096	\N	f	2	2026-01-08 15:52:07.202+00
661	223	https://loremflickr.com/800/600/house?lock=6919864480432128	\N	t	0	2026-01-08 15:52:07.209+00
662	223	https://loremflickr.com/800/600/room?lock=4068924215787520	\N	f	1	2026-01-08 15:52:07.209+00
663	223	https://loremflickr.com/800/600/kitchen?lock=8108812900761600	\N	f	2	2026-01-08 15:52:07.209+00
664	224	https://loremflickr.com/800/600/house?lock=3353067906924544	\N	t	0	2026-01-08 15:52:07.216+00
665	224	https://loremflickr.com/800/600/room?lock=5425061519425536	\N	f	1	2026-01-08 15:52:07.216+00
666	224	https://loremflickr.com/800/600/kitchen?lock=3872208973725696	\N	f	2	2026-01-08 15:52:07.216+00
667	225	https://loremflickr.com/800/600/house?lock=6522957461454848	\N	t	0	2026-01-08 15:52:07.223+00
668	225	https://loremflickr.com/800/600/room?lock=6252485043814400	\N	f	1	2026-01-08 15:52:07.223+00
669	225	https://loremflickr.com/800/600/kitchen?lock=4581650593742848	\N	f	2	2026-01-08 15:52:07.223+00
670	226	https://loremflickr.com/800/600/house?lock=3026989994737664	\N	t	0	2026-01-08 15:52:07.23+00
671	226	https://loremflickr.com/800/600/room?lock=4965236675182592	\N	f	1	2026-01-08 15:52:07.23+00
672	226	https://loremflickr.com/800/600/kitchen?lock=8930981056610304	\N	f	2	2026-01-08 15:52:07.23+00
673	227	https://loremflickr.com/800/600/house?lock=1014878368169984	\N	t	0	2026-01-08 15:52:07.237+00
674	227	https://loremflickr.com/800/600/room?lock=4905127871774720	\N	f	1	2026-01-08 15:52:07.237+00
675	227	https://loremflickr.com/800/600/kitchen?lock=378692354179072	\N	f	2	2026-01-08 15:52:07.237+00
676	228	https://loremflickr.com/800/600/house?lock=1221802430824448	\N	t	0	2026-01-08 15:52:07.243+00
677	228	https://loremflickr.com/800/600/room?lock=4065528641486848	\N	f	1	2026-01-08 15:52:07.243+00
678	228	https://loremflickr.com/800/600/kitchen?lock=4341255842562048	\N	f	2	2026-01-08 15:52:07.243+00
679	229	https://loremflickr.com/800/600/house?lock=6706366521540608	\N	t	0	2026-01-08 15:52:07.249+00
680	229	https://loremflickr.com/800/600/room?lock=1089965209419776	\N	f	1	2026-01-08 15:52:07.249+00
681	229	https://loremflickr.com/800/600/kitchen?lock=4040360695169024	\N	f	2	2026-01-08 15:52:07.249+00
682	230	https://loremflickr.com/800/600/house?lock=6605830120013824	\N	t	0	2026-01-08 15:52:07.255+00
683	230	https://loremflickr.com/800/600/room?lock=6381858640101376	\N	f	1	2026-01-08 15:52:07.255+00
684	230	https://loremflickr.com/800/600/kitchen?lock=8915362626142208	\N	f	2	2026-01-08 15:52:07.255+00
685	231	https://loremflickr.com/800/600/house?lock=5710585083723776	\N	t	0	2026-01-08 15:52:07.261+00
686	231	https://loremflickr.com/800/600/room?lock=6462525092659200	\N	f	1	2026-01-08 15:52:07.261+00
687	231	https://loremflickr.com/800/600/kitchen?lock=1841263433220096	\N	f	2	2026-01-08 15:52:07.261+00
688	232	https://loremflickr.com/800/600/house?lock=6144943749857280	\N	t	0	2026-01-08 15:52:07.267+00
689	232	https://loremflickr.com/800/600/room?lock=62002946899968	\N	f	1	2026-01-08 15:52:07.267+00
690	232	https://loremflickr.com/800/600/kitchen?lock=6530441767026688	\N	f	2	2026-01-08 15:52:07.267+00
691	233	https://loremflickr.com/800/600/house?lock=4378486800121856	\N	t	0	2026-01-08 15:52:07.273+00
692	233	https://loremflickr.com/800/600/room?lock=8090595436265472	\N	f	1	2026-01-08 15:52:07.273+00
693	233	https://loremflickr.com/800/600/kitchen?lock=8438402737242112	\N	f	2	2026-01-08 15:52:07.273+00
694	234	https://loremflickr.com/800/600/house?lock=125141625339904	\N	t	0	2026-01-08 15:52:07.28+00
695	234	https://loremflickr.com/800/600/room?lock=8763149373145088	\N	f	1	2026-01-08 15:52:07.28+00
696	234	https://loremflickr.com/800/600/kitchen?lock=8626949605818368	\N	f	2	2026-01-08 15:52:07.28+00
697	235	https://loremflickr.com/800/600/house?lock=3987261003661312	\N	t	0	2026-01-08 15:52:07.285+00
698	235	https://loremflickr.com/800/600/room?lock=3922126392262656	\N	f	1	2026-01-08 15:52:07.285+00
699	235	https://loremflickr.com/800/600/kitchen?lock=4369132998885376	\N	f	2	2026-01-08 15:52:07.285+00
700	236	https://loremflickr.com/800/600/house?lock=8597363864109056	\N	t	0	2026-01-08 15:52:07.292+00
701	236	https://loremflickr.com/800/600/room?lock=8432423643643904	\N	f	1	2026-01-08 15:52:07.292+00
702	236	https://loremflickr.com/800/600/kitchen?lock=8932321942044672	\N	f	2	2026-01-08 15:52:07.292+00
703	237	https://loremflickr.com/800/600/house?lock=2123058957516800	\N	t	0	2026-01-08 15:52:07.297+00
704	237	https://loremflickr.com/800/600/room?lock=5198068878147584	\N	f	1	2026-01-08 15:52:07.297+00
705	237	https://loremflickr.com/800/600/kitchen?lock=7438694636060672	\N	f	2	2026-01-08 15:52:07.297+00
706	238	https://loremflickr.com/800/600/house?lock=4004006787547136	\N	t	0	2026-01-08 15:52:07.304+00
707	238	https://loremflickr.com/800/600/room?lock=899799404511232	\N	f	1	2026-01-08 15:52:07.304+00
708	238	https://loremflickr.com/800/600/kitchen?lock=3730159700017152	\N	f	2	2026-01-08 15:52:07.304+00
709	239	https://loremflickr.com/800/600/house?lock=1164474679558144	\N	t	0	2026-01-08 15:52:07.309+00
710	239	https://loremflickr.com/800/600/room?lock=2180856024137728	\N	f	1	2026-01-08 15:52:07.309+00
711	239	https://loremflickr.com/800/600/kitchen?lock=2782104505024512	\N	f	2	2026-01-08 15:52:07.309+00
712	240	https://loremflickr.com/800/600/house?lock=3087973910315008	\N	t	0	2026-01-08 15:52:07.316+00
713	240	https://loremflickr.com/800/600/room?lock=1075606420717568	\N	f	1	2026-01-08 15:52:07.316+00
714	240	https://loremflickr.com/800/600/kitchen?lock=2309532826992640	\N	f	2	2026-01-08 15:52:07.316+00
715	241	https://loremflickr.com/800/600/house?lock=236700078964736	\N	t	0	2026-01-08 15:52:07.322+00
716	241	https://loremflickr.com/800/600/room?lock=5448634774585344	\N	f	1	2026-01-08 15:52:07.322+00
717	241	https://loremflickr.com/800/600/kitchen?lock=5830064493035520	\N	f	2	2026-01-08 15:52:07.322+00
718	242	https://loremflickr.com/800/600/house?lock=2434490704068608	\N	t	0	2026-01-08 15:52:07.329+00
719	242	https://loremflickr.com/800/600/room?lock=1883605280227328	\N	f	1	2026-01-08 15:52:07.329+00
720	242	https://loremflickr.com/800/600/kitchen?lock=3311692555485184	\N	f	2	2026-01-08 15:52:07.329+00
721	243	https://loremflickr.com/800/600/house?lock=7402631433551872	\N	t	0	2026-01-08 15:52:07.335+00
722	243	https://loremflickr.com/800/600/room?lock=2185472369491968	\N	f	1	2026-01-08 15:52:07.335+00
723	243	https://loremflickr.com/800/600/kitchen?lock=2377580743229440	\N	f	2	2026-01-08 15:52:07.335+00
724	244	https://loremflickr.com/800/600/house?lock=5637724451110912	\N	t	0	2026-01-08 15:52:07.341+00
725	244	https://loremflickr.com/800/600/room?lock=545645068812288	\N	f	1	2026-01-08 15:52:07.341+00
726	244	https://loremflickr.com/800/600/kitchen?lock=2188852385021952	\N	f	2	2026-01-08 15:52:07.341+00
727	245	https://loremflickr.com/800/600/house?lock=5301040511451136	\N	t	0	2026-01-08 15:52:07.347+00
728	245	https://loremflickr.com/800/600/room?lock=2094454951378944	\N	f	1	2026-01-08 15:52:07.347+00
729	245	https://loremflickr.com/800/600/kitchen?lock=4782885189976064	\N	f	2	2026-01-08 15:52:07.347+00
730	246	https://loremflickr.com/800/600/house?lock=3784285119053824	\N	t	0	2026-01-08 15:52:07.354+00
731	246	https://loremflickr.com/800/600/room?lock=1859304476901376	\N	f	1	2026-01-08 15:52:07.354+00
732	246	https://loremflickr.com/800/600/kitchen?lock=1497131521146880	\N	f	2	2026-01-08 15:52:07.354+00
733	247	https://loremflickr.com/800/600/house?lock=4067780756242432	\N	t	0	2026-01-08 15:52:07.359+00
734	247	https://loremflickr.com/800/600/room?lock=4796488834088960	\N	f	1	2026-01-08 15:52:07.359+00
735	247	https://loremflickr.com/800/600/kitchen?lock=654145681883136	\N	f	2	2026-01-08 15:52:07.359+00
736	248	https://loremflickr.com/800/600/house?lock=2303051161403392	\N	t	0	2026-01-08 15:52:07.366+00
737	248	https://loremflickr.com/800/600/room?lock=2784969686515712	\N	f	1	2026-01-08 15:52:07.366+00
738	248	https://loremflickr.com/800/600/kitchen?lock=3468620109709312	\N	f	2	2026-01-08 15:52:07.366+00
739	249	https://loremflickr.com/800/600/house?lock=439033639469056	\N	t	0	2026-01-08 15:52:07.372+00
740	249	https://loremflickr.com/800/600/room?lock=966700742737920	\N	f	1	2026-01-08 15:52:07.372+00
741	249	https://loremflickr.com/800/600/kitchen?lock=1146508613255168	\N	f	2	2026-01-08 15:52:07.372+00
742	250	https://loremflickr.com/800/600/house?lock=7052402276433920	\N	t	0	2026-01-08 15:52:07.378+00
743	250	https://loremflickr.com/800/600/room?lock=7369760501137408	\N	f	1	2026-01-08 15:52:07.378+00
744	250	https://loremflickr.com/800/600/kitchen?lock=2657628335374336	\N	f	2	2026-01-08 15:52:07.378+00
745	251	https://loremflickr.com/800/600/house?lock=7423378988204032	\N	t	0	2026-01-08 15:52:07.386+00
746	251	https://loremflickr.com/800/600/room?lock=6174607931342848	\N	f	1	2026-01-08 15:52:07.386+00
747	251	https://loremflickr.com/800/600/kitchen?lock=8931951780036608	\N	f	2	2026-01-08 15:52:07.386+00
748	252	https://loremflickr.com/800/600/house?lock=4062186613768192	\N	t	0	2026-01-08 15:52:07.396+00
749	252	https://loremflickr.com/800/600/room?lock=7190998606151680	\N	f	1	2026-01-08 15:52:07.396+00
750	252	https://loremflickr.com/800/600/kitchen?lock=4231465038512128	\N	f	2	2026-01-08 15:52:07.396+00
751	253	https://loremflickr.com/800/600/house?lock=8918555221295104	\N	t	0	2026-01-08 15:52:07.405+00
752	253	https://loremflickr.com/800/600/room?lock=5862040979636224	\N	f	1	2026-01-08 15:52:07.405+00
753	253	https://loremflickr.com/800/600/kitchen?lock=3341601908719616	\N	f	2	2026-01-08 15:52:07.405+00
754	254	https://loremflickr.com/800/600/house?lock=5296691586531328	\N	t	0	2026-01-08 15:52:07.415+00
755	254	https://loremflickr.com/800/600/room?lock=1254565632540672	\N	f	1	2026-01-08 15:52:07.415+00
756	254	https://loremflickr.com/800/600/kitchen?lock=6744663432101888	\N	f	2	2026-01-08 15:52:07.415+00
757	255	https://loremflickr.com/800/600/house?lock=748460535971840	\N	t	0	2026-01-08 15:52:07.424+00
758	255	https://loremflickr.com/800/600/room?lock=6197024043040768	\N	f	1	2026-01-08 15:52:07.424+00
759	255	https://loremflickr.com/800/600/kitchen?lock=4134386773524480	\N	f	2	2026-01-08 15:52:07.424+00
760	256	https://loremflickr.com/800/600/house?lock=479788194070528	\N	t	0	2026-01-08 15:52:07.433+00
761	256	https://loremflickr.com/800/600/room?lock=5508030860886016	\N	f	1	2026-01-08 15:52:07.433+00
762	256	https://loremflickr.com/800/600/kitchen?lock=6154285219840000	\N	f	2	2026-01-08 15:52:07.433+00
763	257	https://loremflickr.com/800/600/house?lock=4266914809380864	\N	t	0	2026-01-08 15:52:07.443+00
764	257	https://loremflickr.com/800/600/room?lock=8516617476505600	\N	f	1	2026-01-08 15:52:07.443+00
765	257	https://loremflickr.com/800/600/kitchen?lock=7677079988469760	\N	f	2	2026-01-08 15:52:07.443+00
766	258	https://loremflickr.com/800/600/house?lock=5120382977703936	\N	t	0	2026-01-08 15:52:07.45+00
767	258	https://loremflickr.com/800/600/room?lock=8388879673458688	\N	f	1	2026-01-08 15:52:07.45+00
768	258	https://loremflickr.com/800/600/kitchen?lock=4983405148110848	\N	f	2	2026-01-08 15:52:07.45+00
769	259	https://loremflickr.com/800/600/house?lock=2231631737782272	\N	t	0	2026-01-08 15:52:07.457+00
770	259	https://loremflickr.com/800/600/room?lock=7165077828403200	\N	f	1	2026-01-08 15:52:07.457+00
771	259	https://loremflickr.com/800/600/kitchen?lock=6933800244215808	\N	f	2	2026-01-08 15:52:07.457+00
772	260	https://loremflickr.com/800/600/house?lock=4981472431702016	\N	t	0	2026-01-08 15:52:07.463+00
773	260	https://loremflickr.com/800/600/room?lock=1501750859137024	\N	f	1	2026-01-08 15:52:07.463+00
774	260	https://loremflickr.com/800/600/kitchen?lock=1074983732248576	\N	f	2	2026-01-08 15:52:07.463+00
775	261	https://loremflickr.com/800/600/house?lock=7859296773603328	\N	t	0	2026-01-08 15:52:07.469+00
776	261	https://loremflickr.com/800/600/room?lock=1667633508253696	\N	f	1	2026-01-08 15:52:07.469+00
777	261	https://loremflickr.com/800/600/kitchen?lock=5597757953802240	\N	f	2	2026-01-08 15:52:07.469+00
778	262	https://loremflickr.com/800/600/house?lock=3120223972491264	\N	t	0	2026-01-08 15:52:07.477+00
779	262	https://loremflickr.com/800/600/room?lock=8648008491073536	\N	f	1	2026-01-08 15:52:07.477+00
780	262	https://loremflickr.com/800/600/kitchen?lock=3319885933314048	\N	f	2	2026-01-08 15:52:07.477+00
781	263	https://loremflickr.com/800/600/house?lock=6993313116717056	\N	t	0	2026-01-08 15:52:07.484+00
782	263	https://loremflickr.com/800/600/room?lock=3903937048477696	\N	f	1	2026-01-08 15:52:07.484+00
783	263	https://loremflickr.com/800/600/kitchen?lock=7823439823896576	\N	f	2	2026-01-08 15:52:07.484+00
784	264	https://loremflickr.com/800/600/house?lock=2225267405750272	\N	t	0	2026-01-08 15:52:07.492+00
785	264	https://loremflickr.com/800/600/room?lock=2365976628690944	\N	f	1	2026-01-08 15:52:07.492+00
786	264	https://loremflickr.com/800/600/kitchen?lock=1877450948608000	\N	f	2	2026-01-08 15:52:07.492+00
787	265	https://loremflickr.com/800/600/house?lock=7100053495742464	\N	t	0	2026-01-08 15:52:07.498+00
788	265	https://loremflickr.com/800/600/room?lock=8213957665882112	\N	f	1	2026-01-08 15:52:07.498+00
789	265	https://loremflickr.com/800/600/kitchen?lock=3334133979807744	\N	f	2	2026-01-08 15:52:07.498+00
790	266	https://loremflickr.com/800/600/house?lock=6320775336296448	\N	t	0	2026-01-08 15:52:07.506+00
791	266	https://loremflickr.com/800/600/room?lock=435194593017856	\N	f	1	2026-01-08 15:52:07.506+00
792	266	https://loremflickr.com/800/600/kitchen?lock=4205351108870144	\N	f	2	2026-01-08 15:52:07.506+00
793	267	https://loremflickr.com/800/600/house?lock=5747008916684800	\N	t	0	2026-01-08 15:52:07.512+00
794	267	https://loremflickr.com/800/600/room?lock=5474961152016384	\N	f	1	2026-01-08 15:52:07.512+00
795	267	https://loremflickr.com/800/600/kitchen?lock=7423356053749760	\N	f	2	2026-01-08 15:52:07.512+00
796	268	https://loremflickr.com/800/600/house?lock=6412023483072512	\N	t	0	2026-01-08 15:52:07.52+00
797	268	https://loremflickr.com/800/600/room?lock=1147632380542976	\N	f	1	2026-01-08 15:52:07.52+00
798	268	https://loremflickr.com/800/600/kitchen?lock=368677947965440	\N	f	2	2026-01-08 15:52:07.52+00
799	269	https://loremflickr.com/800/600/house?lock=2152938648633344	\N	t	0	2026-01-08 15:52:07.527+00
800	269	https://loremflickr.com/800/600/room?lock=3769212411576320	\N	f	1	2026-01-08 15:52:07.527+00
801	269	https://loremflickr.com/800/600/kitchen?lock=4992835346497536	\N	f	2	2026-01-08 15:52:07.527+00
802	270	https://loremflickr.com/800/600/house?lock=1161326499987456	\N	t	0	2026-01-08 15:52:07.534+00
803	270	https://loremflickr.com/800/600/room?lock=2067389267050496	\N	f	1	2026-01-08 15:52:07.534+00
804	270	https://loremflickr.com/800/600/kitchen?lock=6194288731881472	\N	f	2	2026-01-08 15:52:07.534+00
805	271	https://loremflickr.com/800/600/house?lock=5676369671356416	\N	t	0	2026-01-08 15:52:07.541+00
806	271	https://loremflickr.com/800/600/room?lock=8199924506165248	\N	f	1	2026-01-08 15:52:07.541+00
807	271	https://loremflickr.com/800/600/kitchen?lock=2930772138786816	\N	f	2	2026-01-08 15:52:07.541+00
808	272	https://loremflickr.com/800/600/house?lock=6618567814414336	\N	t	0	2026-01-08 15:52:07.549+00
809	272	https://loremflickr.com/800/600/room?lock=2931981866237952	\N	f	1	2026-01-08 15:52:07.549+00
810	272	https://loremflickr.com/800/600/kitchen?lock=6119740122595328	\N	f	2	2026-01-08 15:52:07.549+00
811	273	https://loremflickr.com/800/600/house?lock=6930089648324608	\N	t	0	2026-01-08 15:52:07.556+00
812	273	https://loremflickr.com/800/600/room?lock=3477589377155072	\N	f	1	2026-01-08 15:52:07.556+00
813	273	https://loremflickr.com/800/600/kitchen?lock=7419252728397824	\N	f	2	2026-01-08 15:52:07.556+00
814	274	https://loremflickr.com/800/600/house?lock=7666483368820736	\N	t	0	2026-01-08 15:52:07.562+00
815	274	https://loremflickr.com/800/600/room?lock=2082433954480128	\N	f	1	2026-01-08 15:52:07.562+00
816	274	https://loremflickr.com/800/600/kitchen?lock=581371695202304	\N	f	2	2026-01-08 15:52:07.562+00
817	275	https://loremflickr.com/800/600/house?lock=6580620375359488	\N	t	0	2026-01-08 15:52:07.569+00
818	275	https://loremflickr.com/800/600/room?lock=8674999177052160	\N	f	1	2026-01-08 15:52:07.569+00
819	275	https://loremflickr.com/800/600/kitchen?lock=8882358379872256	\N	f	2	2026-01-08 15:52:07.569+00
820	276	https://loremflickr.com/800/600/house?lock=682380528451584	\N	t	0	2026-01-08 15:52:07.576+00
821	276	https://loremflickr.com/800/600/room?lock=2805848619352064	\N	f	1	2026-01-08 15:52:07.576+00
822	276	https://loremflickr.com/800/600/kitchen?lock=4456597879259136	\N	f	2	2026-01-08 15:52:07.576+00
823	277	https://loremflickr.com/800/600/house?lock=5118826188374016	\N	t	0	2026-01-08 15:52:07.584+00
824	277	https://loremflickr.com/800/600/room?lock=4382149689999360	\N	f	1	2026-01-08 15:52:07.584+00
825	277	https://loremflickr.com/800/600/kitchen?lock=7003012557963264	\N	f	2	2026-01-08 15:52:07.584+00
826	278	https://loremflickr.com/800/600/house?lock=2056146389041152	\N	t	0	2026-01-08 15:52:07.591+00
827	278	https://loremflickr.com/800/600/room?lock=5103208749858816	\N	f	1	2026-01-08 15:52:07.591+00
828	278	https://loremflickr.com/800/600/kitchen?lock=3081501042278400	\N	f	2	2026-01-08 15:52:07.591+00
829	279	https://loremflickr.com/800/600/house?lock=4810760536457216	\N	t	0	2026-01-08 15:52:07.598+00
830	279	https://loremflickr.com/800/600/room?lock=8775870778966016	\N	f	1	2026-01-08 15:52:07.598+00
831	279	https://loremflickr.com/800/600/kitchen?lock=6366949026037760	\N	f	2	2026-01-08 15:52:07.598+00
832	280	https://loremflickr.com/800/600/house?lock=5490694451888128	\N	t	0	2026-01-08 15:52:07.605+00
833	280	https://loremflickr.com/800/600/room?lock=5971313946525696	\N	f	1	2026-01-08 15:52:07.605+00
834	280	https://loremflickr.com/800/600/kitchen?lock=7398581300363264	\N	f	2	2026-01-08 15:52:07.605+00
835	281	https://loremflickr.com/800/600/house?lock=3006731867127808	\N	t	0	2026-01-08 15:52:07.611+00
836	281	https://loremflickr.com/800/600/room?lock=152974158462976	\N	f	1	2026-01-08 15:52:07.611+00
837	281	https://loremflickr.com/800/600/kitchen?lock=3765764553179136	\N	f	2	2026-01-08 15:52:07.611+00
838	282	https://loremflickr.com/800/600/house?lock=6820707780526080	\N	t	0	2026-01-08 15:52:07.619+00
839	282	https://loremflickr.com/800/600/room?lock=270968840781824	\N	f	1	2026-01-08 15:52:07.619+00
840	282	https://loremflickr.com/800/600/kitchen?lock=1066777746341888	\N	f	2	2026-01-08 15:52:07.619+00
841	283	https://loremflickr.com/800/600/house?lock=3557864679407616	\N	t	0	2026-01-08 15:52:07.625+00
842	283	https://loremflickr.com/800/600/room?lock=686865988452352	\N	f	1	2026-01-08 15:52:07.625+00
843	283	https://loremflickr.com/800/600/kitchen?lock=5584325154177024	\N	f	2	2026-01-08 15:52:07.625+00
844	284	https://loremflickr.com/800/600/house?lock=7893243452719104	\N	t	0	2026-01-08 15:52:07.633+00
845	284	https://loremflickr.com/800/600/room?lock=600812560580608	\N	f	1	2026-01-08 15:52:07.633+00
846	284	https://loremflickr.com/800/600/kitchen?lock=5241229663010816	\N	f	2	2026-01-08 15:52:07.633+00
847	285	https://loremflickr.com/800/600/house?lock=7052270654980096	\N	t	0	2026-01-08 15:52:07.64+00
848	285	https://loremflickr.com/800/600/room?lock=8736069960859648	\N	f	1	2026-01-08 15:52:07.64+00
849	285	https://loremflickr.com/800/600/kitchen?lock=8760929978155008	\N	f	2	2026-01-08 15:52:07.64+00
850	286	https://loremflickr.com/800/600/house?lock=6517107678248960	\N	t	0	2026-01-08 15:52:07.649+00
851	286	https://loremflickr.com/800/600/room?lock=8970852045422592	\N	f	1	2026-01-08 15:52:07.649+00
852	286	https://loremflickr.com/800/600/kitchen?lock=131748704813056	\N	f	2	2026-01-08 15:52:07.649+00
853	287	https://loremflickr.com/800/600/house?lock=4438924759924736	\N	t	0	2026-01-08 15:52:07.655+00
854	287	https://loremflickr.com/800/600/room?lock=1702163296288768	\N	f	1	2026-01-08 15:52:07.655+00
855	287	https://loremflickr.com/800/600/kitchen?lock=7337621111963648	\N	f	2	2026-01-08 15:52:07.655+00
856	288	https://loremflickr.com/800/600/house?lock=6346743251730432	\N	t	0	2026-01-08 15:52:07.661+00
857	288	https://loremflickr.com/800/600/room?lock=6235056085401600	\N	f	1	2026-01-08 15:52:07.661+00
858	288	https://loremflickr.com/800/600/kitchen?lock=8429975883481088	\N	f	2	2026-01-08 15:52:07.661+00
859	289	https://loremflickr.com/800/600/house?lock=3183734920577024	\N	t	0	2026-01-08 15:52:07.667+00
860	289	https://loremflickr.com/800/600/room?lock=1745350782091264	\N	f	1	2026-01-08 15:52:07.667+00
861	289	https://loremflickr.com/800/600/kitchen?lock=1189297006837760	\N	f	2	2026-01-08 15:52:07.667+00
862	290	https://loremflickr.com/800/600/house?lock=1710563941941248	\N	t	0	2026-01-08 15:52:07.674+00
863	290	https://loremflickr.com/800/600/room?lock=3996874849648640	\N	f	1	2026-01-08 15:52:07.674+00
864	290	https://loremflickr.com/800/600/kitchen?lock=816542803558400	\N	f	2	2026-01-08 15:52:07.674+00
865	291	https://loremflickr.com/800/600/house?lock=7428761433669632	\N	t	0	2026-01-08 15:52:07.681+00
866	291	https://loremflickr.com/800/600/room?lock=3581004975439872	\N	f	1	2026-01-08 15:52:07.681+00
867	291	https://loremflickr.com/800/600/kitchen?lock=5958890592141312	\N	f	2	2026-01-08 15:52:07.681+00
868	292	https://loremflickr.com/800/600/house?lock=4851061336571904	\N	t	0	2026-01-08 15:52:07.688+00
869	292	https://loremflickr.com/800/600/room?lock=7367071239241728	\N	f	1	2026-01-08 15:52:07.688+00
870	292	https://loremflickr.com/800/600/kitchen?lock=4823185266573312	\N	f	2	2026-01-08 15:52:07.688+00
871	293	https://loremflickr.com/800/600/house?lock=2862071523835904	\N	t	0	2026-01-08 15:52:07.694+00
872	293	https://loremflickr.com/800/600/room?lock=6967067574009856	\N	f	1	2026-01-08 15:52:07.694+00
873	293	https://loremflickr.com/800/600/kitchen?lock=1502851371106304	\N	f	2	2026-01-08 15:52:07.694+00
874	294	https://loremflickr.com/800/600/house?lock=5676108777259008	\N	t	0	2026-01-08 15:52:07.701+00
875	294	https://loremflickr.com/800/600/room?lock=8433078416441344	\N	f	1	2026-01-08 15:52:07.701+00
876	294	https://loremflickr.com/800/600/kitchen?lock=8496833909227520	\N	f	2	2026-01-08 15:52:07.701+00
877	295	https://loremflickr.com/800/600/house?lock=2330372404674560	\N	t	0	2026-01-08 15:52:07.708+00
878	295	https://loremflickr.com/800/600/room?lock=4588484576673792	\N	f	1	2026-01-08 15:52:07.708+00
879	295	https://loremflickr.com/800/600/kitchen?lock=3626646619815936	\N	f	2	2026-01-08 15:52:07.708+00
880	296	https://loremflickr.com/800/600/house?lock=7679381182873600	\N	t	0	2026-01-08 15:52:07.715+00
881	296	https://loremflickr.com/800/600/room?lock=7893860665524224	\N	f	1	2026-01-08 15:52:07.715+00
882	296	https://loremflickr.com/800/600/kitchen?lock=8587441222975488	\N	f	2	2026-01-08 15:52:07.715+00
883	297	https://loremflickr.com/800/600/house?lock=6747701997731840	\N	t	0	2026-01-08 15:52:07.722+00
884	297	https://loremflickr.com/800/600/room?lock=6029513968320512	\N	f	1	2026-01-08 15:52:07.722+00
885	297	https://loremflickr.com/800/600/kitchen?lock=8140187907391488	\N	f	2	2026-01-08 15:52:07.722+00
886	298	https://loremflickr.com/800/600/house?lock=3696087080632320	\N	t	0	2026-01-08 15:52:07.729+00
887	298	https://loremflickr.com/800/600/room?lock=4313113916604416	\N	f	1	2026-01-08 15:52:07.729+00
888	298	https://loremflickr.com/800/600/kitchen?lock=3666427013758976	\N	f	2	2026-01-08 15:52:07.729+00
889	299	https://loremflickr.com/800/600/house?lock=4985750632267776	\N	t	0	2026-01-08 15:52:07.736+00
890	299	https://loremflickr.com/800/600/room?lock=381282534031360	\N	f	1	2026-01-08 15:52:07.736+00
891	299	https://loremflickr.com/800/600/kitchen?lock=4339995103985664	\N	f	2	2026-01-08 15:52:07.736+00
892	300	https://loremflickr.com/800/600/house?lock=3619541466742784	\N	t	0	2026-01-08 15:52:07.743+00
893	300	https://loremflickr.com/800/600/room?lock=8825799824113664	\N	f	1	2026-01-08 15:52:07.743+00
894	300	https://loremflickr.com/800/600/kitchen?lock=4462881324138496	\N	f	2	2026-01-08 15:52:07.743+00
895	301	https://loremflickr.com/800/600/house?lock=6197359237136384	\N	t	0	2026-01-08 15:52:07.748+00
896	301	https://loremflickr.com/800/600/room?lock=3819885333315584	\N	f	1	2026-01-08 15:52:07.748+00
897	301	https://loremflickr.com/800/600/kitchen?lock=5483111586463744	\N	f	2	2026-01-08 15:52:07.748+00
898	302	https://loremflickr.com/800/600/house?lock=8863544556650496	\N	t	0	2026-01-08 15:52:07.755+00
899	302	https://loremflickr.com/800/600/room?lock=6547610206732288	\N	f	1	2026-01-08 15:52:07.755+00
900	302	https://loremflickr.com/800/600/kitchen?lock=942060372754432	\N	f	2	2026-01-08 15:52:07.755+00
901	303	https://loremflickr.com/800/600/house?lock=4189862773129216	\N	t	0	2026-01-08 15:52:07.761+00
902	303	https://loremflickr.com/800/600/room?lock=3346179941203968	\N	f	1	2026-01-08 15:52:07.761+00
903	303	https://loremflickr.com/800/600/kitchen?lock=769444909416448	\N	f	2	2026-01-08 15:52:07.761+00
904	304	https://loremflickr.com/800/600/house?lock=3601010230558720	\N	t	0	2026-01-08 15:52:07.767+00
905	304	https://loremflickr.com/800/600/room?lock=497213746708480	\N	f	1	2026-01-08 15:52:07.767+00
906	304	https://loremflickr.com/800/600/kitchen?lock=2596021852962816	\N	f	2	2026-01-08 15:52:07.767+00
907	305	https://loremflickr.com/800/600/house?lock=8766694249988096	\N	t	0	2026-01-08 15:52:07.774+00
908	305	https://loremflickr.com/800/600/room?lock=2068217019236352	\N	f	1	2026-01-08 15:52:07.774+00
909	305	https://loremflickr.com/800/600/kitchen?lock=6929497207078912	\N	f	2	2026-01-08 15:52:07.774+00
910	306	https://loremflickr.com/800/600/house?lock=3290049607106560	\N	t	0	2026-01-08 15:52:07.78+00
911	306	https://loremflickr.com/800/600/room?lock=3856555957026816	\N	f	1	2026-01-08 15:52:07.78+00
912	306	https://loremflickr.com/800/600/kitchen?lock=2894719768068096	\N	f	2	2026-01-08 15:52:07.78+00
913	307	https://loremflickr.com/800/600/house?lock=6598279596867584	\N	t	0	2026-01-08 15:52:07.786+00
914	307	https://loremflickr.com/800/600/room?lock=6591089142136832	\N	f	1	2026-01-08 15:52:07.786+00
915	307	https://loremflickr.com/800/600/kitchen?lock=7706952624766976	\N	f	2	2026-01-08 15:52:07.786+00
916	308	https://loremflickr.com/800/600/house?lock=1159515653275648	\N	t	0	2026-01-08 15:52:07.793+00
917	308	https://loremflickr.com/800/600/room?lock=8984724481507328	\N	f	1	2026-01-08 15:52:07.793+00
918	308	https://loremflickr.com/800/600/kitchen?lock=6044564485832704	\N	f	2	2026-01-08 15:52:07.793+00
919	309	https://loremflickr.com/800/600/house?lock=4566128005218304	\N	t	0	2026-01-08 15:52:07.799+00
920	309	https://loremflickr.com/800/600/room?lock=8481026682650624	\N	f	1	2026-01-08 15:52:07.799+00
921	309	https://loremflickr.com/800/600/kitchen?lock=1473173033844736	\N	f	2	2026-01-08 15:52:07.799+00
922	310	https://loremflickr.com/800/600/house?lock=5553119020711936	\N	t	0	2026-01-08 15:52:07.806+00
923	310	https://loremflickr.com/800/600/room?lock=5922273405960192	\N	f	1	2026-01-08 15:52:07.806+00
924	310	https://loremflickr.com/800/600/kitchen?lock=3273698538684416	\N	f	2	2026-01-08 15:52:07.806+00
925	311	https://loremflickr.com/800/600/house?lock=3049787041513472	\N	t	0	2026-01-08 15:52:07.812+00
926	311	https://loremflickr.com/800/600/room?lock=975568340254720	\N	f	1	2026-01-08 15:52:07.812+00
927	311	https://loremflickr.com/800/600/kitchen?lock=7842823355236352	\N	f	2	2026-01-08 15:52:07.812+00
928	312	https://loremflickr.com/800/600/house?lock=3798554277576704	\N	t	0	2026-01-08 15:52:07.818+00
929	312	https://loremflickr.com/800/600/room?lock=7431169264058368	\N	f	1	2026-01-08 15:52:07.818+00
930	312	https://loremflickr.com/800/600/kitchen?lock=6138753806499840	\N	f	2	2026-01-08 15:52:07.818+00
931	313	https://loremflickr.com/800/600/house?lock=2595092898512896	\N	t	0	2026-01-08 15:52:07.824+00
932	313	https://loremflickr.com/800/600/room?lock=8121929854615552	\N	f	1	2026-01-08 15:52:07.824+00
933	313	https://loremflickr.com/800/600/kitchen?lock=6914262633021440	\N	f	2	2026-01-08 15:52:07.824+00
934	314	https://loremflickr.com/800/600/house?lock=3520460423692288	\N	t	0	2026-01-08 15:52:07.831+00
935	314	https://loremflickr.com/800/600/room?lock=8413806139015168	\N	f	1	2026-01-08 15:52:07.831+00
936	314	https://loremflickr.com/800/600/kitchen?lock=3075076308074496	\N	f	2	2026-01-08 15:52:07.831+00
937	315	https://loremflickr.com/800/600/house?lock=1772413398286336	\N	t	0	2026-01-08 15:52:07.837+00
938	315	https://loremflickr.com/800/600/room?lock=4741360877830144	\N	f	1	2026-01-08 15:52:07.837+00
939	315	https://loremflickr.com/800/600/kitchen?lock=1569111190536192	\N	f	2	2026-01-08 15:52:07.837+00
940	316	https://loremflickr.com/800/600/house?lock=6323290255654912	\N	t	0	2026-01-08 15:52:07.843+00
941	316	https://loremflickr.com/800/600/room?lock=8552269624639488	\N	f	1	2026-01-08 15:52:07.843+00
942	316	https://loremflickr.com/800/600/kitchen?lock=8130024779546624	\N	f	2	2026-01-08 15:52:07.843+00
943	317	https://loremflickr.com/800/600/house?lock=975895791665152	\N	t	0	2026-01-08 15:52:07.85+00
944	317	https://loremflickr.com/800/600/room?lock=9302200811520	\N	f	1	2026-01-08 15:52:07.85+00
945	317	https://loremflickr.com/800/600/kitchen?lock=5231456513163264	\N	f	2	2026-01-08 15:52:07.85+00
946	318	https://loremflickr.com/800/600/house?lock=257191309213696	\N	t	0	2026-01-08 15:52:07.857+00
947	318	https://loremflickr.com/800/600/room?lock=4635056601563136	\N	f	1	2026-01-08 15:52:07.857+00
948	318	https://loremflickr.com/800/600/kitchen?lock=6730267372814336	\N	f	2	2026-01-08 15:52:07.857+00
949	319	https://loremflickr.com/800/600/house?lock=721855371542528	\N	t	0	2026-01-08 15:52:07.863+00
950	319	https://loremflickr.com/800/600/room?lock=2549604381884416	\N	f	1	2026-01-08 15:52:07.863+00
951	319	https://loremflickr.com/800/600/kitchen?lock=603605086240768	\N	f	2	2026-01-08 15:52:07.863+00
952	320	https://loremflickr.com/800/600/house?lock=4570661972344832	\N	t	0	2026-01-08 15:52:07.869+00
953	320	https://loremflickr.com/800/600/room?lock=3129190930972672	\N	f	1	2026-01-08 15:52:07.869+00
954	320	https://loremflickr.com/800/600/kitchen?lock=2883168086523904	\N	f	2	2026-01-08 15:52:07.869+00
955	321	https://loremflickr.com/800/600/house?lock=6254898572165120	\N	t	0	2026-01-08 15:52:07.876+00
956	321	https://loremflickr.com/800/600/room?lock=8120261907841024	\N	f	1	2026-01-08 15:52:07.876+00
957	321	https://loremflickr.com/800/600/kitchen?lock=504203401232384	\N	f	2	2026-01-08 15:52:07.876+00
958	322	https://loremflickr.com/800/600/house?lock=8781143618879488	\N	t	0	2026-01-08 15:52:07.882+00
959	322	https://loremflickr.com/800/600/room?lock=1697953668399104	\N	f	1	2026-01-08 15:52:07.882+00
960	322	https://loremflickr.com/800/600/kitchen?lock=6478846471700480	\N	f	2	2026-01-08 15:52:07.882+00
961	323	https://loremflickr.com/800/600/house?lock=681954997436416	\N	t	0	2026-01-08 15:52:07.889+00
962	323	https://loremflickr.com/800/600/room?lock=8701902432763904	\N	f	1	2026-01-08 15:52:07.889+00
963	323	https://loremflickr.com/800/600/kitchen?lock=8834743118331904	\N	f	2	2026-01-08 15:52:07.889+00
964	324	https://loremflickr.com/800/600/house?lock=1468755309756416	\N	t	0	2026-01-08 15:52:07.895+00
965	324	https://loremflickr.com/800/600/room?lock=1475392544178176	\N	f	1	2026-01-08 15:52:07.895+00
966	324	https://loremflickr.com/800/600/kitchen?lock=5958460411740160	\N	f	2	2026-01-08 15:52:07.895+00
967	325	https://loremflickr.com/800/600/house?lock=168401464983552	\N	t	0	2026-01-08 15:52:07.901+00
968	325	https://loremflickr.com/800/600/room?lock=2981315720773632	\N	f	1	2026-01-08 15:52:07.901+00
969	325	https://loremflickr.com/800/600/kitchen?lock=5556787625328640	\N	f	2	2026-01-08 15:52:07.901+00
970	326	https://loremflickr.com/800/600/house?lock=2105651469746176	\N	t	0	2026-01-08 15:52:07.908+00
971	326	https://loremflickr.com/800/600/room?lock=2583076565680128	\N	f	1	2026-01-08 15:52:07.908+00
972	326	https://loremflickr.com/800/600/kitchen?lock=8575206916358144	\N	f	2	2026-01-08 15:52:07.908+00
973	327	https://loremflickr.com/800/600/house?lock=5448696151932928	\N	t	0	2026-01-08 15:52:07.914+00
974	327	https://loremflickr.com/800/600/room?lock=3863773072850944	\N	f	1	2026-01-08 15:52:07.914+00
975	327	https://loremflickr.com/800/600/kitchen?lock=6116288678068224	\N	f	2	2026-01-08 15:52:07.914+00
976	328	https://loremflickr.com/800/600/house?lock=7723966183505920	\N	t	0	2026-01-08 15:52:07.92+00
977	328	https://loremflickr.com/800/600/room?lock=4840641420853248	\N	f	1	2026-01-08 15:52:07.92+00
978	328	https://loremflickr.com/800/600/kitchen?lock=903351403282432	\N	f	2	2026-01-08 15:52:07.92+00
979	329	https://loremflickr.com/800/600/house?lock=346260359872512	\N	t	0	2026-01-08 15:52:07.927+00
980	329	https://loremflickr.com/800/600/room?lock=5448828993929216	\N	f	1	2026-01-08 15:52:07.927+00
981	329	https://loremflickr.com/800/600/kitchen?lock=393155839000576	\N	f	2	2026-01-08 15:52:07.927+00
982	330	https://loremflickr.com/800/600/house?lock=1955901573431296	\N	t	0	2026-01-08 15:52:07.935+00
983	330	https://loremflickr.com/800/600/room?lock=4185477655560192	\N	f	1	2026-01-08 15:52:07.935+00
984	330	https://loremflickr.com/800/600/kitchen?lock=4121509215862784	\N	f	2	2026-01-08 15:52:07.935+00
985	331	https://loremflickr.com/800/600/house?lock=6656675696082944	\N	t	0	2026-01-08 15:52:07.942+00
986	331	https://loremflickr.com/800/600/room?lock=5285790271668224	\N	f	1	2026-01-08 15:52:07.942+00
987	331	https://loremflickr.com/800/600/kitchen?lock=2106554440482816	\N	f	2	2026-01-08 15:52:07.942+00
988	332	https://loremflickr.com/800/600/house?lock=2461870214610944	\N	t	0	2026-01-08 15:52:07.948+00
989	332	https://loremflickr.com/800/600/room?lock=7788582416678912	\N	f	1	2026-01-08 15:52:07.948+00
990	332	https://loremflickr.com/800/600/kitchen?lock=7092422194495488	\N	f	2	2026-01-08 15:52:07.948+00
991	333	https://loremflickr.com/800/600/house?lock=205624019255296	\N	t	0	2026-01-08 15:52:07.953+00
992	333	https://loremflickr.com/800/600/room?lock=8955275448942592	\N	f	1	2026-01-08 15:52:07.953+00
993	333	https://loremflickr.com/800/600/kitchen?lock=4793207739121664	\N	f	2	2026-01-08 15:52:07.953+00
994	334	https://loremflickr.com/800/600/house?lock=8759125127200768	\N	t	0	2026-01-08 15:52:07.96+00
995	334	https://loremflickr.com/800/600/room?lock=6315135576571904	\N	f	1	2026-01-08 15:52:07.96+00
996	334	https://loremflickr.com/800/600/kitchen?lock=8785067616763904	\N	f	2	2026-01-08 15:52:07.96+00
997	335	https://loremflickr.com/800/600/house?lock=2919807330549760	\N	t	0	2026-01-08 15:52:07.966+00
998	335	https://loremflickr.com/800/600/room?lock=5071001010307072	\N	f	1	2026-01-08 15:52:07.966+00
999	335	https://loremflickr.com/800/600/kitchen?lock=4975615677562880	\N	f	2	2026-01-08 15:52:07.966+00
1000	336	https://loremflickr.com/800/600/house?lock=6592761698451456	\N	t	0	2026-01-08 15:52:07.974+00
1001	336	https://loremflickr.com/800/600/room?lock=357245414014976	\N	f	1	2026-01-08 15:52:07.974+00
1002	336	https://loremflickr.com/800/600/kitchen?lock=4991731095306240	\N	f	2	2026-01-08 15:52:07.974+00
1003	337	https://loremflickr.com/800/600/house?lock=2224318624825344	\N	t	0	2026-01-08 15:52:07.982+00
1004	337	https://loremflickr.com/800/600/room?lock=8445215012552704	\N	f	1	2026-01-08 15:52:07.982+00
1005	337	https://loremflickr.com/800/600/kitchen?lock=3055994410106880	\N	f	2	2026-01-08 15:52:07.982+00
1006	338	https://loremflickr.com/800/600/house?lock=5524940170199040	\N	t	0	2026-01-08 15:52:07.99+00
1007	338	https://loremflickr.com/800/600/room?lock=7159557216272384	\N	f	1	2026-01-08 15:52:07.99+00
1008	338	https://loremflickr.com/800/600/kitchen?lock=8891112974450688	\N	f	2	2026-01-08 15:52:07.99+00
1009	339	https://loremflickr.com/800/600/house?lock=7527591997079552	\N	t	0	2026-01-08 15:52:07.998+00
1010	339	https://loremflickr.com/800/600/room?lock=4683353238274048	\N	f	1	2026-01-08 15:52:07.998+00
1011	339	https://loremflickr.com/800/600/kitchen?lock=1867694471118848	\N	f	2	2026-01-08 15:52:07.998+00
1012	340	https://loremflickr.com/800/600/house?lock=7482248800501760	\N	t	0	2026-01-08 15:52:08.006+00
1013	340	https://loremflickr.com/800/600/room?lock=5855166112727040	\N	f	1	2026-01-08 15:52:08.006+00
1014	340	https://loremflickr.com/800/600/kitchen?lock=3140592932487168	\N	f	2	2026-01-08 15:52:08.006+00
1015	341	https://loremflickr.com/800/600/house?lock=610241012039680	\N	t	0	2026-01-08 15:52:08.013+00
1016	341	https://loremflickr.com/800/600/room?lock=1571408683466752	\N	f	1	2026-01-08 15:52:08.013+00
1017	341	https://loremflickr.com/800/600/kitchen?lock=1272767630540800	\N	f	2	2026-01-08 15:52:08.013+00
1018	342	https://loremflickr.com/800/600/house?lock=501976624267264	\N	t	0	2026-01-08 15:52:08.021+00
1019	342	https://loremflickr.com/800/600/room?lock=1170894189756416	\N	f	1	2026-01-08 15:52:08.021+00
1020	342	https://loremflickr.com/800/600/kitchen?lock=2383559086047232	\N	f	2	2026-01-08 15:52:08.021+00
1021	343	https://loremflickr.com/800/600/house?lock=1850243570204672	\N	t	0	2026-01-08 15:52:08.027+00
1022	343	https://loremflickr.com/800/600/room?lock=2711173734596608	\N	f	1	2026-01-08 15:52:08.027+00
1023	343	https://loremflickr.com/800/600/kitchen?lock=5880018414600192	\N	f	2	2026-01-08 15:52:08.027+00
1024	344	https://loremflickr.com/800/600/house?lock=4156194641936384	\N	t	0	2026-01-08 15:52:08.034+00
1025	344	https://loremflickr.com/800/600/room?lock=3348209449566208	\N	f	1	2026-01-08 15:52:08.034+00
1026	344	https://loremflickr.com/800/600/kitchen?lock=1205499500429312	\N	f	2	2026-01-08 15:52:08.034+00
1027	345	https://loremflickr.com/800/600/house?lock=7576979370934272	\N	t	0	2026-01-08 15:52:08.04+00
1028	345	https://loremflickr.com/800/600/room?lock=911446089138176	\N	f	1	2026-01-08 15:52:08.04+00
1029	345	https://loremflickr.com/800/600/kitchen?lock=793961209790464	\N	f	2	2026-01-08 15:52:08.04+00
1030	346	https://loremflickr.com/800/600/house?lock=4618323518029824	\N	t	0	2026-01-08 15:52:08.047+00
1031	346	https://loremflickr.com/800/600/room?lock=3949444152164352	\N	f	1	2026-01-08 15:52:08.047+00
1032	346	https://loremflickr.com/800/600/kitchen?lock=3789911406673920	\N	f	2	2026-01-08 15:52:08.047+00
1033	347	https://loremflickr.com/800/600/house?lock=8357198144995328	\N	t	0	2026-01-08 15:52:08.054+00
1034	347	https://loremflickr.com/800/600/room?lock=331545172770816	\N	f	1	2026-01-08 15:52:08.054+00
1035	347	https://loremflickr.com/800/600/kitchen?lock=2470430745034752	\N	f	2	2026-01-08 15:52:08.054+00
1036	348	https://loremflickr.com/800/600/house?lock=1627720651898880	\N	t	0	2026-01-08 15:52:08.061+00
1037	348	https://loremflickr.com/800/600/room?lock=4821238289530880	\N	f	1	2026-01-08 15:52:08.061+00
1038	348	https://loremflickr.com/800/600/kitchen?lock=8748440873861120	\N	f	2	2026-01-08 15:52:08.061+00
1039	349	https://loremflickr.com/800/600/house?lock=1309942967435264	\N	t	0	2026-01-08 15:52:08.068+00
1040	349	https://loremflickr.com/800/600/room?lock=7380854175170560	\N	f	1	2026-01-08 15:52:08.068+00
1041	349	https://loremflickr.com/800/600/kitchen?lock=3540486549667840	\N	f	2	2026-01-08 15:52:08.068+00
1042	350	https://loremflickr.com/800/600/house?lock=3779537485692928	\N	t	0	2026-01-08 15:52:08.075+00
1043	350	https://loremflickr.com/800/600/room?lock=2837122012676096	\N	f	1	2026-01-08 15:52:08.075+00
1044	350	https://loremflickr.com/800/600/kitchen?lock=5556175798009856	\N	f	2	2026-01-08 15:52:08.075+00
1045	351	https://loremflickr.com/800/600/house?lock=8237742756462592	\N	t	0	2026-01-08 15:52:08.084+00
1046	351	https://loremflickr.com/800/600/room?lock=4006379851350016	\N	f	1	2026-01-08 15:52:08.084+00
1047	351	https://loremflickr.com/800/600/kitchen?lock=8630101891612672	\N	f	2	2026-01-08 15:52:08.084+00
1048	352	https://loremflickr.com/800/600/house?lock=2750539223793664	\N	t	0	2026-01-08 15:52:08.09+00
1049	352	https://loremflickr.com/800/600/room?lock=7185150846697472	\N	f	1	2026-01-08 15:52:08.09+00
1050	352	https://loremflickr.com/800/600/kitchen?lock=7075635157532672	\N	f	2	2026-01-08 15:52:08.09+00
1051	353	https://loremflickr.com/800/600/house?lock=1238175022317568	\N	t	0	2026-01-08 15:52:08.097+00
1052	353	https://loremflickr.com/800/600/room?lock=168447591841792	\N	f	1	2026-01-08 15:52:08.097+00
1053	353	https://loremflickr.com/800/600/kitchen?lock=300632890146816	\N	f	2	2026-01-08 15:52:08.097+00
1054	354	https://loremflickr.com/800/600/house?lock=3131352436178944	\N	t	0	2026-01-08 15:52:08.105+00
1055	354	https://loremflickr.com/800/600/room?lock=1570594833301504	\N	f	1	2026-01-08 15:52:08.105+00
1056	354	https://loremflickr.com/800/600/kitchen?lock=770163955728384	\N	f	2	2026-01-08 15:52:08.105+00
1057	355	https://loremflickr.com/800/600/house?lock=3999005354754048	\N	t	0	2026-01-08 15:52:08.112+00
1058	355	https://loremflickr.com/800/600/room?lock=8792831925682176	\N	f	1	2026-01-08 15:52:08.112+00
1059	355	https://loremflickr.com/800/600/kitchen?lock=3825784781275136	\N	f	2	2026-01-08 15:52:08.112+00
1060	356	https://loremflickr.com/800/600/house?lock=6515339869290496	\N	t	0	2026-01-08 15:52:08.118+00
1061	356	https://loremflickr.com/800/600/room?lock=2812328428961792	\N	f	1	2026-01-08 15:52:08.118+00
1062	356	https://loremflickr.com/800/600/kitchen?lock=2500560695590912	\N	f	2	2026-01-08 15:52:08.118+00
1063	357	https://loremflickr.com/800/600/house?lock=5141912298192896	\N	t	0	2026-01-08 15:52:08.125+00
1064	357	https://loremflickr.com/800/600/room?lock=5241184637157376	\N	f	1	2026-01-08 15:52:08.125+00
1065	357	https://loremflickr.com/800/600/kitchen?lock=6183268858724352	\N	f	2	2026-01-08 15:52:08.125+00
1066	358	https://loremflickr.com/800/600/house?lock=787983863119872	\N	t	0	2026-01-08 15:52:08.131+00
1067	358	https://loremflickr.com/800/600/room?lock=3498085781078016	\N	f	1	2026-01-08 15:52:08.131+00
1068	358	https://loremflickr.com/800/600/kitchen?lock=1541443766190080	\N	f	2	2026-01-08 15:52:08.131+00
1069	359	https://loremflickr.com/800/600/house?lock=6966421303066624	\N	t	0	2026-01-08 15:52:08.139+00
1070	359	https://loremflickr.com/800/600/room?lock=8676956782460928	\N	f	1	2026-01-08 15:52:08.139+00
1071	359	https://loremflickr.com/800/600/kitchen?lock=4782628681023488	\N	f	2	2026-01-08 15:52:08.139+00
1072	360	https://loremflickr.com/800/600/house?lock=6931329201471488	\N	t	0	2026-01-08 15:52:08.146+00
1073	360	https://loremflickr.com/800/600/room?lock=4361356742492160	\N	f	1	2026-01-08 15:52:08.146+00
1074	360	https://loremflickr.com/800/600/kitchen?lock=7453402791411712	\N	f	2	2026-01-08 15:52:08.146+00
1075	361	https://loremflickr.com/800/600/house?lock=8053752286150656	\N	t	0	2026-01-08 15:52:08.153+00
1076	361	https://loremflickr.com/800/600/room?lock=6275447413276672	\N	f	1	2026-01-08 15:52:08.153+00
1077	361	https://loremflickr.com/800/600/kitchen?lock=233310410244096	\N	f	2	2026-01-08 15:52:08.153+00
1078	362	https://loremflickr.com/800/600/house?lock=4139676124315648	\N	t	0	2026-01-08 15:52:08.161+00
1079	362	https://loremflickr.com/800/600/room?lock=456640480411648	\N	f	1	2026-01-08 15:52:08.161+00
1080	362	https://loremflickr.com/800/600/kitchen?lock=2565425095245824	\N	f	2	2026-01-08 15:52:08.161+00
1081	363	https://loremflickr.com/800/600/house?lock=8011092387168256	\N	t	0	2026-01-08 15:52:08.171+00
1082	363	https://loremflickr.com/800/600/room?lock=3323421188423680	\N	f	1	2026-01-08 15:52:08.171+00
1083	363	https://loremflickr.com/800/600/kitchen?lock=6148393913024512	\N	f	2	2026-01-08 15:52:08.171+00
1084	364	https://loremflickr.com/800/600/house?lock=1428949055832064	\N	t	0	2026-01-08 15:52:08.183+00
1085	364	https://loremflickr.com/800/600/room?lock=102818228731904	\N	f	1	2026-01-08 15:52:08.183+00
1086	364	https://loremflickr.com/800/600/kitchen?lock=5926310647955456	\N	f	2	2026-01-08 15:52:08.183+00
1087	365	https://loremflickr.com/800/600/house?lock=8771203617521664	\N	t	0	2026-01-08 15:52:08.194+00
1088	365	https://loremflickr.com/800/600/room?lock=4595491843080192	\N	f	1	2026-01-08 15:52:08.194+00
1089	365	https://loremflickr.com/800/600/kitchen?lock=7764802453635072	\N	f	2	2026-01-08 15:52:08.194+00
1090	366	https://loremflickr.com/800/600/house?lock=8500101813108736	\N	t	0	2026-01-08 15:52:08.206+00
1091	366	https://loremflickr.com/800/600/room?lock=2405529825574912	\N	f	1	2026-01-08 15:52:08.206+00
1092	366	https://loremflickr.com/800/600/kitchen?lock=7726046927388672	\N	f	2	2026-01-08 15:52:08.206+00
1093	367	https://loremflickr.com/800/600/house?lock=4801852621193216	\N	t	0	2026-01-08 15:52:08.217+00
1094	367	https://loremflickr.com/800/600/room?lock=8612252145942528	\N	f	1	2026-01-08 15:52:08.217+00
1095	367	https://loremflickr.com/800/600/kitchen?lock=8898480361701376	\N	f	2	2026-01-08 15:52:08.217+00
1096	368	https://loremflickr.com/800/600/house?lock=4088676929765376	\N	t	0	2026-01-08 15:52:08.225+00
1097	368	https://loremflickr.com/800/600/room?lock=6858264369168384	\N	f	1	2026-01-08 15:52:08.225+00
1098	368	https://loremflickr.com/800/600/kitchen?lock=155382886432768	\N	f	2	2026-01-08 15:52:08.225+00
1099	369	https://loremflickr.com/800/600/house?lock=2787302491291648	\N	t	0	2026-01-08 15:52:08.238+00
1100	369	https://loremflickr.com/800/600/room?lock=3704510063050752	\N	f	1	2026-01-08 15:52:08.238+00
1101	369	https://loremflickr.com/800/600/kitchen?lock=7353119486771200	\N	f	2	2026-01-08 15:52:08.238+00
1102	370	https://loremflickr.com/800/600/house?lock=4672002398879744	\N	t	0	2026-01-08 15:52:08.246+00
1103	370	https://loremflickr.com/800/600/room?lock=4608942520926208	\N	f	1	2026-01-08 15:52:08.246+00
1104	370	https://loremflickr.com/800/600/kitchen?lock=837774693367808	\N	f	2	2026-01-08 15:52:08.246+00
1105	371	https://loremflickr.com/800/600/house?lock=4851325158293504	\N	t	0	2026-01-08 15:52:08.255+00
1106	371	https://loremflickr.com/800/600/room?lock=3656271093825536	\N	f	1	2026-01-08 15:52:08.255+00
1107	371	https://loremflickr.com/800/600/kitchen?lock=354857099722752	\N	f	2	2026-01-08 15:52:08.255+00
1108	372	https://loremflickr.com/800/600/house?lock=4610767928164352	\N	t	0	2026-01-08 15:52:08.263+00
1109	372	https://loremflickr.com/800/600/room?lock=4291298177581056	\N	f	1	2026-01-08 15:52:08.263+00
1110	372	https://loremflickr.com/800/600/kitchen?lock=3830348588777472	\N	f	2	2026-01-08 15:52:08.263+00
1111	373	https://loremflickr.com/800/600/house?lock=812827459715072	\N	t	0	2026-01-08 15:52:08.272+00
1112	373	https://loremflickr.com/800/600/room?lock=626825764012032	\N	f	1	2026-01-08 15:52:08.272+00
1113	373	https://loremflickr.com/800/600/kitchen?lock=8361069575667712	\N	f	2	2026-01-08 15:52:08.272+00
1114	374	https://loremflickr.com/800/600/house?lock=3294220093751296	\N	t	0	2026-01-08 15:52:08.279+00
1115	374	https://loremflickr.com/800/600/room?lock=7038265127337984	\N	f	1	2026-01-08 15:52:08.279+00
1116	374	https://loremflickr.com/800/600/kitchen?lock=1877558983393280	\N	f	2	2026-01-08 15:52:08.279+00
1117	375	https://loremflickr.com/800/600/house?lock=555750097158144	\N	t	0	2026-01-08 15:52:08.287+00
1118	375	https://loremflickr.com/800/600/room?lock=2337815134208000	\N	f	1	2026-01-08 15:52:08.287+00
1119	375	https://loremflickr.com/800/600/kitchen?lock=2067740823126016	\N	f	2	2026-01-08 15:52:08.287+00
1120	376	https://loremflickr.com/800/600/house?lock=4625492692959232	\N	t	0	2026-01-08 15:52:08.294+00
1121	376	https://loremflickr.com/800/600/room?lock=435865459359744	\N	f	1	2026-01-08 15:52:08.294+00
1122	376	https://loremflickr.com/800/600/kitchen?lock=1042524242182144	\N	f	2	2026-01-08 15:52:08.294+00
1123	377	https://loremflickr.com/800/600/house?lock=3947569577197568	\N	t	0	2026-01-08 15:52:08.301+00
1124	377	https://loremflickr.com/800/600/room?lock=5855464839446528	\N	f	1	2026-01-08 15:52:08.301+00
1125	377	https://loremflickr.com/800/600/kitchen?lock=4657949997793280	\N	f	2	2026-01-08 15:52:08.301+00
1126	378	https://loremflickr.com/800/600/house?lock=2288235933859840	\N	t	0	2026-01-08 15:52:08.309+00
1127	378	https://loremflickr.com/800/600/room?lock=788231417233408	\N	f	1	2026-01-08 15:52:08.309+00
1128	378	https://loremflickr.com/800/600/kitchen?lock=2871160930828288	\N	f	2	2026-01-08 15:52:08.309+00
1129	379	https://loremflickr.com/800/600/house?lock=5259543319674880	\N	t	0	2026-01-08 15:52:08.32+00
1130	379	https://loremflickr.com/800/600/room?lock=4693427203604480	\N	f	1	2026-01-08 15:52:08.32+00
1131	379	https://loremflickr.com/800/600/kitchen?lock=5647432283062272	\N	f	2	2026-01-08 15:52:08.32+00
1132	380	https://loremflickr.com/800/600/house?lock=3800882720276480	\N	t	0	2026-01-08 15:52:08.329+00
1133	380	https://loremflickr.com/800/600/room?lock=3750913476919296	\N	f	1	2026-01-08 15:52:08.329+00
1134	380	https://loremflickr.com/800/600/kitchen?lock=4369549637976064	\N	f	2	2026-01-08 15:52:08.329+00
1135	381	https://loremflickr.com/800/600/house?lock=2258912812204032	\N	t	0	2026-01-08 15:52:08.338+00
1136	381	https://loremflickr.com/800/600/room?lock=7839570519392256	\N	f	1	2026-01-08 15:52:08.338+00
1137	381	https://loremflickr.com/800/600/kitchen?lock=1595552940687360	\N	f	2	2026-01-08 15:52:08.338+00
1138	382	https://loremflickr.com/800/600/house?lock=8254715244576768	\N	t	0	2026-01-08 15:52:08.346+00
1139	382	https://loremflickr.com/800/600/room?lock=7378947348103168	\N	f	1	2026-01-08 15:52:08.346+00
1140	382	https://loremflickr.com/800/600/kitchen?lock=7883435796332544	\N	f	2	2026-01-08 15:52:08.346+00
1141	383	https://loremflickr.com/800/600/house?lock=701519521382400	\N	t	0	2026-01-08 15:52:08.354+00
1142	383	https://loremflickr.com/800/600/room?lock=5060637304553472	\N	f	1	2026-01-08 15:52:08.354+00
1143	383	https://loremflickr.com/800/600/kitchen?lock=236261734350848	\N	f	2	2026-01-08 15:52:08.354+00
1144	384	https://loremflickr.com/800/600/house?lock=2863524086808576	\N	t	0	2026-01-08 15:52:08.36+00
1145	384	https://loremflickr.com/800/600/room?lock=1702693152227328	\N	f	1	2026-01-08 15:52:08.36+00
1146	384	https://loremflickr.com/800/600/kitchen?lock=6453156122722304	\N	f	2	2026-01-08 15:52:08.36+00
1147	385	https://loremflickr.com/800/600/house?lock=6122659393830912	\N	t	0	2026-01-08 15:52:08.371+00
1148	385	https://loremflickr.com/800/600/room?lock=5034769247109120	\N	f	1	2026-01-08 15:52:08.371+00
1149	385	https://loremflickr.com/800/600/kitchen?lock=2605157925781504	\N	f	2	2026-01-08 15:52:08.371+00
1150	386	https://loremflickr.com/800/600/house?lock=5927781745557504	\N	t	0	2026-01-08 15:52:08.378+00
1151	386	https://loremflickr.com/800/600/room?lock=4321752245075968	\N	f	1	2026-01-08 15:52:08.378+00
1152	386	https://loremflickr.com/800/600/kitchen?lock=6297123796549632	\N	f	2	2026-01-08 15:52:08.378+00
1153	387	https://loremflickr.com/800/600/house?lock=7595788628656128	\N	t	0	2026-01-08 15:52:08.384+00
1154	387	https://loremflickr.com/800/600/room?lock=6502330383990784	\N	f	1	2026-01-08 15:52:08.384+00
1155	387	https://loremflickr.com/800/600/kitchen?lock=7334939682930688	\N	f	2	2026-01-08 15:52:08.384+00
1156	388	https://loremflickr.com/800/600/house?lock=3877461154594816	\N	t	0	2026-01-08 15:52:08.39+00
1157	388	https://loremflickr.com/800/600/room?lock=8146647468998656	\N	f	1	2026-01-08 15:52:08.39+00
1158	388	https://loremflickr.com/800/600/kitchen?lock=1436230237552640	\N	f	2	2026-01-08 15:52:08.39+00
1159	389	https://loremflickr.com/800/600/house?lock=5705134529052672	\N	t	0	2026-01-08 15:52:08.396+00
1160	389	https://loremflickr.com/800/600/room?lock=7262437908676608	\N	f	1	2026-01-08 15:52:08.396+00
1161	389	https://loremflickr.com/800/600/kitchen?lock=7497930833395712	\N	f	2	2026-01-08 15:52:08.396+00
1162	390	https://loremflickr.com/800/600/house?lock=6891109187846144	\N	t	0	2026-01-08 15:52:08.402+00
1163	390	https://loremflickr.com/800/600/room?lock=2379985906040832	\N	f	1	2026-01-08 15:52:08.402+00
1164	390	https://loremflickr.com/800/600/kitchen?lock=8714071754932224	\N	f	2	2026-01-08 15:52:08.402+00
1165	391	https://loremflickr.com/800/600/house?lock=7697234611142656	\N	t	0	2026-01-08 15:52:08.407+00
1166	391	https://loremflickr.com/800/600/room?lock=1534201803309056	\N	f	1	2026-01-08 15:52:08.407+00
1167	391	https://loremflickr.com/800/600/kitchen?lock=78126499495936	\N	f	2	2026-01-08 15:52:08.407+00
1168	392	https://loremflickr.com/800/600/house?lock=7253822778900480	\N	t	0	2026-01-08 15:52:08.412+00
1169	392	https://loremflickr.com/800/600/room?lock=3863446162505728	\N	f	1	2026-01-08 15:52:08.412+00
1170	392	https://loremflickr.com/800/600/kitchen?lock=3555530851221504	\N	f	2	2026-01-08 15:52:08.412+00
1171	393	https://loremflickr.com/800/600/house?lock=7877400402591744	\N	t	0	2026-01-08 15:52:08.418+00
1172	393	https://loremflickr.com/800/600/room?lock=811146927931392	\N	f	1	2026-01-08 15:52:08.418+00
1173	393	https://loremflickr.com/800/600/kitchen?lock=676967766556672	\N	f	2	2026-01-08 15:52:08.418+00
1174	394	https://loremflickr.com/800/600/house?lock=5802480417898496	\N	t	0	2026-01-08 15:52:08.424+00
1175	394	https://loremflickr.com/800/600/room?lock=6401626055114752	\N	f	1	2026-01-08 15:52:08.424+00
1176	394	https://loremflickr.com/800/600/kitchen?lock=3641628870836224	\N	f	2	2026-01-08 15:52:08.424+00
1177	395	https://loremflickr.com/800/600/house?lock=1920915289931776	\N	t	0	2026-01-08 15:52:08.43+00
1178	395	https://loremflickr.com/800/600/room?lock=4508432786784256	\N	f	1	2026-01-08 15:52:08.43+00
1179	395	https://loremflickr.com/800/600/kitchen?lock=882794760765440	\N	f	2	2026-01-08 15:52:08.43+00
1180	396	https://loremflickr.com/800/600/house?lock=6950975916998656	\N	t	0	2026-01-08 15:52:08.437+00
1181	396	https://loremflickr.com/800/600/room?lock=1189741152174080	\N	f	1	2026-01-08 15:52:08.437+00
1182	396	https://loremflickr.com/800/600/kitchen?lock=4624188547530752	\N	f	2	2026-01-08 15:52:08.437+00
1183	397	https://loremflickr.com/800/600/house?lock=2714056414724096	\N	t	0	2026-01-08 15:52:08.442+00
1184	397	https://loremflickr.com/800/600/room?lock=1290316787220480	\N	f	1	2026-01-08 15:52:08.442+00
1185	397	https://loremflickr.com/800/600/kitchen?lock=1968860324429824	\N	f	2	2026-01-08 15:52:08.442+00
1186	398	https://loremflickr.com/800/600/house?lock=7865551846113280	\N	t	0	2026-01-08 15:52:08.448+00
1187	398	https://loremflickr.com/800/600/room?lock=4618125412663296	\N	f	1	2026-01-08 15:52:08.448+00
1188	398	https://loremflickr.com/800/600/kitchen?lock=329474189033472	\N	f	2	2026-01-08 15:52:08.448+00
1189	399	https://loremflickr.com/800/600/house?lock=3610529847312384	\N	t	0	2026-01-08 15:52:08.455+00
1190	399	https://loremflickr.com/800/600/room?lock=3046910975803392	\N	f	1	2026-01-08 15:52:08.455+00
1191	399	https://loremflickr.com/800/600/kitchen?lock=7006266037633024	\N	f	2	2026-01-08 15:52:08.455+00
1192	400	https://loremflickr.com/800/600/house?lock=2964896989839360	\N	t	0	2026-01-08 15:52:08.462+00
1193	400	https://loremflickr.com/800/600/room?lock=2008604615901184	\N	f	1	2026-01-08 15:52:08.462+00
1194	400	https://loremflickr.com/800/600/kitchen?lock=793615120990208	\N	f	2	2026-01-08 15:52:08.462+00
1195	401	https://loremflickr.com/800/600/house?lock=3546399369068544	\N	t	0	2026-01-08 15:52:08.47+00
1196	401	https://loremflickr.com/800/600/room?lock=577247662571520	\N	f	1	2026-01-08 15:52:08.47+00
1197	401	https://loremflickr.com/800/600/kitchen?lock=1200730912325632	\N	f	2	2026-01-08 15:52:08.47+00
1198	402	https://loremflickr.com/800/600/house?lock=6665395331137536	\N	t	0	2026-01-08 15:52:08.478+00
1199	402	https://loremflickr.com/800/600/room?lock=7625991537033216	\N	f	1	2026-01-08 15:52:08.478+00
1200	402	https://loremflickr.com/800/600/kitchen?lock=6909095927873536	\N	f	2	2026-01-08 15:52:08.478+00
1201	403	https://loremflickr.com/800/600/house?lock=1159504028762112	\N	t	0	2026-01-08 15:52:08.487+00
1202	403	https://loremflickr.com/800/600/room?lock=2581468224159744	\N	f	1	2026-01-08 15:52:08.487+00
1203	403	https://loremflickr.com/800/600/kitchen?lock=4292965119819776	\N	f	2	2026-01-08 15:52:08.487+00
1204	404	https://loremflickr.com/800/600/house?lock=7126849299677184	\N	t	0	2026-01-08 15:52:08.495+00
1205	404	https://loremflickr.com/800/600/room?lock=8743828852834304	\N	f	1	2026-01-08 15:52:08.495+00
1206	404	https://loremflickr.com/800/600/kitchen?lock=5586268547186688	\N	f	2	2026-01-08 15:52:08.495+00
1207	405	https://loremflickr.com/800/600/house?lock=6806539522277376	\N	t	0	2026-01-08 15:52:08.503+00
1208	405	https://loremflickr.com/800/600/room?lock=6021659683192832	\N	f	1	2026-01-08 15:52:08.503+00
1209	405	https://loremflickr.com/800/600/kitchen?lock=207643708751872	\N	f	2	2026-01-08 15:52:08.503+00
1210	406	https://loremflickr.com/800/600/house?lock=1742420052017152	\N	t	0	2026-01-08 15:52:08.509+00
1211	406	https://loremflickr.com/800/600/room?lock=672481952137216	\N	f	1	2026-01-08 15:52:08.509+00
1212	406	https://loremflickr.com/800/600/kitchen?lock=515312013279232	\N	f	2	2026-01-08 15:52:08.509+00
1213	407	https://loremflickr.com/800/600/house?lock=7467332735598592	\N	t	0	2026-01-08 15:52:08.518+00
1214	407	https://loremflickr.com/800/600/room?lock=3397435141390336	\N	f	1	2026-01-08 15:52:08.518+00
1215	407	https://loremflickr.com/800/600/kitchen?lock=4639544288739328	\N	f	2	2026-01-08 15:52:08.518+00
1216	408	https://loremflickr.com/800/600/house?lock=7545500762898432	\N	t	0	2026-01-08 15:52:08.525+00
1217	408	https://loremflickr.com/800/600/room?lock=3339853341130752	\N	f	1	2026-01-08 15:52:08.525+00
1218	408	https://loremflickr.com/800/600/kitchen?lock=4463142440534016	\N	f	2	2026-01-08 15:52:08.525+00
1219	409	https://loremflickr.com/800/600/house?lock=1839629714063360	\N	t	0	2026-01-08 15:52:08.532+00
1220	409	https://loremflickr.com/800/600/room?lock=1098733330628608	\N	f	1	2026-01-08 15:52:08.532+00
1221	409	https://loremflickr.com/800/600/kitchen?lock=928819628212224	\N	f	2	2026-01-08 15:52:08.532+00
1222	410	https://loremflickr.com/800/600/house?lock=4871967444303872	\N	t	0	2026-01-08 15:52:08.539+00
1223	410	https://loremflickr.com/800/600/room?lock=699700445446144	\N	f	1	2026-01-08 15:52:08.539+00
1224	410	https://loremflickr.com/800/600/kitchen?lock=607848702672896	\N	f	2	2026-01-08 15:52:08.539+00
1225	411	https://loremflickr.com/800/600/house?lock=8469522770034688	\N	t	0	2026-01-08 15:52:08.545+00
1226	411	https://loremflickr.com/800/600/room?lock=3885091524706304	\N	f	1	2026-01-08 15:52:08.545+00
1227	411	https://loremflickr.com/800/600/kitchen?lock=1814148470013952	\N	f	2	2026-01-08 15:52:08.545+00
1228	412	https://loremflickr.com/800/600/house?lock=3838742255108096	\N	t	0	2026-01-08 15:52:08.553+00
1229	412	https://loremflickr.com/800/600/room?lock=5546581495382016	\N	f	1	2026-01-08 15:52:08.553+00
1230	412	https://loremflickr.com/800/600/kitchen?lock=8009005311983616	\N	f	2	2026-01-08 15:52:08.553+00
1231	413	https://loremflickr.com/800/600/house?lock=6569104550920192	\N	t	0	2026-01-08 15:52:08.559+00
1232	413	https://loremflickr.com/800/600/room?lock=5711384331419648	\N	f	1	2026-01-08 15:52:08.559+00
1233	413	https://loremflickr.com/800/600/kitchen?lock=7227161391923200	\N	f	2	2026-01-08 15:52:08.559+00
1234	414	https://loremflickr.com/800/600/house?lock=6209273184911360	\N	t	0	2026-01-08 15:52:08.565+00
1235	414	https://loremflickr.com/800/600/room?lock=6431066009108480	\N	f	1	2026-01-08 15:52:08.565+00
1236	414	https://loremflickr.com/800/600/kitchen?lock=2356723067125760	\N	f	2	2026-01-08 15:52:08.565+00
1237	415	https://loremflickr.com/800/600/house?lock=1804478999166976	\N	t	0	2026-01-08 15:52:08.572+00
1238	415	https://loremflickr.com/800/600/room?lock=231001456377856	\N	f	1	2026-01-08 15:52:08.572+00
1239	415	https://loremflickr.com/800/600/kitchen?lock=1184865703690240	\N	f	2	2026-01-08 15:52:08.572+00
1240	416	https://loremflickr.com/800/600/house?lock=3272117177024512	\N	t	0	2026-01-08 15:52:08.579+00
1241	416	https://loremflickr.com/800/600/room?lock=5989062001295360	\N	f	1	2026-01-08 15:52:08.579+00
1242	416	https://loremflickr.com/800/600/kitchen?lock=1573651384107008	\N	f	2	2026-01-08 15:52:08.579+00
1243	417	https://loremflickr.com/800/600/house?lock=2350612448542720	\N	t	0	2026-01-08 15:52:08.585+00
1244	417	https://loremflickr.com/800/600/room?lock=5599867797766144	\N	f	1	2026-01-08 15:52:08.585+00
1245	417	https://loremflickr.com/800/600/kitchen?lock=440993526579200	\N	f	2	2026-01-08 15:52:08.585+00
1246	418	https://loremflickr.com/800/600/house?lock=5123719663976448	\N	t	0	2026-01-08 15:52:08.592+00
1247	418	https://loremflickr.com/800/600/room?lock=4008983515889664	\N	f	1	2026-01-08 15:52:08.592+00
1248	418	https://loremflickr.com/800/600/kitchen?lock=4324418369093632	\N	f	2	2026-01-08 15:52:08.592+00
1249	419	https://loremflickr.com/800/600/house?lock=2683196227452928	\N	t	0	2026-01-08 15:52:08.598+00
1250	419	https://loremflickr.com/800/600/room?lock=1461470036492288	\N	f	1	2026-01-08 15:52:08.598+00
1251	419	https://loremflickr.com/800/600/kitchen?lock=7633594285555712	\N	f	2	2026-01-08 15:52:08.598+00
1252	420	https://loremflickr.com/800/600/house?lock=1227089044832256	\N	t	0	2026-01-08 15:52:08.604+00
1253	420	https://loremflickr.com/800/600/room?lock=6232427554930688	\N	f	1	2026-01-08 15:52:08.604+00
1254	420	https://loremflickr.com/800/600/kitchen?lock=6966521263816704	\N	f	2	2026-01-08 15:52:08.604+00
1255	421	https://loremflickr.com/800/600/house?lock=1306522401374208	\N	t	0	2026-01-08 15:52:08.61+00
1256	421	https://loremflickr.com/800/600/room?lock=212434851725312	\N	f	1	2026-01-08 15:52:08.61+00
1257	421	https://loremflickr.com/800/600/kitchen?lock=2988425766502400	\N	f	2	2026-01-08 15:52:08.61+00
1258	422	https://loremflickr.com/800/600/house?lock=5852725034090496	\N	t	0	2026-01-08 15:52:08.616+00
1259	422	https://loremflickr.com/800/600/room?lock=4157764613963776	\N	f	1	2026-01-08 15:52:08.616+00
1260	422	https://loremflickr.com/800/600/kitchen?lock=4965781492203520	\N	f	2	2026-01-08 15:52:08.616+00
1261	423	https://loremflickr.com/800/600/house?lock=2288315657093120	\N	t	0	2026-01-08 15:52:08.624+00
1262	423	https://loremflickr.com/800/600/room?lock=732192336510976	\N	f	1	2026-01-08 15:52:08.624+00
1263	423	https://loremflickr.com/800/600/kitchen?lock=6903523511894016	\N	f	2	2026-01-08 15:52:08.624+00
1264	424	https://loremflickr.com/800/600/house?lock=1399193658720256	\N	t	0	2026-01-08 15:52:08.632+00
1265	424	https://loremflickr.com/800/600/room?lock=7000243453296640	\N	f	1	2026-01-08 15:52:08.632+00
1266	424	https://loremflickr.com/800/600/kitchen?lock=4509598721507328	\N	f	2	2026-01-08 15:52:08.632+00
1267	425	https://loremflickr.com/800/600/house?lock=4226321859215360	\N	t	0	2026-01-08 15:52:08.639+00
1268	425	https://loremflickr.com/800/600/room?lock=8749496643092480	\N	f	1	2026-01-08 15:52:08.639+00
1269	425	https://loremflickr.com/800/600/kitchen?lock=3125598652203008	\N	f	2	2026-01-08 15:52:08.639+00
1270	426	https://loremflickr.com/800/600/house?lock=3469607975256064	\N	t	0	2026-01-08 15:52:08.645+00
1271	426	https://loremflickr.com/800/600/room?lock=456420950540288	\N	f	1	2026-01-08 15:52:08.645+00
1272	426	https://loremflickr.com/800/600/kitchen?lock=116133046779904	\N	f	2	2026-01-08 15:52:08.645+00
1273	427	https://loremflickr.com/800/600/house?lock=8020356080074752	\N	t	0	2026-01-08 15:52:08.652+00
1274	427	https://loremflickr.com/800/600/room?lock=4805783321575424	\N	f	1	2026-01-08 15:52:08.652+00
1275	427	https://loremflickr.com/800/600/kitchen?lock=4541979325104128	\N	f	2	2026-01-08 15:52:08.652+00
1276	428	https://loremflickr.com/800/600/house?lock=840666802290688	\N	t	0	2026-01-08 15:52:08.658+00
1277	428	https://loremflickr.com/800/600/room?lock=2867718325796864	\N	f	1	2026-01-08 15:52:08.658+00
1278	428	https://loremflickr.com/800/600/kitchen?lock=5826545522311168	\N	f	2	2026-01-08 15:52:08.658+00
1279	429	https://loremflickr.com/800/600/house?lock=2622135065378816	\N	t	0	2026-01-08 15:52:08.664+00
1280	429	https://loremflickr.com/800/600/room?lock=425782233006080	\N	f	1	2026-01-08 15:52:08.664+00
1281	429	https://loremflickr.com/800/600/kitchen?lock=6436630401384448	\N	f	2	2026-01-08 15:52:08.664+00
1282	430	https://loremflickr.com/800/600/house?lock=1149206381199360	\N	t	0	2026-01-08 15:52:08.671+00
1283	430	https://loremflickr.com/800/600/room?lock=5855349349285888	\N	f	1	2026-01-08 15:52:08.671+00
1284	430	https://loremflickr.com/800/600/kitchen?lock=1132976228270080	\N	f	2	2026-01-08 15:52:08.671+00
1285	431	https://loremflickr.com/800/600/house?lock=5265447836450816	\N	t	0	2026-01-08 15:52:08.678+00
1286	431	https://loremflickr.com/800/600/room?lock=4133961278160896	\N	f	1	2026-01-08 15:52:08.678+00
1287	431	https://loremflickr.com/800/600/kitchen?lock=8786536388624384	\N	f	2	2026-01-08 15:52:08.678+00
1288	432	https://loremflickr.com/800/600/house?lock=1456729271304192	\N	t	0	2026-01-08 15:52:08.684+00
1289	432	https://loremflickr.com/800/600/room?lock=5379512808243200	\N	f	1	2026-01-08 15:52:08.684+00
1290	432	https://loremflickr.com/800/600/kitchen?lock=6237667752673280	\N	f	2	2026-01-08 15:52:08.684+00
1291	433	https://loremflickr.com/800/600/house?lock=230890860969984	\N	t	0	2026-01-08 15:52:08.69+00
1292	433	https://loremflickr.com/800/600/room?lock=1300367140716544	\N	f	1	2026-01-08 15:52:08.69+00
1293	433	https://loremflickr.com/800/600/kitchen?lock=3155931768553472	\N	f	2	2026-01-08 15:52:08.69+00
1294	434	https://loremflickr.com/800/600/house?lock=2887078652149760	\N	t	0	2026-01-08 15:52:08.696+00
1295	434	https://loremflickr.com/800/600/room?lock=7058088087519232	\N	f	1	2026-01-08 15:52:08.696+00
1296	434	https://loremflickr.com/800/600/kitchen?lock=3402331664154624	\N	f	2	2026-01-08 15:52:08.696+00
1297	435	https://loremflickr.com/800/600/house?lock=6309219317841920	\N	t	0	2026-01-08 15:52:08.701+00
1298	435	https://loremflickr.com/800/600/room?lock=2073979397341184	\N	f	1	2026-01-08 15:52:08.701+00
1299	435	https://loremflickr.com/800/600/kitchen?lock=6810626787639296	\N	f	2	2026-01-08 15:52:08.701+00
1300	436	https://loremflickr.com/800/600/house?lock=756006820773888	\N	t	0	2026-01-08 15:52:08.707+00
1301	436	https://loremflickr.com/800/600/room?lock=41144358535168	\N	f	1	2026-01-08 15:52:08.707+00
1302	436	https://loremflickr.com/800/600/kitchen?lock=637138555109376	\N	f	2	2026-01-08 15:52:08.707+00
1303	437	https://loremflickr.com/800/600/house?lock=4540109680541696	\N	t	0	2026-01-08 15:52:08.712+00
1304	437	https://loremflickr.com/800/600/room?lock=5737809256120320	\N	f	1	2026-01-08 15:52:08.712+00
1305	437	https://loremflickr.com/800/600/kitchen?lock=1464550882803712	\N	f	2	2026-01-08 15:52:08.712+00
1306	438	https://loremflickr.com/800/600/house?lock=2626087546781696	\N	t	0	2026-01-08 15:52:08.719+00
1307	438	https://loremflickr.com/800/600/room?lock=7619753164144640	\N	f	1	2026-01-08 15:52:08.719+00
1308	438	https://loremflickr.com/800/600/kitchen?lock=4546675441926144	\N	f	2	2026-01-08 15:52:08.719+00
1309	439	https://loremflickr.com/800/600/house?lock=1271456772128768	\N	t	0	2026-01-08 15:52:08.724+00
1310	439	https://loremflickr.com/800/600/room?lock=1134340849270784	\N	f	1	2026-01-08 15:52:08.724+00
1311	439	https://loremflickr.com/800/600/kitchen?lock=2206790890553344	\N	f	2	2026-01-08 15:52:08.724+00
1312	440	https://loremflickr.com/800/600/house?lock=5891375115534336	\N	t	0	2026-01-08 15:52:08.73+00
1313	440	https://loremflickr.com/800/600/room?lock=4646456696766464	\N	f	1	2026-01-08 15:52:08.73+00
1314	440	https://loremflickr.com/800/600/kitchen?lock=1048017270472704	\N	f	2	2026-01-08 15:52:08.73+00
1315	441	https://loremflickr.com/800/600/house?lock=5058970599292928	\N	t	0	2026-01-08 15:52:08.736+00
1316	441	https://loremflickr.com/800/600/room?lock=7883396248240128	\N	f	1	2026-01-08 15:52:08.736+00
1317	441	https://loremflickr.com/800/600/kitchen?lock=6516090700038144	\N	f	2	2026-01-08 15:52:08.736+00
1318	442	https://loremflickr.com/800/600/house?lock=8483125877276672	\N	t	0	2026-01-08 15:52:08.742+00
1319	442	https://loremflickr.com/800/600/room?lock=2409682534662144	\N	f	1	2026-01-08 15:52:08.742+00
1320	442	https://loremflickr.com/800/600/kitchen?lock=3659650633302016	\N	f	2	2026-01-08 15:52:08.742+00
1321	443	https://loremflickr.com/800/600/house?lock=1809922553544704	\N	t	0	2026-01-08 15:52:08.748+00
1322	443	https://loremflickr.com/800/600/room?lock=6674614126116864	\N	f	1	2026-01-08 15:52:08.748+00
1323	443	https://loremflickr.com/800/600/kitchen?lock=706273754480640	\N	f	2	2026-01-08 15:52:08.748+00
1324	444	https://loremflickr.com/800/600/house?lock=5994804542439424	\N	t	0	2026-01-08 15:52:08.753+00
1325	444	https://loremflickr.com/800/600/room?lock=5122299114029056	\N	f	1	2026-01-08 15:52:08.753+00
1326	444	https://loremflickr.com/800/600/kitchen?lock=6469078998843392	\N	f	2	2026-01-08 15:52:08.753+00
1327	445	https://loremflickr.com/800/600/house?lock=7159604427358208	\N	t	0	2026-01-08 15:52:08.759+00
1328	445	https://loremflickr.com/800/600/room?lock=959169588887552	\N	f	1	2026-01-08 15:52:08.759+00
1329	445	https://loremflickr.com/800/600/kitchen?lock=5148157405036544	\N	f	2	2026-01-08 15:52:08.759+00
1330	446	https://loremflickr.com/800/600/house?lock=482278052462592	\N	t	0	2026-01-08 15:52:08.765+00
1331	446	https://loremflickr.com/800/600/room?lock=6264881240080384	\N	f	1	2026-01-08 15:52:08.765+00
1332	446	https://loremflickr.com/800/600/kitchen?lock=5641065063251968	\N	f	2	2026-01-08 15:52:08.765+00
1333	447	https://loremflickr.com/800/600/house?lock=4731503793668096	\N	t	0	2026-01-08 15:52:08.771+00
1334	447	https://loremflickr.com/800/600/room?lock=8292867938189312	\N	f	1	2026-01-08 15:52:08.771+00
1335	447	https://loremflickr.com/800/600/kitchen?lock=6163095892262912	\N	f	2	2026-01-08 15:52:08.771+00
1336	448	https://loremflickr.com/800/600/house?lock=1836090388381696	\N	t	0	2026-01-08 15:52:08.777+00
1337	448	https://loremflickr.com/800/600/room?lock=7619230199447552	\N	f	1	2026-01-08 15:52:08.777+00
1338	448	https://loremflickr.com/800/600/kitchen?lock=2940759024074752	\N	f	2	2026-01-08 15:52:08.777+00
1339	449	https://loremflickr.com/800/600/house?lock=8916219459534848	\N	t	0	2026-01-08 15:52:08.783+00
1340	449	https://loremflickr.com/800/600/room?lock=2171813614321664	\N	f	1	2026-01-08 15:52:08.783+00
1341	449	https://loremflickr.com/800/600/kitchen?lock=7580521731194880	\N	f	2	2026-01-08 15:52:08.783+00
1342	450	https://loremflickr.com/800/600/house?lock=8212158043127808	\N	t	0	2026-01-08 15:52:08.789+00
1343	450	https://loremflickr.com/800/600/room?lock=625041490313216	\N	f	1	2026-01-08 15:52:08.789+00
1344	450	https://loremflickr.com/800/600/kitchen?lock=6174947682549760	\N	f	2	2026-01-08 15:52:08.789+00
1345	451	https://loremflickr.com/800/600/house?lock=2457399086546944	\N	t	0	2026-01-08 15:52:08.795+00
1346	451	https://loremflickr.com/800/600/room?lock=5116620923994112	\N	f	1	2026-01-08 15:52:08.795+00
1347	451	https://loremflickr.com/800/600/kitchen?lock=2689233435230208	\N	f	2	2026-01-08 15:52:08.795+00
1348	452	https://loremflickr.com/800/600/house?lock=3108580708319232	\N	t	0	2026-01-08 15:52:08.801+00
1349	452	https://loremflickr.com/800/600/room?lock=8798740961820672	\N	f	1	2026-01-08 15:52:08.801+00
1350	452	https://loremflickr.com/800/600/kitchen?lock=2834058558046208	\N	f	2	2026-01-08 15:52:08.801+00
1351	453	https://loremflickr.com/800/600/house?lock=7580167622885376	\N	t	0	2026-01-08 15:52:08.807+00
1352	453	https://loremflickr.com/800/600/room?lock=4600421689589760	\N	f	1	2026-01-08 15:52:08.807+00
1353	453	https://loremflickr.com/800/600/kitchen?lock=4651606182199296	\N	f	2	2026-01-08 15:52:08.807+00
1354	454	https://loremflickr.com/800/600/house?lock=4577361917902848	\N	t	0	2026-01-08 15:52:08.812+00
1355	454	https://loremflickr.com/800/600/room?lock=2562099112837120	\N	f	1	2026-01-08 15:52:08.812+00
1356	454	https://loremflickr.com/800/600/kitchen?lock=2486905371361280	\N	f	2	2026-01-08 15:52:08.812+00
1357	455	https://loremflickr.com/800/600/house?lock=8348577753464832	\N	t	0	2026-01-08 15:52:08.818+00
1358	455	https://loremflickr.com/800/600/room?lock=4307833761824768	\N	f	1	2026-01-08 15:52:08.818+00
1359	455	https://loremflickr.com/800/600/kitchen?lock=4349550949040128	\N	f	2	2026-01-08 15:52:08.818+00
1360	456	https://loremflickr.com/800/600/house?lock=3741031344373760	\N	t	0	2026-01-08 15:52:08.823+00
1361	456	https://loremflickr.com/800/600/room?lock=8640788829306880	\N	f	1	2026-01-08 15:52:08.823+00
1362	456	https://loremflickr.com/800/600/kitchen?lock=2528175628222464	\N	f	2	2026-01-08 15:52:08.823+00
1363	457	https://loremflickr.com/800/600/house?lock=1612794011058176	\N	t	0	2026-01-08 15:52:08.828+00
1364	457	https://loremflickr.com/800/600/room?lock=967007056953344	\N	f	1	2026-01-08 15:52:08.828+00
1365	457	https://loremflickr.com/800/600/kitchen?lock=1698928206544896	\N	f	2	2026-01-08 15:52:08.828+00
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
26	184	359	101	5	Vestrum unde accendo chirographum ipsam vere. Perferendis celer spiritus. Attollo perspiciatis officia admiratio ter vestigium.	3	4	4	5	4	\N	\N	t	f	2026-01-08 15:52:09.039+00
27	189	263	84	3	Vinum adhaero tabernus crastinus caste. Denuo tonsor ubi collum talio. Casus venia paulatim argumentum adopto umquam inventore qui accusantium.	5	3	4	4	5	\N	\N	t	f	2026-01-08 15:52:09.042+00
28	190	222	79	4	Dicta ago conventus iste cohibeo audentia victoria sol teres cursus. Avaritia modi adhuc voluptatum vesper vespillo at commemoro acsi abutor. Tenus congregatio corona vitiosus cuppedia vicinus verto tenuis.	3	4	4	3	4	\N	\N	t	f	2026-01-08 15:52:09.045+00
29	193	205	77	3	Voluptatibus cognatus maiores taedium comitatus vapulus celo antea viscus deorsum. Tui caput delinquo harum verto. Sortitus solium conventus verecundia dicta.	4	5	4	4	3	\N	\N	t	f	2026-01-08 15:52:09.048+00
30	202	347	78	4	Capillus summisse abduco tepidus tener venio. Attonbitus caelestis saepe defendo concido fuga utroque caput taedium. Quis umquam deporto desolo.	5	5	4	5	4	\N	\N	t	f	2026-01-08 15:52:09.051+00
31	211	351	86	5	Pariatur cupio curatio velociter doloribus unde incidunt. Vigilo et solium creber creta. Tantum tabula aggredior surculus.	4	5	4	3	4	\N	\N	t	f	2026-01-08 15:52:09.054+00
32	213	407	90	4	Viriliter aro suadeo aspicio cupiditas. Ter teres adnuo. Angelus caste vere surculus textilis.	3	5	4	5	5	\N	\N	t	f	2026-01-08 15:52:09.057+00
33	215	407	93	5	Absorbeo ipsa candidus calcar minima viridis turpis cariosus. Delectatio acquiro cruciamentum aliquid porro crapula campana. Cinis thorax agnosco sperno illum.	4	5	3	5	3	\N	\N	t	f	2026-01-08 15:52:09.059+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: etnair_user
--

COPY public.users (id, email, password_hash, first_name, last_name, profile_picture, is_guest, is_host, is_admin, email_verified, phone_verified, created_at, updated_at, last_login_at, "phoneNumber") FROM stdin;
77	admin@etnair.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Admin	ETNAir	\N	t	f	t	t	f	2026-01-08 15:52:06.458+00	2026-01-08 15:52:06.458+00	\N	+33612345678
78	kayla_schuster73@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Elroy	Denesik	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1105.jpg	t	t	f	f	f	2026-01-08 15:52:06.488+00	2026-01-08 15:52:06.488+00	\N	+33694715041
79	elise.kuvalis34@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Bernie	Balistreri	https://avatars.githubusercontent.com/u/71025930	t	t	f	t	f	2026-01-08 15:52:06.497+00	2026-01-08 15:52:06.497+00	\N	+33632531499
80	brenda_murazik19@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Aliya	Botsford	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1192.jpg	t	t	f	f	f	2026-01-08 15:52:06.505+00	2026-01-08 15:52:06.505+00	\N	+33656044036
81	jessika.emmerich44@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Megane	Dickens	https://avatars.githubusercontent.com/u/56748636	t	t	f	f	f	2026-01-08 15:52:06.512+00	2026-01-08 15:52:06.512+00	\N	+33645133361
82	estevan65@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Kassandra	Conn	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/547.jpg	t	t	f	t	f	2026-01-08 15:52:06.52+00	2026-01-08 15:52:06.52+00	\N	+33624375477
83	krista.white@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Dexter	Botsford	https://avatars.githubusercontent.com/u/12033211	t	t	f	f	f	2026-01-08 15:52:06.527+00	2026-01-08 15:52:06.527+00	\N	+33634767181
84	vickie.anderson@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Vernice	Ebert	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1218.jpg	t	t	f	f	f	2026-01-08 15:52:06.534+00	2026-01-08 15:52:06.534+00	\N	+33672205614
85	muhammad.prosacco63@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Jeffery	Schamberger	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/804.jpg	t	t	f	f	f	2026-01-08 15:52:06.541+00	2026-01-08 15:52:06.541+00	\N	+33641176042
86	jordi.larson@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Marques	Doyle-Walsh	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/809.jpg	t	t	f	t	f	2026-01-08 15:52:06.549+00	2026-01-08 15:52:06.549+00	\N	+33648715672
87	natalia.stark23@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Mariam	Goyette	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/749.jpg	t	t	f	t	f	2026-01-08 15:52:06.556+00	2026-01-08 15:52:06.556+00	\N	+33620365127
88	christophe25@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Bridie	Bechtelar	https://avatars.githubusercontent.com/u/70933141	t	t	f	f	f	2026-01-08 15:52:06.563+00	2026-01-08 15:52:06.563+00	\N	+33625707155
89	jonathon.fahey@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Keeley	Crist	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/163.jpg	t	t	f	f	f	2026-01-08 15:52:06.571+00	2026-01-08 15:52:06.571+00	\N	+33661631616
90	levi99@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Francisca	Stroman	https://avatars.githubusercontent.com/u/43575213	t	t	f	f	f	2026-01-08 15:52:06.577+00	2026-01-08 15:52:06.577+00	\N	+33661344314
91	daniella58@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Colby	Dickens	https://avatars.githubusercontent.com/u/48408014	t	t	f	f	f	2026-01-08 15:52:06.583+00	2026-01-08 15:52:06.583+00	\N	+33648557412
92	shirley.shanahan80@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Pearline	Rolfson	https://avatars.githubusercontent.com/u/80632328	t	t	f	f	f	2026-01-08 15:52:06.589+00	2026-01-08 15:52:06.589+00	\N	+33693819383
93	dessie_greenholt9@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Deven	Hauck	https://avatars.githubusercontent.com/u/61793237	t	t	f	t	f	2026-01-08 15:52:06.597+00	2026-01-08 15:52:06.597+00	\N	+33654990713
94	gilda23@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Melissa	Quitzon	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/984.jpg	t	t	f	f	f	2026-01-08 15:52:06.603+00	2026-01-08 15:52:06.603+00	\N	+33627477448
95	ethel_jacobs24@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Judge	Beahan	https://avatars.githubusercontent.com/u/64834532	t	t	f	t	f	2026-01-08 15:52:06.609+00	2026-01-08 15:52:06.609+00	\N	+33621513482
96	tanner_feest@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Wilhelmine	Murphy	https://avatars.githubusercontent.com/u/20653412	t	t	f	f	f	2026-01-08 15:52:06.615+00	2026-01-08 15:52:06.615+00	\N	+33605870705
97	ryan.tromp@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Uriah	Reynolds	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/544.jpg	t	t	f	t	f	2026-01-08 15:52:06.621+00	2026-01-08 15:52:06.621+00	\N	+33604337324
98	bartholome23@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Cordie	McKenzie	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1165.jpg	t	f	f	t	f	2026-01-08 15:52:06.63+00	2026-01-08 15:52:06.63+00	\N	+33660991646
99	sonny.lowe93@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Jordy	Bergstrom	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/125.jpg	t	f	f	t	f	2026-01-08 15:52:06.636+00	2026-01-08 15:52:06.636+00	\N	+33602546743
100	brook_conroy@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Willy	Huels	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/814.jpg	t	f	f	t	f	2026-01-08 15:52:06.642+00	2026-01-08 15:52:06.642+00	\N	+33610350941
101	sammie.hettinger57@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Trinity	Heathcote-Schneider	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/571.jpg	t	f	f	f	f	2026-01-08 15:52:06.648+00	2026-01-08 15:52:06.648+00	\N	+33617156617
102	isai.kuvalis@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Alexie	Kertzmann	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1125.jpg	t	f	f	t	f	2026-01-08 15:52:06.654+00	2026-01-08 15:52:06.654+00	\N	+33680884950
103	aliza92@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Dell	Swaniawski	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/288.jpg	t	f	f	t	f	2026-01-08 15:52:06.661+00	2026-01-08 15:52:06.661+00	\N	+33670723275
104	delphine14@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Rene	Nitzsche	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/962.jpg	t	f	f	f	f	2026-01-08 15:52:06.667+00	2026-01-08 15:52:06.667+00	\N	+33656779072
105	emmie.king@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Cletus	Torp	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/1200.jpg	t	f	f	f	f	2026-01-08 15:52:06.673+00	2026-01-08 15:52:06.673+00	\N	+33674718131
106	logan_schowalter@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Zola	Stamm	https://avatars.githubusercontent.com/u/59419475	t	f	f	t	f	2026-01-08 15:52:06.679+00	2026-01-08 15:52:06.679+00	\N	+33634494753
107	spencer_wintheiser@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Tyree	Franey-Stracke	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/919.jpg	t	f	f	f	f	2026-01-08 15:52:06.686+00	2026-01-08 15:52:06.686+00	\N	+33617968321
108	beatrice.volkman@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Desiree	Kertzmann	https://avatars.githubusercontent.com/u/41056564	t	f	f	f	f	2026-01-08 15:52:06.693+00	2026-01-08 15:52:06.693+00	\N	+33604259005
109	oma.rippin@gmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Myrtis	Casper	https://cloudflare-ipfs.com/ipfs/Qmd3W5DuhgHirLHGVixi6V76LhCkZUz6pnFt5AJBiyvHye/avatar/872.jpg	t	f	f	f	f	2026-01-08 15:52:06.699+00	2026-01-08 15:52:06.699+00	\N	+33692739913
110	lexie.dooley71@yahoo.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Georgiana	O'Kon	https://avatars.githubusercontent.com/u/55069890	t	f	f	f	f	2026-01-08 15:52:06.705+00	2026-01-08 15:52:06.705+00	\N	+33601370195
111	adrienne_aufderhar89@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Elnora	Goyette	https://avatars.githubusercontent.com/u/96453929	t	f	f	f	f	2026-01-08 15:52:06.712+00	2026-01-08 15:52:06.712+00	\N	+33604936411
112	blair.murazik@hotmail.com	$2b$10$k2MX24kE/RihkhEf3iOZtuFy64tApEAMP4Qn1uKLqGMevCt2fdWF.	Maryam	Conroy	https://avatars.githubusercontent.com/u/54492879	t	f	f	t	f	2026-01-08 15:52:06.718+00	2026-01-08 15:52:06.718+00	\N	+33617556885
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.bookings_id_seq', 259, true);


--
-- Name: calendar_pricing_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.calendar_pricing_id_seq', 1, false);


--
-- Name: messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.messages_id_seq', 120, true);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.payments_id_seq', 1, false);


--
-- Name: properties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.properties_id_seq', 457, true);


--
-- Name: property_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.property_images_id_seq', 1365, true);


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.refresh_tokens_id_seq', 19, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.reviews_id_seq', 33, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etnair_user
--

SELECT pg_catalog.setval('public.users_id_seq', 112, true);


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

\unrestrict AO1wdu5X0FKHtmHr26cszGIc7uA8MqFNz7dVAsoWLp2kg8T211vrifCH57DL1L6

