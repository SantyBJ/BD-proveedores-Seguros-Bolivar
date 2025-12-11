Prompt
Prompt Agregando clave primaria a la tabla t_ciudades
Prompt
/**********************************************************************************/
ALTER TABLE t_ciudades ADD CONSTRAINT pk_t_ciudades PRIMARY KEY (ciud_pais, ciud_departamento, ciud_ciud);