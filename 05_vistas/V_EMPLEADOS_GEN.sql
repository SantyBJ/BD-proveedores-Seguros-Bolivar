prompt
prompt VIEW: v_empleados_gen
prompt
CREATE OR REPLACE FORCE VIEW v_empleados_gen
                                    (
                                        empl_empl
                                       ,empl_tipo_documento
                                       ,empl_nombres
                                       ,empl_apellidos
                                       ,empl_cargo
                                       ,empl_dependencia
                                       ,empl_area
                                       ,empl_estado
                                       ,empl_ciud_nac
                                       ,empl_dpto_nac
                                       ,empl_pais_nac
                                       ,empl_fecha_nac
                                       ,empl_ciud_res
                                       ,empl_dpto_res
                                       ,empl_pais_res
                                       ,empl_direccion
                                       ,empl_correo
                                       ,empl_telefono
                                    )
AS
SELECT empl_empl
      ,DECODE(
                 empl_tipo_documento
                 ,'CC','CEDULA'
                 ,'TI','TARJETA DE IDENTIDAD'
                 ,'RC','REGISTRO CIVIL'
                 ,'CE','CEDULA DE EXTRANJERIA'
                 ,'CI','CARNE DE IDENTIDAD'
                 ,'DN','DOCUMENTO NACIONAL DE IDENTIDAD'
                      ,'SIN DEFINIR'
             ) empl_tipo_documento
      ,empl_nombres
      ,empl_apellidos
      ,crgo_nombre
      ,dpnc_nombre
      ,area_nombre
      ,DECODE(
                 empl_estado
                 ,'A','ACTUALMENTE VINCULADO'
                 ,'P','INCAPACITADO'
                 ,'S','SUSPENDIDO TEMPORALMENTE'
                 ,'V','EN VACACIONES'
                 ,'T','DESVINCULADO'
             ) empl_estado
      ,ciud_orig.ciud_nombre
      ,dpto_orig.dpto_nombre
      ,pais_orig.pais_nombre
      ,empl_fecha_nac
      ,ciud_resd.ciud_nombre
      ,dpto_resd.dpto_nombre
      ,pais_resd.pais_nombre
      ,empl_direccion
      ,empl_correo
      ,empl_telefono
  FROM t_empleados
      ,t_cargos
      ,t_dependencia
      ,t_area
      ,t_ciudades      ciud_orig
      ,t_departamentos dpto_orig
      ,t_paises        pais_orig
      ,t_ciudades      ciud_resd
      ,t_departamentos dpto_resd
      ,t_paises        pais_resd
 WHERE empl_cargo       = crgo_crgo
   AND empl_dependencia = dpnc_dpnc
   AND empl_area        = dpnc_area
   AND empl_area        = area_area
   AND empl_ciudad_nac  = ciud_orig.ciud_ciud
   AND empl_dptmnto_nac = ciud_orig.ciud_departamento
   AND empl_pais_nac    = ciud_orig.ciud_pais
   AND empl_dptmnto_nac = dpto_orig.dpto_dpto
   AND empl_pais_nac    = dpto_orig.dpto_pais
   AND empl_pais_nac    = pais_orig.pais_pais
   AND empl_ciudad_res  = ciud_resd.ciud_ciud
   AND empl_dptmnto_res = ciud_resd.ciud_departamento
   AND empl_pais_res    = ciud_resd.ciud_pais
   AND empl_dptmnto_res = dpto_resd.dpto_dpto
   AND empl_pais_res    = dpto_resd.dpto_pais
   AND empl_pais_res    = pais_resd.pais_pais
/