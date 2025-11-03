# Blood Donor Management System - Actual Project Prompts

## Database & Entity Setup (1-5)

### 1. Database Schema Design
I need to create a MySQL database schema for my blood donor management system. Please help me design tables for donors (with personal information, blood type, eligibility status), blood_camps (with location, date, time details), and donation_history (linking donors to their donation records). Include proper primary keys, foreign keys, relationships, and constraints for data integrity.

### 2. JPA Entity Creation
I'm building a Spring Boot microservice and need to create JPA entities. Please help me create Donor entity with fields like id, firstName, lastName, email, phone, dateOfBirth, bloodType (enum), address, eligibility status, and registrationDate. Also create BloodCamp and DonationHistory entities with proper JPA annotations, validation, and relationships.

### 3. Repository Layer Implementation
I need to create Spring Data JPA repositories for my blood donor system. Please help me build DonorRepository with methods like findByEmail, findByBloodType, findByEligibleTrue. Also create BloodCampRepository and DonationHistoryRepository with custom query methods like findAllByOrderByDonationDateDesc and findByDonorIdOrderByDonationDateDesc.

### 4. Database Configuration Setup
I'm setting up multiple microservices and need database configuration. Please help me configure application.yml files for each service with proper database URLs, MySQL connection settings, JPA properties, and fix common issues like "Access denied for user" and connection pool configuration.

### 5. Data Models and Enums
I want to create proper data models for my blood donor system. Please help me create BloodType enum with values like A_POSITIVE, B_NEGATIVE, O_POSITIVE, etc., and User roles enum with ADMIN, DONOR, BLOOD_BANK_STAFF. Also show me how to use these enums in JPA entities.

## Microservices Architecture (6-10)

### 6. Service Registry Setup
I'm building a microservices architecture and need service discovery. Please help me set up a Eureka Service Registry on port 8761 with proper configuration. Show me how to configure application.yml, disable self-registration for the registry server, and add health check endpoints.

### 7. API Gateway Configuration
I need a centralized entry point for my microservices. Please help me create a Spring Cloud Gateway that routes requests to auth-service (8081), donor-service (8082), blood-bank-service (8083), and admin-service (8084). Include CORS configuration for Angular frontend integration and proper error handling.

### 8. Authentication Service Implementation
I need to build a secure authentication system for my application. Please help me create an authentication microservice with JWT token management, user roles (ADMIN, DONOR, BLOOD_BANK_STAFF), login/logout endpoints, password encryption with BCrypt, and role-based access control for different user types.

### 9. Donor Service Development
I want to create the core donor management functionality. Please help me build a donor microservice with donor registration (email uniqueness validation), profile management (view/update operations), donation history tracking, blood camp registration, and search capabilities by blood type and location.

### 10. Blood Bank Service Creation
I need to manage blood inventory and requests. Please help me create a blood bank microservice with inventory tracking by blood types and quantities, low stock alerts, blood request management system, and integration with donor service for blood collection updates.

## Feign Clients & Communication (11-13)

### 11. Feign Client Configuration
I need my microservices to communicate with each other reliably. Please help me set up Feign clients for service-to-service communication. Show me how to create AuthServiceClient in donor-service for token validation, implement proper error handling with fallback methods, and configure timeouts.

### 12. Service-to-Service Authentication
I want to secure communication between my microservices. Please help me implement service authentication where services can validate tokens and user roles, and handle cases where services need to communicate without user context.

### 13. Error Handling in Feign Clients
I'm experiencing issues with inter-service communication using Feign clients. Please help me implement proper error handling, fallback mechanisms when services are unavailable, and logging for debugging communication issues between microservices.

## Controllers & Business Logic (14-20)

### 14. Donor Registration Controller
I need to create user registration functionality for my blood donor system. Please help me build a REST controller with POST /api/donors/register endpoint that includes email uniqueness validation, password encryption, proper HTTP status codes, and comprehensive error handling with meaningful messages.

### 15. Authentication Controllers
I want to create login functionality for different user types. Please help me build login controllers for admin login (/api/auth/login) and donor login (/api/donors/login) with proper JWT token generation, role-based responses, and session management.

### 16. Blood Camp Management System
I want admins to be able to manage blood donation camps. Please help me create CRUD operations for blood camps including POST /api/donors/blood-camps for adding new camps (admin only), GET with filtering by location and date, and proper authorization checks for admin-only operations.

### 17. Donation History Tracking
I need to track and manage donation records with business rules. Please help me implement donation history management with POST /api/donors/register-to-donate for new registrations, GET endpoints for individual donor history and admin view of all donations, and proper data validation.

### 18. Donor Profile Management
I want donors to manage their profiles. Please help me create endpoints for viewing donor profiles (GET /api/donors/profile/{email}), updating profile information (PUT /api/donors/profile/{email}), and ensuring proper validation and security.

### 19. Blood Inventory Management
I want to manage blood bank inventory operations effectively. Please help me create inventory management controllers with GET /api/blood-bank/inventory (filtering by blood type), POST for adding new units, PUT for updating quantities, and proper transaction management.

### 20. Admin Dashboard APIs
I need administrative functionality for system management. Please help me create admin endpoints for viewing all donors, managing users, accessing system statistics, and proper authorization to ensure only admins can access these features.

## Error Handling & Common Issues (21-25)

### 21. Database Connection Problems
I'm facing database connectivity issues in my Spring Boot microservices. Please help me troubleshoot and fix "Connection refused" errors, resolve "Access denied for user" by verifying MySQL credentials in application.yml, and handle connection pool configuration with proper password settings.

### 22. Service Discovery Failures
My Eureka service registration is not working properly. Please help me diagnose and fix "Service not found" errors by checking Eureka connectivity, resolve service registration delays, and ensure all services properly register with the discovery server.

### 23. CORS and Frontend Integration Issues
I'm having problems connecting my Angular frontend to the Spring Boot backend. Please help me fix CORS policy violations, configure proper CORS settings in API Gateway and individual services, and resolve issues with JWT token transmission from frontend to backend.

### 24. JWT Token Validation Problems
I'm having authentication and authorization issues with JWT tokens. Please help me fix "Invalid token" errors, resolve "Token not found" issues in headers, handle token refresh scenarios, and implement proper role-based access control for different user types.

### 25. Repository Method Issues
I'm encountering issues with Spring Data JPA repository methods. Please help me fix "404 Not Found" errors when calling repository endpoints, resolve issues with custom query methods like findAllByOrderByDonationDateDesc, and ensure proper repository method implementation and service restart procedures.