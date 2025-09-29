
--Creacion de Tabla Region
CREATE TABLE Region (
    id_region NUMBER (2) GENERATED ALWAYS AS IDENTITY 
        START WITH 7 INCREMENT BY 2, 
    nombre_region VARCHAR2 (25),
    CONSTRAINT pk_idregion PRIMARY KEY (id_region)
);

--Creacion de Tabla Comuna
CREATE TABLE Comuna (
    id_comuna NUMBER (5) GENERATED ALWAYS AS IDENTITY 
        START WITH 1101 INCREMENT BY 6,
    nombre_comuna VARCHAR2 (25) NOT NULL,
    id_region NUMBER (2) NOT NULL, 
    CONSTRAINT pk_idcomuna PRIMARY KEY (id_comuna),
    CONSTRAINT fk_comuna_region FOREIGN KEY (id_region) REFERENCES Region (id_region)
);

--Creacion de tabla Compañia
CREATE TABLE Compañia (
    id_empresa NUMBER (2) GENERATED ALWAYS AS IDENTITY 
        START WITH 10 INCREMENT BY 5,
    nombre_empresa VARCHAR2 (25) NOT NULL,
    calle VARCHAR2 (50)NOT NULL,
    numeracion NUMBER (5) NOT NULL,
    renta_promedio NUMBER (10) NOT NULL,
    pct_aumento NUMBER (4,3),
    id_comuna NUMBER (5) NOT NULL,
    id_region NUMBER (2) NOT NULL,
    CONSTRAINT pk_idempresa PRIMARY KEY (id_empresa),
    CONSTRAINT fk_empresa_comuna FOREIGN KEY (id_comuna) REFERENCES Comuna (id_comuna)
);

--Creacion de la tabla Titulo
CREATE TABLE Titulo (
    id_titulo VARCHAR2 (3) NOT NULL,
    descripcion_titulo VARCHAR2 (60) NOT NULL,
    CONSTRAINT pk_idtitulo PRIMARY KEY (id_titulo)
);

--Creacion de la tabla Titulacion
CREATE TABLE Titulacion(
    id_titulo VARCHAR2 (3) NOT NULL,
    persona_rut NUMBER (8) NOT NULL,
    fecha_titulacion DATE NOT NULL,
    CONSTRAINT pk_idtitulo_personarut PRIMARY KEY (id_titulo, persona_rut),
    CONSTRAINT fk_titulacion_titulo FOREIGN KEY (id_titulo) REFERENCES Titulo (id_titulo)
);

ALTER TABLE Titulacion ADD CONSTRAINT fk_titulacion_rutpersona FOREIGN KEY (persona_rut) REFERENCES Personal (rut_persona);
 
--Creacion de la tabla Idioma
CREATE TABLE Idioma (
    id_idioma NUMBER (3) GENERATED ALWAYS AS IDENTITY 
        START WITH 25 INCREMENT BY 3,
    nomnbre_idioma VARCHAR2 (30) NOT NULL,
    CONSTRAINT pk_ididioma PRIMARY KEY (id_idioma)
);

--Creacion de la tabla Dominio
CREATE TABLE Dominio (
    id_idioma NUMBER (3) NOT NULL,
    persona_rut NUMBER (8) NOT NULL,
    nivel VARCHAR2 (25) NOT NULL,
    CONSTRAINT pk_ididioma_personarut PRIMARY KEY (id_idioma, persona_rut),
    CONSTRAINT fk_dominio_idioma FOREIGN KEY (id_idioma) REFERENCES Idioma (id_idioma)
);

--Creacion de la tabla Género
CREATE TABLE Genero (
    id_genero VARCHAR2 (3) NOT NULL,
    descripcion_genero VARCHAR2 (25) NOT NULL,
    CONSTRAINT pk_idgenero PRIMARY KEY (id_genero)
);

--Creacion de la tabla Estado Civil
CREATE TABLE Estado_Civil (
    id_estado_civil VARCHAR2 (2) NOT NULL,
    descripcion_est_civil VARCHAR2 (25) NOT NULL,
    CONSTRAINT pk_idestcivil PRIMARY KEY (id_estado_civil)
);

