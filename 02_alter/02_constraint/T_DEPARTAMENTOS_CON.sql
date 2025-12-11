Prompt
Prompt Agregando constraint(s) a la tabla t_departamentos
Prompt
/**********************************************************************************/
ALTER TABLE t_departamentos ADD CONSTRAINT fk_t_departamentos_t_paises FOREIGN KEY (dpto_pais) REFERENCES t_paises (pais_pais);
-- ALTER TABLE t_departamentos ADD CONSTRAINT uk_t_departamentos_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_departamentos ADD CONSTRAINT ch_t_departamentos_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));