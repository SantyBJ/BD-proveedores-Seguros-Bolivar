/**********************************************************************************/
Prompt
Prompt PACKAGE: q_empleados
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE q_empleados IS
-------------------------------------------------------------------------------------------------
--Type
-------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------
--Procedure - Function
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Empleado (
                                p_Data_Empl t_empleados%ROWTYPE
                            );
-------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Empleado (
                                  p_Data_Empl t_empleados%ROWTYPE
                              );
-------------------------------------------------------------------------------------------------
PROCEDURE Eliminar_Empleado (
                                p_Id_Empl t_empleados.empl_empl%TYPE
                            );
-------------------------------------------------------------------------------------------------
--
END q_empleados;
/
/**********************************************************************************/
Prompt
Prompt PACKAGE BODY: q_empleados
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE BODY q_empleados IS
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Empleado (
                                p_Data_Empl t_empleados%ROWTYPE
                            )
IS
BEGIN
    --
    INSERT INTO t_empleados (
                               empl_empl
                              ,empl_tipo_documento
                              ,empl_nombres
                              ,empl_apellidos
                              ,empl_cargo
                              ,empl_dependencia
                              ,empl_area
                              ,empl_estado
                              ,empl_ciudad_nac
                              ,empl_dptmnto_nac
                              ,empl_pais_nac
                              ,empl_fecha_nac
                              ,empl_ciudad_res
                              ,empl_dptmnto_res
                              ,empl_pais_res
                              ,empl_direccion
                              ,empl_correo
                              ,empl_telefono
                              ,empl_usuario
                              ,empl_contrasena
                              ,empl_rol
                            )
                     VALUES (
                               p_Data_Empl.empl_empl
                              ,p_Data_Empl.empl_tipo_documento
                              ,p_Data_Empl.empl_nombres
                              ,p_Data_Empl.empl_apellidos
                              ,p_Data_Empl.empl_cargo
                              ,p_Data_Empl.empl_dependencia
                              ,p_Data_Empl.empl_area
                              ,p_Data_Empl.empl_estado
                              ,p_Data_Empl.empl_ciudad_nac
                              ,p_Data_Empl.empl_dptmnto_nac
                              ,p_Data_Empl.empl_pais_nac
                              ,p_Data_Empl.empl_fecha_nac
                              ,p_Data_Empl.empl_ciudad_res
                              ,p_Data_Empl.empl_dptmnto_res
                              ,p_Data_Empl.empl_pais_res
                              ,p_Data_Empl.empl_direccion
                              ,p_Data_Empl.empl_correo
                              ,p_Data_Empl.empl_telefono
                              ,p_Data_Empl.empl_usuario
                              ,p_Data_Empl.empl_contrasena
                              ,p_Data_Empl.empl_rol
                            );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_empleados.Insertar_Empleado ' || SQLERRM);
        --
    --
END Insertar_Empleado;
---------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Empleado (
                                  p_Data_Empl t_empleados%ROWTYPE
                              )
IS
BEGIN
    --
    UPDATE t_empleados
       SET empl_tipo_documento = NVL(p_Data_Empl.empl_tipo_documento,empl_tipo_documento)
          ,empl_nombres        = NVL(p_Data_Empl.empl_nombres,empl_nombres)
          ,empl_apellidos      = NVL(p_Data_Empl.empl_apellidos,empl_apellidos)
          ,empl_cargo          = NVL(p_Data_Empl.empl_cargo,empl_cargo)
          ,empl_dependencia    = NVL(p_Data_Empl.empl_dependencia,empl_dependencia)
          ,empl_area           = NVL(p_Data_Empl.empl_area,empl_area)
          ,empl_estado         = NVL(p_Data_Empl.empl_estado,empl_estado)
          ,empl_ciudad_nac     = NVL(p_Data_Empl.empl_ciudad_nac,empl_ciudad_nac)
          ,empl_dptmnto_nac    = NVL(p_Data_Empl.empl_dptmnto_nac,empl_dptmnto_nac)
          ,empl_pais_nac       = NVL(p_Data_Empl.empl_pais_nac,empl_pais_nac)
          ,empl_fecha_nac      = NVL(p_Data_Empl.empl_fecha_nac,empl_fecha_nac)
          ,empl_ciudad_res     = NVL(p_Data_Empl.empl_ciudad_res,empl_ciudad_res)
          ,empl_dptmnto_res    = NVL(p_Data_Empl.empl_dptmnto_res,empl_dptmnto_res)
          ,empl_pais_res       = NVL(p_Data_Empl.empl_pais_res,empl_pais_res)
          ,empl_direccion      = NVL(p_Data_Empl.empl_direccion,empl_direccion)
          ,empl_correo         = NVL(p_Data_Empl.empl_correo,empl_correo)
          ,empl_telefono       = NVL(p_Data_Empl.empl_telefono,empl_telefono)
          ,empl_usuario        = NVL(p_Data_Empl.empl_usuario,empl_usuario)
          ,empl_contrasena     = NVL(p_Data_Empl.empl_contrasena,empl_contrasena)
          ,empl_rol            = NVL(p_Data_Empl.empl_rol,empl_rol)
     WHERE empl_empl           = p_Data_Empl.empl_empl
           ;
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_empleados.Actualizar_Empleado ' || SQLERRM);
        --
    --
END Actualizar_Empleado;
---------------------------------------------------------------------------------------------------
PROCEDURE Eliminar_Empleado (
                                p_Id_Empl t_empleados.empl_empl%TYPE
                            )
IS
BEGIN
    --
    DELETE t_empleados
     WHERE empl_empl = p_Id_Empl
           ;
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_empleados.Eliminar_Empleado ' || SQLERRM);
        --
    --
END Eliminar_Empleado;
---------------------------------------------------------------------------------------------------
END q_empleados;
/