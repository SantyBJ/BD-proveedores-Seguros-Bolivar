Prompt
Prompt Agregando clave primaria a la tabla t_historico_prov
Prompt
/**********************************************************************************/
ALTER TABLE t_historico_prov ADD CONSTRAINT pk_t_historico_prov PRIMARY KEY (hspr_proveedor, hspr_hspr);