# BugTrackr (Spring Boot Issue Tracker)

Proyecto basado en el reto de foro, convertido en un **sistema de seguimiento de incidencias**.

## Entidades
- **Issue** (antes Topico)
- **Note** (antes Respuesta)
- **Project** (antes Curso)
- **Usuario** con roles y autenticación JWT

## Endpoints
- Auth: `POST /login`
- Issues: `GET/POST /issues`, `GET/PUT/DELETE /issues/{id}`
- Notes: `GET/POST /notes`, `GET/PUT/DELETE /notes/{id}`
- Users: `POST /usuarios`, `GET/DELETE /usuarios/{id}`

## Stack
- Spring Boot, Spring Security (JWT)
- JPA/Hibernate + Flyway
- Validaciones y manejo de errores

## Configuración
`api/src/main/resources/application.properties`:
```
spring.datasource.url=jdbc:mysql://localhost:3306/bugtrackr_api
spring.datasource.username=Alura
spring.datasource.password=challenge
api.security.secret=${JWT_SECRET}
```
Ejecutar migraciones automáticas con Flyway.

## Ejecutar
```bash
cd api
./mvnw spring-boot:run
```
