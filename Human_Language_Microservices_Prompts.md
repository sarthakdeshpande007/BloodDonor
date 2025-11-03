# 40 Microservices Prompts - Blood Donor Management System

## Database Setup (1-8)

### 1. Database Schema Design
I need to create a MySQL database schema for my blood donor management system. Please help me design tables for donors (with personal information, blood type, eligibility status), blood_camps (with location, date, time details), and donation_history (linking donors to their donation records). Include proper primary keys, foreign keys, relationships, and constraints for data integrity.

### 2. JPA Entity Creation
I'm building a Spring Boot microservice and need to create JPA entities. Please help me create Donor entity with fields like id, firstName, lastName, email, phone, dateOfBirth, bloodType (enum), address, eligibility status, and registrationDate. Also create BloodCamp and DonationHistory entities with proper JPA annotations, validation, and relationships.

### 3. Repository Layer Implementation
I need to create Spring Data JPA repositories for my blood donor system. Please help me build DonorRepository with methods like findByEmail, findByBloodType, findByEligibleTrue. Also create BloodCampRepository and DonationHistoryRepository with custom query methods, pagination support, and proper annotations.

### 4. Database Configuration Setup
I'm setting up multiple microservices and need database configuration. Please help me configure application.yml files for each service with proper database URLs, connection pooling with HikariCP, JPA properties for different environments (dev, test, prod), and transaction management settings.

### 5. Data Transfer Objects (DTOs)
I want to separate my API contracts from internal entities. Please help me create DTOs like DonorRegistrationRequest, DonorResponse, BloodCampDTO, and DonationHistoryDTO with proper validation annotations. Also show me how to create mapper classes for entity-DTO conversion.

### 6. Database Performance Optimization
My application will handle large amounts of data and I need to optimize database performance. Please help me create indexes for frequently queried fields like email, blood type, and location. Also show me how to design composite indexes for complex queries and implement database partitioning strategies.

### 7. Audit Trail Implementation
I need to track changes to entities for compliance purposes. Please help me implement JPA audit functionality with @CreatedDate, @LastModifiedDate, @CreatedBy annotations. Also show me how to create audit tables for tracking entity changes and system events.

### 8. Database Security Configuration
I want to secure my database access and sensitive data. Please help me configure database user roles with minimal permissions, set up encrypted connections, implement data encryption for sensitive fields like passwords, and add proper backup and recovery procedures.

## Microservices Architecture (9-16)

### 9. Service Registry Setup
I'm building a microservices architecture and need service discovery. Please help me set up a Eureka Service Registry on port 8761 with proper configuration. Show me how to configure application.yml, disable self-registration for the registry server, add health check endpoints, and include Docker configuration for deployment.

### 10. API Gateway Configuration
I need a centralized entry point for my microservices. Please help me create a Spring Cloud Gateway that routes requests to auth-service (8081), donor-service (8082), blood-bank-service (8083), and admin-service (8084). Include CORS configuration, request/response logging, load balancing, and proper error handling.

### 11. Authentication Service Implementation
I need to build a secure authentication system for my application. Please help me create an authentication microservice with JWT token management, user roles (ADMIN, DONOR, BLOOD_BANK_STAFF), login/logout endpoints, password encryption with BCrypt, token refresh functionality, and role-based access control.

### 12. Donor Service Development
I want to create the core donor management functionality. Please help me build a donor microservice with donor registration (email uniqueness validation), profile management (view/update operations), donation history tracking, blood camp registration, eligibility checking based on 56-day rule, and search capabilities by blood type and location.

### 13. Blood Bank Service Creation
I need to manage blood inventory and requests. Please help me create a blood bank microservice with inventory tracking by blood types and quantities, low stock alerts, blood request management system, expiration date tracking, inventory operations (add/remove/transfer), and integration with donor service for updates.

