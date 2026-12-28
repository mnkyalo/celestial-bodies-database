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
    name character varying NOT NULL,
    comet_type text NOT NULL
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
    name character varying NOT NULL,
    galaxy_type text,
    age_in_millions_of_years integer NOT NULL,
    description text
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
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    is_spherical boolean,
    has_life boolean NOT NULL,
    age_in_millions_of_years integer,
    description text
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
    star_id integer NOT NULL,
    name character varying NOT NULL,
    planet_type text,
    has_life boolean NOT NULL,
    age_in_millions_of_years integer,
    description text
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
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    star_type text,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    description text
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

INSERT INTO public.comet VALUES (1, 'Halley''s Comet', 'Short-period');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'Long-period');
INSERT INTO public.comet VALUES (3, 'Encke', 'Short-period');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral', 13610, 'Home galaxy of Earth and our Solar System');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10010, 'Closest major spiral galaxy to the Milky Way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 'Third-largest member of the Local Group of galaxies');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Unbarred spiral', 13250, 'Bright galaxy known for its prominent dust lane and central bulge');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Interacting grand-design spiral', 400, 'Classic spiral galaxy interacting with dwarf galaxy NGC 5195');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supergiant elliptical', 13240, 'Massive elliptical galaxy in the Virgo Cluster with a supermassive black hole');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Moon', true, false, 4510, 'Earth''s sole natural satellite');
INSERT INTO public.moon VALUES (2, 4, 'Phobos', false, false, 4503, 'Larger and closer of the two irregularly shaped moons of Mars');
INSERT INTO public.moon VALUES (3, 4, 'Deimos', false, false, 4503, 'Smaller and outer moon of Mars');
INSERT INTO public.moon VALUES (4, 5, 'Io', true, false, 4503, 'Innermost Galilean moon of Jupiter and the most volcanically active body');
INSERT INTO public.moon VALUES (5, 5, 'Europa', true, false, 4503, 'Smallest Galilean moon of Jupiter with a subsurface liquid ocean');
INSERT INTO public.moon VALUES (6, 5, 'Ganymede', true, false, 4503, 'Largest moon in the Solar System and larger than Mercury');
INSERT INTO public.moon VALUES (7, 5, 'Callisto', true, false, 4503, 'Second-largest moon of Jupiter with an ancient cratered surface');
INSERT INTO public.moon VALUES (8, 5, 'Amalthea', false, false, 4503, 'Irregularly shaped inner satellite of Jupiter');
INSERT INTO public.moon VALUES (9, 6, 'Titan', true, false, 4503, 'Largest moon of Saturn with a dense nitrogen-rich atmosphere');
INSERT INTO public.moon VALUES (10, 6, 'Enceladus', true, false, 4503, 'Icy moon of Saturn famous for its water-ice geysers');
INSERT INTO public.moon VALUES (11, 6, 'Mimas', true, false, 4503, 'Moon of Saturn featuring the giant Herschel crater');
INSERT INTO public.moon VALUES (12, 6, 'Tethys', true, false, 4503, 'Mid-sized icy moon of Saturn');
INSERT INTO public.moon VALUES (13, 6, 'Dione', true, false, 4503, 'Dense icy moon of Saturn with bright ice cliffs');
INSERT INTO public.moon VALUES (14, 6, 'Rhea', true, false, 4503, 'Second-largest moon of Saturn');
INSERT INTO public.moon VALUES (15, 6, 'Iapetus', true, false, 4503, 'Third-largest moon of Saturn known for its two-tone coloration');
INSERT INTO public.moon VALUES (16, 7, 'Miranda', true, false, 4503, 'Smallest and innermost of Uranus''s five major moons');
INSERT INTO public.moon VALUES (17, 7, 'Ariel', true, false, 4503, 'Brightest moon orbiting Uranus');
INSERT INTO public.moon VALUES (18, 7, 'Umbriel', true, false, 4503, 'Darkest of the major moons of Uranus');
INSERT INTO public.moon VALUES (19, 7, 'Titania', true, false, 4503, 'Largest moon of Uranus');
INSERT INTO public.moon VALUES (20, 8, 'Triton', true, false, 4503, 'Largest moon of Neptune orbiting in a retrograde direction');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercury', 'Terrestrial', false, 4503, 'Smallest and innermost planet in the Solar System');
INSERT INTO public.planet VALUES (2, 1, 'Venus', 'Terrestrial', false, 4503, 'Second planet from the Sun with a thick toxic atmosphere');
INSERT INTO public.planet VALUES (3, 1, 'Earth', 'Terrestrial', true, 4543, 'Third planet from the Sun and the only known world with life');
INSERT INTO public.planet VALUES (4, 1, 'Mars', 'Terrestrial', false, 4603, 'Fourth planet from the Sun known as the Red Planet');
INSERT INTO public.planet VALUES (5, 1, 'Jupiter', 'Gas giant', false, 4603, 'Largest planet in the Solar System with a Great Red Spot');
INSERT INTO public.planet VALUES (6, 1, 'Saturn', 'Gas giant', false, 4503, 'Sixth planet from the Sun famous for its extensive ring system');
INSERT INTO public.planet VALUES (7, 1, 'Uranus', 'Ice giant', false, 4503, 'Seventh planet from the Sun with an extreme axial tilt');
INSERT INTO public.planet VALUES (8, 1, 'Neptune', 'Ice giant', false, 4503, 'Eighth and farthest known major planet from the Sun');
INSERT INTO public.planet VALUES (9, 2, 'Proxima Centauri b', 'Terrestrial exoplanet', false, 4850, 'Earth-sized exoplanet orbiting within the habitable zone of Proxima Centauri');
INSERT INTO public.planet VALUES (10, 2, 'Proxima Centauri c', 'Super-Earth', false, 4850, 'Cold super-Earth or mini-Neptune candidate orbiting Proxima Centauri');
INSERT INTO public.planet VALUES (11, 2, 'Proxima Centauri d', 'Sub-Earth', false, 4850, 'Low-mass exoplanet orbiting very close to Proxima Centauri');
INSERT INTO public.planet VALUES (12, 1, 'TRAPPIST-1e', 'Terrestrial exoplanet', false, 7600, 'Rocky exoplanet located in the habitable zone of TRAPPIST-1');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 'Yellow dwarf', 4600, 0.0000158, 'Central star of our Solar System');
INSERT INTO public.star VALUES (2, 1, 'Proxima Centauri', 'Red dwarf', 4850, 4.24, 'Closest known star to the Sun');
INSERT INTO public.star VALUES (3, 1, 'Sirius', 'Main-sequence binary', 242, 8.6, 'Brightest star in Earth''s night sky');
INSERT INTO public.star VALUES (4, 1, 'Betelgeuse', 'Red supergiant', 10, 642.5, 'Massive aging star in the constellation Orion');
INSERT INTO public.star VALUES (5, 1, 'Vega', 'Blue-white main-sequence', 455, 25.04, 'Bright star in the constellation Lyra');
INSERT INTO public.star VALUES (6, 2, 'Alpheratz', 'Blue-white subgiant', 60, 97.0, 'Brightest star in the Andromeda constellation');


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

