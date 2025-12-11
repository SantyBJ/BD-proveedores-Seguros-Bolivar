Prompt
Prompt Agregando constraint(s) a la tabla t_empleados
Prompt
/**********************************************************************************/
ALTER TABLE t_empleados ADD CONSTRAINT fk_t_empleados_t_ciudades_nac FOREIGN KEY (empl_ciudad_nac, empl_dptmnto_nac, empl_pais_nac) REFERENCES t_ciudades (ciud_ciud, ciud_departamento, ciud_pais);
ALTER TABLE t_empleados ADD CONSTRAINT fk_t_empleados_t_ciudades_res FOREIGN KEY (empl_ciudad_res, empl_dptmnto_res, empl_pais_res) REFERENCES t_ciudades (ciud_ciud, ciud_departamento, ciud_pais);
ALTER TABLE t_empleados ADD CONSTRAINT fk_t_empleados_t_dependencia  FOREIGN KEY (empl_dependencia, empl_area)                      REFERENCES t_dependencia (dpnc_dpnc, dpnc_area);
ALTER TABLE t_empleados ADD CONSTRAINT fk_t_empleados_t_roles        FOREIGN KEY (empl_rol)                                         REFERENCES t_roles (role_role);
ALTER TABLE t_empleados ADD CONSTRAINT fk_t_empleados_t_cargos       FOREIGN KEY (empl_cargo)                                       REFERENCES t_cargos (crgo_crgo);
ALTER TABLE t_empleados ADD CONSTRAINT uk_t_empleados_usuario UNIQUE (empl_usuario);
ALTER TABLE t_empleados ADD CONSTRAINT ch_t_empleados_tpdc CHECK (empl_tipo_documento IN ('CC', 'TI', 'RC', 'CE', 'CI', 'DN'));
ALTER TABLE t_empleados ADD CONSTRAINT ch_t_empleados_estd CHECK (empl_estado IN ('A', 'P', 'S', 'V', 'T'));