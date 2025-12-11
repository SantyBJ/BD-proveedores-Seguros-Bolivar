/**********************************************************************************/
Prompt
Prompt PACKAGE: q_proveedores
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE q_proveedores IS
-------------------------------------------------------------------------------------------------
--variables globales
-------------------------------------------------------------------------------------------------
vg_tipo_prov   t_proveedores.prov_tipo_prov%TYPE;
vg_tipo_prov_2 t_proveedores.prov_tipo_prov%TYPE;
vg_compania    t_companias.comp_comp%TYPE;
-------------------------------------------------------------------------------------------------
--TYPE
-------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------
--Procedure - Function
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Datos_prov (
                                 p_Data_Prov t_proveedores%ROWTYPE
                              );
-------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Datos_prov (
                                   p_Data_Prov t_proveedores%ROWTYPE
                                  ,p_otro_cont VARCHAR
                                  ,p_ult_fech  VARCHAR
                                );
-------------------------------------------------------------------------------------------------
PROCEDURE Eliminar_Datos_prov (
                                   p_ID_Prov t_proveedores.prov_prov%TYPE
                              );
-------------------------------------------------------------------------------------------------
PROCEDURE operar_informacion_provs (
                                       p_Data_Prov t_proveedores%ROWTYPE
                                      ,p_operacion VARCHAR
                                      ,p_otro_cont VARCHAR
                                      ,p_ult_fech  VARCHAR
                                   );
-------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_tipo_prov (
                                      p_tipo_prov t_proveedores.prov_estado%TYPE
                                  );
-------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_tipo_prov_2 (
                                        p_tipo_prov t_proveedores.prov_estado%TYPE
                                    );
-------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_compania (
                                     p_compania t_companias.comp_comp%TYPE
                                 );
-------------------------------------------------------------------------------------------------
FUNCTION obtener_companias_x_prov (
                                     p_prov t_prov_x_comp.prcp_prov%TYPE
                                  )
RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
FUNCTION obtener_provs_x_est_y_cgra (
                                        p_estado    t_proveedores.prov_estado%TYPE
                                       ,p_subcgria  t_subcategorias.sbcg_sbcg%TYPE
                                       ,p_categoria t_categorias.cgra_cgra%TYPE
                                    )
RETURN NUMBER;
-------------------------------------------------------------------------------------------------
FUNCTION obtener_nro_provs RETURN NUMBER;
-------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_tipo_prov RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_tipo_prov_2 RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_compania RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
--
END q_proveedores;
/
/**********************************************************************************/
Prompt
Prompt PACKAGE BODY: q_proveedores
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE BODY q_proveedores IS
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Datos_prov (
                                 p_Data_Prov t_proveedores%ROWTYPE
                              )
IS
BEGIN
    --
    INSERT INTO t_proveedores (
                                 prov_prov
                                ,prov_tipo_prov
                                ,prov_razon_social
                                ,prov_nombre
                                ,prov_estado
                                ,prov_ciud
                                ,prov_dpto
                                ,prov_pais
                                ,prov_subcategoria
                                ,prov_categoria
                                ,prov_correo
                                ,prov_telefono
                                ,prov_tamano
                                ,prov_contacto
                                ,prov_otro_cont
                                ,prov_ultfec_fact
                                ,prov_acceso_prtl
                                ,prov_usuario
                                ,prov_contrasena
                                ,prov_rol
                              )
                       VALUES (
                                 p_Data_Prov.prov_prov
                                ,p_Data_Prov.prov_tipo_prov
                                ,p_Data_Prov.prov_razon_social
                                ,p_Data_Prov.prov_nombre
                                ,p_Data_Prov.prov_estado
                                ,p_Data_Prov.prov_ciud
                                ,p_Data_Prov.prov_dpto
                                ,p_Data_Prov.prov_pais
                                ,p_Data_Prov.prov_subcategoria
                                ,p_Data_Prov.prov_categoria
                                ,p_Data_Prov.prov_correo
                                ,p_Data_Prov.prov_telefono
                                ,p_Data_Prov.prov_tamano
                                ,p_Data_Prov.prov_contacto
                                ,p_Data_Prov.prov_otro_cont
                                ,p_Data_Prov.prov_ultfec_fact
                                ,p_Data_Prov.prov_acceso_prtl
                                ,p_Data_Prov.prov_usuario
                                ,p_Data_Prov.prov_contrasena
                                ,p_Data_Prov.prov_rol
                              );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.Insertar_Datos_prov ' || SQLERRM);
        --
    --
