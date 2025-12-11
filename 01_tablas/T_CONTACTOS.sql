Prompt
Prompt Creando tabla t_contactos
Prompt
/**********************************************************************************/
CREATE TABLE t_contactos
(
    ctos_ctos      NUMBER(10)   GENERATED ALWAYS AS IDENTITY
   ,ctos_nombres   VARCHAR2(50) CONSTRAINT nn_t_contactos_nmb1 NOT NULL
   ,ctos_apellidos VARCHAR2(50) CONSTRAINT nn_t_contactos_apl2 NOT NULL
   ,ctos_telefono  NUMBER(20)   CONSTRAINT nn_t_contactos_tele NOT NULL
   ,ctos_correo    VARCHAR2(80) CONSTRAINT nn_t_contactos_corr NOT NULL
)
TABLESPACE SYSTEM;