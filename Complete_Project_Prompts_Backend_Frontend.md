# Blood Donor Management System - Complete Project Prompts (Backend + Frontend)

## Backend - Database & Entity Setup (1-5)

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

## Backend - Microservices Architecture (6-10)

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

## Backend - Controllers & Business Logic (11-17)

### 11. Donor Registration Controller
I need to create user registration functionality for my blood donor system. Please help me build a REST controller with POST /api/donors/register endpoint that includes email uniqueness validation, password encryption, proper HTTP status codes, and comprehensive error handling with meaningful messages.

### 12. Authentication Controllers
I want to create login functionality for different user types. Please help me build login controllers for admin login (/api/auth/login) and donor login (/api/donors/login) with proper JWT token generation, role-based responses, and session management.

### 13. Blood Camp Management System
I want admins to be able to manage blood donation camps. Please help me create CRUD operations for blood camps including POST /api/donors/blood-camps for adding new camps (admin only), GET with filtering by location and date, and proper authorization checks for admin-only operations.

### 14. Donation History Tracking
I need to track and manage donation records with business rules. Please help me implement donation history management with POST /api/donors/register-to-donate for new registrations, GET endpoints for individual donor history and admin view of all donations, and proper data validation.

### 15. Donor Profile Management
I want donors to manage their profiles. Please help me create endpoints for viewing donor profiles (GET /api/donors/profile/{email}), updating profile information (PUT /api/donors/profile/{email}), and ensuring proper validation and security.

### 16. Blood Inventory Management
I want to manage blood bank inventory operations effectively. Please help me create inventory management controllers with GET /api/blood-bank/inventory (filtering by blood type), POST for adding new units, PUT for updating quantities, and proper transaction management.

### 17. Admin Dashboard APIs
I need administrative functionality for system management. Please help me create admin endpoints for viewing all donors, managing users, accessing system statistics, and proper authorization to ensure only admins can access these features.

## Frontend - Angular Setup & Configuration (18-22)

### 18. Angular Project Setup
I need to create an Angular frontend for my blood donor management system. Please help me set up Angular 16+ project with Angular Material for UI components, configure routing for different user roles (admin, donor, blood bank staff), and set up the basic project structure with proper folder organization.

### 19. Authentication Service Frontend
I want to handle user authentication in my Angular app. Please help me create an AuthService that manages JWT tokens, handles login/logout for different user types (admin, donor), stores user information in localStorage, and provides methods to check authentication status and user roles.

### 20. HTTP Interceptor Setup
I need to automatically add JWT tokens to API requests. Please help me create an HTTP interceptor that adds Authorization headers to all requests, handles token expiration, redirects to login on 401 errors, and manages CORS issues when communicating with Spring Boot backend.

### 21. Route Guards Implementation
I want to protect certain routes based on user authentication and roles. Please help me create AuthGuard that checks if user is authenticated, RoleGuard for role-based access control, and configure routes to redirect unauthorized users to appropriate login pages.

### 22. Angular Material Configuration
I need a consistent UI design for my application. Please help me set up Angular Material with proper theming, configure material modules for components like cards, buttons, forms, tables, navigation, and create a responsive layout that works on mobile and desktop.

## Frontend - Components & Services (23-32)

### 23. Login Components Creation
I need separate login interfaces for different user types. Please help me create admin login component with username/password fields, donor login component with email/password, registration component for new donors, and proper form validation with error handling and user feedback.

### 24. Navigation and Layout Components
I want a responsive navigation system for my application. Please help me create a main navigation component with role-based menu items, responsive sidebar navigation that collapses on mobile, user profile dropdown with logout functionality, and proper routing between different sections.

### 25. Donor Dashboard Implementation
I need a dashboard for donors to manage their activities. Please help me create a donor dashboard component that shows donation history, upcoming blood camps, eligibility status, profile information, and quick actions like registering for donations or updating profile.