### 14. Admin Service Implementation
I need administrative functionality for system management. Please help me create an admin service with user management operations, system configuration management, reporting and analytics endpoints, bulk data operations, system monitoring features, and proper authorization for admin-only operations.

### 15. Configuration Management Setup
I want centralized configuration management for my microservices. Please help me set up Spring Cloud Config Server with Git repository for storing configurations, environment-specific property files, configuration refresh without restart, encryption for sensitive values, and proper versioning.

### 16. Inter-Service Communication Design
I need my microservices to communicate effectively. Please help me implement both synchronous communication using REST APIs and asynchronous messaging with RabbitMQ or Kafka. Include proper error handling, retry mechanisms, circuit breaker patterns, and monitoring for service communications.

## Feign Clients & Communication (17-24)

### 17. Feign Client Configuration
I need my microservices to communicate with each other reliably. Please help me set up Feign clients for service-to-service communication. Show me how to create AuthServiceClient in donor-service for token validation, implement proper error handling with fallback methods, configure timeouts and retry mechanisms, and add circuit breaker patterns for resilience.

### 18. Service-to-Service Authentication
I want to secure communication between my microservices. Please help me implement service-to-service authentication with API keys or service tokens, request signing for sensitive operations, SSL/TLS configuration for encrypted communication, and proper audit trails for all inter-service calls.

### 19. Data Synchronization Strategy
I need to maintain data consistency across my microservices. Please help me design an event-driven architecture using message queues, implement eventual consistency patterns, create compensation patterns for failed transactions, and add conflict resolution mechanisms for concurrent updates.

### 20. Load Balancing Configuration
I want to distribute load effectively across my service instances. Please help me configure client-side load balancing with Ribbon, set up health checks for service instances, implement graceful shutdown procedures, add service versioning support, and configure automatic scaling based on load metrics.

### 21. Message Queue Integration
I need asynchronous communication between my microservices. Please help me set up RabbitMQ or Apache Kafka for message handling, create message producers and consumers, implement message routing and exchange configurations, add dead letter queues for failed messages, and include monitoring for queue health.

### 22. Distributed Tracing Implementation
I want to monitor requests flowing through my microservices. Please help me implement distributed tracing with Zipkin or Jaeger, configure trace propagation across service boundaries, add custom spans for important operations, implement correlation ID generation, and create trace analysis dashboards.

### 23. API Versioning Strategy
I need to manage API evolution as my system grows. Please help me implement URL-based versioning strategy (/v1/, /v2/), create version deprecation and migration strategies, add proper documentation for each version, implement version-specific routing in API Gateway, and create automated testing for multiple versions.

### 24. Service Mesh Setup
I want advanced networking capabilities for my microservices. Please help me set up Istio or Linkerd service mesh, configure traffic management and routing rules, implement mutual TLS for encryption, add observability and monitoring capabilities, and create security policies and access controls.

## Controllers & Business Logic (25-30)

### 25. Donor Registration Controller
I need to create user registration functionality for my blood donor system. Please help me build a REST controller with POST /api/donors/register endpoint that includes email uniqueness validation, password strength checking, proper HTTP status codes (201 for success, 400 for validation errors), comprehensive error handling with meaningful messages, and rate limiting to prevent spam.

### 26. Blood Camp Management System
I want admins to be able to manage blood donation camps. Please help me create CRUD operations for blood camps including POST /api/donors/blood-camps for adding new camps (admin only), GET with filtering by location and date, PUT for updating camp details, DELETE for soft deletion, and proper authorization checks for admin-only operations.

### 27. Donation History Tracking
I need to track and manage donation records with business rules. Please help me implement donation history management with POST /api/donors/register-to-donate for new registrations, GET endpoints for individual and admin views, donation eligibility checking based on 56-day rule, statistics endpoints for trends, and proper audit logging.

### 28. Blood Inventory Management
I want to manage blood bank inventory operations effectively. Please help me create inventory management controllers with GET /api/blood-bank/inventory (filtering by blood type), POST for adding new units, PUT for updating quantities, DELETE for expired units, low stock monitoring, and proper transaction management for all operations.

