prompt
prompt VIEW: v_provs_en_provs_x_tipo
prompt
CREATE OR REPLACE FORCE VIEW v_provs_en_provs_x_tipo
                                    (
                                        prov_nit
                                       ,prov_tipo
                                       ,prov_razon_social
                                       ,prov_nombre
                                       ,prov_nomb_cto_orig
                                       ,prov_crro_cto_orig
                                       ,prov_telf_cto_orig
                                       ,prov_nomb_cto_otro
                                       ,prov_crro_cto_otro
                                       ,prov_telf_cto_otro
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
      ,(ctos_orig.ctos_nombres || ' ' || ctos_orig.ctos_apellidos)
      ,ctos_orig.ctos_correo
      ,ctos_orig.ctos_telefono
      ,DECODE (
                 ctos_otro.ctos_nombres
                 , NULL, NULL
                       , ctos_otro.ctos_nombres || ' ' || ctos_otro.ctos_apellidos
              )
      ,ctos_otro.ctos_correo
      ,ctos_otro.ctos_telefono
  FROM t_proveedores
      ,t_contactos ctos_orig
      ,t_contactos ctos_otro
 WHERE prov_contacto  = ctos_orig.ctos_ctos
   AND prov_otro_cont = ctos_otro.ctos_ctos (+)
   AND prov_tipo_prov = NVL(q_proveedores.obtener_vg_tipo_prov_2, prov_tipo_prov)
/