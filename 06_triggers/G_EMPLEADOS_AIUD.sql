/**********************************************************************************/
Prompt
Prompt Creando trigger g_empleados_auid
Prompt
/**********************************************************************************/

CREATE OR REPLACE TRIGGER g_empleados_auid
AFTER INSERT OR UPDATE OR DELETE ON t_empleados
FOR EACH ROW
--
DECLARE
    --
    CURSOR c_consec_historico IS
        SELECT NVL(MAX(hsem_hsem), 0) + 1
          FROM t_historico_empl
         WHERE hsem_empleado = NVL(:NEW.empl_empl,:OLD.empl_empl);
    --
    vr_datos_historico t_historico_empl%ROWTYPE;
    --
BEGIN
    --
    IF INSERTING THEN
        --
        vr_datos_historico.hsem_cambio_abrev := 'Registra empleado (INSERT).';
        vr_datos_historico.hsem_desc_cambio  := 'empl_tipo_documento: ' || :NEW.empl_tipo_documento
                                  || CHR(10) || 'empl_nombres: '        || :NEW.empl_nombres
                                  || CHR(10) || 'empl_apellidos: '      || :NEW.empl_apellidos
                                  || CHR(10) || 'empl_cargo: '          || :NEW.empl_cargo
                                  || CHR(10) || 'empl_dependencia: '    || :NEW.empl_dependencia
                                  || CHR(10) || 'empl_area: '           || :NEW.empl_area
                                  || CHR(10) || 'empl_estado: '         || :NEW.empl_estado
                                  || CHR(10) || 'empl_ciudad_nac: '     || :NEW.empl_ciudad_nac
                                  || CHR(10) || 'empl_dptmnto_nac: '    || :NEW.empl_dptmnto_nac
                                  || CHR(10) || 'empl_pais_nac: '       || :NEW.empl_pais_nac
                                  || CHR(10) || 'empl_fecha_nac: '      || :NEW.empl_fecha_nac
                                  || CHR(10) || 'empl_ciudad_res: '     || :NEW.empl_ciudad_res
                                  || CHR(10) || 'empl_dptmnto_res: '    || :NEW.empl_dptmnto_res
                                  || CHR(10) || 'empl_pais_res: '       || :NEW.empl_pais_res
                                  || CHR(10) || 'empl_direccion: '      || :NEW.empl_direccion
                                  || CHR(10) || 'empl_correo: '         || :NEW.empl_correo
                                  || CHR(10) || 'empl_usuario: '        || :NEW.empl_usuario
                                  || CHR(10) || 'empl_contrasena: '     || :NEW.empl_contrasena
                                  || CHR(10) || 'empl_rol: '            || :NEW.empl_rol;
        --
    ELSIF UPDATING THEN
        --
        vr_datos_historico.hsem_cambio_abrev := 'Actualiza proveedor (UPDATE).';
        --
        IF UPDATING ('empl_tipo_documento') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_tipo_documento: Antes - ' || :OLD.empl_tipo_documento || ', Despues - ' || :NEW.empl_tipo_documento;
            --
        END IF;
        --
        IF UPDATING ('empl_nombres') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_nombres: Antes - ' || :OLD.empl_nombres || ', Despues - ' || :NEW.empl_nombres;
            --
        END IF;
        --
        IF UPDATING ('empl_apellidos') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_apellidos: Antes - ' || :OLD.empl_apellidos || ', Despues - ' || :NEW.empl_apellidos;
            --
        END IF;
        --
        IF UPDATING ('empl_cargo') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_cargo: Antes - ' || :OLD.empl_cargo || ', Despues - ' || :NEW.empl_cargo;
            --
        END IF;
        --
        IF UPDATING ('empl_dependencia') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_dependencia: Antes - ' || :OLD.empl_dependencia || ', Despues - ' || :NEW.empl_dependencia;
            --
        END IF;
        --
        IF UPDATING ('empl_area') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_area: Antes - ' || :OLD.empl_area || ', Despues - ' || :NEW.empl_area;
            --
        END IF;
        --
        IF UPDATING ('empl_estado') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_estado: Antes - ' || :OLD.empl_estado || ', Despues - ' || :NEW.empl_estado;
            --
        END IF;
        --
        IF UPDATING ('empl_ciudad_nac') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_ciudad_nac: Antes - ' || :OLD.empl_ciudad_nac || ', Despues - ' || :NEW.empl_ciudad_nac;
            --
        END IF;
        --
        IF UPDATING ('empl_dptmnto_nac') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_dptmnto_nac: Antes - ' || :OLD.empl_dptmnto_nac || ', Despues - ' || :NEW.empl_dptmnto_nac;
            --
        END IF;
        --
        IF UPDATING ('empl_pais_nac') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_pais_nac: Antes - ' || :OLD.empl_pais_nac || ', Despues - ' || :NEW.empl_pais_nac;
            --
        END IF;
        --
        IF UPDATING ('empl_fecha_nac') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_fecha_nac: Antes - ' || :OLD.empl_fecha_nac || ', Despues - ' || :NEW.empl_fecha_nac;
            --
        END IF;
        --
        IF UPDATING ('empl_ciudad_res') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_ciudad_res: Antes - ' || :OLD.empl_ciudad_res || ', Despues - ' || :NEW.empl_ciudad_res;
            --
        END IF;
        --
        IF UPDATING ('empl_dptmnto_res') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_dptmnto_res: Antes - ' || :OLD.empl_dptmnto_res || ', Despues - ' || :NEW.empl_dptmnto_res;
            --
        END IF;
        --
        IF UPDATING ('empl_pais_res') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_pais_res: Antes - ' || :OLD.empl_pais_res || ', Despues - ' || :NEW.empl_pais_res;
            --
        END IF;
        --
        IF UPDATING ('empl_direccion') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_direccion: Antes - ' || :OLD.empl_direccion || ', Despues - ' || :NEW.empl_direccion;
            --
        END IF;
        --
        IF UPDATING ('empl_correo') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_correo: Antes - ' || :OLD.empl_correo || ', Despues - ' || :NEW.empl_correo;
            --
        END IF;
        --
        IF UPDATING ('empl_usuario') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_usuario: Antes - ' || :OLD.empl_usuario || ', Despues - ' || :NEW.empl_usuario;
            --
        END IF;
        --
        IF UPDATING ('empl_contrasena') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_contrasena: Antes - ' || :OLD.empl_contrasena || ', Despues - ' || :NEW.empl_contrasena;
            --
        END IF;
        --
        IF UPDATING ('empl_rol') THEN
            --
            vr_datos_historico.hsem_desc_cambio := vr_datos_historico.hsem_desc_cambio || CHR(10) || 'empl_rol: Antes - ' || :OLD.empl_rol || ', Despues - ' || :NEW.empl_rol;
            --
        END IF;
        --
    ELSE
        --
        vr_datos_historico.hsem_cambio_abrev := 'Elimina empleado (DELETE)';
        vr_datos_historico.hsem_desc_cambio  := 'empl_tipo_documento: ' || :OLD.empl_tipo_documento
                                  || CHR(10) || 'empl_nombres: '        || :OLD.empl_nombres
                                  || CHR(10) || 'empl_apellidos: '      || :OLD.empl_apellidos
                                  || CHR(10) || 'empl_cargo: '          || :OLD.empl_cargo
                                  || CHR(10) || 'empl_dependencia: '    || :OLD.empl_dependencia
                                  || CHR(10) || 'empl_area: '           || :OLD.empl_area
                                  || CHR(10) || 'empl_estado: '         || :OLD.empl_estado
                                  || CHR(10) || 'empl_ciudad_nac: '     || :OLD.empl_ciudad_nac
                                  || CHR(10) || 'empl_dptmnto_nac: '    || :OLD.empl_dptmnto_nac
                                  || CHR(10) || 'empl_pais_nac: '       || :OLD.empl_pais_nac
                                  || CHR(10) || 'empl_fecha_nac: '      || :OLD.empl_fecha_nac
                                  || CHR(10) || 'empl_ciudad_res: '     || :OLD.empl_ciudad_res
                                  || CHR(10) || 'empl_dptmnto_res: '    || :OLD.empl_dptmnto_res
                                  || CHR(10) || 'empl_pais_res: '       || :OLD.empl_pais_res
                                  || CHR(10) || 'empl_direccion: '      || :OLD.empl_direccion
                                  || CHR(10) || 'empl_usuario: '        || :OLD.empl_usuario
                                  || CHR(10) || 'empl_contrasena: '     || :OLD.empl_contrasena
                                  || CHR(10) || 'empl_rol: '            || :OLD.empl_rol;
        --
    END IF;
    --
    vr_datos_historico.hsem_empleado := NVL(:NEW.empl_empl, :OLD.empl_empl);
    --
    OPEN  c_consec_historico;
    FETCH c_consec_historico INTO vr_datos_historico.hsem_hsem;
    CLOSE c_consec_historico;
    --
    vr_datos_historico.hsem_usua_cambio  := USER;
    vr_datos_historico.hsem_fecha_cambio := SYSDATE;
    --
    q_historicos.Insertar_Historico_Empl (
                                            vr_datos_historico
                                         );
    --
EXCEPTION
    --
    WHEN OTHERS THEN
        --
        IF INSERTING THEN
            --
            vr_datos_historico.hsem_cambio_abrev := 'Insertando';
            --
        ELSIF UPDATING THEN
            --
            vr_datos_historico.hsem_cambio_abrev := 'Actualizando';
            --
        ELSE
            --
            vr_datos_historico.hsem_cambio_abrev := 'Eliminando';
            --
        END IF;
        --
        RAISE_APPLICATION_ERROR(-20001, 'ERROR ' || vr_datos_historico.hsem_cambio_abrev || ' en TRIGGER g_empleados_auid: ' || SQLERRM);
        --
    --
END;
/