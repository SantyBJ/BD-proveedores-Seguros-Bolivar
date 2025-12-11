prompt
prompt VIEW: v_provs_x_est_y_crga
prompt
CREATE OR REPLACE FORCE VIEW v_provs_x_est_y_crga
                                    (
                                        prov_crga
                                       ,prov_sbcg
                                       ,nro_provs_act
                                       ,nro_provs_cot
                                    )
AS
SELECT cgra_nombre
      ,sbcg_nombre
      ,q_proveedores.obtener_provs_x_est_y_cgra('A', sbcg_sbcg, cgra_cgra) AS nro_provs_act
      ,q_proveedores.obtener_provs_x_est_y_cgra('Q', sbcg_sbcg, cgra_cgra) AS nro_provs_cot
  FROM t_proveedores
      ,t_subcategorias
      ,t_categorias
 WHERE prov_subcategoria  = sbcg_sbcg
   AND prov_categoria     = sbcg_categoria
   AND prov_categoria     = cgra_cgra
GROUP BY cgra_nombre, sbcg_nombre, sbcg_sbcg, cgra_cgra
/