END Insertar_Datos_prov;
---------------------------------------------------------------------------------------------------
PROCEDURE Actualizar_Datos_prov (
                                   p_Data_Prov t_proveedores%ROWTYPE
                                  ,p_otro_cont VARCHAR
                                  ,p_ult_fech  VARCHAR
                                )
IS
BEGIN
    --
    UPDATE t_proveedores 
       SET prov_tipo_prov    = NVL(p_Data_Prov.prov_tipo_prov,prov_tipo_prov)
          ,prov_razon_social = NVL(p_Data_Prov.prov_razon_social,prov_razon_social)
          ,prov_nombre       = NVL(p_Data_Prov.prov_nombre,prov_nombre)
          ,prov_estado       = NVL(p_Data_Prov.prov_estado,prov_estado)
          ,prov_ciud         = NVL(p_Data_Prov.prov_ciud,prov_ciud)
          ,prov_dpto         = NVL(p_Data_Prov.prov_dpto,prov_dpto)
          ,prov_pais         = NVL(p_Data_Prov.prov_pais,prov_pais)
          ,prov_subcategoria = NVL(p_Data_Prov.prov_subcategoria,prov_subcategoria)
          ,prov_categoria    = NVL(p_Data_Prov.prov_categoria,prov_categoria)
          ,prov_correo       = NVL(p_Data_Prov.prov_correo,prov_correo)
          ,prov_telefono     = NVL(p_Data_Prov.prov_telefono,prov_telefono)
          ,prov_tamano       = NVL(p_Data_Prov.prov_tamano,prov_tamano)
          ,prov_contacto     = NVL(p_Data_Prov.prov_contacto,prov_contacto)
          ,prov_otro_cont    = DECODE(
                                         p_otro_cont
                                         ,'S',NVL(p_Data_Prov.prov_otro_cont,prov_otro_cont)
                                     )
          ,prov_ultfec_fact  = DECODE(
                                         p_ult_fech
                                         ,'S',NVL(p_Data_Prov.prov_ultfec_fact,prov_ultfec_fact)
                                     )
          ,prov_acceso_prtl  = NVL(p_Data_Prov.prov_acceso_prtl,prov_acceso_prtl)
          ,prov_usuario      = NVL(p_Data_Prov.prov_usuario,prov_usuario)
          ,prov_contrasena   = NVL(p_Data_Prov.prov_contrasena,prov_contrasena)
          ,prov_rol          = NVL(p_Data_Prov.prov_rol,prov_rol)
     WHERE prov_prov         = p_Data_Prov.prov_prov
            ;
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.Actualizar_Datos_prov ' || SQLERRM);
        --
    --
END Actualizar_Datos_prov;
--
PROCEDURE Eliminar_Datos_prov (
                                   p_Id_Prov t_proveedores.prov_prov%TYPE
                              )
IS
BEGIN
    --
    DELETE t_proveedores 
     WHERE prov_prov = p_Id_Prov
           ;
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.Eliminar_Datos_prov ' || SQLERRM);
        --
    --
END Eliminar_Datos_prov;
---------------------------------------------------------------------------------------------------
PROCEDURE operar_informacion_provs (
                                       p_Data_Prov t_proveedores%ROWTYPE
                                      ,p_operacion VARCHAR
                                      ,p_otro_cont VARCHAR
                                      ,p_ult_fech  VARCHAR
                                   )
