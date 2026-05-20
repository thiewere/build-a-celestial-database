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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_types character varying(30),
    age_in_billions_of_years integer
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
    name character varying(30) NOT NULL,
    description text,
    distance_from_earth_in_km numeric(15,1),
    planet_id integer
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    planet_types character varying(30),
    is_spherical boolean,
    star_id integer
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
-- Name: small_body; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.small_body (
    small_body_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    star_id integer
);


ALTER TABLE public.small_body OWNER TO freecodecamp;

--
-- Name: small_body_small_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.small_body_small_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.small_body_small_body_id_seq OWNER TO freecodecamp;

--
-- Name: small_body_small_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.small_body_small_body_id_seq OWNED BY public.small_body.small_body_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    spectral_type character varying(15),
    age_in_millions_of_years integer,
    surface_temperature_in_kelvin integer,
    mass_in_solar_masses numeric(4,1),
    distance_from_core numeric(10,1),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: start_start_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.start_start_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.start_start_id_seq OWNER TO freecodecamp;

--
-- Name: start_start_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.start_start_id_seq OWNED BY public.star.star_id;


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
-- Name: small_body small_body_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.small_body ALTER COLUMN small_body_id SET DEFAULT nextval('public.small_body_small_body_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.start_start_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy, hosting our solar system and billions of other stars.', 'Barred Spiral', 14);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The nearest major galaxy to the Milky Way, on a collision course with us in 4.5 billion years.', 'Unbarred Spiral', 10);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'The third-largest member of the Local Group, known for rapid star formation.', 'Flocculent Spiral', 12);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'A giant elliptical galaxy in the Virgo cluster, hosting the first directly photographed black hole.', 'Giant Elliptical', 13);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 'A satellite galaxy of the Milky Way, rich in gas and active star-forming regions.', 'Magellanic Spiral', 11);
INSERT INTO public.galaxy VALUES (6, 'Small Magellanic Cloud', 'A dwarf irregular neighbor of the Milky Way, heavily disrupted by gravitational tides.', 'Dwarf Irregular', 7);
INSERT INTO public.galaxy VALUES (7, 'Whirlpool Galaxy', 'A classic textbook example of a grand-design spiral interacting with a smaller companion.', 'Grand Design Spiral', 6);
INSERT INTO public.galaxy VALUES (8, 'Sombrero Galaxy', 'Features an unusually large central bulge and a thick, dark dust lane crossing its disk.', 'Lenticular', 13);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth s sole natural satellite, driving ocean tides and stabilizing planetary axial tilt.', 384400.0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger, heavily cratered inner satellite of Mars, moving on a slow inward spiral.', 77800000.0, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smaller, outer moon of Mars, possessing a smooth surface from thick dust coverings.', 77830000.0, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'The innermost Galilean moon of Jupiter, recognized as the most volcanically active body.', 628300000.0, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'A smooth Jovian satellite hosting a vast subsurface liquid ocean beneath global ice sheet.', 628320000.0, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the entire solar system, complete with its own magnetic field.', 628340000.0, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'An ancient, heavily cratered Jovian world showcasing a deeply scarred ice-rock crust.', 628380000.0, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 'An irregular, potato-shaped inner satellite of Jupiter glowing with trapped radiation.', 628180000.0, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 'The largest irregular Jovian moon, moving along a highly tilted, eccentric orbit.', 639000000.0, 5);
INSERT INTO public.moon VALUES (10, 'Mimas', 'A small Saturnian ice moon dominated by the giant, crater-forming Herschel impact basin.', 1277000000.0, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 'An active Saturnian satellite venting salty water plumes from deep hydrothermal crust fractures.', 1277200000.0, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 'A medium-sized icy moon of Saturn featuring a massive global canyon system named Ithaca Chasma.', 1277300000.0, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 'A heavily cratered Saturnian moon displaying prominent bright ice cliffs across one hemisphere.', 1277400000.0, 6);
INSERT INTO public.moon VALUES (14, 'Rhea', 'The second-largest moon of Saturn, composed mostly of water ice with a highly cratered terrain.', 1277500000.0, 6);
INSERT INTO public.moon VALUES (15, 'Titan', 'Saturn s largest moon, shielded by a dense nitrogen atmosphere with hydrocarbon liquid lakes.', 1278200000.0, 6);
INSERT INTO public.moon VALUES (16, 'Iapetus', 'A starkly two-toned Saturnian world featuring a massive, mysterious equatorial mountain ridge.', 1280000000.0, 6);
INSERT INTO public.moon VALUES (17, 'Phoebe', 'An ancient, dark outer moon of Saturn believed to be a captured Kuiper Belt object.', 1290000000.0, 6);
INSERT INTO public.moon VALUES (18, 'Ariel', 'The brightest moon of Uranus, marked by complex intersecting valleys and tectonic fault lines.', 2722100000.0, 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 'The darkest of the large Uranian satellites, heavily pocketed by very old impact craters.', 2722300000.0, 7);
INSERT INTO public.moon VALUES (20, 'Titania', 'The largest satellite of Uranus, displaying massive fault scarps and icy impact basins.', 2722400000.0, 7);
INSERT INTO public.moon VALUES (21, 'Oberon', 'The outermost major moon of Uranus, covered in dark material inside its crater floors.', 2722600000.0, 7);
INSERT INTO public.moon VALUES (22, 'Miranda', 'A bizarre Uranian moon showcasing a chaotic patchwork of giant canyons and patchwork ovals.', 2722000000.0, 7);
INSERT INTO public.moon VALUES (23, 'Triton', 'Neptune s largest satellite, following a backward orbit and venting active nitrogen geysers.', 4351000000.0, 8);
INSERT INTO public.moon VALUES (24, 'Nereid', 'A highly irregular Neptunian moon swinging along one of the most eccentric orbits known.', 4356000000.0, 8);
INSERT INTO public.moon VALUES (25, 'Proteus', 'A massive, soot-dark Neptunian inner moon holding an irregular shape close to its structural limit.', 4350100000.0, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest and closest planet to the Sun, featuring extreme temperature swings.', false, 'Terrestrial', true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'A rocky world choked by a thick, toxic atmosphere that traps heat via a runaway greenhouse effect.', false, 'Terrestrial', true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our vibrant home planet, characterized by vast liquid water oceans and a rich biosphere.', true, 'Terrestrial', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'A cold, iron-rich desert world widely studied for signs of ancient habitable conditions.', false, 'Terrestrial', true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet in our solar system, a massive gas giant famous for its Great Red Spot.', false, 'Gas Giant', true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'A sprawling gas giant instantly recognizable by its vast and intricate ring system.', false, 'Gas Giant', true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant planet with a distinct pale blue hue that rotates almost completely on its side.', false, 'Ice Giant', true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'A dark, frigid ice giant buffeted by supersonic winds, orbiting at the edge of the solar system.', false, 'Ice Giant', true, 1);
INSERT INTO public.planet VALUES (9, 'PA-99-b', 'A hypothetical heavy exoplanet tracked orbiting its parent giant star deep inside Andromeda.', false, 'Gas Giant', true, 2);
INSERT INTO public.planet VALUES (10, 'M33-G012-b', 'A massive, scorched super-Jupiter orbiting dangerously close to its hypergiant host star.', false, 'Gas Giant', true, 3);
INSERT INTO public.planet VALUES (11, 'M87-Exo1', 'An ancient rocky world enduring the high-radiation environment of an elliptical galaxy core.', false, 'Terrestrial', true, 4);
INSERT INTO public.planet VALUES (12, 'Sanduleak-b', 'A doomed gas giant world that was vaporized when its parent star underwent a supernova explosion.', false, 'Gas Giant', true, 5);
INSERT INTO public.planet VALUES (13, 'HD5980-b', 'A volatile proto-planet forming out of a dense, gas-rich disk around a massive star system.', false, 'Gas Giant', true, 6);
INSERT INTO public.planet VALUES (14, 'M51-Spiral-b', 'A gas world moving along a highly eccentric orbit within the active starburst arms of the Whirlpool galaxy.', false, 'Gas Giant', true, 7);
INSERT INTO public.planet VALUES (15, 'M104-Bulge-b', 'A metal-dense rocky world orbiting a stable giant star inside the bright central bulge of the Sombrero galaxy.', false, 'Terrestrial', true, 8);


