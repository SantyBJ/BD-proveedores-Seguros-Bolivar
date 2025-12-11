LOAD DATA
CHARACTERSET UTF8
INFILE *
APPEND INTO TABLE GS_PROV.T_DEPARTAMENTOS
FIELDS TERMINATED BY ";" OPTIONALLY ENCLOSED BY '"'
(
    DPTO_PAIS
   ,DPTO_DPTO
   ,DPTO_NOMBRE
)
BEGINDATA
1;1;Bogotá D.C
1;2;Amazonas
1;3;Antioquia
1;4;Arauca
1;5;Atlántico
1;6;Bolívar
1;7;Boyacá
1;8;Caldas
1;9;Caquetá
1;10;Casanare
1;11;Cauca
1;12;Cesar
1;13;Chocó
1;14;Córdoba
1;15;Cundinamarca
1;16;Guainía
1;17;Guaviare
1;18;Huila
1;19;La Guajira
1;20;Magdalena
1;21;Meta
1;22;Nariño
1;23;Norte de Santander
1;24;Putumayo
1;25;Quindío
1;26;Risarald
1;27;San Andrés y providencia
1;28;Santander
1;29;Sucre
1;30;Tolima
1;31;Valle del cauca
1;32;Vaupés
1;33;Vichada
2;1;Alabama
2;2;Alaska
2;3;Arizona
2;4;Arkansas
2;5;California
2;6;Colorado
2;7;Connecticut
2;8;Delaware
2;9;Florida
2;10;Georgia
2;11;Hawái
2;12;Idaho
2;13;Illinois
2;14;Indiana
2;15;Iowa
2;16;Kansas
2;17;Kentucky
2;18;Luisiana
2;19;Maine
2;20;Maryland
2;21;Massachusetts
2;22;Michigan
2;23;Minnesota
2;24;Misisipi
2;25;Misuri
2;26;Montana
2;27;Nebraska
2;28;Nevada
2;29;New Hampshire
2;30;Nueva Jersey
2;31;Nuevo México
2;32;Nueva York
7;1;Aguascalientes
7;2;Baja California
7;3;Baja California Sur
7;4;Campeche
7;5;Chiapas
7;6;Chihuahua
7;7;Ciudad de México
7;8;Coahuila de Zaragoza
7;9;Colima
7;10;Durango
7;11;Guanajuato
7;12;Guerrero
7;13;Hidalgo
7;14;Jalisco
7;15;México
7;16;Michoacán de Ocampo
7;17;Morelos
7;18;Nayarit
7;19;Nuevo León
7;20;Oaxaca
7;21;Puebla
7;22;Querétaro
7;23;Quintana Roo
7;24;San Luis Potosí
7;25;Sinaloa
7;26;Sonora
7;27;Tabasco
7;28;Tamaulipas
7;29;Tlaxcala
7;30;Veracruz de Ignacio de la Llave
7;31;Yucatán
9;1;Buenos Aires
9;2;Catamarca
9;3;Chaco
9;4;Chubut
9;5;Ciudad Autónoma de Buenos Aires
9;6;Córdoba
9;7;Corrientes
9;8;Entre Ríos
9;9;Formosa
9;10;Jujuy
9;11;La Pampa
9;12;La Rioja
9;13;Mendoza
9;14;Misiones
9;15;Neuquén
9;16;Río Negro
9;17;Salta
9;18;San Juan
9;19;San Luis
9;20;Santa Cruz
9;21;Santa Fe
9;22;Santiago del Estero
9;23;Tierra del Fuego, Antártida e Islas del Atlántico Sur
9;24;Tucumán
4;1;Andalucía
4;2;Aragón
4;3;Asturias
4;4;Islas Baleares
4;5;Canarias
4;6;Cantabria
4;7;Castilla-La Mancha
4;8;Castilla y León
4;9;Cataluña
4;10;Comunidad Valenciana
4;11;Extremadura
4;12;Galicia
4;13;Madrid
4;14;Murcia
4;15;Navarra
4;16;País Vasco
4;17;La Rioja