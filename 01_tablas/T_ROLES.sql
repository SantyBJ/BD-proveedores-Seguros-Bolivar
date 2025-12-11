Prompt
Prompt Creando tabla t_roles
Prompt
/**********************************************************************************/
CREATE TABLE t_roles
(
    role_role       VARCHAR2(30)
   ,role_descipcion VARCHAR2(200) CONSTRAINT nn_t_roles_desc NOT NULL
)
TABLESPACE SYSTEM