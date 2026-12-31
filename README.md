# 🔐 Secure User Authentication System

A secure web-based authentication system built using **Java Servlets, JSP, JDBC, PostgreSQL, and Bootstrap 5**. The application allows users to register, log in, and access a protected dashboard with role-based authorization.

---

## 📌 Project Overview

This project demonstrates the implementation of a complete authentication workflow in Java Web Development following the MVC architecture.

It includes:

- User Registration
- User Login Authentication
- Role-Based Authorization
- PostgreSQL Database Integration
- Responsive Bootstrap UI
- Form Validation
- JDBC Connectivity
- Protected Home Dashboard

---

## ✨ Features

- 🔐 Secure User Registration
- 👤 User Login Authentication
- 🛡️ Role-Based Authorization (User/Admin)
- 📊 Protected Home Dashboard
- 🗄️ PostgreSQL Database Connectivity
- ⚡ JDBC Integration
- 🎨 Responsive Bootstrap 5 Interface
- ✅ Client-side Form Validation
- 🏗️ MVC Architecture
- 🔄 Clean Navigation Flow

---

## 🛠️ Tech Stack

| Technology | Usage |
|------------|-------|
| Java | Backend |
| JSP | View Layer |
| Servlets | Controller |
| JDBC | Database Connectivity |
| PostgreSQL | Database |
| Apache Tomcat 10 | Web Server |
| Bootstrap 5 | UI Framework |
| HTML5 | Structure |
| CSS3 | Styling |
| JavaScript | Client-side Validation |

---

## 📂 Project Structure

```
Secure-User-Authentication
│
├── src
│   └── main
│       ├── java
│       │   └── com.sua
│       │       ├── dao
│       │       ├── entities
│       │       ├── servlet
│       │       └── util
│       │
│       └── webapp
│           ├── Register.jsp
│           ├── Login.jsp
│           ├── Home.jsp
│           └── WEB-INF
│
└── README.md
```

---

## 🗄️ Database Schema

### Users Table

| Column | Type |
|---------|------|
| id | BIGSERIAL |
| full_name | VARCHAR(100) |
| email | VARCHAR(100) |
| password | VARCHAR(255) |
| role | VARCHAR(20) |

---

## 🚀 Application Flow

```
Registration
      │
      ▼
Store User in PostgreSQL
      │
      ▼
Login Authentication
      │
      ▼
Validate Credentials
      │
      ▼
Role Verification
      │
      ▼
Protected Home Dashboard
```

---

## 📸 Screenshots

### Registration Page

<img width="1240" height="751" alt="Screenshot_30-7-2026_15569_localhost" src="https://github.com/user-attachments/assets/091a4051-4823-4b27-8b5a-5c61453e9f6b" />


---

### Login Page

<img width="1240" height="588" alt="Screenshot_30-7-2026_155634_localhost" src="https://github.com/user-attachments/assets/d97dd43a-c43e-415c-b07d-7c64e888270a" />


---

### Home Dashboard

<img width="1240" height="588" alt="Screenshot_30-7-2026_155728_localhost" src="https://github.com/user-attachments/assets/92858709-801f-4e59-9b92-adb294110f83" />


---

### PostgreSQL Database

<img width="1178" height="430" alt="Screenshot 2026-07-30 170041" src="https://github.com/user-attachments/assets/102e5361-b3be-49cf-9a93-443e5f0a7f15" />


---

## ⚙️ Installation

### Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/secure-user-authentication.git
```

### Open Project

Import the project into **Eclipse IDE**.

### Configure Database

Create a PostgreSQL database.

Example:

```sql
CREATE DATABASE secure_auth;
```

Create the required users table.

Update database credentials inside:

```
DBConnection.java
```

### Run

- Start Apache Tomcat
- Deploy the project
- Open:

```
http://localhost:8080/Secure-User-Authentication
```

---

## 🎯 Learning Outcomes

Through this project, I gained practical experience with:

- Java Servlets
- JSP
- MVC Architecture
- JDBC
- PostgreSQL
- Authentication Workflow
- Authorization
- Bootstrap UI Design
- Form Validation
- Web Application Development

---

## 🔮 Future Enhancements

- Password Hashing using BCrypt
- Session Management
- Forgot Password
- Email Verification
- Remember Me Functionality
- User Profile Management
- Admin Dashboard
- REST API Integration
- Spring Boot Migration
- JWT Authentication

---

## 👨‍💻 Author

**Devendra Salunke**

Java Full Stack Developer
LinkedIn: *(https://www.linkedin.com/in/devendra-salunke-97274b365/)*

GitHub: *(https://github.com/Devendra7272)*

---

## ⭐ Support

If you found this project helpful, 
