Prompt
Prompt Creando tabla t_dependencia
Prompt
/**********************************************************************************/
CREATE TABLE t_dependencia
(
    dpnc_dpnc          NUMBER(4)
   ,dpnc_area          NUMBER(3)
   ,dpnc_nombre        VARCHAR2(80)  CONSTRAINT nn_t_dependencia_nmbr      NOT NULL
   ,dpnc_centro_costos NUMBER(20)    CONSTRAINT nn_t_dependencia_ceco      NOT NULL
   ,dpnc_nombre_ceco   VARCHAR2(80)  CONSTRAINT nn_t_dependencia_nmbr_ceco NOT NULL
)
TABLESPACE SYSTEM