Prompt
Prompt Creando tabla t_ciudades
Prompt
/**********************************************************************************/
CREATE TABLE t_ciudades
(
    ciud_pais         NUMBER(3)
   ,ciud_departamento NUMBER(4)
   ,ciud_ciud         NUMBER(5)
   ,ciud_nombre       VARCHAR2(80) CONSTRAINT nn_t_ciudades_nmbr NOT NULL
)
TABLESPACE SYSTEM;