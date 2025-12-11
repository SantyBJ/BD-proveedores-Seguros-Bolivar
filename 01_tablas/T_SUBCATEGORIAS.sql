Prompt
Prompt Creando tabla t_subcategorias
Prompt
/**********************************************************************************/
CREATE TABLE t_subcategorias
(
    sbcg_categoria NUMBER(3) 
   ,sbcg_sbcg      NUMBER(4) 
   ,sbcg_nombre    VARCHAR2(200) CONSTRAINT nn_t_subcategorias_nmbr NOT NULL
)
TABLESPACE SYSTEM;