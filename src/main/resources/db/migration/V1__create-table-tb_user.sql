-- =========================
-- TABELA DE USUÁRIOS
-- =========================
CREATE TABLE tb_user
(
    user_id  CHAR(36)     NOT NULL,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,

    CONSTRAINT pk_tb_user PRIMARY KEY (user_id),
    CONSTRAINT uk_tb_user_username UNIQUE (username)
);

-- =========================
-- TABELA DE ROLES
-- =========================
CREATE TABLE tb_role
(
    role_id BIGINT      NOT NULL,
    name    VARCHAR(50) NOT NULL,

    CONSTRAINT pk_tb_role PRIMARY KEY (role_id),
    CONSTRAINT uk_tb_role_name UNIQUE (name)
);

-- =========================
-- TABELA DE JUNÇÃO
-- =========================
CREATE TABLE tb_users_roles
(
    user_id CHAR(36) NOT NULL,
    role_id BIGINT   NOT NULL,

    CONSTRAINT pk_tb_users_roles PRIMARY KEY (user_id, role_id),

    CONSTRAINT fk_user_role_user
        FOREIGN KEY (user_id)
            REFERENCES tb_user (user_id)
            ON DELETE CASCADE,

    CONSTRAINT fk_user_role_role
        FOREIGN KEY (role_id)
            REFERENCES tb_role (role_id)
            ON DELETE CASCADE
);

-- =========================
-- INDEXES
-- =========================
CREATE INDEX idx_tb_user_username ON tb_user (username);
CREATE INDEX idx_tb_users_roles_user ON tb_users_roles (user_id);
CREATE INDEX idx_tb_users_roles_role ON tb_users_roles (role_id);
