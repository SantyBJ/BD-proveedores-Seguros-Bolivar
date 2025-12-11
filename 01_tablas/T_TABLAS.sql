Prompt
Prompt Creando tabla t_tablas
Prompt
/**********************************************************************************/
CREATE TABLE t_tablas
(
    tbla_tbla   VARCHAR2(25)
   ,tbla_modulo VARCHAR2(30) CONSTRAINT nn_t_tablas_desc NOT NULL
)
TABLESPACE SYSTEM