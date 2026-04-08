# Spring Boot RBAC Backend

A complete beginner-friendly **Role-Based Access Control (RBAC)** backend project built using:
- Spring Boot
- Spring Security
- Spring Data JPA
- H2 Database

This project demonstrates:
- Username/password authentication
- Role-based authorization with `ROLE_USER` and `ROLE_ADMIN`
- Endpoint-level access control
- Proper HTTP responses (`401` and `403`)

## 1. Project Structure

```text
springboot-rbac-backend
├── src/main/java/com/example/rbac
│   ├── config
│   │   └── SecurityConfig.java
│   ├── controller
│   │   ├── AdminController.java
│   │   ├── AuthController.java
│   │   ├── PublicController.java
│   │   └── UserController.java
│   ├── dto
│   │   ├── LoginRequest.java
│   │   └── LoginResponse.java
│   ├── entity
│   │   ├── Role.java
│   │   └── User.java
│   ├── exception
│   │   ├── RestAccessDeniedHandler.java
│   │   └── RestAuthenticationEntryPoint.java
│   ├── repository
│   │   └── UserRepository.java
│   ├── security
│   │   └── CustomUserDetailsService.java
│   └── RbacApplication.java
├── src/main/resources
│   ├── application.properties
│   └── data.sql
├── screenshots
│   └── .gitkeep
├── .gitignore
├── pom.xml
└── README.md
```

## 2. Security Rules

- `GET /api/public/hello` -> Public (no login required)
- `GET /api/user/profile` -> `ROLE_USER` or `ROLE_ADMIN`
- `GET /api/admin/dashboard` -> `ROLE_ADMIN` only
- `POST /api/auth/login` -> Validates username/password and returns login response

## 3. Sample Users

Loaded from `data.sql`:

- USER:
  - username: `student`
  - password: `password`
  - roles: `ROLE_USER`

- ADMIN:
  - username: `admin`
  - password: `password`
  - roles: `ROLE_USER`, `ROLE_ADMIN`

## 4. Setup and Run

### Prerequisites
- Java 17+
- Maven not required (wrapper included)

### Run Steps

```bash
./mvnw clean install
./mvnw spring-boot:run
```

For Windows PowerShell:

```powershell
.\mvnw.cmd clean install
.\mvnw.cmd spring-boot:run
```

App runs at:
- `http://localhost:8080`

H2 console:
- `http://localhost:8080/h2-console`
- JDBC URL: `jdbc:h2:mem:rbacdb`
- user: `sa`
- password: *(empty)*

## 5. Postman Testing Guide

### A. Public Endpoint (No Auth)
- Method: `GET`
- URL: `http://localhost:8080/api/public/hello`
- Expected: `200 OK`

### B. Login Check
- Method: `POST`
- URL: `http://localhost:8080/api/auth/login`
- Body (JSON):

```json
{
  "username": "student",
  "password": "password"
}
```

- Expected: `200 OK` with username and roles

### C. USER Endpoint with USER Credentials
- Method: `GET`
- URL: `http://localhost:8080/api/user/profile`
- Authorization: Basic Auth
  - username: `student`
  - password: `password`
- Expected: `200 OK`

### D. ADMIN Endpoint with ADMIN Credentials
- Method: `GET`
- URL: `http://localhost:8080/api/admin/dashboard`
- Authorization: Basic Auth
  - username: `admin`
  - password: `password`
- Expected: `200 OK`

### E. Unauthorized (`401`)
- Method: `GET`
- URL: `http://localhost:8080/api/user/profile`
- No Authorization header
- Expected: `401 Unauthorized`

### F. Forbidden (`403`)
- Method: `GET`
- URL: `http://localhost:8080/api/admin/dashboard`
- Authorization: Basic Auth
  - username: `student`
  - password: `password`
- Expected: `403 Forbidden`

## 6. Screenshot Instructions

Take 5 screenshots and place them in the `screenshots` folder:

1. `01-public-200.png` -> `/api/public/hello` returns 200
2. `02-login-200.png` -> `/api/auth/login` success response
3. `03-user-profile-200.png` -> USER accessing `/api/user/profile`
4. `04-admin-dashboard-200.png` -> ADMIN accessing `/api/admin/dashboard`
5. `05-admin-dashboard-403.png` -> USER blocked on `/api/admin/dashboard`

Optional:
- `06-user-profile-401.png` -> no auth hitting `/api/user/profile`

## 7. Student-Friendly Explanation

### Authentication
Authentication means checking *who you are*. Here we use username and password with Spring Security.

### Authorization
Authorization means checking *what you can access*. We assign roles to users and protect URLs by role.

### Roles Used
- `ROLE_USER` -> can access user endpoints
- `ROLE_ADMIN` -> can access both user and admin endpoints

### Why `401` and `403`?
- `401 Unauthorized`: You are not logged in.
- `403 Forbidden`: You are logged in but do not have required permissions.

## 8. Useful API Summary

- `GET /api/public/hello`
- `POST /api/auth/login`
- `GET /api/user/profile`
- `GET /api/admin/dashboard`
