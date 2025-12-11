Prompt
Prompt Creando tabla t_companias
Prompt
/**********************************************************************************/
CREATE TABLE t_companias
(
    comp_comp    VARCHAR2(20) 
   ,comp_nombre  VARCHAR2(80) CONSTRAINT nn_t_companias_nmbr  NOT NULL
   ,comp_fec_cre DATE         CONSTRAINT nn_t_companias_fecre NOT NULL
   ,comp_logo    BLOB         DEFAULT EMPTY_BLOB()
)
TABLESPACE SYSTEM;