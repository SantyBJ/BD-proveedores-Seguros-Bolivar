Prompt
Prompt Creando tabla t_historico_empl
Prompt
/**********************************************************************************/
CREATE TABLE t_historico_empl
(
    hsem_empleado     NUMBER(20)
   ,hsem_hsem         NUMBER(4)
   ,hsem_usua_cambio  VARCHAR(20)          CONSTRAINT nn_t_historico_empl_usua NOT NULL
   ,hsem_cambio_abrev VARCHAR(100)         CONSTRAINT nn_t_historico_empl_cbav NOT NULL
   ,hsem_desc_cambio  VARCHAR(3000)        CONSTRAINT nn_t_historico_empl_desc NOT NULL
   ,hsem_fecha_cambio DATE DEFAULT SYSDATE CONSTRAINT nn_t_historico_empl_fech NOT NULL
)
TABLESPACE SYSTEM;