IS
    --
    CURSOR c_rol IS
        SELECT rol
          FROM (
                   SELECT DISTINCT 
                          CASE 
                              WHEN prov_usuario = USER THEN prov_rol
                              WHEN empl_usuario = USER THEN empl_rol
                          END AS rol
                     FROM t_proveedores, t_empleados
               )
         WHERE rol IS NOT NULL
              ;
    --
    CURSOR c_permisos(pc_rol t_roles.role_role%TYPE) IS
        SELECT 'S'
          FROM t_asignacion_privs
         WHERE (priv_rol     = pc_rol
           AND  priv_modulo  = 'PROVEEDORES'
           AND  (priv_permiso, p_operacion) IN 
                (
                   ('I', 'INSERTAR')
                  ,('U', 'ACTUALIZAR')
                  ,('D', 'ELIMINAR')
                  ,('A', p_operacion)
                )
               )
            OR (pc_rol       = 'ROL_GESTOR_BD'
           AND  priv_modulo  = 'GESTION_BD')
               ;
    --
    CURSOR c_propio_prov IS
        SELECT prov_prov
          FROM t_proveedores
         WHERE prov_usuario = USER
               ;
    --
    CURSOR c_existe_prov IS
        SELECT *
          FROM t_proveedores
         WHERE prov_prov = p_Data_Prov.prov_prov
              ;
    --
    CURSOR c_verific_ciud (
                             pc_ciud t_ciudades.ciud_ciud%TYPE
                            ,pc_dpto t_ciudades.ciud_departamento%TYPE
                            ,pc_pais t_ciudades.ciud_pais%TYPE
                          ) IS
        SELECT 'S'
          FROM t_ciudades
         WHERE ciud_ciud         = NVL(p_Data_Prov.prov_ciud,pc_ciud)
           AND ciud_departamento = NVL(p_Data_Prov.prov_dpto,pc_dpto)
           AND ciud_pais         = NVL(p_Data_Prov.prov_pais,pc_pais)
               ;
    --
    CURSOR c_verifica_dpto (
                              pc_dpto t_departamentos.dpto_dpto%TYPE
                             ,pc_pais t_departamentos.dpto_pais%TYPE
                           )IS
        SELECT 'S'
          FROM t_departamentos
         WHERE dpto_dpto = NVL(p_Data_Prov.prov_dpto,pc_dpto)
           AND dpto_pais = NVL(p_Data_Prov.prov_pais,pc_pais)
               ;
    --
    CURSOR c_verifica_pais (pc_pais t_paises.pais_pais%TYPE) IS
        SELECT 'S'
          FROM t_paises
         WHERE pais_pais = NVL(p_Data_Prov.prov_pais, pc_pais)
               ;
    --
    CURSOR c_verifica_subcgra (
                                 pc_sbcg t_subcategorias.sbcg_sbcg%TYPE
                                ,pc_cgra t_subcategorias.sbcg_categoria%TYPE
                              ) IS
        SELECT 'S'
          FROM t_subcategorias
         WHERE sbcg_sbcg      = NVL(p_Data_Prov.prov_subcategoria,pc_sbcg)
           AND sbcg_categoria = NVL(p_Data_Prov.prov_categoria,pc_cgra)
               ;
    --
    CURSOR c_verifica_cgra (pc_cgra t_categorias.cgra_cgra%TYPE) IS
        SELECT 'S'
          FROM t_categorias
         WHERE cgra_cgra = NVL(p_Data_Prov.prov_categoria,pc_cgra)
               ;
    --
    CURSOR c_verifica_rol (pc_rol t_roles.role_role%TYPE) IS
        SELECT 'S'
          FROM t_roles
         WHERE role_role = NVL(p_Data_Prov.prov_rol,pc_rol);
    --
    CURSOR c_verifica_usuario IS
        SELECT 'S'
          FROM t_proveedores, t_empleados
         WHERE prov_usuario = p_Data_Prov.prov_usuario
            OR empl_usuario = p_Data_Prov.prov_usuario
               ;
    --
    vr_prov_existe c_existe_prov%ROWTYPE;
    --
    v_Rol         t_roles.role_role%TYPE;
    v_Nit_Prov    t_proveedores.prov_prov%TYPE;
    v_verifica    VARCHAR2(1);
    v_Descri_Err  VARCHAR2(3000);
    --
    e_Error EXCEPTION;
    --
