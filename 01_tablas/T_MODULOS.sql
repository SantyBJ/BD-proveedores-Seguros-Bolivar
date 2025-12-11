Prompt
Prompt Creando tabla t_modulos
Prompt
/**********************************************************************************/
CREATE TABLE t_modulos
(
    modl_modl        VARCHAR2(30)
   ,modl_descripcion VARCHAR2(80) CONSTRAINT nn_t_modulos_desc NOT NULL
)
TABLESPACE SYSTEM