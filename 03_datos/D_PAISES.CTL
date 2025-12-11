LOAD DATA
CHARACTERSET UTF8
INFILE *
APPEND INTO TABLE GS_PROV.T_PAISES
FIELDS TERMINATED BY ";" OPTIONALLY ENCLOSED BY '"'
(
    PAIS_PAIS  
   ,PAIS_NOMBRE
)
BEGINDATA
1;Colombia
2;Estados Unidos de America
3;Canadá
4;España
5;Francia
6;Italia
7;México
8;Panamá
9;Argentina
10;Chile
11;Cuba
12;Puerto Rico