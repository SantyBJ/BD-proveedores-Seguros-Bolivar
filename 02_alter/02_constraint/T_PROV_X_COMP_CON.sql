Prompt
Prompt Agregando constraint(s) a la tabla t_prov_x_comp
Prompt
/**********************************************************************************/
ALTER TABLE t_prov_x_comp ADD CONSTRAINT fk_t_prov_x_comp_t_companias FOREIGN KEY (prcp_comp) REFERENCES t_companias (comp_comp);
ALTER TABLE t_prov_x_comp ADD CONSTRAINT fk_t_prov_x_comp_t_proveedores FOREIGN KEY (prcp_prov) REFERENCES t_proveedores (prov_prov);
-- ALTER TABLE t_prov_x_comp ADD CONSTRAINT uk_t_prov_x_comp_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_prov_x_comp ADD CONSTRAINT ch_t_prov_x_comp_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));