BEGIN
    --
    OPEN  c_rol;
    FETCH c_rol INTO v_Rol;
    CLOSE c_rol;
    --
    OPEN  c_permisos(v_Rol);
    FETCH c_permisos INTO v_verifica;
    --
    IF c_permisos%NOTFOUND THEN
        --
        CLOSE c_permisos;
        v_Descri_Err := 'Este usuario no tiene permisos para ' || p_operacion || ' proveedores.';
        RAISE e_Error;
        --
    END IF;
    --
    CLOSE c_permisos;
    --
    IF v_Rol = 'ROL_PROVEEDOR' THEN
        --
        OPEN  c_propio_prov;
        FETCH c_propio_prov INTO v_Nit_Prov;
        --
        IF v_Nit_Prov != p_Data_Prov.prov_prov THEN
            --
            CLOSE c_propio_prov;
            v_Descri_Err := 'Un proveedor no puede modificar informacion de otro proveedor';
            RAISE e_Error;
            --
        ELSIF c_propio_prov%NOTFOUND THEN
            --
            CLOSE c_propio_prov;
            v_Descri_Err := 'Este usuario esta marcado como proveedor, pero no se encuenta como proveedor en el sistema';
            RAISE e_Error;
            --
        END IF;
        --
        CLOSE c_propio_prov;
        --
    END IF;
    --
    OPEN  c_existe_prov;
    FETCH c_existe_prov INTO vr_prov_existe;
    --
    IF c_existe_prov%FOUND AND p_operacion = 'INSERTAR' THEN
        --
        CLOSE c_existe_prov;
        v_Descri_Err := 'El proveedor con el NIT: ' || p_Data_Prov.prov_prov || ' ya existe';
        RAISE e_Error;
        --
    END IF;
    --
    IF c_existe_prov%NOTFOUND AND p_operacion IN('ACTUALIZAR', 'ELIMINAR') THEN
        --
        CLOSE c_existe_prov;
        v_Descri_Err := 'El proveedor con el NIT: ' || NVL(p_Data_Prov.prov_prov,'''NO HAY NIT''') || ' se ha tratado de ' || p_operacion || ' pero no existe';
        RAISE e_Error;
        --
    END IF;
    --
    CLOSE c_existe_prov;
    --
    IF       p_operacion = 'INSERTAR'
         AND(p_Data_Prov.prov_prov         IS NULL
          OR p_Data_Prov.prov_tipo_prov    IS NULL
          OR p_Data_Prov.prov_razon_social IS NULL
          OR p_Data_Prov.prov_nombre       IS NULL
          OR p_Data_Prov.prov_estado       IS NULL
          OR p_Data_Prov.prov_ciud         IS NULL
          OR p_Data_Prov.prov_dpto         IS NULL
          OR p_Data_Prov.prov_pais         IS NULL
          OR p_Data_Prov.prov_subcategoria IS NULL
          OR p_Data_Prov.prov_categoria    IS NULL
          OR p_Data_Prov.prov_correo       IS NULL
          OR p_Data_Prov.prov_telefono     IS NULL
          OR p_Data_Prov.prov_tamano       IS NULL
          OR p_Data_Prov.prov_contacto     IS NULL
          OR p_Data_Prov.prov_acceso_prtl  IS NULL
          OR p_Data_Prov.prov_usuario      IS NULL
          OR p_Data_Prov.prov_contrasena   IS NULL
          OR p_Data_Prov.prov_rol          IS NULL)
    THEN
        --
        v_Descri_Err := 'Se ha tratado de INSERTAR un proveedor con informacion incompleta, por favor, verifique';
        RAISE e_Error;
        --
    END IF;
    --
    IF p_Data_Prov.prov_otro_cont IS NOT NULL AND p_otro_cont = 'N' THEN
        --
        v_Descri_Err := 'Otro contacto esta tratando de ser asociado, pero se ha marcado que no debe asociar ninguno';
        RAISE e_Error;
        --
    ELSIF p_Data_Prov.prov_ultfec_fact IS NOT NULL AND p_ult_fech = 'N' THEN
        --
        v_Descri_Err := 'Se intenta establecer un periodo de facturacion, pero se ha marcado que no aplica';
        RAISE e_Error;
        --
    ELSIF NVL(p_Data_Prov.prov_otro_cont, vr_prov_existe.prov_otro_cont) IS NULL AND p_otro_cont = 'S' THEN
        --
        v_Descri_Err := 'No se puede asociar un contacto inexistente si se desea asociar otro contacto';
        RAISE e_Error;
        --
    ELSIF NVL(p_Data_Prov.prov_ultfec_fact, vr_prov_existe.prov_ultfec_fact) IS NULL AND p_otro_cont = 'S' THEN
        --
        v_Descri_Err := 'No se puede asociar un periodo de facturacion inexistente';
        RAISE e_Error;
        --
    END IF;
    --
    IF       p_operacion = 'ACTUALIZAR'
         AND (p_Data_Prov.prov_razon_social IS NULL OR p_Data_Prov.prov_razon_social = vr_prov_existe.prov_razon_social)
         AND (p_Data_Prov.prov_nombre       IS NULL OR p_Data_Prov.prov_nombre       = vr_prov_existe.prov_nombre)
         AND (p_Data_Prov.prov_estado       IS NULL OR p_Data_Prov.prov_estado       = vr_prov_existe.prov_estado)
         AND (p_Data_Prov.prov_ciud         IS NULL OR p_Data_Prov.prov_ciud         = vr_prov_existe.prov_ciud)
         AND (p_Data_Prov.prov_dpto         IS NULL OR p_Data_Prov.prov_dpto         = vr_prov_existe.prov_dpto)
         AND (p_Data_Prov.prov_pais         IS NULL OR p_Data_Prov.prov_pais         = vr_prov_existe.prov_pais)
         AND (p_Data_Prov.prov_subcategoria IS NULL OR p_Data_Prov.prov_subcategoria = vr_prov_existe.prov_subcategoria)
         AND (p_Data_Prov.prov_categoria    IS NULL OR p_Data_Prov.prov_categoria    = vr_prov_existe.prov_categoria)
         AND (p_Data_Prov.prov_correo       IS NULL OR p_Data_Prov.prov_correo       = vr_prov_existe.prov_correo)
         AND (p_Data_Prov.prov_telefono     IS NULL OR p_Data_Prov.prov_telefono     = vr_prov_existe.prov_telefono)
         AND (p_Data_Prov.prov_tamano       IS NULL OR p_Data_Prov.prov_tamano       = vr_prov_existe.prov_tamano)
         AND (p_Data_Prov.prov_contacto     IS NULL OR p_Data_Prov.prov_contacto     = vr_prov_existe.prov_contacto)
         AND ((p_Data_Prov.prov_otro_cont   IS NULL AND p_otro_cont = 'S') OR p_Data_Prov.prov_otro_cont    = vr_prov_existe.prov_otro_cont   OR (vr_prov_existe.prov_otro_cont   IS NULL AND p_otro_cont = 'N'))
         AND ((p_Data_Prov.prov_ultfec_fact IS NULL AND p_ult_fech  = 'S') OR p_Data_Prov.prov_ultfec_fact  = vr_prov_existe.prov_ultfec_fact OR (vr_prov_existe.prov_ultfec_fact IS NULL AND p_ult_fech  = 'N'))
         AND (p_Data_Prov.prov_acceso_prtl  IS NULL OR p_Data_Prov.prov_acceso_prtl  = vr_prov_existe.prov_acceso_prtl)
         AND (p_Data_Prov.prov_usuario      IS NULL OR p_Data_Prov.prov_usuario      = vr_prov_existe.prov_usuario)
         AND (p_Data_Prov.prov_contrasena   IS NULL OR p_Data_Prov.prov_contrasena   = vr_prov_existe.prov_contrasena)
         AND (p_Data_Prov.prov_rol          IS NULL OR p_Data_Prov.prov_rol          = vr_prov_existe.prov_rol)
         AND (p_Data_Prov.prov_tipo_prov    IS NULL OR p_Data_Prov.prov_tipo_prov    = vr_prov_existe.prov_tipo_prov)
    THEN
        --
        v_Descri_Err := 'Se ha tratado de ACTUALIZAR un proveedor sin cambiar ningun dato';
        RAISE e_Error;
        --
    END IF;
    --
    IF p_operacion IN ('INSERTAR', 'ACTUALIZAR') THEN
        --
        IF q_contactos.Verificar_Existencia_Contacto(p_Data_Prov.prov_contacto) = 'N' THEN
            --
            v_Descri_Err := 'El contacto con el identificador ' || p_Data_Prov.prov_contacto || ' No existe';
            RAISE e_Error;
            --
        ELSIF q_contactos.Verificar_Existencia_Contacto(p_Data_Prov.prov_otro_cont) = 'N' THEN
            --
            v_Descri_Err := 'El contacto con el identificador ' || p_Data_Prov.prov_otro_cont || ' No existe';
            RAISE e_Error;
            --
        END IF;
        --
        OPEN  c_verific_ciud(
                                vr_prov_existe.prov_ciud
                               ,vr_prov_existe.prov_dpto
                               ,vr_prov_existe.prov_pais
                            );
        FETCH c_verific_ciud INTO v_verifica;
        --
        IF c_verific_ciud%NOTFOUND THEN
            --
            CLOSE c_verific_ciud;
            OPEN  c_verifica_dpto(
                                     vr_prov_existe.prov_dpto
                                    ,vr_prov_existe.prov_pais
                                 );
            FETCH c_verifica_dpto INTO v_verifica;
            --
            IF c_verifica_dpto%NOTFOUND THEN
                --
                CLOSE c_verifica_dpto;
                OPEN  c_verifica_pais(vr_prov_existe.prov_pais);
                FETCH c_verifica_pais INTO v_verifica;
                --
                IF c_verifica_pais%NOTFOUND THEN
                    --
                    CLOSE c_verifica_pais;
                    v_Descri_Err := 'El codigo de pais ' || p_Data_Prov.prov_pais || ' no esta definido';
                    RAISE e_Error;
                    --
                ELSE
                    --
                    CLOSE c_verifica_pais;
                    v_Descri_Err := 'El codigo de departamento ' || p_Data_Prov.prov_dpto || ' no esta definido para el pais ' || NVL(p_Data_Prov.prov_pais, vr_prov_existe.prov_pais);
                    RAISE e_Error;
                    --
                END IF;
                --
            ELSE
                --
                CLOSE c_verifica_dpto;
                v_Descri_Err := 'La ciudad con codigo ' || p_Data_Prov.prov_ciud || ' no esta parametrizada para el dpto ' || NVL(p_Data_Prov.prov_dpto, vr_prov_existe.prov_dpto) || ', pais ' || NVL(p_Data_Prov.prov_pais, vr_prov_existe.prov_pais);
                RAISE e_Error;
                --
            END IF;
            --
        END IF;
        --
        CLOSE c_verific_ciud;
        --
        OPEN  c_verifica_subcgra(
                                   vr_prov_existe.prov_subcategoria
                                  ,vr_prov_existe.prov_categoria
                                );
        FETCH c_verifica_subcgra INTO v_verifica;
        --
        IF c_verifica_subcgra%NOTFOUND THEN
            --
            CLOSE c_verifica_subcgra;
            OPEN  c_verifica_cgra(vr_prov_existe.prov_categoria);
            FETCH c_verifica_cgra INTO v_verifica;
            --
            IF c_verifica_cgra%NOTFOUND THEN
                --
                CLOSE c_verifica_cgra;
                v_Descri_Err := 'El codigo de categoria ' || p_Data_Prov.prov_categoria || ' no esta definido';
                RAISE e_Error;
                --
            ELSE
                --
                CLOSE c_verifica_cgra;
                v_Descri_Err := 'El codigo de subcategoria ' || p_Data_Prov.prov_subcategoria || ' no esta definido para la categoria ' || NVL(p_Data_Prov.prov_categoria, vr_prov_existe.prov_categoria);
                RAISE e_Error;
                --
            END IF;
            --
        END IF;
        --
        CLOSE c_verifica_subcgra;
        --
        OPEN  c_verifica_rol(vr_prov_existe.prov_rol);
        FETCH c_verifica_rol INTO v_verifica;
        --
        IF c_verifica_rol%NOTFOUND THEN
            --
            CLOSE c_verifica_rol;
            v_Descri_Err := 'No existe el rol ' || p_Data_Prov.prov_rol || ' definido en el sistema';
            RAISE e_Error;
            --
        END IF;
        --
        CLOSE c_verifica_rol;
        --
        OPEN  c_verifica_usuario;
        FETCH c_verifica_usuario INTO v_verifica;
        --
        IF c_verifica_usuario%FOUND THEN
            --
            CLOSE c_verifica_usuario;
            v_Descri_Err := 'El usuario ' || p_Data_Prov.prov_usuario || ' ya esta creado en el sistema';
            RAISE e_Error;
            --
        END IF;
        --
        CLOSE c_verifica_usuario;
        --
        IF NVL(p_Data_Prov.prov_acceso_prtl, vr_prov_existe.prov_acceso_prtl) NOT IN ('S', 'N') THEN
            --
            v_Descri_Err := 'El parametro de acceso al portal de pagos debe ser S/N, y esta en ' || p_Data_Prov.prov_acceso_prtl;
            --
        ELSIF NVL(p_Data_Prov.prov_estado, vr_prov_existe.prov_estado) NOT IN ('A', 'I', 'Q') THEN
            --
            v_Descri_Err := 'El estado del proveedor debe ser A-Activo, I-Inactivo o Q-En cotizacion, y esta en ' || p_Data_Prov.prov_estado;
            --
        ELSIF NVL(p_Data_Prov.prov_ultfec_fact, vr_prov_existe.prov_ultfec_fact) NOT IN (0, 1, 2) AND p_Data_Prov.prov_ultfec_fact IS NOT NULL THEN
            --
            v_Descri_Err := 'El ultimo periodo de facturacion no corresponde con la parametrizacion, valor: ' || p_Data_Prov.prov_ultfec_fact;
            --
        ELSIF NVL(p_Data_Prov.prov_tamano, vr_prov_existe.prov_tamano) NOT IN ('C', 'P', 'M', 'G') THEN
            --
            v_Descri_Err := 'La empresa debe ser C-Micro, P-Pequeño, M-Mediano o G-Grande, y se ha ingresado: ' || p_Data_Prov.prov_tamano;
            --
        ELSIF NVL(p_Data_Prov.prov_tipo_prov, vr_prov_existe.prov_tipo_prov) NOT IN ('N', 'J', 'E') THEN
            --
            v_Descri_Err := 'El proveedor debe ser N-Natural, J-Juridico, E-Extranjero, se ha ingresado ' || p_Data_Prov.prov_tipo_prov;
            --
        ELSIF NVL(p_Data_Prov.prov_tipo_prov, vr_prov_existe.prov_tipo_prov) = 'E' AND NVL(p_Data_Prov.prov_pais, vr_prov_existe.prov_pais) = 1 THEN
            --
            v_Descri_Err := 'El proveedor es Extranjero, pero se ha puesto a Colombia como pais de procedencia';
            --
        ELSIF NVL(p_Data_Prov.prov_tipo_prov, vr_prov_existe.prov_tipo_prov) != 'E' AND NVL(p_Data_Prov.prov_pais, vr_prov_existe.prov_pais) != 1 THEN
            --
            v_Descri_Err := 'El proveedor es Natural o Juridico, pero se ha puesto a otro pais de procedencia que no es Colombia';
            --
        END IF;
        --
        IF v_Descri_Err IS NOT NULL THEN
            --
            RAISE e_Error;
            --
        END IF;
        --
    END IF;
    --
    IF p_operacion = 'INSERTAR' THEN
        --
        Insertar_Datos_prov (
                                p_Data_Prov
                            );
        --
    ELSIF p_operacion = 'ACTUALIZAR' THEN
        --
        Actualizar_Datos_prov (
                                  p_Data_Prov
                                 ,p_otro_cont
                                 ,p_ult_fech
                              );
        --
    ELSIF p_operacion = 'ELIMINAR' THEN
        --
        Eliminar_Datos_prov (
                                p_Data_Prov.prov_prov
                            );
        --
    ELSE
        --
        v_Descri_Err := 'La operacion ' || p_operacion || ' no esta definida';
        RAISE e_Error;
        --
    END IF;
    --
