Prompt
Prompt Creando tabla t_historico_prov
Prompt
/**********************************************************************************/
CREATE TABLE t_historico_prov
(
    hspr_proveedor    VARCHAR2(20)
   ,hspr_hspr         NUMBER(4)
   ,hspr_usua_cambio  VARCHAR(20)          CONSTRAINT nn_t_historico_prov_usua NOT NULL
   ,hspr_cambio_abrev VARCHAR(100)         CONSTRAINT nn_t_historico_prov_cbav NOT NULL
   ,hspr_desc_cambio  VARCHAR(3000)        CONSTRAINT nn_t_historico_prov_desc NOT NULL
   ,hspr_fecha_cambio DATE DEFAULT SYSDATE CONSTRAINT nn_t_historico_prov_fech NOT NULL
)
TABLESPACE SYSTEM;