Prompt
Prompt Agregando clave primaria a la tabla t_asignacion_privs
Prompt
/**********************************************************************************/
ALTER TABLE t_asignacion_privs ADD CONSTRAINT pk_t_asignacion_privs PRIMARY KEY (priv_rol, priv_modulo, priv_permiso);