EXCEPTION
    --
    WHEN e_Error THEN
        --
        RAISE_APPLICATION_ERROR(-20001, v_Descri_Err);
        --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20002, 'ERROR en q_proveedores.operar_informacion_provs ' || SQLERRM);
        --
    --
END operar_informacion_provs;
---------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_compania (
                                     p_compania t_companias.comp_comp%TYPE
                                 )
IS
    --
    CURSOR c_validar_compania IS
        SELECT 'S'
          FROM t_companias
         WHERE comp_comp = NVL(p_compania, comp_comp)
               ;
    --
    v_valida VARCHAR(1);
    --
    e_no_comp EXCEPTION;
    --
BEGIN
    --
    OPEN  c_validar_compania;
    FETCH c_validar_compania INTO v_valida;
    --
    IF c_validar_compania%NOTFOUND THEN
        --
        CLOSE c_validar_compania;
        RAISE e_no_comp;
        --
    END IF;
    --
    CLOSE c_validar_compania;
    --
    vg_compania := p_compania;
    --
EXCEPTION
    --
    WHEN e_no_comp THEN
        --
        RAISE_APPLICATION_ERROR(-20002, 'No se encontro la compania ' || p_compania);
        --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.Establecer_vg_compania ' || SQLERRM);
        --
    --
