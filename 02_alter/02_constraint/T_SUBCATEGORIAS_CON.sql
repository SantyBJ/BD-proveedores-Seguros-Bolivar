Prompt
Prompt Agregando constraint(s) a la tabla t_subcategorias
Prompt
/**********************************************************************************/
ALTER TABLE t_subcategorias ADD CONSTRAINT fk_t_subcategorias_t_categorias FOREIGN KEY (sbcg_categoria) REFERENCES t_categorias (cgra_cgra);
-- ALTER TABLE t_subcategorias ADD CONSTRAINT uk_t_subcategorias_yyyy_zzzz UNIQUE (yyyy_zzzz);
-- ALTER TABLE t_subcategorias ADD CONSTRAINT ch_t_subcategorias_yyyy_zzzz CHECK (yyyy_zzzz IN ('S', 'N'));