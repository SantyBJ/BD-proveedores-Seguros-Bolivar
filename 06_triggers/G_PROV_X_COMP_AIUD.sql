/**********************************************************************************/
Prompt
Prompt Creando trigger g_prov_x_comp
Prompt
/**********************************************************************************/

CREATE OR REPLACE TRIGGER g_prov_x_comp
AFTER INSERT OR UPDATE OR DELETE ON t_prov_x_comp
FOR EACH ROW
--
DECLARE
    --
    CURSOR c_historico_cont IS
        SELECT NVL(MAX(hspr_hspr), 0) + 1
          FROM t_historico_prov
         WHERE hspr_proveedor = NVL(:NEW.prcp_prov, :OLD.prcp_prov);
    --
    vr_datos_historico t_historico_prov%ROWTYPE;
    --
BEGIN
    --
    IF INSERTING THEN
        --
        vr_datos_historico.hspr_cambio_abrev := 'Registra area (INSERT).';
        vr_datos_historico.hspr_desc_cambio  := 'prcp_prov   : ' || :NEW.prcp_prov
                                  || CHR(10) || 'prcp_comp   : ' || :NEW.prcp_comp
                                  || CHR(10) || 'prcp_fec_aud: ' || :NEW.prcp_fec_aud;
        --
    ELSIF UPDATING THEN
        --
        vr_datos_historico.hspr_cambio_abrev := 'Actualiza area (UPDATE).';
        --
        IF UPDATING ('prcp_comp') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prcp_comp: Antes - ' || :OLD.prcp_comp || ', Despues - ' || :NEW.prcp_comp;
            --
        END IF;
        --
        IF UPDATING ('prcp_fec_aud') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prcp_fec_aud: Antes - ' || :OLD.prcp_fec_aud || ', Despues - ' || :NEW.prcp_fec_aud;
            --
        END IF;
        --
    ELSE
        --
        vr_datos_historico.hspr_cambio_abrev := 'Elimina area (DELETE)';
        vr_datos_historico.hspr_desc_cambio  := 'prcp_prov   : ' || :OLD.prcp_prov
                                  || CHR(10) || 'prcp_comp   : ' || :OLD.prcp_comp
                                  || CHR(10) || 'prcp_fec_aud: ' || :OLD.prcp_fec_aud;
        --
    END IF;
    --
    vr_datos_historico.hspr_proveedor := NVL(:NEW.prcp_prov, :OLD.prcp_prov);
    --
    OPEN  c_historico_cont;
    FETCH c_historico_cont INTO vr_datos_historico.hspr_hspr;
    CLOSE c_historico_cont;
    --
    vr_datos_historico.hspr_usua_cambio  := USER;
    vr_datos_historico.hspr_fecha_cambio := SYSDATE;
    --
    q_historicos.Insertar_Historico_Prov(
                                            vr_datos_historico
                                        );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        IF INSERTING THEN
            --
            vr_datos_historico.hspr_cambio_abrev := 'Insertando';
            --
        ELSIF UPDATING THEN
            --
            vr_datos_historico.hspr_cambio_abrev := 'Actualizando';
            --
        ELSE
            --
            vr_datos_historico.hspr_cambio_abrev := 'Eliminando';
            --
        END IF;
        --
        RAISE_APPLICATION_ERROR(-20002, 'ERROR ' || vr_datos_historico.hspr_cambio_abrev || ' en TRIGGER g_hspr_x_comp: ' || SQLERRM);
        --
    --
END;
/