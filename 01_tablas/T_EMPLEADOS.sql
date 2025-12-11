Prompt
Prompt Creando tabla t_empleados
Prompt

CREATE TABLE t_empleados
(
    empl_empl           NUMBER(20)
   ,empl_tipo_documento VARCHAR2(2)    CONSTRAINT nn_t_empleados_tpdc     NOT NULL
   ,empl_nombres        VARCHAR2(50)   CONSTRAINT nn_t_empleados_nmbr     NOT NULL
   ,empl_apellidos      VARCHAR2(50)   CONSTRAINT nn_t_empleados_apll     NOT NULL
   ,empl_cargo          NUMBER(5)      CONSTRAINT nn_t_empleados_carg     NOT NULL
   ,empl_dependencia    NUMBER(4)      CONSTRAINT nn_t_empleados_dpnc     NOT NULL
   ,empl_area           NUMBER(3)      CONSTRAINT nn_t_empleados_area     NOT NULL
   ,empl_estado         VARCHAR2(1)    CONSTRAINT nn_t_empleados_estd     NOT NULL
   ,empl_ciudad_nac     NUMBER(5)      CONSTRAINT nn_t_empleados_ciud_nac NOT NULL
   ,empl_dptmnto_nac    NUMBER(4)      CONSTRAINT nn_t_empleados_dpto_nac NOT NULL
   ,empl_pais_nac       NUMBER(3)      CONSTRAINT nn_t_empleados_pais_nac NOT NULL
   ,empl_fecha_nac      DATE           CONSTRAINT nn_t_empleados_fech_nac NOT NULL
   ,empl_ciudad_res     NUMBER(5)      CONSTRAINT nn_t_empleados_ciud_res NOT NULL
   ,empl_dptmnto_res    NUMBER(4)      CONSTRAINT nn_t_empleados_dpto_res NOT NULL
   ,empl_pais_res       NUMBER(3)      CONSTRAINT nn_t_empleados_pais_res NOT NULL
   ,empl_direccion      VARCHAR2(200)  CONSTRAINT nn_t_empleados_dire     NOT NULL
   ,empl_correo         VARCHAR2(80)   CONSTRAINT nn_t_empleados_corr     NOT NULL
   ,empl_telefono       NUMBER(20)     CONSTRAINT nn_t_empleados_tele     NOT NULL
   ,empl_usuario        VARCHAR2(20)   CONSTRAINT nn_t_empleados_usua     NOT NULL
   ,empl_contrasena     VARCHAR2(4000) CONSTRAINT nn_t_empleados_contra   NOT NULL
   ,empl_rol            VARCHAR2(30)   CONSTRAINT nn_t_empleados_rol      NOT NULL
)
TABLESPACE SYSTEM;