# 40 Step-by-Step Backend Microservices Prompts
## Blood Donor Management System Development Guide

---

## Table of Contents
1. [Database & Entity Setup Prompts (1-8)](#database--entity-setup-prompts-1-8)
2. [Microservices Architecture Prompts (9-16)](#microservices-architecture-prompts-9-16)
3. [Feign Client & Inter-Service Communication Prompts (17-24)](#feign-client--inter-service-communication-prompts-17-24)
4. [Business Logic & Controller Prompts (25-30)](#business-logic--controller-prompts-25-30)
5. [Error Handling & Common Issues Prompts (31-40)](#error-handling--common-issues-prompts-31-40)

---

## Database & Entity Setup Prompts (1-8)

### Prompt 1: Database Schema Design
**Context:** Starting a blood donor management system from scratch
**Task:** Create a comprehensive MySQL database schema for a blood donor management system with the following requirements:
- Design tables for donors (personal info, blood type, eligibility status)
- Create blood_camps table with location, date, time, contact details
- Design donation_history table linking donors to their donation records
- Include proper primary keys, foreign keys, and indexes
- Add constraints for data integrity (blood types, phone formats, email validation)
- Provide the complete SQL DDL script with sample data insertion

**Expected Output:** Complete SQL schema with CREATE TABLE statements, constraints, indexes, and INSERT statements for sample data

---

### Prompt 2: JPA Entity Creation
**Context:** Building Spring Boot microservices with JPA
**Task:** Design JPA entities for a blood donor microservice with these specifications:
- Create Donor entity with fields: id, firstName, lastName, email, phone, dateOfBirth, bloodType (enum), address, city, state, zipCode, eligible, registrationDate
- Create BloodCamp entity with: id, campName, location, address, campDate, startTime, endTime, contactNumber, isActive
- Create DonationHistory entity linking Donor and donation details
- Include proper JPA annotations (@Entity, @Table, @Id, @GeneratedValue, @Column, @Enumerated)
- Add validation annotations (@NotNull, @Email, @Pattern for phone)
- Implement proper relationships (@OneToMany, @ManyToOne)

**Expected Output:** Complete Java entity classes with all annotations and relationships

---

### Prompt 3: Repository Layer Design
**Context:** Implementing data access layer for microservices
**Task:** Create Spring Data JPA repositories for the blood donor system with custom query methods:
- DonorRepository with methods: findByEmail, findByBloodType, findByEligibleTrue
- BloodCampRepository with: findByCampDateAfterAndIsActiveTrue, findByLocation
- DonationHistoryRepository with: findByDonorIdOrderByDonationDateDesc, findAllByOrderByDonationDateDesc
- Include both derived queries and @Query annotations for complex searches
- Add pagination support for large datasets
- Implement soft delete functionality where needed

**Expected Output:** Repository interfaces with custom query methods and proper annotations

---

### Prompt 4: Database Configuration Setup
**Context:** Configuring database connections in Spring Boot
**Task:** Set up database configuration for multiple microservices:
- Configure application.yml files for each service with proper database URLs
- Set up connection pooling with HikariCP
- Configure JPA properties for different environments (dev, test, prod)
- Add database migration support with Flyway
- Include proper error handling for database connectivity issues
- Set up transaction management configurations

**Expected Output:** Complete application.yml configurations and migration scripts

---

### Prompt 5: Data Transfer Objects (DTOs)
**Context:** Separating API contracts from internal entities
**Task:** Create DTOs for external API communication:
- Design DonorRegistrationRequest and DonorResponse DTOs
- Create BloodCampDTO for camp management operations
- Implement DonationHistoryDTO for donation tracking
- Add proper validation annotations on DTOs
- Create mapper classes or use MapStruct for entity-DTO conversion
- Include proper serialization/deserialization configurations

**Expected Output:** DTO classes with validation and mapper implementations

---

### Prompt 6: Database Indexing Strategy
**Context:** Optimizing database performance for large datasets
**Task:** Design indexing strategy for blood donor database:
- Create indexes for frequently queried fields (email, blood type, location)
- Design composite indexes for complex queries
- Add full-text search indexes for name and location searches
- Implement database partitioning for large donation history tables
- Create proper foreign key indexes for relationship queries
- Include performance monitoring and query optimization

**Expected Output:** SQL scripts for index creation and performance optimization guidelines

---

### Prompt 7: Audit and Logging Tables
**Context:** Implementing audit trails for compliance
**Task:** Create audit and logging infrastructure:
- Design audit tables for tracking entity changes
- Implement JPA audit annotations (@CreatedDate, @LastModifiedDate, @CreatedBy)
- Create logging tables for system events and user actions
- Add proper triggers for automatic audit trail creation
- Implement data retention policies for audit logs
- Include GDPR compliance considerations for personal data

**Expected Output:** Audit table schemas and JPA audit configuration

---

### Prompt 8: Database Security Configuration
**Context:** Securing database access and data
**Task:** Implement database security measures:
- Configure database user roles with minimal required permissions
- Set up encrypted connections between application and database
- Implement data encryption for sensitive fields (passwords, personal info)
- Add database firewall rules and access restrictions
- Configure backup and recovery procedures
- Include monitoring for suspicious database activities

**Expected Output:** Security configuration scripts and database hardening guidelines

---

## Microservices Architecture Prompts (9-16)

### Prompt 9: Service Registry Setup
**Context:** Setting up service discovery for microservices
**Task:** Set up a Eureka Service Registry for a microservices architecture with these requirements:
- Create a Spring Boot application with Eureka Server dependencies
- Configure application.yml with proper server port (8761), hostname settings
- Disable self-registration for the registry server
- Add security configurations if needed
- Provide startup scripts and health check endpoints
- Include Docker configuration for containerized deployment

**Expected Output:** Complete Eureka server application with configuration files

---

### Prompt 10: API Gateway Configuration
**Context:** Creating centralized entry point for microservices
**Task:** Create a Spring Cloud Gateway for routing microservices requests:
- Configure routes for auth-service (port 8081), donor-service (8082), blood-bank-service (8083), admin-service (8084)
- Implement CORS configuration for frontend integration
- Add request/response logging filters
- Configure load balancing and circuit breaker patterns
- Set up rate limiting and security filters
- Include proper error handling and fallback mechanisms

**Expected Output:** Gateway application with routing configuration and custom filters

---

### Prompt 11: Auth Service Implementation
**Context:** Building authentication and authorization service
**Task:** Develop a comprehensive authentication microservice with JWT token management:
- Create User entity with roles (ADMIN, DONOR, BLOOD_BANK_STAFF)
- Implement login/logout endpoints with proper validation
- Generate and validate JWT tokens with expiration handling
- Create role-based access control mechanisms
- Add password encryption using BCrypt
- Implement token refresh functionality
- Include user registration and profile management
- Add proper exception handling and security configurations

**Expected Output:** Complete authentication service with JWT implementation

---

### Prompt 12: Donor Service Architecture
**Context:** Building core donor management functionality
**Task:** Build a complete donor management microservice with these features:
- Implement donor registration with email uniqueness validation
- Create donor profile management (view, update operations)
- Add donation history tracking and retrieval
- Implement blood camp registration functionality
- Create eligibility checking based on last donation date (56-day rule)
- Add search and filtering capabilities (by blood type, location, eligibility)
- Include proper error handling and validation
- Implement audit logging for all operations

**Expected Output:** Complete donor service with all CRUD operations and business logic

---

### Prompt 13: Blood Bank Service Design
**Context:** Managing blood inventory and requests
**Task:** Create a blood bank inventory management microservice:
- Design blood inventory tracking with blood types and quantities
- Implement low stock alerts and notifications
- Create blood request management system
- Add expiration date tracking for blood units
- Implement inventory update operations (add, remove, transfer)
- Create reporting endpoints for inventory statistics
- Add integration with donor service for blood collection updates
- Include proper transaction management for inventory operations

**Expected Output:** Blood bank service with inventory management and reporting features

---

### Prompt 14: Admin Service Implementation
**Context:** Building administrative functionality
**Task:** Create admin service for system management:
- Implement user management (create, update, delete users)
- Add system configuration management
- Create reporting and analytics endpoints
- Implement bulk operations for data management
- Add system monitoring and health check features
- Create backup and restore functionality
- Include audit trail viewing and management
- Add proper authorization for admin-only operations

**Expected Output:** Admin service with comprehensive management features

---

### Prompt 15: Configuration Management
**Context:** Managing configuration across microservices
**Task:** Set up centralized configuration management:
- Create Spring Cloud Config Server
- Configure Git repository for storing configurations
- Set up environment-specific property files
- Implement configuration refresh without service restart
- Add encryption for sensitive configuration values
- Create configuration validation and testing
- Include proper versioning and rollback mechanisms

**Expected Output:** Config server setup with encrypted properties and refresh capabilities

---

### Prompt 16: Service Communication Patterns
**Context:** Designing inter-service communication
**Task:** Implement communication patterns between microservices:
- Design synchronous communication using REST APIs
- Implement asynchronous messaging with RabbitMQ or Kafka
- Create event-driven architecture for data synchronization
- Add proper error handling and retry mechanisms
- Implement circuit breaker patterns for resilience
- Create message schemas and versioning strategies
- Include monitoring and tracing for service communications

**Expected Output:** Communication framework with both sync and async patterns

---

## Feign Client & Inter-Service Communication Prompts (17-24)

### Prompt 17: Feign Client Configuration
**Context:** Setting up service-to-service communication
**Task:** Set up Feign clients for inter-microservice communication with these specifications:
- Create AuthServiceClient in donor-service to validate tokens and user roles
- Implement BloodBankServiceClient for inventory updates after donations
- Add proper error handling with fallback methods using Hystrix
- Configure request/response interceptors for logging
- Set up timeout configurations and retry mechanisms
- Include custom error decoders for handling different HTTP status codes
- Add circuit breaker patterns for resilience

**Expected Output:** Feign client interfaces with fallback implementations and configuration

---

### Prompt 18: Service-to-Service Authentication
**Context:** Securing inter-service communication
**Task:** Implement secure service-to-service communication:
- Create service authentication tokens separate from user JWT tokens
- Implement request signing for sensitive operations
- Add API key validation between microservices
- Configure SSL/TLS for encrypted communication
- Implement request rate limiting between services
- Add audit trails for all inter-service calls
- Include proper error handling for authentication failures

**Expected Output:** Security framework for service-to-service authentication

---

### Prompt 19: Data Synchronization Strategy
**Context:** Maintaining data consistency across services
**Task:** Design data consistency mechanisms across microservices:
- Implement eventual consistency patterns for donor and inventory data
- Create event-driven architecture using message queues (RabbitMQ/Kafka)
- Design compensation patterns for failed transactions
- Implement distributed transaction management where necessary
- Add data replication strategies for critical information
- Create conflict resolution mechanisms for concurrent updates
- Include monitoring and alerting for data inconsistencies

**Expected Output:** Data synchronization framework with event sourcing and SAGA patterns

---

### Prompt 20: Load Balancing & Discovery
**Context:** Distributing load across service instances
**Task:** Configure service discovery and load balancing:
- Set up client-side load balancing with Ribbon
- Configure health checks for service instances
- Implement graceful shutdown and startup procedures
- Add service versioning and blue-green deployment support
- Configure automatic scaling based on load metrics
- Implement service mesh architecture considerations
- Add monitoring and metrics collection for service performance

**Expected Output:** Load balancing configuration with health checks and auto-scaling

---

### Prompt 21: Message Queue Integration
**Context:** Implementing asynchronous communication
**Task:** Set up message queue system for microservices:
- Configure RabbitMQ or Apache Kafka for message handling
- Create message producers and consumers for each service
- Implement message routing and exchange configurations
- Add dead letter queues for failed message processing
- Create message serialization and deserialization handlers
- Implement message ordering and duplicate detection
- Add monitoring and alerting for message queue health

**Expected Output:** Message queue setup with producers, consumers, and error handling

---

### Prompt 22: Distributed Tracing Setup
**Context:** Monitoring requests across microservices
**Task:** Implement distributed tracing for microservices:
- Set up Zipkin or Jaeger for trace collection
- Configure trace propagation across service boundaries
- Add custom spans for important business operations
- Implement correlation ID generation and propagation
- Create trace sampling strategies for performance
- Add trace analysis and performance monitoring
- Include alerting for slow or failed traces

**Expected Output:** Distributed tracing system with monitoring and analysis capabilities

---

### Prompt 23: API Versioning Strategy
**Context:** Managing API evolution across services
**Task:** Implement API versioning for microservices:
- Design URL-based versioning strategy (/v1/, /v2/)
- Implement header-based versioning for backward compatibility
- Create version deprecation and migration strategies
- Add proper documentation for each API version
- Implement version-specific routing in API Gateway
- Create automated testing for multiple API versions
- Include client SDK generation for different versions

**Expected Output:** API versioning framework with migration and testing strategies

---

### Prompt 24: Service Mesh Implementation
**Context:** Advanced microservices networking
**Task:** Implement service mesh for microservices communication:
- Set up Istio or Linkerd for service mesh
- Configure traffic management and routing rules
- Implement mutual TLS for service-to-service encryption
- Add observability and monitoring capabilities
- Create security policies and access controls
- Implement canary deployments and traffic splitting
- Add fault injection for resilience testing

**Expected Output:** Service mesh configuration with security and observability features

---

## Business Logic & Controller Prompts (25-30)

### Prompt 25: Donor Registration Controller
**Context:** Building user-facing API endpoints
**Task:** Create a comprehensive donor registration REST controller:
- Implement POST /api/donors/register with full validation
- Add email uniqueness checking with proper error responses
- Include password strength validation and encryption
- Implement proper HTTP status codes (201 for success, 400 for validation errors, 409 for conflicts)
- Add request/response DTOs to separate internal entities from API contracts
- Include comprehensive error handling with meaningful error messages
- Add API documentation with Swagger/OpenAPI annotations
- Implement rate limiting to prevent spam registrations

**Expected Output:** REST controller with validation, error handling, and documentation

---

### Prompt 26: Blood Camp Management
**Context:** Administrative functionality for camp management
**Task:** Develop blood camp management endpoints with admin capabilities:
- Create POST /api/donors/blood-camps for adding new camps (admin only)
- Implement GET /api/donors/blood-camps with filtering by location and date
- Add PUT /api/donors/blood-camps/{id} for updating camp details
- Create DELETE /api/donors/blood-camps/{id} for soft deletion
- Implement camp registration for donors with capacity management
- Add validation for camp dates (future dates only) and time formats
- Include search functionality with pagination and sorting
- Add proper authorization checks for admin-only operations

**Expected Output:** Complete CRUD operations for blood camp management with authorization

---

### Prompt 27: Donation History Tracking
**Context:** Managing donation records and eligibility
**Task:** Implement comprehensive donation history management:
- Create POST /api/donors/register-to-donate for new donation registrations
- Add GET /api/donors/donation-history/{donorId} for individual donor history
- Implement GET /api/donors/donation-history for admin view of all donations
- Add donation eligibility checking based on last donation date
- Create statistics endpoints for donation counts and trends
- Implement export functionality for donation reports
- Add proper data validation and business rule enforcement
- Include audit logging for all donation-related operations

**Expected Output:** Donation tracking system with eligibility rules and reporting

---

### Prompt 28: Blood Inventory Management
**Context:** Managing blood bank inventory operations
**Task:** Create blood bank inventory management controllers:
- Implement GET /api/blood-bank/inventory with filtering by blood type and location
- Add POST /api/blood-bank/inventory for adding new blood units
- Create PUT /api/blood-bank/inventory/{id} for updating quantities
- Implement DELETE /api/blood-bank/inventory/{id} for removing expired units
- Add GET /api/blood-bank/low-stock for monitoring critical levels
- Create blood request processing endpoints
- Include proper transaction management for inventory operations
- Add integration with donor service for automatic updates after donations

**Expected Output:** Inventory management system with transaction support and integration

---

### Prompt 29: Search and Filtering APIs
**Context:** Implementing advanced search capabilities
**Task:** Create comprehensive search and filtering functionality:
- Implement donor search by name, blood type, location, and eligibility
- Add blood camp search with date range, location, and availability filters
- Create donation history search with date ranges and donor filters
- Implement full-text search capabilities for names and locations
- Add sorting options for all search results
- Include pagination for large result sets
- Create saved search functionality for frequent queries
- Add search analytics and performance monitoring

**Expected Output:** Advanced search API with filtering, sorting, and pagination

---

### Prompt 30: Notification System
**Context:** Implementing user notifications and alerts
**Task:** Create notification system for the blood donor platform:
- Implement email notifications for donation reminders
- Add SMS notifications for urgent blood requests
- Create in-app notifications for camp registrations and updates
- Implement push notifications for mobile applications
- Add notification preferences management for users
- Create notification templates and personalization
- Include notification delivery tracking and analytics
- Add proper error handling for failed notifications

**Expected Output:** Multi-channel notification system with preferences and tracking

---

## Error Handling & Common Issues Prompts (31-40)

### Prompt 31: Database Connection Issues
**Context:** Troubleshooting database connectivity problems
**Task:** Troubleshoot and resolve common database connectivity problems in Spring Boot microservices:
- Fix "Connection refused" errors by checking MySQL service status and port availability
- Resolve "Access denied for user" by verifying database credentials in application.yml
- Handle connection pool exhaustion by configuring HikariCP settings
- Fix timezone issues between application and database
- Resolve "Table doesn't exist" errors by ensuring proper schema creation
- Handle database migration issues with Flyway or Liquibase
- Add proper connection retry mechanisms and circuit breakers
- Include comprehensive logging for database operations and errors

**Expected Output:** Troubleshooting guide with solutions and prevention strategies

---

### Prompt 32: Service Discovery Failures
**Context:** Resolving Eureka and service registration issues
**Task:** Diagnose and fix Eureka service registration and discovery issues:
- Resolve "Service not found" errors by checking Eureka server connectivity
- Fix service registration delays by adjusting heartbeat and renewal intervals
- Handle network partitioning and split-brain scenarios
- Resolve DNS resolution issues in containerized environments
- Fix load balancer not finding healthy instances
- Handle service deregistration problems during shutdown
- Add proper health check endpoints and monitoring
- Implement fallback mechanisms when service discovery fails

**Expected Output:** Service discovery troubleshooting guide with monitoring solutions

---

### Prompt 33: Feign Client Communication Errors
**Context:** Resolving inter-service communication problems
**Task:** Resolve common Feign client and inter-service communication problems:
- Fix "Connection timeout" errors by adjusting timeout configurations
- Resolve "Read timeout" issues with proper retry mechanisms
- Handle "Service unavailable" errors with circuit breaker patterns
- Fix serialization/deserialization issues with custom encoders/decoders
- Resolve authentication failures in service-to-service calls
- Handle network latency and intermittent connectivity issues
- Add proper error propagation and meaningful error messages
- Implement comprehensive logging and monitoring for Feign calls

**Expected Output:** Feign client troubleshooting guide with resilience patterns

---

### Prompt 34: JWT Token Validation Issues
**Context:** Resolving authentication and authorization problems
**Task:** Troubleshoot JWT authentication and authorization problems:
- Fix "Invalid token" errors by checking token expiration and signature validation
- Resolve "Token not found" issues in request headers
- Handle token refresh and renewal scenarios
- Fix role-based access control failures
- Resolve CORS issues preventing token transmission
- Handle token blacklisting and revocation scenarios
- Add proper token validation in gateway and individual services
- Implement comprehensive security logging and monitoring

**Expected Output:** JWT troubleshooting guide with security best practices

---

### Prompt 35: Data Validation and Constraint Violations
**Context:** Handling data integrity and validation errors
**Task:** Handle data validation errors and database constraint violations:
- Fix "Email already exists" errors with proper uniqueness checking
- Resolve foreign key constraint violations in related entities
- Handle invalid date formats and business rule violations
- Fix enum validation errors for blood types and user roles
- Resolve phone number and email format validation issues
- Handle null pointer exceptions in entity relationships
- Add comprehensive input validation with meaningful error messages
- Implement proper exception handling and error response formatting

**Expected Output:** Data validation framework with comprehensive error handling

---

### Prompt 36: Transaction Management Issues
**Context:** Resolving database transaction problems
**Task:** Resolve transaction-related problems in microservices:
- Fix "Transaction rolled back" errors by identifying root causes
- Handle distributed transaction failures across multiple services
- Resolve deadlock situations in concurrent operations
- Fix optimistic locking conflicts in entity updates
- Handle transaction timeout issues in long-running operations
- Resolve isolation level problems causing data inconsistencies
- Add proper transaction boundaries and rollback mechanisms
- Implement compensation patterns for failed distributed transactions

**Expected Output:** Transaction management guide with distributed transaction patterns

---

### Prompt 37: Memory and Performance Issues
**Context:** Optimizing microservice performance
**Task:** Diagnose and resolve performance bottlenecks in microservices:
- Fix OutOfMemoryError by optimizing JVM heap settings and garbage collection
- Resolve slow database queries with proper indexing and query optimization
- Handle connection pool exhaustion and resource leaks
- Fix N+1 query problems with proper JPA fetch strategies
- Resolve caching issues and cache invalidation problems
- Handle thread pool exhaustion in high-load scenarios
- Add proper monitoring and profiling for performance analysis
- Implement load testing and capacity planning strategies

**Expected Output:** Performance optimization guide with monitoring and tuning strategies

---

### Prompt 38: Configuration and Deployment Issues
**Context:** Resolving deployment and environment problems
**Task:** Resolve common configuration and deployment problems:
- Fix "Port already in use" errors by checking port conflicts
- Resolve classpath and dependency conflicts between microservices
- Handle environment-specific configuration issues
- Fix Docker container networking and port mapping problems
- Resolve service startup order dependencies
- Handle configuration server connectivity issues
- Fix SSL/TLS certificate problems in production environments
- Add proper health checks and readiness probes for Kubernetes deployment

**Expected Output:** Deployment troubleshooting guide with containerization best practices

---

### Prompt 39: API Gateway and Routing Issues
**Context:** Resolving gateway and routing problems
**Task:** Troubleshoot Spring Cloud Gateway routing and filter problems:
- Fix "404 Not Found" errors in gateway routing configuration
- Resolve CORS policy violations preventing frontend access
- Handle request/response transformation issues in filters
- Fix load balancing problems with multiple service instances
- Resolve authentication filter chain ordering issues
- Handle rate limiting and throttling configuration problems
- Fix WebFlux reactive programming issues in gateway filters
- Add proper error handling and fallback routing mechanisms

**Expected Output:** Gateway troubleshooting guide with routing and filter solutions

---

### Prompt 40: Monitoring and Logging Issues
**Context:** Implementing comprehensive system monitoring
**Task:** Implement comprehensive monitoring and resolve logging problems:
- Set up centralized logging with ELK stack (Elasticsearch, Logstash, Kibana)
- Fix log aggregation issues across multiple microservice instances
- Resolve performance monitoring problems with Micrometer and Prometheus
- Handle distributed tracing setup with Zipkin or Jaeger
- Fix application metrics collection and alerting
- Resolve log level configuration and log rotation issues
- Add proper structured logging with correlation IDs
- Implement health check endpoints and monitoring dashboards

**Expected Output:** Complete monitoring and logging solution with dashboards and alerting

---

## Conclusion

This comprehensive guide provides 40 detailed prompts for building a complete blood donor management system using microservices architecture. Each prompt is designed to address specific aspects of the development process, from initial database design to advanced error handling and monitoring.

The prompts follow prompt engineering best practices by providing:
- Clear context and background information
- Specific, actionable tasks and requirements
- Expected outputs and deliverables
- Real-world scenarios and use cases

Use these prompts sequentially to build a robust, scalable, and maintainable microservices-based blood donor management system.

---

**Document Information:**
- Total Prompts: 40
- Categories: 5 main sections
- Focus Areas: Database design, microservices architecture, inter-service communication, business logic, error handling
- Target Audience: Backend developers, system architects, DevOps engineers
- Technology Stack: Spring Boot, Spring Cloud, MySQL, JWT, Docker, Kubernetes

---

*Generated for Blood Donor Management System Project*
*Date: 2024*