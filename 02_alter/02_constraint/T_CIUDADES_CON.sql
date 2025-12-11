Prompt
Prompt Agregando constraint(s) a la tabla t_ciudades
Prompt
/**********************************************************************************/
ALTER TABLE t_ciudades ADD CONSTRAINT fk_t_ciudades_t_departamentos FOREIGN KEY (ciud_pais, ciud_departamento) REFERENCES t_departamentos (dpto_pais, dpto_dpto);
-- ALTER TABLE t_ciudades ADD CONSTRAINT uk_t_ciudades_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_ciudades ADD CONSTRAINT ch_t_ciudades_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));