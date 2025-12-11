Prompt
Prompt Agregando constraint(s) a la tabla t_tablas
Prompt
/**********************************************************************************/
ALTER TABLE t_tablas ADD CONSTRAINT fk_t_tablas_t_modulo FOREIGN KEY (tbla_modulo) REFERENCES t_modulos (modl_modl);
-- ALTER TABLE t_tablas ADD CONSTRAINT uk_t_tablas_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_tablas ADD CONSTRAINT ch_t_tablas_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));