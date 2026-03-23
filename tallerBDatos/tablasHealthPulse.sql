CREATE TABLE pacientes (
  ID SERIAL,
  cedula INT,
  nombre_paciente VARCHAR(50),
  fecha_nacimiento TIMESTAMP,
  tipo_sangre VARCHAR(10),
  
  CONSTRAINT pk_paciente PRIMARY KEY(id),
  CONSTRAINT uq_cedula UNIQUE(cedula)
  );
  
CREATE TABLE personal_medico (
    ID SERIAL,
    nombre_personal VARCHAR(50),
    tarjeta_profesional VARCHAR(50),
    especialidad VARCHAR(50),
    
    CONSTRAINT pk_personal_medico PRIMARY KEY (ID),
    CONSTRAINT uq_tarjeta UNIQUE (tarjeta_profesional)
  );
    
CREATE TABLE citas_medicas(
  ID SERIAL,
  id_paciente INT,
  id_personal_medico INT NULL,
  fecha_cita TIMESTAMP,
  motivo VARCHAR(100),
  
  CONSTRAINT pk_cita PRIMARY KEY (ID),
  
  CONSTRAINT fk_id_paciente 
  FOREIGN KEY (id_paciente) 
  REFERENCES pacientes(ID)
  on delete CASCADE,
  
  CONSTRAINT fk_id_personal_medico 
  FOREIGN KEY (id_personal_medico) 
  REFERENCES personal_medico(id) 
  on DELETE SET NULL
  
  );
  
 CREATE TABLE historia_clinica (
   ID SERIAL,
   id_cita INT,
   diagnostico VARCHAR(100),
   tratamiento VARCHAR(100),
   
   CONSTRAINT pk_historia_clinica PRIMARY KEY (ID),
   CONSTRAINT uq_cita UNIQUE (id_cita),
   
   CONSTRAINT fk_id_cita_medica 
   FOREIGN KEY (id_cita) 
   REFERENCES citas_medicas(ID)
   on DELETE CASCADE
   
   );
   
CREATE TABLE signos_vitales (
  ID SERIAL,
  frecuencia_cardiaca INT,
  temperatura DECIMAL,
  fecha_hora TIMESTAMP,
  id_paciente_signos INT,
  
  CONSTRAINT pk_signos PRIMARY KEY (ID),
  
  CONSTRAINT fk_id_paciente_signos 
  FOREIGN KEY (id_paciente_signos) 
  REFERENCES pacientes(ID)
  on DELETE CASCADE
  
  );
   
  