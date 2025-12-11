Prompt
Prompt Creando tabla t_historico_cont
Prompt
/**********************************************************************************/
CREATE TABLE t_historico_cont
(
    hsct_contacto     NUMBER(10)
   ,hsct_hsct         NUMBER(4)
   ,hsct_usua_cambio  VARCHAR(20)          CONSTRAINT nn_t_historico_cont_usua NOT NULL
   ,hsct_cambio_abrev VARCHAR(100)         CONSTRAINT nn_t_historico_cont_cbav NOT NULL
   ,hsct_desc_cambio  VARCHAR(2000)        CONSTRAINT nn_t_historico_cont_desc NOT NULL
   ,hsct_fecha_cambio DATE DEFAULT SYSDATE CONSTRAINT nn_t_historico_cont_fech NOT NULL
)
TABLESPACE SYSTEM;