Prompt
Prompt Creando tabla t_area
Prompt
/**********************************************************************************/
CREATE TABLE t_area
(
    area_area        NUMBER(3)
   ,area_nombre      VARCHAR2(80) CONSTRAINT nn_t_gerencia_nmbr NOT NULL
)
TABLESPACE SYSTEM