/**********************************************************************************/
Prompt
Prompt PACKAGE: q_prov_x_comp
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE q_prov_x_comp IS
-------------------------------------------------------------------------------------------------
--Type
-------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------
--Procedure - Function
-------------------------------------------------------------------------------------------------
PROCEDURE Asociar_prov_en_comp (
                                   p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                  ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                               );
-------------------------------------------------------------------------------------------------
PROCEDURE Desvincular_prov_en_comp (
                                       p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                      ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                                   );
-------------------------------------------------------------------------------------------------
FUNCTION Obtener_Provs_En_Comp(
                                  p_compania t_prov_x_comp.prcp_comp%TYPE
                              )
RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
FUNCTION Validar_Asociacion (
                                p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                               ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                            )
RETURN VARCHAR;
-------------------------------------------------------------------------------------------------
FUNCTION Contar_Nro_Comp_x_Prov (
                                    p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                )
RETURN NUMBER;
-------------------------------------------------------------------------------------------------
--
END q_prov_x_comp;
/
/**********************************************************************************/
Prompt
Prompt PACKAGE BODY: q_prov_x_comp
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE BODY q_prov_x_comp IS
---------------------------------------------------------------------------------------------------
PROCEDURE Asociar_prov_en_comp (
                                   p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                  ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                               )
IS
BEGIN
    --
    IF Validar_Asociacion(p_Proveedor, p_Compania) = 'S' THEN
        --
        RAISE_APPLICATION_ERROR(-20700, 'El proveedor con NIT ' || p_Proveedor || ' ya se encuentra asociado a la compania ' || p_Compania);
        --
    ELSE 
        --
        INSERT INTO t_prov_x_comp (
                                      prcp_prov
                                     ,prcp_comp
                                  )
                           VALUES (
                                      p_Proveedor
                                     ,p_Compania
                                  );
        --
    END IF;
    --
END Asociar_prov_en_comp;
---------------------------------------------------------------------------------------------------
PROCEDURE Desvincular_prov_en_comp (
                                       p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                      ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                                   )
IS
    --
    CURSOR c_nro_companias IS
        SELECT prov_estado, COUNT(*) AS prov_nro_comp
          FROM t_prov_x_comp, t_proveedores
         WHERE prcp_prov   = p_Proveedor
           AND prcp_prov   = prov_prov
      GROUP BY prov_estado;
    --
    vr_nro_companias c_nro_companias%ROWTYPE;
    --
BEGIN
    --
    IF Validar_Asociacion(p_Proveedor, p_Compania) = 'N' THEN
        --
        RAISE_APPLICATION_ERROR(-20700, 'El proveedor con NIT ' || p_Proveedor || ' ya se encuentra desvinculado de la compania ' || p_Compania);
        --
    ELSE
        --
        OPEN  c_nro_companias;
        FETCH c_nro_companias INTO vr_nro_companias;
        CLOSE c_nro_companias;
        --
        IF vr_nro_companias.prov_estado = 'A' AND vr_nro_companias.prov_nro_comp <= 1 THEN
            --
            RAISE_APPLICATION_ERROR(-20701, 'El proovedor esta Activo y no es posible que opere en 0 companias');
            --
        ELSE 
            --
            DELETE t_prov_x_comp
             WHERE prcp_prov = p_Proveedor
               AND prcp_comp = p_Compania
                ;
            --
        END IF;
        --
    END IF;
    --
END Desvincular_prov_en_comp;
---------------------------------------------------------------------------------------------------
FUNCTION Obtener_Provs_En_Comp(
                                  p_compania t_prov_x_comp.prcp_comp%TYPE
                              )
RETURN VARCHAR IS
    --
    CURSOR c_provs_en_comp IS
        SELECT prov_nombre
          FROM t_prov_x_comp, t_proveedores
         WHERE prcp_comp = p_compania
           AND prcp_prov = prov_prov
               ;
    --
    v_concat_provs VARCHAR2(4000);
    --
BEGIN
    --
    FOR i_proovedores IN c_provs_en_comp LOOP
        --
        v_concat_provs := v_concat_provs || i_proovedores.prov_nombre || ', ';
        --
    END LOOP c_provs_en_comp;
    --
    v_concat_provs := NVL(v_concat_provs, 'SIN PROVEEDORES ASOCIADOS .');
    --
    RETURN SUBSTR(v_concat_provs, 1 , LENGTH(v_concat_provs) - 2);
    --
END Obtener_Provs_En_Comp;
---------------------------------------------------------------------------------------------------
FUNCTION Validar_Asociacion (
                                p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                               ,p_Compania  t_prov_x_comp.prcp_comp%TYPE
                            )
RETURN VARCHAR IS
    --
    CURSOR c_validar_asc IS
        SELECT 'S'
          FROM t_prov_x_comp
         WHERE prcp_comp = p_Proveedor
           AND prcp_comp = p_Compania
               ;
    --
    v_validar VARCHAR(1) := 'N';
    --
BEGIN
    --
    OPEN  c_validar_asc;
    FETCH c_validar_asc INTO v_validar;
    CLOSE c_validar_asc;
    --
    RETURN v_validar;
    --
END Validar_Asociacion;
---------------------------------------------------------------------------------------------------
FUNCTION Contar_Nro_Comp_x_Prov (
                                    p_Proveedor t_prov_x_comp.prcp_prov%TYPE
                                )
RETURN NUMBER IS
    --
    CURSOR c_nro_comp_x_prov IS
        SELECT COUNT(*)
          FROM t_prov_x_comp, t_proveedores
         WHERE prcp_prov = p_Proveedor
           AND prcp_prov = prov_prov
               ;
    --
    v_nro_comps NUMBER;
    --
BEGIN
    --
    OPEN  c_nro_comp_x_prov;
    FETCH c_nro_comp_x_prov INTO v_nro_comps;
    CLOSE c_nro_comp_x_prov;
    --
    RETURN v_nro_comps;
    --
END Contar_Nro_Comp_x_Prov;
---------------------------------------------------------------------------------------------------
END q_prov_x_comp;
/