END Establecer_vg_compania;
---------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_tipo_prov (
                                      p_tipo_prov t_proveedores.prov_estado%TYPE
                                  )
IS
    --
    e_tipo_incons EXCEPTION;
    --
BEGIN
    --
    IF p_tipo_prov NOT IN ('J', 'N', 'E') THEN
        --
        RAISE e_tipo_incons;
        --
    END IF;
    --
    vg_tipo_prov := p_tipo_prov;
    --
EXCEPTION
    --
    WHEN e_tipo_incons THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'No existe el tipo de proveedor ' || p_tipo_prov);
        --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20002, 'ERROR en q_proveedores.Establecer_vg_tipo_prov' || SQLERRM);
        --
    --
END Establecer_vg_tipo_prov;
---------------------------------------------------------------------------------------------------
PROCEDURE Establecer_vg_tipo_prov_2 (
                                      p_tipo_prov t_proveedores.prov_estado%TYPE
                                  )
IS
    --
    e_tipo_incons EXCEPTION;
    --
BEGIN
    --
    IF p_tipo_prov NOT IN ('J', 'N', 'E') THEN
        --
        RAISE e_tipo_incons;
        --
    END IF;
    --
    vg_tipo_prov_2 := p_tipo_prov;
    --
EXCEPTION
    --
    WHEN e_tipo_incons THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'No existe el tipo de proveedor ' || p_tipo_prov);
        --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20002, 'ERROR en q_proveedores.Establecer_vg_tipo_prov' || SQLERRM);
        --
    --
