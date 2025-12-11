Prompt
Prompt Creando tabla t_paises
Prompt
/**********************************************************************************/
CREATE TABLE t_paises
(
    pais_pais   NUMBER(3) 
   ,pais_nombre VARCHAR2(80) CONSTRAINT nn_t_paises_nmbr NOT NULL
)
TABLESPACE SYSTEM;