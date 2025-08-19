CREATE TABLE IF NOT EXISTS issues(
    id BIGINT AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL UNIQUE,
    mensaje  VARCHAR(350) NOT NULL UNIQUE,
    fecha_creacion DATE NOT NULL,
    estado VARCHAR(30) NOT NULL,
    autor_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    PRIMARY KEY(id),
    FOREIGN KEY(autor_id) REFERENCES usuarios(id),
    FOREIGN KEY(project_id) REFERENCES projects(id)
)ENGINE=InnoDB DEFAULT CHARSET=UTF8;