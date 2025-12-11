Prompt
Prompt Agregando indice(s) a la tabla t_proveedores
Prompt
/**********************************************************************************/
CREATE INDEX t_proveedores_estd ON t_proveedores (prov_estado)
LOGGING
TABLESPACE SYSTEM
NOPARALLEL;

CREATE INDEX t_proveedores_cate ON t_proveedores (prov_subcategoria, prov_categoria)
LOGGING
TABLESPACE SYSTEM
NOPARALLEL;