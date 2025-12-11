prompt
prompt VIEW: v_porcentajes_x_cgra
prompt
CREATE OR REPLACE FORCE VIEW v_porcentajes_x_cgra
                                    (
                                        prov_cgra
                                       ,prov_porc_x_cgra
                                    )
AS
SELECT cgra_nombre
      ,ROUND((COUNT(*)/q_proveedores.obtener_nro_provs) * 100, 3)
  FROM t_proveedores
      ,t_categorias
 WHERE prov_categoria = cgra_cgra
   AND prov_estado   != 'I'
GROUP BY cgra_cgra, cgra_nombre
/