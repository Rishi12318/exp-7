INSERT INTO roles (name) VALUES ('ROLE_USER');
INSERT INTO roles (name) VALUES ('ROLE_ADMIN');

-- password = password
INSERT INTO app_users (username, password) VALUES ('student', '$2a$10$7EqJtq98hPqEX7fNZaFWoOHiRz0s5momkMumZ5qX6Ch12HaxDTXii');
INSERT INTO app_users (username, password) VALUES ('admin', '$2a$10$7EqJtq98hPqEX7fNZaFWoOHiRz0s5momkMumZ5qX6Ch12HaxDTXii');

INSERT INTO user_roles (user_id, role_id) VALUES (1, 1);
INSERT INTO user_roles (user_id, role_id) VALUES (2, 1);
INSERT INTO user_roles (user_id, role_id) VALUES (2, 2);
