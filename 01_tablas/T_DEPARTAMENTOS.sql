Prompt
Prompt Creando tabla t_departamentos
Prompt
/**********************************************************************************/
CREATE TABLE t_departamentos
(
    dpto_pais   NUMBER(3)
   ,dpto_dpto   NUMBER(4)
   ,dpto_nombre VARCHAR2(80) CONSTRAINT nn_t_departamentos_nmbr NOT NULL
)
TABLESPACE SYSTEM;