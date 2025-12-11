Prompt
Prompt Agregando clave primaria a la tabla t_prov_x_comp
Prompt
/**********************************************************************************/
ALTER TABLE t_prov_x_comp ADD CONSTRAINT pk_t_prov_x_comp PRIMARY KEY (prcp_prov, prcp_comp);