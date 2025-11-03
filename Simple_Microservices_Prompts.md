# 40 Simple Microservices Prompts - Blood Donor System

## Database Setup (1-8)

### 1. Database Schema
Create MySQL tables for donors, blood_camps, donation_history with proper relationships and constraints.

### 2. JPA Entities
Create Donor, BloodCamp, DonationHistory entities with JPA annotations and validation.

### 3. Repositories
Create Spring Data repositories with custom query methods for each entity.

### 4. Database Config
Set up application.yml with database connection, HikariCP, and JPA properties.

### 5. DTOs
Create request/response DTOs with validation and entity mappers.

### 6. Database Indexes
Add indexes for email, blood type, location fields and composite indexes.

### 7. Audit Tables
Implement JPA audit with @CreatedDate, @LastModifiedDate annotations.

### 8. Database Security
Configure encrypted connections, user roles, and data encryption.

## Microservices Architecture (9-16)

### 9. Service Registry
Set up Eureka Server on port 8761 with proper configuration.

### 10. API Gateway
Create Spring Cloud Gateway with routing for all services and CORS.

### 11. Auth Service
Build JWT authentication service with login/logout and role-based access.

### 12. Donor Service
Create donor CRUD operations, registration, and eligibility checking.

### 13. Blood Bank Service
Build inventory management with stock tracking and alerts.

### 14. Admin Service
Create admin operations for user management and system configuration.

### 15. Config Server
Set up Spring Cloud Config with Git repository for centralized configuration.

### 16. Service Communication
Implement REST APIs and message queues for inter-service communication.

## Feign Clients (17-24)

### 17. Feign Setup
Create Feign clients for service-to-service calls with error handling.

### 18. Service Auth
Implement service-to-service authentication with API keys.

### 19. Data Sync
Design event-driven architecture for data consistency across services.

### 20. Load Balancing
Configure Ribbon load balancing with health checks.

### 21. Message Queues
Set up RabbitMQ for asynchronous communication between services.

### 22. Distributed Tracing
Implement Zipkin for request tracing across microservices.

### 23. API Versioning
Create URL-based API versioning strategy with backward compatibility.

### 24. Service Mesh
Set up Istio for advanced service communication and security.

## Controllers & Business Logic (25-30)

### 25. Donor Registration
Create POST /api/donors/register with validation and error handling.

### 26. Blood Camp Management
Build CRUD operations for blood camps with admin authorization.

### 27. Donation History
Implement donation tracking with eligibility rules and reporting.

### 28. Inventory Management
Create blood inventory CRUD with transaction management.

### 29. Search APIs
Build search functionality with filtering, sorting, and pagination.

### 30. Notifications
Implement email/SMS notifications for donations and alerts.

## Error Handling (31-40)

### 31. Database Errors
Fix connection refused, access denied, and connection pool issues.

### 32. Service Discovery
Resolve Eureka registration failures and service not found errors.

### 33. Feign Client Errors
Handle connection timeouts, service unavailable, and retry mechanisms.

### 34. JWT Token Issues
Fix invalid token, token expiration, and CORS problems.

### 35. Data Validation
Handle constraint violations, email duplicates, and validation errors.

### 36. Transaction Issues
Resolve transaction rollbacks, deadlocks, and distributed transaction failures.

### 37. Performance Issues
Fix OutOfMemoryError, slow queries, and connection pool exhaustion.

### 38. Deployment Issues
Resolve port conflicts, Docker networking, and configuration problems.

### 39. Gateway Issues
Fix 404 routing errors, CORS violations, and load balancing problems.

### 40. Monitoring Setup
Implement ELK stack logging, Prometheus metrics, and health checks.