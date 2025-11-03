# Blood Donor Management System

A comprehensive microservices-based blood donor management system with a responsive Angular frontend and Spring Boot backend services.

## 🚀 Quick Start

### Prerequisites

- **Java 17+** - [Download here](https://adoptium.net/)
- **Node.js 16+** - [Download here](https://nodejs.org/)
- **Maven 3.6+** - [Download here](https://maven.apache.org/)
- **MySQL 8.0+** - [Download here](https://dev.mysql.com/downloads/)

### 🎯 One-Click Startup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd casestudy_blooddoner
   ```

2. **Run the startup script**
   ```bash
   start-all.bat
   ```

3. **Access the application**
   - Frontend: http://localhost:4200
   - API Gateway: http://localhost:8080
   - Service Registry: http://localhost:8761

## 📱 Responsive Design Features

### Mobile-First Approach
- ✅ Responsive navigation with mobile hamburger menu
- ✅ Adaptive layouts for all screen sizes
- ✅ Touch-friendly interface elements
- ✅ Optimized forms for mobile input

### Breakpoint Support
- **Mobile**: < 600px
- **Tablet**: 600px - 959px
- **Desktop**: 960px+

### Key Responsive Components
- **Header**: Collapsible navigation with user menu
- **Forms**: Stack vertically on mobile
- **Tables**: Horizontal scroll on small screens
- **Cards**: Responsive grid layout
- **Buttons**: Touch-optimized sizing

## 🏗️ Architecture

### Backend Services (Spring Boot)
- **Service Registry** (Port 8761) - Eureka Server
- **API Gateway** (Port 8080) - Spring Cloud Gateway
- **Auth Service** (Port 8081) - Authentication & Authorization
- **Donor Service** (Port 8082) - Donor management
- **Blood Bank Service** (Port 8083) - Blood inventory & requests
- **Admin Service** (Port 8084) - Administrative functions

### Frontend (Angular 16)
- **Responsive Design** - Mobile-first approach
- **Material Design** - Angular Material components
- **Progressive Web App** - PWA capabilities
- **State Management** - RxJS for reactive programming

## 🛠️ Manual Setup

### Database Setup
1. Create MySQL database:
   ```sql
   CREATE DATABASE blood_donor_db;
   ```

2. Run the database setup script:
   ```bash
   mysql -u root -p blood_donor_db < blood-donor-management-system/database-setup.sql
   ```

### Backend Setup
1. Navigate to backend directory:
   ```bash
   cd blood-donor-management-system
   ```

2. Build all services:
   ```bash
   mvn clean install
   ```

3. Start services in order:
   ```bash
   # Service Registry (wait for startup)
   cd service-registry && mvn spring-boot:run
   
   # API Gateway (wait for startup)
   cd ../api-gateway && mvn spring-boot:run
   
   # Auth Service
   cd ../auth-service && mvn spring-boot:run
   
   # Donor Service
   cd ../donor-service && mvn spring-boot:run
   
   # Blood Bank Service
   cd ../blood-bank-service && mvn spring-boot:run
   
   # Admin Service
   cd ../admin-service && mvn spring-boot:run
   ```

### Frontend Setup
1. Navigate to frontend directory:
   ```bash
   cd blood-donor-frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start development server:
   ```bash
   npm start
   ```

## 📋 Default Users

### Admin Login
- **Username**: admin
- **Password**: admin123
- **Role**: ADMIN

### Blood Bank Staff
- **Username**: staff
- **Password**: staff123
- **Role**: BLOOD_BANK_STAFF

### Donor Registration
- New donors can register through the application
- Email verification required

## 🔧 Configuration

### Environment Variables
Create `.env` files in respective service directories:

```env
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_NAME=blood_donor_db
DB_USERNAME=root
DB_PASSWORD=your_password

# JWT Configuration
JWT_SECRET=your_jwt_secret_key
JWT_EXPIRATION=86400000

# Email Configuration (for notifications)
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password
```

### Frontend Proxy Configuration
The frontend uses `proxy.conf.json` to route API calls:

```json
{
  "/api/*": {
    "target": "http://localhost:8080",
    "secure": false,
    "changeOrigin": true,
    "logLevel": "debug"
  }
}
```

## 📱 Mobile Features

### Responsive Navigation
- Hamburger menu for mobile devices
- Collapsible sidebar navigation
- Touch-friendly menu items

### Adaptive Forms
- Single-column layout on mobile
- Larger touch targets
- Optimized input fields

### Mobile-Optimized Tables
- Horizontal scrolling
- Condensed data display
- Action buttons optimization

## 🚀 Deployment

### Production Build
```bash
# Frontend
cd blood-donor-frontend
npm run build

# Backend
cd blood-donor-management-system
mvn clean package -Pprod
```

### Docker Support
```bash
# Build Docker images
docker-compose build

# Start all services
docker-compose up -d
```

## 🧪 Testing

### Frontend Tests
```bash
cd blood-donor-frontend
npm test
npm run e2e
```

### Backend Tests
```bash
cd blood-donor-management-system
mvn test
```

## 📊 Monitoring

- **Service Registry Dashboard**: http://localhost:8761
- **Application Health**: http://localhost:8080/actuator/health
- **Service Metrics**: http://localhost:8080/actuator/metrics

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Common Issues

1. **Port conflicts**: Ensure ports 4200, 8080-8084, 8761 are available
2. **Database connection**: Verify MySQL is running and credentials are correct
3. **Service startup order**: Always start Service Registry first
4. **Node modules**: Delete `node_modules` and run `npm install` if issues persist

### Support

For issues and questions:
- Check the logs in the service command windows
- Verify all prerequisites are installed
- Ensure database is running and accessible

---

**Happy Coding! 🩸❤️**