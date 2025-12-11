/**********************************************************************************/
Prompt
Prompt PACKAGE: q_contactos
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE q_contactos IS
-------------------------------------------------------------------------------------------------
--Type
-------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------
--Procedure - Function
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Contacto (
                                p_Data_Ctos     t_contactos%ROWTYPE
                               ,p_Id_Ctos   OUT t_contactos.ctos_ctos%TYPE
                            );
-------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Contacto (
                                  p_Data_Ctos t_contactos%ROWTYPE
                              );
-------------------------------------------------------------------------------------------------
PROCEDURE Eliminar_Contacto (
                                p_Id_Ctos t_contactos.ctos_ctos%TYPE
                            );
-------------------------------------------------------------------------------------------------
FUNCTION Verificar_Existencia_Contacto (
                                           p_Id_Cto t_contactos.ctos_ctos%TYPE
                                       )
RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
--
END q_contactos;
/
/**********************************************************************************/
Prompt
Prompt PACKAGE BODY: q_contactos
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE BODY q_contactos IS
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Contacto (
                                p_Data_Ctos     t_contactos%ROWTYPE
                               ,p_Id_Ctos   OUT t_contactos.ctos_ctos%TYPE
                            )
IS
BEGIN
    --
    INSERT INTO t_contactos (
                               ctos_nombres
                              ,ctos_apellidos
                              ,ctos_telefono
                              ,ctos_correo
                            )
                     VALUES (
                               p_Data_Ctos.ctos_nombres
                              ,p_Data_Ctos.ctos_apellidos
                              ,p_Data_Ctos.ctos_telefono
                              ,p_Data_Ctos.ctos_correo
                            )
    RETURNING ctos_ctos
         INTO p_Id_Ctos;
    --
END Insertar_Contacto;
---------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Contacto (
                                  p_Data_Ctos t_contactos%ROWTYPE
                              )
IS
BEGIN
    --
    UPDATE t_contactos
       SET ctos_nombres   = NVL(p_Data_Ctos.ctos_nombres,ctos_nombres)
          ,ctos_apellidos = NVL(p_Data_Ctos.ctos_apellidos,ctos_apellidos)
          ,ctos_telefono  = NVL(p_Data_Ctos.ctos_telefono,ctos_telefono)
          ,ctos_correo    = NVL(p_Data_Ctos.ctos_correo,ctos_correo)
     WHERE ctos_ctos      = p_Data_Ctos.ctos_ctos
           ;
    --
END Actualizar_Contacto;
---------------------------------------------------------------------------------------------------
PROCEDURE Eliminar_Contacto (
                                p_Id_Ctos t_contactos.ctos_ctos%TYPE
                            )
IS
BEGIN
    --
    DELETE t_contactos
     WHERE ctos_ctos = p_Id_Ctos
           ;
    --
END Eliminar_Contacto;
---------------------------------------------------------------------------------------------------
FUNCTION Verificar_Existencia_Contacto (
                                           p_Id_Cto t_contactos.ctos_ctos%TYPE
                                       )
RETURN VARCHAR IS
    --
    CURSOR c_existe_cto IS
        SELECT 'S'
          FROM t_contactos
         WHERE ctos_ctos = NVL(p_Id_Cto,ctos_ctos)
               ;
    --
    v_verifica_cto VARCHAR(1) := 'N';
    --
BEGIN
    --
    OPEN  c_existe_cto;
    FETCH c_existe_cto INTO v_verifica_cto;
    CLOSE c_existe_cto;
    --
    RETURN v_verifica_cto;
    --
END Verificar_Existencia_Contacto;
---------------------------------------------------------------------------------------------------
END q_contactos;
/