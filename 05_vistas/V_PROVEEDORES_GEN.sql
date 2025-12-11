prompt
prompt VIEW: v_proveedores_gen
prompt
CREATE OR REPLACE FORCE VIEW v_proveedores_gen
                                    (
                                        prov_prov
                                       ,prov_tipo_prov
                                       ,prov_razon_social
                                       ,prov_nombre
                                       ,prov_estado
                                       ,prov_ciud
                                       ,prov_dpto
                                       ,prov_pais
                                       ,prov_sbcg
                                       ,prov_cgra
                                       ,prov_correo
                                       ,prov_telefono
                                       ,prov_tamano
                                       ,ctos_nomb_compl
                                       ,ctos_correo_orig
                                       ,ctos_tlfn_orig
                                       ,ctos_nomb_compl_otro
                                       ,ctos_correo_otro
                                       ,ctos_tlfn_otro
                                       ,prov_ultfec_fact
                                       ,prov_acceso_prtl
                                       ,prov_companias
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
      ,DECODE(
                 prov_estado
                 ,'A', 'ACTIVO'
                 ,'I', 'INACTIVO'
                 ,'Q', 'EN COTIZACION'
                     , 'SIN DEFINIR'
             ) AS prov_estado
      ,ciud_nombre
      ,dpto_nombre
      ,pais_nombre
      ,sbcg_nombre
      ,cgra_nombre
      ,prov_correo
      ,prov_telefono
      ,DECODE(
                 prov_tamano
                 ,'C', 'MICROPEMPRESA'
                 ,'P', 'PEQUEÑA'
                 ,'M', 'MEDIANA'
                 ,'G', 'GRANDE'
                     , 'SIN DEFINIR'
             ) AS prov_tamano
      ,(ctos_orig.ctos_nombres || ' ' || ctos_orig.ctos_apellidos) AS ctos_nomb_compl
      ,ctos_orig.ctos_correo  AS ctos_correo_orig
      ,ctos_orig.ctos_telefono AS ctos_tlfn_orig
      ,DECODE (
                 ctos_otro.ctos_nombres
                 , NULL, NULL
                       , ctos_otro.ctos_nombres || ' ' || ctos_otro.ctos_apellidos
              ) AS ctos_nomb_compl_otro
      ,ctos_otro.ctos_correo  AS ctos_correo_otro
      ,ctos_otro.ctos_telefono AS ctos_tlfn_otro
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
      ,q_proveedores.obtener_companias_x_prov(prov_prov)
  FROM t_proveedores
      ,t_ciudades
      ,t_departamentos
      ,t_paises
      ,t_subcategorias
      ,t_categorias
      ,t_contactos ctos_orig
      ,t_contactos ctos_otro
 WHERE prov_ciud         = ciud_ciud
   AND prov_dpto         = ciud_departamento
   AND prov_pais         = ciud_pais
   AND prov_dpto         = dpto_dpto
   AND prov_pais         = dpto_pais
   AND prov_pais         = pais_pais
   AND prov_subcategoria = sbcg_sbcg
   AND prov_categoria    = sbcg_categoria
   AND prov_categoria    = cgra_cgra
   AND prov_contacto     = ctos_orig.ctos_ctos
   AND prov_otro_cont    = ctos_otro.ctos_ctos (+)
/