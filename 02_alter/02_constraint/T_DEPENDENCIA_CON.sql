Prompt
Prompt Agregando constraint(s) a la tabla t_dependencia
Prompt
/**********************************************************************************/
ALTER TABLE t_dependencia ADD CONSTRAINT fk_t_dependencia_t_area FOREIGN KEY (dpnc_area) REFERENCES t_area (area_area);
-- ALTER TABLE t_dependencia ADD CONSTRAINT uk_t_dependencia_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_dependencia ADD CONSTRAINT ch_t_dependencia_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));