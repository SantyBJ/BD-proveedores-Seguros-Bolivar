Prompt
Prompt Creando tabla t_prov_x_comp
Prompt
/**********************************************************************************/
CREATE TABLE t_prov_x_comp
(
    prcp_prov    VARCHAR2(20) 
   ,prcp_comp    VARCHAR2(20) 
   ,prcp_fec_aud DATE DEFAULT SYSDATE CONSTRAINT nn_t_prov_x_comp_feccre NOT NULL
)
TABLESPACE SYSTEM