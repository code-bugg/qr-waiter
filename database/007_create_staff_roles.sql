CREATE TABLE staff_roles (
    staff_role_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role_name VARCHAR(20) NOT NULL UNIQUE,
    CONSTRAINT chk_staff_roles_name
        CHECK (role_name IN ('waiter', 'admin'))
);

INSERT INTO staff_roles (role_name)
VALUES ('waiter'), ('admin');

CREATE TABLE staff_users (
    auth0_subject VARCHAR(255) PRIMARY KEY,
    staff_role_id SMALLINT NOT NULL REFERENCES staff_roles (staff_role_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_staff_users_auth0_subject_not_blank
        CHECK (length(btrim(auth0_subject)) > 0)
);

-- Existing session owners are not assigned roles because their staff role is not recorded.