### 29. Search and Filtering APIs
I need comprehensive search capabilities for my application. Please help me build search functionality for donors by name, blood type, location, and eligibility status. Include blood camp search with date ranges and location filters, donation history search, full-text search capabilities, sorting options, and pagination for large result sets.

### 30. Notification System Implementation
I want to keep users informed about important events. Please help me create a notification system with email notifications for donation reminders, SMS notifications for urgent blood requests, in-app notifications for camp registrations, push notifications for mobile apps, notification preferences management, and delivery tracking.

## Error Handling & Troubleshooting (31-40)

### 31. Database Connection Problems
I'm facing database connectivity issues in my Spring Boot microservices. Please help me troubleshoot and fix "Connection refused" errors by checking MySQL service status, resolve "Access denied for user" by verifying credentials in application.yml, handle connection pool exhaustion with HikariCP settings, fix timezone issues, and add proper retry mechanisms with circuit breakers.

### 32. Service Discovery Failures
My Eureka service registration is not working properly. Please help me diagnose and fix "Service not found" errors by checking Eureka connectivity, resolve service registration delays by adjusting heartbeat intervals, handle network partitioning scenarios, fix DNS resolution issues in containers, and implement fallback mechanisms when discovery fails.

### 33. Feign Client Communication Errors
I'm experiencing issues with inter-service communication using Feign clients. Please help me fix "Connection timeout" errors by adjusting timeout configurations, resolve "Read timeout" issues with retry mechanisms, handle "Service unavailable" errors with circuit breakers, fix serialization problems, and implement comprehensive logging for Feign calls.

### 34. JWT Token Validation Problems
I'm having authentication and authorization issues with JWT tokens. Please help me fix "Invalid token" errors by checking expiration and signature validation, resolve "Token not found" issues in headers, handle token refresh scenarios, fix role-based access control failures, resolve CORS issues preventing token transmission, and implement security logging.

### 35. Data Validation and Constraint Violations
I'm encountering data integrity issues in my application. Please help me handle "Email already exists" errors with uniqueness checking, resolve foreign key constraint violations, fix invalid date formats and business rule violations, handle enum validation errors for blood types, and implement comprehensive input validation with meaningful error messages.

### 36. Transaction Management Issues
I'm facing problems with database transactions in my microservices. Please help me fix "Transaction rolled back" errors by identifying root causes, handle distributed transaction failures across services, resolve deadlock situations, fix optimistic locking conflicts, handle transaction timeouts, and implement compensation patterns for failed transactions.

### 37. Memory and Performance Problems
My application is experiencing performance issues and memory problems. Please help me fix OutOfMemoryError by optimizing JVM settings, resolve slow database queries with proper indexing, handle connection pool exhaustion, fix N+1 query problems with JPA fetch strategies, resolve caching issues, and implement performance monitoring.

### 38. Configuration and Deployment Issues
I'm having problems deploying and configuring my microservices. Please help me fix "Port already in use" errors, resolve classpath and dependency conflicts, handle environment-specific configuration issues, fix Docker networking problems, resolve service startup dependencies, and add proper health checks for Kubernetes deployment.

### 39. API Gateway and Routing Problems
My Spring Cloud Gateway is not working correctly. Please help me fix "404 Not Found" errors in routing configuration, resolve CORS policy violations preventing frontend access, handle request/response transformation issues, fix load balancing problems with multiple instances, resolve filter chain ordering issues, and add proper error handling.

### 40. Monitoring and Logging Implementation
I need comprehensive monitoring for my microservices system. Please help me set up centralized logging with ELK stack (Elasticsearch, Logstash, Kibana), fix log aggregation issues across instances, implement performance monitoring with Prometheus, set up distributed tracing with Zipkin, add application metrics and alerting, and create monitoring dashboards.