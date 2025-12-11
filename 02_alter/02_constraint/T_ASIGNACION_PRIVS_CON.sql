Prompt
Prompt Agregando constraint(s) a la tabla t_asignacion_privs
Prompt
/**********************************************************************************/
ALTER TABLE t_asignacion_privs ADD CONSTRAINT fk_t_asignacion_privs_t_roles    FOREIGN KEY (priv_rol)     REFERENCES t_roles (role_role);
ALTER TABLE t_asignacion_privs ADD CONSTRAINT fk_t_asignacion_privs_t_modulos  FOREIGN KEY (priv_modulo)  REFERENCES t_modulos (modl_modl);
ALTER TABLE t_asignacion_privs ADD CONSTRAINT fk_t_asignacion_privs_t_permisos FOREIGN KEY (priv_permiso) REFERENCES t_permisos (pmso_pmso);
-- ALTER TABLE t_asignacion_privs ADD CONSTRAINT uk_t_asignacion_privs_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_asignacion_privs ADD CONSTRAINT ch_t_asignacion_privs_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));