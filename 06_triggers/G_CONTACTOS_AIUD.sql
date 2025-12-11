/**********************************************************************************/
Prompt
Prompt Creando trigger g_contactos_aiud
Prompt
/**********************************************************************************/

CREATE OR REPLACE TRIGGER g_contactos_aiud
AFTER INSERT OR UPDATE OR DELETE ON t_contactos
FOR EACH ROW
--
DECLARE
    --
    CURSOR c_asociado_prov IS
        SELECT prov_prov
          FROM t_proveedores
         WHERE NVL(:NEW.ctos_ctos, :OLD.ctos_ctos) IN
               (
                   prov_contacto
                  ,prov_otro_cont
               );
    --
    CURSOR c_historico_cont IS
        SELECT NVL(MAX(hsct_hsct), 0) + 1
          FROM t_historico_cont
         WHERE hsct_contacto = NVL(:NEW.ctos_ctos, :OLD.ctos_ctos);
    --
    TYPE ty_asociado_prov IS TABLE OF t_proveedores.prov_prov%TYPE INDEX BY BINARY_INTEGER;
    --
    vt_asociado_prov ty_asociado_prov;
    --
    vr_datos_historico t_historico_cont%ROWTYPE;
    --
    e_provs_asociados EXCEPTION;
    --
BEGIN
    --
    OPEN  c_asociado_prov;
    FETCH c_asociado_prov BULK COLLECT INTO vt_asociado_prov;
    CLOSE c_asociado_prov;
    --
    IF vt_asociado_prov.COUNT > 0 AND DELETING THEN
        --
        RAISE e_provs_asociados;
        --
    END IF;
    --
    IF INSERTING THEN
        --
        vr_datos_historico.hsct_cambio_abrev := 'Registra contacto (INSERT).';
        vr_datos_historico.hsct_desc_cambio  := 'ctos_ctos: '      || :NEW.ctos_ctos
                                  || CHR(10) || 'ctos_nombres: '   || :NEW.ctos_nombres
                                  || CHR(10) || 'ctos_apellidos: ' || :NEW.ctos_apellidos
                                  || CHR(10) || 'ctos_telefono: '  || :NEW.ctos_telefono
                                  || CHR(10) || 'ctos_correo: '    || :NEW.ctos_correo;
        --
    ELSIF UPDATING THEN
        --
        vr_datos_historico.hsct_cambio_abrev := 'Actualiza contacto (UPDATE).';
        --
        IF UPDATING ('ctos_nombres') THEN
            --
            vr_datos_historico.hsct_desc_cambio := vr_datos_historico.hsct_desc_cambio || CHR(10) || 'ctos_nombres: Antes - ' || :OLD.ctos_nombres || ', Despues - ' || :NEW.ctos_nombres;
            --
        END IF;
        --
        IF UPDATING ('ctos_apellidos') THEN
            --
            vr_datos_historico.hsct_desc_cambio := vr_datos_historico.hsct_desc_cambio || CHR(10) || 'ctos_apellidos: Antes - ' || :OLD.ctos_apellidos || ', Despues - ' || :NEW.ctos_apellidos;
            --
        END IF;
        --
        IF UPDATING ('ctos_telefono') THEN
            --
            vr_datos_historico.hsct_desc_cambio := vr_datos_historico.hsct_desc_cambio || CHR(10) || 'ctos_telefono: Antes - ' || :OLD.ctos_telefono || ', Despues - ' || :NEW.ctos_telefono;
            --
        END IF;
        --
        IF UPDATING ('ctos_correo') THEN
            --
            vr_datos_historico.hsct_desc_cambio := vr_datos_historico.hsct_desc_cambio || CHR(10) || 'ctos_correo: Antes - ' || :OLD.ctos_correo || ', Despues - ' || :NEW.ctos_correo;
            --
        END IF;
        --
    ELSE
        --
        vr_datos_historico.hsct_cambio_abrev := 'Elimina contacto (DELETE)';
        vr_datos_historico.hsct_desc_cambio  := 'ctos_ctos: '      || :OLD.ctos_ctos
                                  || CHR(10) || 'ctos_nombres: '   || :OLD.ctos_nombres
                                  || CHR(10) || 'ctos_apellidos: ' || :OLD.ctos_apellidos
                                  || CHR(10) || 'ctos_telefono: '  || :OLD.ctos_telefono
                                  || CHR(10) || 'ctos_correo: '    || :OLD.ctos_correo;
        --
    END IF;
    --
    IF vt_asociado_prov.COUNT > 0 THEN
        --
        FOR i_provs IN vt_asociado_prov.FIRST .. vt_asociado_prov.LAST LOOP
            --
            DECLARE
                --
                CURSOR c_historico_prov IS
                    SELECT NVL(MAX(hspr_hspr), 1) + 1
                      FROM t_historico_prov
                     WHERE hspr_proveedor = vt_asociado_prov(i_provs);
                --
                vr_historico_prov t_historico_prov%ROWTYPE;
                --
            BEGIN
                --
                vr_historico_prov.hspr_proveedor := vt_asociado_prov(i_provs);
                --
                OPEN  c_historico_prov;
                FETCH c_historico_prov INTO vr_historico_prov.hspr_hspr;
                CLOSE c_historico_prov;
                --
                vr_historico_prov.hspr_usua_cambio  := USER;
                vr_historico_prov.hspr_cambio_abrev := vr_datos_historico.hsct_cambio_abrev;
                vr_historico_prov.hspr_desc_cambio  := vr_datos_historico.hsct_desc_cambio;
                vr_historico_prov.hspr_fecha_cambio := SYSDATE;
                --
                q_historicos.Insertar_Historico_Prov (
                                                        vr_historico_prov
                                                     );
                --
            END;
            --
        END LOOP;
        --
    END IF;
    --
    vr_datos_historico.hsct_contacto := NVL(:NEW.ctos_ctos, :OLD.ctos_ctos);
    --
    OPEN  c_historico_cont;
    FETCH c_historico_cont INTO vr_datos_historico.hsct_hsct;
    CLOSE c_historico_cont;
    --
    vr_datos_historico.hsct_usua_cambio  := USER;
    vr_datos_historico.hsct_fecha_cambio := SYSDATE;
    --
    q_historicos.Insertar_Historico_Cont(
                                            vr_datos_historico
                                        );
    --
EXCEPTION
    --
    WHEN e_provs_asociados THEN
        --
        DECLARE
            --
            v_proveedores VARCHAR(2000);
            --
        BEGIN
            --
            FOR i_provs IN vt_asociado_prov.FIRST .. vt_asociado_prov.LAST LOOP
                --
                v_proveedores := v_proveedores || '- ' ||vt_asociado_prov(i_provs) || CHR(10);
                --
            END LOOP;
            --
            RAISE_APPLICATION_ERROR(-20001, 'Contacto ' || :OLD.ctos_ctos || ' se ha tratado de eliminar, esta asociado a proveedores: ' || CHR(10) ||v_proveedores);
            --
        END;
        --
    WHEN OTHERS THEN
        --
        IF INSERTING THEN
            --
            vr_datos_historico.hsct_cambio_abrev := 'Insertando';
            --
        ELSIF UPDATING THEN
            --
            vr_datos_historico.hsct_cambio_abrev := 'Actualizando';
            --
        ELSE
            --
            vr_datos_historico.hsct_cambio_abrev := 'Eliminando';
            --
        END IF;
        --
        RAISE_APPLICATION_ERROR(-20002, 'ERROR ' || vr_datos_historico.hsct_cambio_abrev || ' en TRIGGER g_contactos_aiud: ' || SQLERRM);
        --
    --
END;
/