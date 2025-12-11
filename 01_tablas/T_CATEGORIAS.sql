Prompt
Prompt Creando tabla t_categorias
Prompt
/**********************************************************************************/
CREATE TABLE t_categorias
(
    cgra_cgra   NUMBER(3) 
   ,cgra_nombre VARCHAR2(80) CONSTRAINT nn_t_categorias_nmbr NOT NULL
)
TABLESPACE SYSTEM;