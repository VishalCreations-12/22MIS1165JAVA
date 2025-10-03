# Student Complaint Portal (Spring Boot + JSP) 🎓

A simple college complaint management web application built with **Spring Boot MVC**, **JSP views**, **in-memory storage**, and **dependency injection**. Students can register/login and submit complaints; admins can view all complaints, update their status, and reply. Dashboards render helpful pie charts for status and category breakdowns.

---

## Features ✨

- **Spring Boot MVC** with **JSP** views (no database; uses in-memory services).
- **Dependency Injection**: Utilizes standard Spring annotations (`@Controller`, `@Service`, `@Component`).
- **Authentication**: In-memory user store and session-based login for both **Admin** and **Students**.
- **Student Functionality**
    - Register/Login.
    - Submit complaints (including name, department, category, and description).
    - View their submitted complaints and any admin replies.
    - **Student Dashboard** with informative pie charts showing status and category breakdowns.
- **Admin Functionality**
    - **Admin Dashboard** with key performance indicators (KPIs) and pie charts (status, category).
    - List all submitted complaints.
    - View and update a specific complaint (change status and add an admin reply/message).

---

## Tech Stack 🛠️

- **Backend**: **Java 17**, **Spring Boot 3** (MVC)
- **Frontend**: **JSP** + **JSTL**, **Chart.js** (via CDN for dashboards)
- **Data/Logic**: In-memory services (no persistent DB), **Jakarta Validation**
- **Build**: **Maven**

---

## Getting Started 🚀

### Prerequisites
- **JDK 17+**
- **Maven 3.9+**

### Run (Development)

Clone the repository and run the following commands:

```bash
# Clean, package, and run the Spring Boot application
mvn clean package
mvn spring-boot:run
