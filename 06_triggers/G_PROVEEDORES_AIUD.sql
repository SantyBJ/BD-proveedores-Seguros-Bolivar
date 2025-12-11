/**********************************************************************************/
Prompt
Prompt Creando trigger g_proveedores_aiud
Prompt
/**********************************************************************************/

CREATE OR REPLACE TRIGGER g_proveedores_aiud
AFTER INSERT OR UPDATE OR DELETE ON t_proveedores
FOR EACH ROW
--
DECLARE
    --
    CURSOR c_consec_historico IS
        SELECT NVL(MAX(hspr_hspr), 0) + 1
          FROM t_historico_prov
         WHERE hspr_proveedor = NVL(:NEW.prov_prov,:OLD.prov_prov);
    --
    vr_datos_historico t_historico_prov%ROWTYPE;
    --
BEGIN
    --
    IF INSERTING THEN
        --
        vr_datos_historico.hspr_cambio_abrev := 'Registra proveedor (INSERT).';
        vr_datos_historico.hspr_desc_cambio  := 'prov_tipo_prov: '    || :NEW.prov_tipo_prov
                                  || CHR(10) || 'prov_razon_social: ' || :NEW.prov_razon_social
                                  || CHR(10) || 'prov_nombre: '       || :NEW.prov_nombre
                                  || CHR(10) || 'prov_estado: '       || :NEW.prov_estado
                                  || CHR(10) || 'prov_ciud: '         || :NEW.prov_ciud
                                  || CHR(10) || 'prov_dpto: '         || :NEW.prov_dpto
                                  || CHR(10) || 'prov_pais: '         || :NEW.prov_pais
                                  || CHR(10) || 'prov_subcategoria: ' || :NEW.prov_subcategoria
                                  || CHR(10) || 'prov_categoria'      || :NEW.prov_categoria
                                  || CHR(10) || 'prov_correo'         || :NEW.prov_correo
                                  || CHR(10) || 'prov_telefono'       || :NEW.prov_telefono
                                  || CHR(10) || 'prov_tamano'         || :NEW.prov_tamano
                                  || CHR(10) || 'prov_contacto'       || :NEW.prov_contacto
                                  || CHR(10) || 'prov_otro_cont'      || :NEW.prov_otro_cont
                                  || CHR(10) || 'prov_ultfec_fact'    || :NEW.prov_ultfec_fact
                                  || CHR(10) || 'prov_usuario'        || :NEW.prov_usuario
                                  || CHR(10) || 'prov_contrasena'     || :NEW.prov_contrasena
                                  || CHR(10) || 'prov_rol'            || :NEW.prov_rol;
        --
    ELSIF UPDATING THEN
        --
        vr_datos_historico.hspr_cambio_abrev := 'Actualiza proveedor (UPDATE).';
        --
        IF UPDATING ('prov_tipo_prov') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_tipo_prov: Antes - ' || :OLD.prov_tipo_prov || ', Despues - ' || :NEW.prov_tipo_prov;
            --
        END IF;
        --
        IF UPDATING ('prov_razon_social') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_razon_social: Antes - ' || :OLD.prov_razon_social || ', Despues - ' || :NEW.prov_razon_social;
            --
        END IF;
        --
        IF UPDATING ('prov_nombre') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_nombre: Antes - ' || :OLD.prov_nombre || ', Despues - ' || :NEW.prov_nombre;
            --
        END IF;
        --
        IF UPDATING ('prov_estado') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_estado: Antes - ' || :OLD.prov_estado || ', Despues - ' || :NEW.prov_estado;
            --
        END IF;
        --
        IF UPDATING ('prov_ciud') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_ciud: Antes - ' || :OLD.prov_ciud || ', Despues - ' || :NEW.prov_ciud;
            --
        END IF;
        --
        IF UPDATING ('prov_dpto') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_dpto: Antes - ' || :OLD.prov_dpto || ', Despues - ' || :NEW.prov_dpto;
            --
        END IF;
        --
        IF UPDATING ('prov_pais') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_pais: Antes - ' || :OLD.prov_pais || ', Despues - ' || :NEW.prov_pais;
            --
        END IF;
        --
        IF UPDATING ('prov_subcategoria') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_subcategoria: Antes - ' || :OLD.prov_subcategoria || ', Despues - ' || :NEW.prov_subcategoria;
            --
        END IF;
        --
        IF UPDATING ('prov_categoria') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_categoria: Antes - ' || :OLD.prov_categoria || ', Despues - ' || :NEW.prov_categoria;
            --
        END IF;
        --
        IF UPDATING ('prov_correo') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_correo: Antes - ' || :OLD.prov_correo || ', Despues - ' || :NEW.prov_correo;
            --
        END IF;
        --
        IF UPDATING ('prov_telefono') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_telefono: Antes - ' || :OLD.prov_telefono || ', Despues - ' || :NEW.prov_telefono;
            --
        END IF;
        --
        IF UPDATING ('prov_tamano') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_tamano: Antes - ' || :OLD.prov_tamano || ', Despues - ' || :NEW.prov_tamano;
            --
        END IF;
        --
        IF UPDATING ('prov_contacto') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_contacto: Antes - ' || :OLD.prov_contacto || ', Despues - ' || :NEW.prov_contacto;
            --
        END IF;
        --
        IF UPDATING ('prov_otro_cont') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_otro_cont: Antes - ' || :OLD.prov_otro_cont || ', Despues - ' || :NEW.prov_otro_cont;
            --
        END IF;
        --
        IF UPDATING ('prov_ultfec_fact') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_ultfec_fact: Antes - ' || :OLD.prov_ultfec_fact || ', Despues - ' || :NEW.prov_ultfec_fact;
            --
        END IF;
        --
        IF UPDATING ('prov_acceso_prtl') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_acceso_prtl: Antes - ' || :OLD.prov_acceso_prtl || ', Despues - ' || :NEW.prov_acceso_prtl;
            --
        END IF;
        --
        IF UPDATING ('prov_usuario') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_usuario: Antes - ' || :OLD.prov_usuario || ', Despues - ' || :NEW.prov_usuario;
            --
        END IF;
        --
        IF UPDATING ('prov_contrasena') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_contrasena: Antes - ' || :OLD.prov_contrasena || ', Despues - ' || :NEW.prov_contrasena;
            --
        END IF;
        --
        IF UPDATING ('prov_rol') THEN
            --
            vr_datos_historico.hspr_desc_cambio := vr_datos_historico.hspr_desc_cambio || CHR(10) || 'prov_rol: Antes - ' || :OLD.prov_rol || ', Despues - ' || :NEW.prov_rol;
            --
        END IF;
        --
    ELSE
        --
        vr_datos_historico.hspr_cambio_abrev := 'Elimina proveedor (DELETE) REALIZAR SEGUIMIENTO.';
        vr_datos_historico.hspr_desc_cambio  := 'prov_tipo_prov: '    || :OLD.prov_tipo_prov
                                  || CHR(10) || 'prov_razon_social: ' || :OLD.prov_razon_social
                                  || CHR(10) || 'prov_nombre: '       || :OLD.prov_nombre
                                  || CHR(10) || 'prov_estado: '       || :OLD.prov_estado
                                  || CHR(10) || 'prov_ciud: '         || :OLD.prov_ciud
                                  || CHR(10) || 'prov_dpto: '         || :OLD.prov_dpto
                                  || CHR(10) || 'prov_pais: '         || :OLD.prov_pais
                                  || CHR(10) || 'prov_subcategoria: ' || :OLD.prov_subcategoria
                                  || CHR(10) || 'prov_categoria'      || :OLD.prov_categoria
                                  || CHR(10) || 'prov_correo'         || :OLD.prov_correo
                                  || CHR(10) || 'prov_telefono'       || :OLD.prov_telefono
                                  || CHR(10) || 'prov_tamano'         || :OLD.prov_tamano
                                  || CHR(10) || 'prov_contacto'       || :OLD.prov_contacto
                                  || CHR(10) || 'prov_otro_cont'      || :OLD.prov_otro_cont
                                  || CHR(10) || 'prov_ultfec_fact'    || :OLD.prov_ultfec_fact
                                  || CHR(10) || 'prov_acceso_prtl'    || :OLD.prov_acceso_prtl
                                  || CHR(10) || 'prov_usuario'        || :OLD.prov_usuario
                                  || CHR(10) || 'prov_contrasena'     || :OLD.prov_contrasena
                                  || CHR(10) || 'prov_rol'            || :OLD.prov_rol;
        --
        DELETE t_prov_x_comp
         WHERE prcp_prov = :OLD.prov_prov;
        --
    END IF;
    --
    vr_datos_historico.hspr_proveedor := NVL(:NEW.prov_prov, :OLD.prov_prov);
    --
    OPEN  c_consec_historico;
    FETCH c_consec_historico INTO vr_datos_historico.hspr_hspr;
    CLOSE c_consec_historico;
    --
    vr_datos_historico.hspr_usua_cambio  := USER;
    vr_datos_historico.hspr_fecha_cambio := SYSDATE;
    --
    q_historicos.Insertar_Historico_Prov (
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
        RAISE_APPLICATION_ERROR(-20001, 'ERROR ' || vr_datos_historico.hspr_cambio_abrev || ' en TRIGGER g_proveedores_aiud: ' || SQLERRM);
        --
    --
END;
/