--Creacion de la tabla Personal
CREATE TABLE Personal (
    rut_persona NUMBER (8) NOT NULL,
    dv_persona CHAR (1) NOT NULL,
    primer_nombre VARCHAR2 (25) NOT NULL,
    segundo_nombre VARCHAR2 (25),
    primer_apellido VARCHAR2 (25) NOT NULL,
    segundo_apellido VARCHAR2 (25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    email VARCHAR2 (100),
    calle VARCHAR2 (20) NOT NULL,
    numeracion NUMBER (5) NOT NULL,
    sueldo NUMBER (5) NOT NULL,
    id_comuna NUMBER (5) NOT NULL,
    id_genero VARCHAR2 (3),
    id_estado_civil VARCHAR2 (2),
    id_empresa NUMBER (2) NOT NULL,
    encargado_rut NUMBER (8),
    CONSTRAINT pk_rutpersona PRIMARY KEY (rut_persona),
    CONSTRAINT fk_personal_comuna FOREIGN KEY (id_comuna) REFERENCES Comuna (id_comuna),
    CONSTRAINT fk_personal_genero FOREIGN KEY (id_genero) REFERENCES Genero (id_genero),
    CONSTRAINT fk_personal_estcivil FOREIGN KEY (id_estado_civil) REFERENCES Estado_Civil (id_estado_civil),
    CONSTRAINT fk_personal_empresa FOREIGN KEY (id_empresa) REFERENCES Compañia (id_empresa),
    CONSTRAINT fk_personal_encargadorut FOREIGN KEY (encargado_rut) REFERENCES Personal (rut_persona)
);

--Agregados a la tabla Personal por bases del modelo de negocio.
 ALTER TABLE Personal ADD CONSTRAINT uk_personal_email UNIQUE (email);  
 
 ALTER TABLE Personal ADD CONSTRAINT ck_personal_dv CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE Personal ADD CONSTRAINT ck_personal_sueldo CHECK (sueldo >= 450000);

---------------------------------------------------------------------------------------------------------------------------------

--Poblamiento de tabla Region
INSERT INTO Region (nombre_region) VALUES ('Arica');
INSERT INTO Region (nombre_region) VALUES ('Tarapacá');
INSERT INTO Region (nombre_region) VALUES ('Antofagasta');
INSERT INTO Region (nombre_region) VALUES ('Atacama');
INSERT INTO Region (nombre_region) VALUES ('Coquimbo');
INSERT INTO Region (nombre_region) VALUES ('Valparaíso');
INSERT INTO Region (nombre_region) VALUES ('Metropolitana');
INSERT INTO Region (nombre_region) VALUES ('O’Higgins');
INSERT INTO Region (nombre_region) VALUES ('Maule');
INSERT INTO Region (nombre_region) VALUES ('Ñuble');
INSERT INTO Region (nombre_region) VALUES ('Biobío');
INSERT INTO Region (nombre_region) VALUES ('La Araucanía');
INSERT INTO Region (nombre_region) VALUES ('Los Ríos');
INSERT INTO Region (nombre_region) VALUES ('Los Lagos');
INSERT INTO Region (nombre_region) VALUES ('Aysén');
INSERT INTO Region (nombre_region) VALUES ('Magallanes');

--Poblamiento de la tabla Comuna

ALTER TABLE Comuna MODIFY id_comuna DROP IDENTITY;

CREATE SEQUENCE seq_comuna START WITH 1101 INCREMENT BY 6;

INSERT INTO Comuna VALUES (seq_comuna.nextval,'Santiago', 19);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Providencia', 19);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Maipu', 19);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Puente Alto', 19);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Valparaiso',17);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Viña del mar',17);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Concon',17);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Antofagasta',11);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Calama',11);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Punta Arenas',37);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Chillan',25);
INSERT INTO Comuna VALUES (seq_comuna.nextval,'Iquique',9);

--Poblamiento de la tabla Idioma
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Español');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Ingles');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Frances');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Italiano');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Alemán');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Portugués');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Ruso');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Arabe');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Japones');
INSERT INTO Idioma (nomnbre_idioma) VALUES ('Chino mandarin');

--Poblamiento de la tabla Compañia.

ALTER TABLE Compañia MODIFY id_empresa DROP IDENTITY;

CREATE SEQUENCE seq_compañia START WITH 10 INCREMENT BY 5;

INSERT INTO Compañia VALUES (seq_compañia.nextval,'Lolita Poket','Florencia', 745, 1850000, 0.5 ,1101,19);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Casa Alonsa','Carmen', 99, 1850000, 0.8 ,1113,19);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Placard','Von Schroders', 273, 1450000, 1.5 ,1131,17);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Bestias','Alto Reñaca', 1125, 2850000, 0.5 ,1137,17);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Froens','Amapolas', 2227, 3750000, 2 ,1155,37);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Mi Placard','Vicuña Mackena', 104, 2150000, 1.3 ,1149,11);
INSERT INTO Compañia VALUES (seq_compañia.nextval,'Raindort','Vega 2', 369, 1000000, 0.3 ,1167,9);

-------------------------------------------------------------------------------------------------------------------------------

--VISUALIZACION DE DATOS 

/* Informe 1: El departamento encargado del personal, te solicita un informe con la información de todas las empresas pertenecientes
a Holding Carpenter SPA. Se requiere que el informe incluya los siguientes datos: El nombre de la empresa, La dirección completa, 
La renta promedio de cada una y La simulación de la renta promedio aplicando el porcentaje de aumento correspondiente.*/


SELECT 
renta_promedio*pct_aumento AS "Simulacion de renta" 
FROM Compañia;

SELECT 
nombre_empresa AS "Nombre Empresa",
calle || ' ' || numeracion as "Direccion",
renta_promedio AS "Renta Promedio",
renta_promedio + renta_promedio*pct_aumento AS "Simulacion de renta" 
FROM Compañia
ORDER BY 
    "Renta Promedio" DESC,
    nombre_empresa ASC;


/* Informe 2: Para proponer una mejora salarial al personal de las empresas del holding, se requiere realizar una nueva simulación. Debes añadir un 15% adicional a los porcentajes actualmente registrados en la base de datos.
El listado debe incluir los siguientes datos: 
•	El ID de la empresa
•	El nombre de la empresa
•	La renta promedio actual
•	El porcentaje aumentado en 15%
•	La renta promedio incrementada, es decir, la renta aumentada tras aplicar el porcentaje adicional.*/


SELECT 
id_empresa AS "Codigo",
nombre_empresa AS "Empresa",
renta_promedio AS "Prom Renta Actual",
pct_aumento * (15/100) + pct_aumento AS "PCT aumentado en 15%",
renta_promedio * (pct_aumento * (15/100) + pct_aumento)+ renta_promedio AS "Renta aumentada"
FROM Compañia
ORDER BY 
    renta_promedio ASC, 
    nombre_empresa DESC;


SELECT 
pct_aumento AS "%",
pct_aumento * (15/100) + pct_aumento AS "PCT aumentado en 15%"
FROM Compañia;


























