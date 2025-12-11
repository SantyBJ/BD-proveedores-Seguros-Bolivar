LOAD DATA
CHARACTERSET UTF8
INFILE *
APPEND INTO TABLE GS_PROV.T_ROLES
FIELDS TERMINATED BY ";" OPTIONALLY ENCLOSED BY '"'
(
    ROLE_ROLE
   ,ROLE_DESCIPCION
)
BEGINDATA
ROL_PROVEEDOR;Proveedores del sistema pueden consultar/altetar su informacion
ROL_COTIZADOR;Empleados cotizadores del area de compras consultan/alteran informacion de proveedores
ROL_AUDITOR;Auditores pueden consultar el historial de proveedores y otra información relevante para garantizar buen uso
ROL_GERENTE;Gerentes consultan informes importantes sobre proveedores y pueden alterar informacion de todos los modulos excepto auditoria
ROL_GESTOR_BD;Es un desarrollador que puede realizar operaciones de BDA
ROL_ESTANDAR_COMPRAS;Usuario Estandar del area de compas