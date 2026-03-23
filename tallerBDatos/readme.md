# Taller HealthPulse

## En este taller haremos uso del lenguaje de SQL para evidenciar la creacion y manejo de las bases de datos relacionales


# 1. Modularidad
El diseño permite que el módulo de signos vitales porque su unica dependencia es la tabla de pacientes. Esta no depende de citas ni de medicos, lo que reduce el acoplamiento con otros modulos del sistema.

En caso de el monitoreo crezca y este requiera su propio servidor, bastaria con migrar la tabla de signos vitales junto con la de pacientes o consumir los datos de pacientes mediante un servicio externo (API) Esto facilita una arquitectura distribuida o basada en microservicios sin afectar el resto del sistema

# 2. Acoplamiento
Se llega a la conclusion de que la tabla de citas_medicas es aquella que actua como punto central del sistema debido a que conecta las entidades de pacientes y personal medico, sin olvidar que sirve de base para la generacion de las historias clinicas, por ello mismo un cambio a la estructura principal a esta tabla va a generar que el impacto hacia las diferentes partes del sistema sea muy notoria 

* La relacion con pacientes 
* La relacion con el personal medico
* La tabla de historias clinicas

![Imagen de la base de datos](Diagrama_dbml.png)

# 3. Cohesión
Se logra evidenciar que cada tabla tiene su funcion clara y no realiza ninguna relacion ciclica, gracias a que la informacion maas compleja esta en una sola tabla la cual es historia_clinica

esto permite:
* Mantener cada entidad enfocada en una única responsabilidad
* Reducir la redundancia de informacion
* Facilitar la evolucion del sistema sin afectar a las otras partes del modelo

# Conclusion
Este sistema ofrece un equilibrio entre modularidad, acoplamiento y cohesion permitiendo que sea escalable, mantenible y alineado con buenas practicas de arquitectura de datos