END Establecer_vg_tipo_prov_2;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_companias_x_prov (
                                      p_prov t_prov_x_comp.prcp_prov%TYPE
                                  )
RETURN VARCHAR IS
    --
    CURSOR c_prov_x_companias IS
        SELECT comp_nombre
          FROM t_prov_x_comp, t_companias
         WHERE prcp_prov = p_prov
           AND comp_comp = prcp_comp
               ;
    --
    v_concat_comp VARCHAR2(3000);
    --
BEGIN
    --
    FOR i_companias IN c_prov_x_companias LOOP
        --
        v_concat_comp := v_concat_comp || i_companias.comp_nombre || ', ';
        --
    END LOOP c_prov_x_companias;
    --
    v_concat_comp := NVL(v_concat_comp,'NO HAY AREAS  ');
    --
    RETURN SUBSTR(v_concat_comp, 1 , LENGTH(v_concat_comp) - 2);
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.obtener_companias_x_prov ' || SQLERRM);
        --
    --
END obtener_companias_x_prov;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_nro_provs
RETURN NUMBER IS
    --
    CURSOR c_nro_provs IS
        SELECT COUNT(*)
          FROM t_proveedores
         WHERE prov_estado != 'I';
    --
    v_nro_provs NUMBER;
    --
BEGIN
    --
    OPEN  c_nro_provs;
    FETCH c_nro_provs INTO v_nro_provs;
    CLOSE c_nro_provs;
    --
    RETURN NVL(v_nro_provs, 0);
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.obtener_nro_provs ' || SQLERRM);
        --
    --