--
-- Data for Name: small_body; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.small_body VALUES (1, 'Ceres', 'The largest object in the asteroid belt between Mars and Jupiter, classified as a dwarf planet.', 1);
INSERT INTO public.small_body VALUES (2, 'Halley Comet', 'A famous periodic comet that returns to the inner solar system every 75 to 76 years.', 1);
INSERT INTO public.small_body VALUES (3, 'Eris', 'A massive, icy dwarf planet located in the scattered disc beyond Neptune, slightly smaller than Pluto.', 1);
INSERT INTO public.small_body VALUES (4, 'Chiron', 'A unique, icy body known as a centaur, exhibiting characteristics of both an asteroid and a comet.', 1);
INSERT INTO public.small_body VALUES (5, 'Vesta', 'One of the largest asteroids in our solar system, possessing a rocky, differentiated interior.', 1);
INSERT INTO public.small_body VALUES (6, 'PA-99-Asteroid1', 'A dense, metallic small body orbiting within the gravitational zone of its giant parent star in Andromeda.', 2);
INSERT INTO public.small_body VALUES (7, 'M33-Comet-Alpha', 'An erratic, ice-rich body undergoing intense outgassing as it swings near its massive hypergiant host.', 3);
INSERT INTO public.small_body VALUES (8, 'M87-Debris-Piece', 'An ancient fragment of planetary crust surviving the high-radiation core environment of Messier 87.', 4);
INSERT INTO public.small_body VALUES (9, 'Sanduleak-Fragment', 'A heavily scorched carbonaceous boulder traveling through the stellar remnant field of a supernova.', 5);
INSERT INTO public.small_body VALUES (10, 'HD5980-Planetesimal', 'A young accretion clump colliding with dust in the active formation disk of a heavy star system.', 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 'The yellow dwarf star at the center of our solar system that supports life on Earth.', 'G2V', 4600, 5778, 1.0, 26670.0, 1);
INSERT INTO public.star VALUES (2, 'PA-99-N2', 'A notable giant star in Andromeda that was the destination of a famous gravitational microlensing event.', 'M3III', 3200, 3600, 2.5, 15000.0, 2);
INSERT INTO public.star VALUES (3, 'M33-G012', 'A highly luminous hypergiant star located within one of the massive star-forming nebulas of Triangulum.', 'O9Ia', 5, 33000, 45.0, 8000.0, 3);
INSERT INTO public.star VALUES (4, 'M87-Supergiant', 'An ancient, heavy red supergiant star typical of the dense population found inside giant elliptical systems.', 'M1I', 11000, 3700, 12.0, 35000.0, 4);
INSERT INTO public.star VALUES (5, 'Sanduleak -69 202', 'A blue supergiant star famous for being the stellar progenitor that exploded into Supernova 1987A.', 'B3I', 20, 16000, 20.0, 6000.0, 5);
INSERT INTO public.star VALUES (6, 'HD 5980', 'A massive, volatile multiple star system containing one of the most luminous stars known in the SMC.', 'LBV', 4, 45000, 60.0, 3000.0, 6);
INSERT INTO public.star VALUES (7, 'M51-Bright-Blue', 'A young, high-mass luminous star active in the outer grand design spiral arms where compression triggers intense star birth.', 'O5V', 8, 40000, 50.0, 18000.0, 7);
INSERT INTO public.star VALUES (8, 'M104-Bulge-Star', 'A metal-rich, stable star located high up within the giant, glowing central core of the Sombrero galaxy.', 'K0III', 9500, 4800, 1.5, 4000.0, 8);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: small_body_small_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.small_body_small_body_id_seq', 10, true);


--
-- Name: start_start_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.start_start_id_seq', 8, true);


--
-- Name: galaxy galaxy_galaxy_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_types_key UNIQUE (galaxy_types);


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
-- Name: small_body small_body_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.small_body
    ADD CONSTRAINT small_body_name_key UNIQUE (name);


--
-- Name: small_body small_body_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.small_body
    ADD CONSTRAINT small_body_pkey PRIMARY KEY (small_body_id);


--
-- Name: star start_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_name_key UNIQUE (name);


--
-- Name: star start_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_pkey PRIMARY KEY (star_id);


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
-- Name: small_body small_body_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.small_body
    ADD CONSTRAINT small_body_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star start_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

