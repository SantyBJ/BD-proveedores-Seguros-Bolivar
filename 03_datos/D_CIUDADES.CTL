LOAD DATA
CHARACTERSET UTF8
INFILE *
APPEND INTO TABLE GS_PROV.T_CIUDADES
FIELDS TERMINATED BY ";" OPTIONALLY ENCLOSED BY '"'
(
    CIUD_PAIS
   ,CIUD_DEPARTAMENTO
   ,CIUD_CIUD
   ,CIUD_NOMBRE
)
BEGINDATA
1;1;1;Bogotá D.C
1;2;1;Leticia
1;2;2;Puerto Nariño
1;3;1;Medellín
1;3;2;San Pedro de Urabá
1;3;3;Bello
1;3;4;Itagüí
1;4;1;Arauca
1;4;2;Puerto Rondón
1;5;1;Barranquilla
1;5;2;Malambo
1;5;3;Sabanagrande
1;5;4;Soledad
1;6;1;Cartagena de Indias
1;6;2;Cordoba
1;6;3;Santa Rosa
1;7;1;Tunja
1;7;2;El Cocuy
1;7;3;Guacamayas
1;7;4;Puerto Boyaca
1;8;1;Manizales
1;8;2;Chinchiná
1;9;1;Florencia
1;9;2;San Vicente del Caguán
1;10;1;Yopal
1;10;2;Paz de Ariporo
1;10;3;San Luis de Palenque
1;11;1;Popayán
1;11;2;Florencia
1;11;3;Santander de Quilichao
1;12;1;Valledupar
1;12;2;Pueblo Bello
1;13;1;Quibdó
1;13;2;Riosucio
1;13;3;Unión Panamericana
1;14;1;Montería
1;14;2;Ciénaga de Oro
1;14;3;San Bernardo del Viento
1;15;1;Soacha
1;15;2;Chía
1;15;3;Sopó
1;15;4;Zipaquirá
1;15;5;Mosquera
1;15;6;Funza
1;15;7;Choachí
1;15;8;Nemocón
1;15;9;La Calera
1;15;10;Cota
1;15;11;Guacsca
1;15;12;Facatativá
1;15;13;Madrid
1;15;14;Ubalá
1;15;15;Gachetá
1;16;1;Inírida
1;16;2;Puerto Colombia
1;17;1;San José del Guaviare
1;17;2;Miraflores
1;18;1;Neiva
1;18;2;Altamira
1;18;3;San Agustín
1;19;1;Riohacha
1;19;2;Barrancas
1;20;1;Santa Marta
1;20;2;Guamal
1;20;3;Nueva Granada
1;21;1;Villavicencio
1;21;2;Acacías
1;21;3;Cumaral
1;21;4;Guamal
1;21;5;La Macarena
1;21;6;Granada
1;21;7;Puerto López
1;21;8;Restrepo
1;22;1;Pasto
1;22;2;Santa Bárbara
1;22;3;Guachucal
1;22;4;Tumaco
1;23;1;Cúcuta
1;23;2;San Cayetano
1;23;3;San Calixto
1;24;1;Mocoa
1;24;2;Puerto Caicedo
1;24;3;"	San Francisco"
1;25;1;Armenia
1;25;2;Quimbaya
1;26;1;Pereira
1;26;2;Santa Rosa de Cabal
1;27;1;San Andrés
1;27;2;Providencia
1;27;3;Santa Catalina
1;28;1;Bucaramanga
1;28;2;Barrancabermeja
1;28;3;Floridablanca
1;28;4;Guadalupe
1;29;1;Sincelejo
1;29;2;Buenavista
1;29;3;Sucre
1;30;1;Ibagué
1;30;2;Melgar
1;30;3;Mariquita
1;30;4;Cunday
1;30;5;Honda
1;31;1;Cali
1;31;2;Jamundí
1;31;3;Buenaventura
1;31;4;Florida
1;31;5;Palmira
1;32;1;Mitú
1;32;2;Carurú
1;33;1;Puerto Carreño
1;33;2;Cumaribo
2;1;1;Montgomery
2;2;1;Juneau
2;3;1;Phoenix
2;4;1;Little Rock
2;5;1;Sacramento
2;6;1;Denver
2;7;1;Hartford
2;8;1;Dover
2;9;1;Tallahassee
2;10;1;Atlanta
2;11;1;Honolulu
2;12;1;Boise
2;13;1;Springfield
2;14;1;Indianápolis
2;15;1;Des Moines
2;16;1;Topeka
2;17;1;Frankfort
2;18;1;Baton Rouge
2;19;1;Augusta
2;20;1;Annapolis
2;21;1;Boston
2;22;1;Lansing
2;23;1;Saint Paul
2;24;1;Jackson
2;25;1;Jefferson City
2;26;1;Helena
2;27;1;Lincoln
2;28;1;Carson City
2;29;1;Concord
2;30;1;Trenton
2;31;1;Santa Fe
2;32;1;Albany
7;1;1;Aguascalientes
7;2;1;Mexicali
7;3;1;La Paz
7;4;1;San Francisco de Campeche
7;5;1;Tuxtla Gutiérrez
7;6;1;Chihuahua
7;7;1;Ciudad de México
7;8;1;Saltillo
7;9;1;Colima
7;10;1;Durango
7;11;1;Guanajuato
7;12;1;Chilpancingo de los Bravo
7;13;1;Pachuca de Soto
7;14;1;Guadalajara
7;15;1;Toluca de Lerdo
7;16;1;Morelia
7;17;1;Cuernavaca
7;18;1;Tepic
7;19;1;Monterrey
7;20;1;Oaxaca de Juárez
7;21;1;Puebla de Zaragoza
7;22;1;Santiago de Querétaro
7;23;1;Chetumal
7;24;1;San Luis Potosí
7;25;1;Culiacán Rosales
7;26;1;Hermosillo
7;27;1;Villahermosa
7;28;1;Ciudad Victoria
7;29;1;Tlaxcala de Xicohténcatl
7;30;1;Xalapa-Enríquez
7;31;1;Mérida
9;1;1;La Plata
9;2;1;San Fernando del Valle de Catamarca
9;3;1;Resistencia
9;4;1;Rawson
9;5;1;Ciudad Autónoma de Buenos Aires
9;6;1;Córdoba
9;7;1;Corrientes
9;8;1;Paraná
9;9;1;Formosa
9;10;1;San Salvador de Jujuy
9;11;1;Santa Rosa
9;12;1;La Rioja
9;13;1;Mendoza
9;14;1;Posadas
9;15;1;Neuquén
9;16;1;Viedma
9;17;1;Salta
9;18;1;San Juan
9;19;1;San Luis
9;20;1;Río Gallegos
9;21;1;Santa Fe
9;22;1;Santiago del Estero
9;23;1;Ushuaia
9;24;1;San Miguel de Tucumán
4;1;1;Sevilla
4;2;1;Zaragoza
4;3;1;Oviedo
4;4;1;Palma
4;5;1;Santa Cruz de Tenerife
4;6;1;Santander
4;7;1;Toledo
4;8;1;Valladolid
4;9;1;Barcelona
4;10;1;Valencia
4;11;1;Mérida
4;12;1;Santiago de Compostela
4;13;1;Madrid
4;14;1;Murcia
4;15;1;Pamplona
4;16;1;Vitoria
4;17;1;Logroño