Prompt
Prompt Agregando clave primaria a la tabla t_historico_empl
Prompt
/**********************************************************************************/
ALTER TABLE t_historico_empl ADD CONSTRAINT pk_t_historico_empl PRIMARY KEY (hsem_empleado, hsem_hsem);