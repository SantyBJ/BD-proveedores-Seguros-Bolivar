Prompt
Prompt Agregando constraint(s) a la tabla t_proveedores
Prompt
/**********************************************************************************/
ALTER TABLE t_proveedores ADD CONSTRAINT fk_t_proveedores_t_ciudades       FOREIGN KEY (prov_ciud, prov_dpto, prov_pais)   REFERENCES t_ciudades (ciud_ciud, ciud_departamento, ciud_pais);
ALTER TABLE t_proveedores ADD CONSTRAINT fk_t_proveedores_t_subcategoria   FOREIGN KEY (prov_subcategoria, prov_categoria) REFERENCES t_subcategorias (sbcg_sbcg, sbcg_categoria);
ALTER TABLE t_proveedores ADD CONSTRAINT fk_t_proveedores_t_contactos      FOREIGN KEY (prov_contacto)                     REFERENCES t_contactos (ctos_ctos);
ALTER TABLE t_proveedores ADD CONSTRAINT fk_t_proveedores_t_contactos_otro FOREIGN KEY (prov_otro_cont)                    REFERENCES t_contactos (ctos_ctos);
ALTER TABLE t_proveedores ADD CONSTRAINT fk_t_proveedores_t_roles          FOREIGN KEY (prov_rol)                          REFERENCES t_roles (role_role);
ALTER TABLE t_proveedores ADD CONSTRAINT uk_t_proveedores_usuario UNIQUE (prov_usuario);
ALTER TABLE t_proveedores ADD CONSTRAINT ch_t_proveedores_tppr CHECK (prov_tipo_prov IN ('N', 'J', 'E'));
ALTER TABLE t_proveedores ADD CONSTRAINT ch_t_proveedores_estd CHECK (prov_estado IN ('A', 'I', 'Q'));
ALTER TABLE t_proveedores ADD CONSTRAINT ch_t_proveedores_tamn CHECK (prov_tamano IN ('C' ,'P', 'M', 'G'));
ALTER TABLE t_proveedores ADD CONSTRAINT ch_t_proveedores_acsp CHECK (prov_acceso_prtl IN ('S', 'N'));
ALTER TABLE t_proveedores ADD CONSTRAINT ch_t_proveedores_fhul CHECK (prov_ultfec_fact IN (0, 1, 2));