LOAD DATA
CHARACTERSET UTF8
INFILE *
APPEND INTO TABLE GS_PROV.T_MODULOS
FIELDS TERMINATED BY ";" OPTIONALLY ENCLOSED BY '"'
(
    MODL_MODL
   ,MODL_DESCRIPCION
)
BEGINDATA
PROVEEDORES;Información de los proveedores
CATEGORIAS PROVEEDORES;Diferentes categorias y Subcategorias
COMPANIAS;Información sobre las compañias de Seguros Bolivar
AUDITORIA;Consulta de todos los modulos
LOCALIDADES;Parametrizacion de paises, departamentos y ciudades
EMPLEADOS;Información sobre los empleados en el sistema
AREAS;Areas operativas de Seguros Bolivar
GESTION_BD;Acceso a todos los modulos
ROLES_Y_PERMISOS;Información de Roles, permisos y privilegios