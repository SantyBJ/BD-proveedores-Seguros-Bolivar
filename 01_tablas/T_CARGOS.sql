Prompt
Prompt Creando tabla t_cargos
Prompt
/**********************************************************************************/
CREATE TABLE t_cargos
(
    crgo_crgo   NUMBER(5)
   ,crgo_nombre VARCHAR2(80) CONSTRAINT nn_t_cargos_nmbr NOT NULL
)
TABLESPACE SYSTEM;