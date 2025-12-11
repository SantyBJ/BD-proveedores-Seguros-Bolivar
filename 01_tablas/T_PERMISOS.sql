Prompt
Prompt Creando tabla t_permisos
Prompt
/**********************************************************************************/
CREATE TABLE t_permisos
(
    pmso_pmso       VARCHAR2(2)
   ,pmso_descipcion VARCHAR2(80) CONSTRAINT nn_t_permisos_desc NOT NULL
)
TABLESPACE SYSTEM