### 26. Admin Dashboard Creation
I want an administrative interface for system management. Please help me create an admin dashboard with statistics cards showing total donors and donations, navigation to manage blood camps, view all donation history, manage users, and access system reports.

### 27. Blood Camps Management Interface
I need interfaces for both viewing and managing blood camps. Please help me create a blood camps list component for donors to view and register for camps, and an admin blood camps management component with forms to add new camps, edit existing ones, and view registrations.

### 28. Donor Registration Form
I want a comprehensive registration form for new donors. Please help me create a multi-step registration form with personal information, contact details, blood type selection, address information, proper validation for email uniqueness, password strength, and user-friendly error messages.

### 29. Donation History Components
I need to display donation history for different user types. Please help me create a donation history component that shows individual donor's history when accessed by donors, displays all donations system-wide for admins, includes filtering and sorting options, and proper data formatting.

### 30. Blood Inventory Management Interface
I want blood bank staff to manage inventory effectively. Please help me create inventory management components with blood stock display by type, forms to add/update inventory, low stock alerts, blood request management, and integration with donation data.

### 31. Donor Profile Management
I need donors to view and update their profiles. Please help me create a donor profile component with view mode showing all donor information, edit mode with form validation, password change functionality, and proper error handling for profile updates.

### 32. Register to Donate Component
I want donors to register for blood donations. Please help me create a register-to-donate component with donation date selection (future dates only), location input, blood bank selection, notes field, integration with blood camp data for pre-filling, and proper form validation.

## Frontend - Services & Data Management (33-37)

### 33. Donor Service Implementation
I need to handle all donor-related API calls in my Angular app. Please help me create a DonorService with methods for donor registration, profile management, donation history retrieval, blood camp operations, and proper error handling with user-friendly messages.

### 34. Blood Bank Service Creation
I want to manage blood bank operations from the frontend. Please help me create a BloodBankService with methods for inventory management, blood requests, low stock alerts, reporting features, and integration with donor service for blood collection updates.

### 35. Admin Service Development
I need administrative functionality in my Angular app. Please help me create an AdminService with methods for user management, system statistics, dashboard data retrieval, blood camp management, and proper authorization checks for admin-only operations.

### 36. HTTP Error Handling
I want comprehensive error handling for API calls. Please help me implement global error handling that catches HTTP errors, displays user-friendly error messages, handles different error types (validation, authentication, server errors), and provides fallback mechanisms for failed requests.

### 37. Data Models and Interfaces
I need TypeScript interfaces for type safety in my Angular app. Please help me create interfaces for Donor, BloodCamp, DonationHistory, User authentication, API responses, and enums for BloodType and UserRoles that match the backend models.

## Error Handling & Integration Issues (38-42)

### 38. CORS and Backend Integration
I'm having problems connecting my Angular frontend to the Spring Boot backend. Please help me fix CORS policy violations, configure proper CORS settings in API Gateway and individual services, resolve issues with JWT token transmission, and handle preflight requests properly.

### 39. Authentication Flow Issues
I'm experiencing problems with user authentication between frontend and backend. Please help me fix JWT token validation issues, resolve login/logout flow problems, handle token expiration and refresh, and ensure proper role-based access control works across the application.

### 40. Form Validation and User Experience
I want to improve form validation and user feedback in my Angular app. Please help me implement comprehensive form validation with real-time feedback, handle backend validation errors gracefully, display loading states during API calls, and provide clear success/error messages to users.

### 41. Routing and Navigation Issues
I'm having problems with Angular routing and navigation. Please help me fix route guard issues that prevent proper access control, resolve navigation problems between different user dashboards, handle deep linking and browser refresh scenarios, and ensure proper redirection after login/logout.

### 42. Data Synchronization and State Management
I need to keep frontend data synchronized with backend changes. Please help me implement proper data refresh mechanisms, handle real-time updates for donation history and blood camps, manage component state effectively, and ensure data consistency across different parts of the application.