END obtener_nro_provs;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_provs_x_est_y_cgra (
                                        p_estado    t_proveedores.prov_estado%TYPE
                                       ,p_subcgria  t_subcategorias.sbcg_sbcg%TYPE
                                       ,p_categoria t_categorias.cgra_cgra%TYPE
                                    )
RETURN NUMBER IS
    --
    CURSOR provs_x_est_y_cgra IS
        SELECT COUNT(*)
          FROM t_proveedores, t_subcategorias, t_categorias
         WHERE prov_subcategoria  = sbcg_sbcg
           AND prov_categoria     = sbcg_categoria
           AND prov_categoria     = cgra_cgra
           AND prov_estado        = p_estado
           AND prov_subcategoria  = p_subcgria
           AND prov_categoria     = p_categoria
               ;
    --
    v_nro_provs NUMBER;
    --
BEGIN
    --
    OPEN  provs_x_est_y_cgra;
    FETCH provs_x_est_y_cgra INTO v_nro_provs;
    CLOSE provs_x_est_y_cgra;
    --
    RETURN NVL(v_nro_provs, 0);
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_proveedores.obtener_provs_x_est_y_cgra ' || SQLERRM);
        --
    --
END obtener_provs_x_est_y_cgra;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_tipo_prov
RETURN VARCHAR IS
BEGIN
    --
    RETURN vg_tipo_prov;
    --
END obtener_vg_tipo_prov;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_tipo_prov_2
RETURN VARCHAR IS
BEGIN
    --
    RETURN vg_tipo_prov_2;
    --
END obtener_vg_tipo_prov_2;
---------------------------------------------------------------------------------------------------
FUNCTION obtener_vg_compania
RETURN VARCHAR IS
BEGIN
    --
    RETURN vg_compania;
    --
END obtener_vg_compania;
---------------------------------------------------------------------------------------------------
END q_proveedores;
/
SHOW ERRORS