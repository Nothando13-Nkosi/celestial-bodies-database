--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    orbital_period numeric(10,2),
    distance_from_earth numeric(12,2),
    is_spherical boolean NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years numeric(10,2),
    distance_from_earth numeric(12,2),
    is_spherical boolean NOT NULL,
    has_life boolean,
    number_of_stars integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    age_in_millions_of_years numeric(10,2),
    distance_from_earth numeric(12,2),
    is_spherical boolean NOT NULL,
    has_life boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    planet_type character varying(50),
    age_in_millions_of_years numeric(10,2),
    distance_from_earth numeric(12,2),
    is_spherical boolean NOT NULL,
    has_life boolean,
    star_id integer NOT NULL,
    number_of_moons integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    star_type character varying(50),
    age_in_millions_of_years numeric(10,2),
    distance_from_earth numeric(12,2),
    is_spherical boolean NOT NULL,
    has_life boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley''s Comet', 'Famous periodic comet', 75.30, 0.00, false);
INSERT INTO public.comet VALUES (2, 'Comet Hale-Bopp', 'Observed comet from 20th century', 2537.00, 0.00, false);
INSERT INTO public.comet VALUES (3, 'Comet NEOWISE', 'Bright comet from 2020', 6800.00, 0.00, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Barred Spiral', 13600.00, 0.00, true, false, 100000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 'Spiral', 10000.00, 2.54, true, false, 1000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A spiral galaxy', 'Spiral', 10000.00, 3.00, true, false, 500000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'An unbarred spiral galaxy', 'Spiral', 13000.00, 29.30, true, false, 100000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A grand-design spiral galaxy', 'Spiral', 4000.00, 23.00, true, false, 50000);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'A spiral galaxy with a dark dust band', 'Spiral', 8000.00, 17.00, true, false, 75000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Earth''s moon', 4500.00, 0.00, true, false, 3);
INSERT INTO public.moon VALUES (2, 'Io', 'Volcanic moon', 4500.00, 0.00, true, false, 5);
INSERT INTO public.moon VALUES (3, 'Europa', 'Icy moon with ocean', 4500.00, 0.00, true, false, 5);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'Largest moon', 4500.00, 0.00, true, false, 5);
INSERT INTO public.moon VALUES (5, 'Callisto', 'Cratered moon', 4500.00, 0.00, true, false, 5);
INSERT INTO public.moon VALUES (6, 'Titan', 'Moon with atmosphere', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (7, 'Enceladus', 'Icy moon with geysers', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Death Star moon', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (9, 'Tethys', 'Icy moon of Saturn', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (10, 'Dione', 'Moon with thin atmosphere', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Second-largest Saturn moon', 4500.00, 0.00, true, false, 6);
INSERT INTO public.moon VALUES (12, 'Triton', 'Largest Neptune moon', 4500.00, 0.00, true, false, 8);
INSERT INTO public.moon VALUES (13, 'Charon', 'Largest Pluto moon', 4500.00, 0.00, true, false, 7);
INSERT INTO public.moon VALUES (14, 'Phobos', 'Larger Mars moon', 4600.00, 0.00, false, false, 4);
INSERT INTO public.moon VALUES (15, 'Deimos', 'Smaller Mars moon', 4600.00, 0.00, false, false, 4);
INSERT INTO public.moon VALUES (16, 'Miranda', 'Uranus moon with chaotic terrain', 4500.00, 0.00, true, false, 7);
INSERT INTO public.moon VALUES (17, 'Ariel', 'Uranus moon with bright surface', 4500.00, 0.00, true, false, 7);
INSERT INTO public.moon VALUES (18, 'Umbriel', 'Dark Uranus moon', 4500.00, 0.00, true, false, 7);
INSERT INTO public.moon VALUES (19, 'Titania', 'Largest Uranus moon', 4500.00, 0.00, true, false, 7);
INSERT INTO public.moon VALUES (20, 'Oberon', 'Second-largest Uranus moon', 4500.00, 0.00, true, false, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet', 'Terrestrial', 4600.00, 0.00, true, false, 1, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hottest planet', 'Terrestrial', 4600.00, 0.00, true, false, 1, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet', 'Terrestrial', 4600.00, 0.00, true, true, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The Red Planet', 'Terrestrial', 4600.00, 0.00, true, false, 1, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet', 'Gas Giant', 4600.00, 0.00, true, false, 1, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', 'The ringed planet', 'Gas Giant', 4600.00, 0.00, true, false, 1, 146);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted axis', 'Ice Giant', 4600.00, 0.00, true, false, 1, 27);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Outermost planet', 'Ice Giant', 4600.00, 0.00, true, false, 1, 16);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Exoplanet orbiting Proxima Centauri', 'Terrestrial', 5000.00, 4.24, true, false, 2, 0);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Ab', 'Exoplanet orbiting Alpha Centauri A', 'Terrestrial', 5000.00, 4.37, true, false, 3, 0);
INSERT INTO public.planet VALUES (11, 'Barnard''s Star b', 'Exoplanet orbiting Barnard''s Star', 'Terrestrial', 10000.00, 5.96, true, false, 5, 0);
INSERT INTO public.planet VALUES (12, 'Wolf 359 b', 'Exoplanet orbiting Wolf 359', 'Terrestrial', 5000.00, 7.86, true, false, 6, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Center of our solar system', 'G-type main-sequence', 4600.00, 0.00, true, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to the Sun', 'M-type red dwarf', 5000.00, 4.24, true, false, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 'A sun-like star', 'G-type main-sequence', 5000.00, 4.37, true, false, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri B', 'A K-type main-sequence star', 'K-type main-sequence', 5000.00, 4.37, true, false, 1);
INSERT INTO public.star VALUES (5, 'Barnard''s Star', 'A red dwarf in Ophiuchus', 'M-type red dwarf', 10000.00, 5.96, true, false, 1);
INSERT INTO public.star VALUES (6, 'Wolf 359', 'A red dwarf star', 'M-type red dwarf', 5000.00, 7.86, true, false, 1);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

