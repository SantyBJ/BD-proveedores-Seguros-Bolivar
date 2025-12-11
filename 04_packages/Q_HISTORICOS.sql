/**********************************************************************************/
Prompt
Prompt PACKAGE: q_historicos
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE q_historicos IS
--
-------------------------------------------------------------------------------------------------
--Type
-------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------
--Procedure - Function
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_Cont (
                                     p_datos_historico t_historico_cont%ROWTYPE
                                  );
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_Empl (
                                     p_datos_historico t_historico_empl%ROWTYPE
                                  );
-------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_prov (
                                     p_datos_historico t_historico_prov%ROWTYPE
                                  );
-------------------------------------------------------------------------------------------------
--
END q_historicos;
/
/**********************************************************************************/
Prompt
Prompt PACKAGE BODY: q_historicos
Prompt
/**********************************************************************************/
CREATE OR REPLACE PACKAGE BODY q_historicos IS
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_Cont (
                                     p_datos_historico t_historico_cont%ROWTYPE
                                  ) IS
BEGIN
    --
    INSERT INTO t_historico_cont (
        hsct_contacto
       ,hsct_hsct
       ,hsct_usua_cambio
       ,hsct_cambio_abrev
       ,hsct_desc_cambio
       ,hsct_fecha_cambio
    ) VALUES (
        p_datos_historico.hsct_contacto
       ,p_datos_historico.hsct_hsct
       ,p_datos_historico.hsct_usua_cambio
       ,p_datos_historico.hsct_cambio_abrev
       ,p_datos_historico.hsct_desc_cambio
       ,p_datos_historico.hsct_fecha_cambio
    );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_historicos.Insertar_Historico_Cont ' || SQLERRM);
        --
    --
END Insertar_Historico_Cont;
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_Empl (
                                     p_datos_historico t_historico_empl%ROWTYPE
                                  ) IS
BEGIN
    --
    INSERT INTO t_historico_empl (
        hsem_empleado
       ,hsem_hsem
       ,hsem_usua_cambio
       ,hsem_cambio_abrev
       ,hsem_desc_cambio
       ,hsem_fecha_cambio
    ) VALUES (
        p_datos_historico.hsem_empleado
       ,p_datos_historico.hsem_hsem
       ,p_datos_historico.hsem_usua_cambio
       ,p_datos_historico.hsem_cambio_abrev
       ,p_datos_historico.hsem_desc_cambio
       ,p_datos_historico.hsem_fecha_cambio
    );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_historicos.Insertar_Historico_Empl ' || SQLERRM);
        --
    --
END Insertar_Historico_Empl;
---------------------------------------------------------------------------------------------------
PROCEDURE Insertar_Historico_Prov (
                                     p_datos_historico t_historico_prov%ROWTYPE
                                  ) IS
BEGIN
    --
    INSERT INTO t_historico_prov (
        hspr_proveedor
       ,hspr_hspr
       ,hspr_usua_cambio
       ,hspr_cambio_abrev
       ,hspr_desc_cambio
       ,hspr_fecha_cambio
    ) VALUES (
        p_datos_historico.hspr_proveedor
       ,p_datos_historico.hspr_hspr
       ,p_datos_historico.hspr_usua_cambio
       ,p_datos_historico.hspr_cambio_abrev
       ,p_datos_historico.hspr_desc_cambio
       ,p_datos_historico.hspr_fecha_cambio
    );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR en q_historicos.Insertar_Historico_Prov ' || SQLERRM);
        --
    --
END Insertar_Historico_Prov;
---------------------------------------------------------------------------------------------------
END q_historicos;
/