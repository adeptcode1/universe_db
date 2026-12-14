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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    season_visible character varying(20) NOT NULL
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth numeric(10,2),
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
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    orbital_period_days integer NOT NULL,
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_type character varying(30),
    distance_from_star integer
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    is_spherical boolean NOT NULL,
    temperature_kelvin integer,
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 1, 'Winter');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 1, 'Spring');
INSERT INTO public.constellation VALUES (3, 'Andromeda Constellation', 2, 'Autumn');
INSERT INTO public.constellation VALUES (4, 'Cassiopeia', 1, 'Autumn');
INSERT INTO public.constellation VALUES (5, 'Scorpius', 1, 'Summer');
INSERT INTO public.constellation VALUES (6, 'Lyra', 1, 'Summer');
INSERT INTO public.constellation VALUES (7, 'Leo', 1, 'Spring');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Spiral', 0.00, 'Home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'Spiral', 2.54, 'Nearest major galaxy');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 'Spiral', 2.73, 'Third largest in Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13250, 'Elliptical', 29.35, 'Bright nucleus and dust lane');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 400, 'Spiral', 23.16, 'Interacting grand-design spiral');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13240, 'Elliptical', 53.49, 'Supergiant elliptical galaxy');
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 400, 'Ring', 500.00, 'Lenticular and ring galaxy in Sculptor');
INSERT INTO public.galaxy VALUES (8, 'Pinwheel', 13200, 'Spiral', 20.87, 'Face-on spiral galaxy in Ursa Major');
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 13270, 'Elliptical', 13.05, 'Prominent radio galaxy with active galactic nucleus');
INSERT INTO public.galaxy VALUES (10, 'Large Magellanic Cloud', 1101, 'Irregular', 0.16, 'Satellite dwarf galaxy of the Milky Way');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, true, 27, 'Earth moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, 1, 'Mars inner moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, 1, 'Mars outer moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, true, 2, 'Volcanic moon of Jupiter');
INSERT INTO public.moon VALUES (5, 'Europa', 5, true, 4, 'Icy moon with subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, true, 7, 'Largest moon in solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, true, 17, 'Heavily cratered moon');
INSERT INTO public.moon VALUES (8, 'Titan', 6, true, 16, 'Dense atmosphere moon');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, true, 1, 'Cryovolcanic moon');
INSERT INTO public.moon VALUES (10, 'Mimas', 6, true, 1, 'Herschel crater moon');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, true, 5, 'Second largest Saturn moon');
INSERT INTO public.moon VALUES (12, 'Tethys', 6, true, 2, 'Icy Saturn moon');
INSERT INTO public.moon VALUES (13, 'Dione', 6, true, 3, 'Saturn moon');
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, true, 79, 'Two-tone coloration moon');
INSERT INTO public.moon VALUES (15, 'Miranda', 7, true, 1, 'Uranus moon');
INSERT INTO public.moon VALUES (16, 'Ariel', 7, true, 3, 'Brightest Uranus moon');
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, true, 4, 'Dark Uranus moon');
INSERT INTO public.moon VALUES (18, 'Titania', 7, true, 9, 'Largest Uranus moon');
INSERT INTO public.moon VALUES (19, 'Oberon', 7, true, 13, 'Outermost major Uranus moon');
INSERT INTO public.moon VALUES (20, 'Triton', 8, true, 6, 'Retrograde Neptune moon');
INSERT INTO public.moon VALUES (21, 'Amalthea', 5, false, 1, 'Irregular inner moon of Jupiter');
INSERT INTO public.moon VALUES (22, 'Himalia', 5, false, 251, 'Largest irregular moon of Jupiter');
INSERT INTO public.moon VALUES (23, 'Hyperion', 6, false, 21, 'Sponge-like irregular moon of Saturn');
INSERT INTO public.moon VALUES (24, 'Phoebe', 6, false, 550, 'Retrograde irregular moon of Saturn');
INSERT INTO public.moon VALUES (25, 'Nereid', 8, false, 360, 'Highly eccentric moon of Neptune');
INSERT INTO public.moon VALUES (26, 'Proteus', 8, false, 1, 'Second largest moon of Neptune');
INSERT INTO public.moon VALUES (27, 'Charon', 19, true, 6, 'Largest moon of dwarf planet Pluto');
INSERT INTO public.moon VALUES (28, 'Nix', 19, false, 25, 'Small inner moon of Pluto');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, false, true, 'Terrestrial', 58);
INSERT INTO public.planet VALUES (2, 'Venus', 1, false, true, 'Terrestrial', 108);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, true, 'Terrestrial', 150);
INSERT INTO public.planet VALUES (4, 'Mars', 1, false, true, 'Terrestrial', 228);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, false, true, 'Gas Giant', 778);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, false, true, 'Gas Giant', 1434);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, false, true, 'Ice Giant', 2871);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, false, true, 'Ice Giant', 4495);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, false, true, 'Terrestrial', 7);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, false, true, 'Super-Earth', 220);
INSERT INTO public.planet VALUES (11, 'Sirius b1', 3, false, true, 'Gas Giant', 500);
INSERT INTO public.planet VALUES (12, 'Alpheratz I', 6, false, true, 'Gas Giant', 300);
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1b', 8, false, true, 'Terrestrial', 2);
INSERT INTO public.planet VALUES (14, 'TRAPPIST-1c', 8, false, true, 'Terrestrial', 2);
INSERT INTO public.planet VALUES (15, 'TRAPPIST-1d', 8, false, true, 'Terrestrial', 3);
INSERT INTO public.planet VALUES (16, 'TRAPPIST-1e', 8, false, true, 'Terrestrial', 4);
INSERT INTO public.planet VALUES (17, 'TRAPPIST-1f', 8, false, true, 'Terrestrial', 6);
INSERT INTO public.planet VALUES (18, 'Kepler-186f', 9, false, true, 'Super-Earth', 53);
INSERT INTO public.planet VALUES (19, 'Pluto', 1, false, true, 'Dwarf Planet', 5906);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, true, 5778, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850, true, 3042, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 242, true, 9940, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 10, false, 3500, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 8, true, 12100, 1);
INSERT INTO public.star VALUES (6, 'Alpheratz', 60, true, 13800, 2);
INSERT INTO public.star VALUES (7, 'Vega', 455, true, 9602, 1);
INSERT INTO public.star VALUES (8, 'TRAPPIST-1', 7600, true, 2566, 1);
INSERT INTO public.star VALUES (9, 'Kepler-186', 4000, true, 3755, 1);
INSERT INTO public.star VALUES (10, 'Polaris', 70, true, 6015, 1);
INSERT INTO public.star VALUES (11, 'S Doradus', 10, false, 20000, 10);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 7, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 28, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 19, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 11, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: constellation constellation_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

