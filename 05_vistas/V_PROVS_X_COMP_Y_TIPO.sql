prompt
prompt VIEW: v_provs_x_comp_y_tipo
prompt
CREATE OR REPLACE FORCE VIEW v_provs_x_comp_y_tipo
                                    (
                                        prov_nit
                                       ,tipo_prov
                                       ,prov_razon_social
                                       ,prov_nombre
                                       ,prov_ciudad
                                       ,prov_categoria
                                       ,prov_compania
                                       ,prov_ultfec_fact
                                       ,prov_acceso_prtl
                                    )
AS
SELECT prov_prov
      ,DECODE(
                 prov_tipo_prov
                 ,'N', 'PROVEEDOR NATURAL'
                 ,'J', 'PROVEEDOR JURIDICO'
                 ,'E', 'PROVEEDOR EXTRANJERO'
                     , 'SIN DEFINIR'
             ) AS prov_tipo_prov
      ,prov_razon_social
      ,prov_nombre
      ,ciud_nombre
      ,cgra_nombre
      ,comp_nombre
      ,DECODE(
                 TO_CHAR(prov_ultfec_fact)
                 ,'0' , 'ULTIMO SEMESTRE'
                 ,'1' , 'DE UNO A DOS SEMESTRES'
                 ,'2' , 'MAS DE DOS SEMESTRES'
                 ,NULL, 'NO APLICA'
                      , 'SIN DEFINIR'
             ) AS prov_ultfec_fact
      ,DECODE(
                 prov_acceso_prtl
                 ,'N' , 'SIN ACCESO AL PORTAL DE PAGOS'
                 ,'S' , 'PUEDE ACCEDER AL PORTAL DE PAGOS'
                      , 'SIN DEFINIR'
             ) AS prov_acceso_prtl
  FROM t_proveedores
      ,t_prov_x_comp
      ,t_ciudades
      ,t_categorias
      ,t_companias
 WHERE prov_prov      = prcp_prov
   AND prov_ciud      = ciud_ciud
   AND prov_dpto      = ciud_departamento
   AND prov_pais      = ciud_pais
   AND prov_categoria = cgra_cgra
   AND prcp_comp      = comp_comp
   AND prcp_comp      = NVL(q_proveedores.obtener_vg_compania, prcp_comp)
   AND prov_tipo_prov = NVL(q_proveedores.obtener_vg_tipo_prov, prov_tipo_prov)
/