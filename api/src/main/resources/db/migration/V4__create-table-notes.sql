CREATE TABLE IF NOT EXISTS notes(
    id BIGINT AUTO_INCREMENT,
    mensaje VARCHAR(350) NOT NULL,
    issue_id  BIGINT NOT NULL,
    fecha_creacion DATE NOT NULL,
    autor_id BIGINT NOT NULL,
    solucion BOOLEAN NOT NULL,
    PRIMARY KEY(id),
    FOREIGN KEY(issue_id) REFERENCES issues(id),
    FOREIGN KEY(autor_id) REFERENCES usuarios(id)
)ENGINE=InnoDB DEFAULT CHARSET=UTF8;