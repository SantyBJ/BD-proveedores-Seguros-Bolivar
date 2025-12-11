Prompt
Prompt Creando tabla t_proveedores
Prompt

CREATE TABLE t_proveedores
(
    prov_prov         VARCHAR2(20)
   ,prov_tipo_prov    VARCHAR2(1)    CONSTRAINT nn_t_proveedores_tppr NOT NULL
   ,prov_razon_social VARCHAR2(60)   CONSTRAINT nn_t_proveedores_rzsc NOT NULL
   ,prov_nombre       VARCHAR2(70)   CONSTRAINT nn_t_proveedores_desc NOT NULL
   ,prov_estado       VARCHAR2(1)    CONSTRAINT nn_t_proveedores_estd NOT NULL
   ,prov_ciud         NUMBER(5)      CONSTRAINT nn_t_proveedores_ciud NOT NULL
   ,prov_dpto         NUMBER(4)      CONSTRAINT nn_t_proveedores_dpto NOT NULL
   ,prov_pais         NUMBER(3)      CONSTRAINT nn_t_proveedores_pais NOT NULL
   ,prov_subcategoria NUMBER(4)      CONSTRAINT nn_t_proveedores_subc NOT NULL
   ,prov_categoria    NUMBER(3)      CONSTRAINT nn_t_proveedores_cate NOT NULL
   ,prov_correo       VARCHAR2(80)   CONSTRAINT nn_t_proveedores_corr NOT NULL
   ,prov_telefono     NUMBER(20)     CONSTRAINT nn_t_proveedores_tele NOT NULL
   ,prov_tamano       VARCHAR2(1)    CONSTRAINT nn_t_proveedores_tamn NOT NULL
   ,prov_contacto     NUMBER(20)     CONSTRAINT nn_t_proveedores_cont NOT NULL
   ,prov_otro_cont    NUMBER(20)     
   ,prov_ultfec_fact  NUMBER(2)      
   ,prov_acceso_prtl  VARCHAR2(1)    CONSTRAINT nn_t_proveedores_acsp NOT NULL
   ,prov_usuario      VARCHAR2(20)   CONSTRAINT nn_t_proovedores_usua NOT NULL
   ,prov_contrasena   VARCHAR2(4000) CONSTRAINT nn_t_proovedores_cntr NOT NULL
   ,prov_rol          VARCHAR2(30)   CONSTRAINT nn_t_proovedores_rol  NOT NULL
)
TABLESPACE SYSTEM