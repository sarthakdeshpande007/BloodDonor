# Blood Donor Management System - Complete Setup Guide

## 🚀 Quick Start

### Prerequisites
- **Java 17+** - [Download here](https://adoptium.net/)
- **Node.js 16+** - [Download here](https://nodejs.org/)
- **Maven 3.6+** - [Download here](https://maven.apache.org/)
- **MySQL 8.0+** - [Download here](https://dev.mysql.com/downloads/)
- **Angular CLI** - Install with `npm install -g @angular/cli`

### 🎯 One-Click Startup
1. **Clone and navigate to the project**
   ```bash
   cd casestudy_blooddoner
   ```

2. **Run the startup script**
   ```bash
   start-all-services.bat
   ```

3. **Access the application**
   - Frontend: http://localhost:4200
   - API Gateway: http://localhost:8080
   - Service Registry: http://localhost:8761

## 📱 Complete Frontend Features

### ✅ Responsive Design
- **Mobile-First Approach** with breakpoints at 600px (mobile), 960px (tablet), and desktop
- **Adaptive Navigation** with hamburger menu for mobile devices
- **Touch-Friendly Interface** with optimized button sizes and spacing
- **Responsive Tables** with horizontal scrolling on small screens
- **Flexible Grid Layouts** that adapt to screen size

### ✅ Authentication System
- **Admin/Staff Login** - Username/password authentication with JWT tokens
- **Donor Login** - Email/password authentication
- **Role-Based Access Control** - Different dashboards for different user types
- **Registration System** - Multi-step donor registration with validation

### ✅ Complete Dashboard System
- **Home Page** - Dynamic statistics, features showcase, and role-based quick actions
- **Admin Dashboard** - System overview with donor, request, and inventory statistics
- **Donor Dashboard** - Personal donation tracking and blood camp finder

### ✅ Full CRUD Operations
- **Donor Management** - View, create, update, delete donors with full validation
- **Blood Inventory** - Real-time stock monitoring with low-stock alerts
- **Blood Requests** - Complete request lifecycle management
- **Blood Camps** - Location-based camp search and registration

## 🏗️ Architecture Overview

### Backend Services (Spring Boot Microservices)
- **Service Registry** (Port 8761) - Eureka Server for service discovery
- **API Gateway** (Port 8080) - Spring Cloud Gateway with CORS configuration
- **Auth Service** (Port 8081) - JWT-based authentication for admin/staff
- **Donor Service** (Port 8082) - Complete donor management with registration/login
- **Blood Bank Service** (Port 8083) - Inventory and request management
- **Admin Service** (Port 8084) - Administrative functions and dashboard stats

### Frontend (Angular 18)
- **Standalone Components** - Modern Angular architecture
- **Material Design** - Comprehensive UI component library
- **Responsive Layout** - Mobile-first design with breakpoint detection
- **Lazy Loading** - Route-based code splitting for optimal performance
- **State Management** - RxJS for reactive data flow

## 🔧 API Endpoints

### Authentication Service (Port 8081)
```
POST /api/auth/login - Admin/Staff login
GET  /api/auth/validate - Token validation
GET  /api/auth/user - Get user from token
GET  /api/auth/role - Get role from token
```

### Donor Service (Port 8082)
```
# Public Endpoints
POST /api/donors/register - Donor registration
POST /api/donors/login - Donor login
GET  /api/donors/blood-camps - Get upcoming blood camps
GET  /api/donors/blood-camps/location/{location} - Search camps by location
GET  /api/donors/donation-history/{donorId} - Get donation history
POST /api/donors/donation-history - Add donation record

# Protected Endpoints (Require Authentication)
GET    /api/donors - Get all donors
GET    /api/donors/{id} - Get donor by ID
POST   /api/donors/create - Create new donor
PUT    /api/donors/{id} - Update donor
DELETE /api/donors/{id} - Delete donor
GET    /api/donors/blood-type/{bloodType} - Get donors by blood type
```

### Blood Bank Service (Port 8083)
```
# Inventory Management
GET /api/blood-bank/inventory - Get all inventory
GET /api/blood-bank/inventory/{bloodType} - Get inventory by blood type
PUT /api/blood-bank/inventory - Update inventory
GET /api/blood-bank/inventory/low-stock - Get low stock items

# Request Management
GET  /api/blood-bank/requests - Get all requests
POST /api/blood-bank/requests - Create new request
PUT  /api/blood-bank/requests/{id}/status - Update request status
GET  /api/blood-bank/requests/status/{status} - Get requests by status
```

### Admin Service (Port 8084)
```
GET    /api/admin/dashboard - Get dashboard statistics
GET    /api/admin/donors - Get all donors (admin view)
GET    /api/admin/inventory - Get all inventory
GET    /api/admin/requests - Get all requests
DELETE /api/admin/donors/{id} - Delete donor (admin only)
```

## 📋 Default Users & Test Data

### Admin Login
- **Username**: admin
- **Password**: admin123
- **Role**: ADMIN

### Blood Bank Staff
- **Username**: staff
- **Password**: staff123
- **Role**: BLOOD_BANK_STAFF

### Donor Login
- **Email**: john2@email.com
- **Password**: password123
- **Role**: DONOR

## 🎨 Frontend Components

### Authentication Components
- **LoginComponent** - Admin/Staff login with Material Design
- **DonorLoginComponent** - Donor-specific login interface
- **RegisterComponent** - Multi-step donor registration with validation

### Dashboard Components
- **HomeComponent** - Landing page with statistics and features
- **AdminDashboardComponent** - Admin overview with system stats
- **DonorDashboardComponent** - Donor personal dashboard

### Management Components
- **DonorListComponent** - Complete donor management with CRUD operations
- **InventoryComponent** - Blood inventory with stock level monitoring
- **RequestsComponent** - Blood request management with status updates
- **BloodCampsComponent** - Blood camp search and registration

## 🔒 Security Features

### Backend Security
- **JWT Authentication** - Secure token-based authentication
- **CORS Configuration** - Proper cross-origin resource sharing setup
- **Role-Based Access Control** - Different permissions for different user types
- **Input Validation** - Comprehensive data validation on all endpoints

### Frontend Security
- **Auth Guards** - Route protection based on authentication status
- **Token Management** - Secure token storage and automatic refresh
- **Role-Based UI** - Different interfaces for different user roles
- **Input Sanitization** - XSS protection through Angular's built-in security

## 📱 Mobile Responsiveness

### Breakpoints
- **Mobile**: < 600px - Single column layout, hamburger menu
- **Tablet**: 600px - 959px - Adaptive grid, collapsible sidebar
- **Desktop**: 960px+ - Full layout with persistent navigation

### Mobile Features
- **Touch-Optimized** - Larger buttons and touch targets
- **Swipe Navigation** - Mobile-friendly navigation patterns
- **Responsive Tables** - Horizontal scrolling for data tables
- **Adaptive Forms** - Single-column forms on mobile devices

## 🚀 Performance Optimizations

### Frontend Optimizations
- **Lazy Loading** - Route-based code splitting
- **Tree Shaking** - Unused code elimination
- **Minification** - Compressed production builds
- **Caching** - Browser caching for static assets

### Backend Optimizations
- **Connection Pooling** - Database connection optimization
- **Caching** - Service-level caching for frequently accessed data
- **Load Balancing** - Microservice architecture for scalability

## 🛠️ Development Setup

### Backend Development
```bash
# Build all services
cd blood-donor-management-system
mvn clean install

# Run individual services
cd service-registry && mvn spring-boot:run
cd api-gateway && mvn spring-boot:run
cd auth-service && mvn spring-boot:run
cd donor-service && mvn spring-boot:run
cd blood-bank-service && mvn spring-boot:run
cd admin-service && mvn spring-boot:run
```

### Frontend Development
```bash
# Install dependencies
cd blood-donor-frontend
npm install

# Start development server
ng serve

# Build for production
ng build --prod
```

## 📊 Monitoring & Health Checks

### Service Monitoring
- **Eureka Dashboard**: http://localhost:8761
- **Health Endpoints**: http://localhost:808X/actuator/health
- **Metrics**: http://localhost:808X/actuator/metrics

### Application Monitoring
- **Real-time Statistics** - Live dashboard updates
- **Error Tracking** - Comprehensive error handling and logging
- **Performance Metrics** - Response time and throughput monitoring

## 🔧 Troubleshooting

### Common Issues
1. **Port Conflicts** - Ensure ports 4200, 8080-8084, 8761 are available
2. **Database Connection** - Verify MySQL is running with correct credentials
3. **Service Startup Order** - Always start Service Registry first
4. **CORS Issues** - Check API Gateway CORS configuration

### Debug Commands
```bash
# Check running services
netstat -ano | findstr :808

# View service logs
# Check the individual service windows for detailed logs

# Test API endpoints
curl http://localhost:8080/api/auth/test
curl http://localhost:8082/api/donors/test
```

## 📄 License
This project is licensed under the MIT License.

---

**🩸 Happy Coding! Save Lives with Code! ❤️**