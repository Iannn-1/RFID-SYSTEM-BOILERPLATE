# RFID Attendance System - Backend API

A RESTful API for real-time RFID-based student attendance tracking. Built with Node.js, Express, TypeScript, Sequelize, and MySQL.

---

## 📋 Features

- RESTful API architecture
- JWT authentication & authorization
- Role-based access control (Admin, Staff, Parent)
- RFID scan processing with IN/OUT detection
- Real-time attendance tracking
- Email notifications (SendGrid/Nodemailer)
- Parent portal API
- Student management
- Attendance reports and statistics
- Cloudinary integration for profile images
- Comprehensive testing (Jest + property-based tests)

---

## 🛠️ Technology Stack

- **Runtime**: Node.js v18+
- **Framework**: Express.js
- **Language**: TypeScript
- **Database**: MySQL 8+ with Sequelize ORM
- **Authentication**: JWT (JSON Web Tokens)
- **Email**: SendGrid / Nodemailer
- **Storage**: Cloudinary (optional)
- **Testing**: Jest + fast-check
- **Dev Tools**: ts-node-dev for hot reload

---

## 📦 Prerequisites

Before you begin, ensure you have:

- [Node.js](https://nodejs.org/) v18 or higher
- [MySQL](https://www.mysql.com/) v8 or higher (running locally or remote)
- npm (comes with Node.js)
- Git

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd backend
```

### 2. Install dependencies

```bash
npm install
```

### 3. Configure environment variables

Copy the example environment file:

```bash
# Windows
copy .env.example .env

# macOS/Linux
cp .env.example .env
```

Open `.env` and configure with your values:

```env
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_NAME=attendance_system
DB_USER=root
DB_PASSWORD=your_mysql_password

# JWT Configuration
JWT_SECRET=your_jwt_secret_key_here
PORT=3001

# API Key for RFID devices
API_KEY=your_rfid_device_api_key

# Environment
NODE_ENV=development

# Email Configuration (Optional - for notifications)
SENDGRID_API_KEY=your_sendgrid_api_key
FROM_EMAIL=noreply@yourdomain.com
FRONTEND_URL=http://localhost:3000

# Cloudinary (Optional - for image uploads)
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

> **Note**: Generate a secure JWT_SECRET using: `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`

### 4. Start the development server

```bash
npm run dev
```

On first run, the server will automatically:
1. Create the database if it doesn't exist
2. Connect to MySQL
3. Sync all database tables (`users`, `students`, `attendance_logs`, etc.)

You should see:

```
✅ Database "attendance_system" is ready.
✅ Database connection established successfully.
✅ Database tables synced successfully.
🚀 Server running on port 3001
```

### 5. Create the first admin account

In a **new terminal** (keep the server running):

```bash
npm run seed:admin
```

Output:

```
✅ Admin created successfully:
   Email: admin@example.com
   Password: Admin@1234
```

**Important**: Change this password after first login!

---

## 📜 Available Scripts

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server with hot reload |
| `npm run build` | Compile TypeScript to `dist/` folder |
| `npm start` | Run compiled production build |
| `npm test` | Run all tests (unit + integration) |
| `npm run seed:admin` | Create the first admin user |

---

## 🔌 API Endpoints

**Base URL**: `http://localhost:3001/api/v1`

### Authentication

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `POST` | `/auth/login` | None | Login and receive JWT token |
| `POST` | `/auth/register` | JWT (Admin) | Create new user account |

### Students

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `GET` | `/students` | JWT | List all students |
| `POST` | `/students` | JWT | Create a new student |
| `GET` | `/students/:id` | JWT | Get student by ID |
| `PUT` | `/students/:id` | JWT | Update student |
| `DELETE` | `/students/:id` | JWT | Delete student |

### RFID Scanning

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `POST` | `/rfid/scan` | API Key | Record RFID scan event |

### Dashboard & Statistics

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `GET` | `/dashboard/attendance` | JWT | Get today's attendance logs |
| `GET` | `/dashboard/stats` | JWT | Get attendance statistics |

### Parent Portal

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `POST` | `/parent/register` | None | Register parent account |
| `POST` | `/parent/verify-email` | None | Verify email with token |
| `GET` | `/parent/dashboard` | JWT | Get parent's children attendance |

---

## 🔐 Authentication

### JWT Authentication (Dashboard & CRUD endpoints)

Add this header to protected requests:

```
Authorization: Bearer <your_jwt_token>
```

Get a token by calling `POST /api/v1/auth/login`:

```bash
curl -X POST http://localhost:3001/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@example.com",
    "password": "Admin@1234"
  }'
```

Response:
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "name": "Admin User",
    "email": "admin@example.com",
    "role": "admin"
  }
}
```

### API Key Authentication (RFID scan endpoint)

Add this header to RFID scan requests:

```
X-API-Key: <your_API_KEY_from_.env>
```

Example RFID scan request:

```bash
curl -X POST http://localhost:3001/api/v1/rfid/scan \
  -H "Content-Type: application/json" \
  -H "X-API-Key: your_api_key_here" \
  -d '{
    "rfid_tag_uid": "04:A3:B2:11:22:33:44"
  }'
```

---

## 📂 Project Structure

```
src/
├── config/
│   └── database.ts           # Sequelize connection & configuration
├── controllers/
│   ├── authController.ts     # Login, register handlers
│   ├── dashboardController.ts # Dashboard stats
│   ├── parentController.ts   # Parent portal
│   ├── rfidController.ts     # RFID scan processing
│   ├── studentController.ts  # Student CRUD
│   └── userController.ts     # User management
├── middleware/
│   ├── apiKeyMiddleware.ts   # API key validation
│   ├── authMiddleware.ts     # JWT validation
│   └── errorHandler.ts       # Global error handler
├── models/
│   ├── index.ts              # Model registry & associations
│   ├── AttendanceLog.ts      # Attendance log model
│   ├── Student.ts            # Student model
│   └── User.ts               # User model
├── routes/
│   ├── index.ts              # Route aggregator
│   ├── auth.ts               # Auth routes
│   ├── dashboard.ts          # Dashboard routes
│   ├── parent.ts             # Parent portal routes
│   ├── rfid.ts               # RFID routes
│   └── students.ts           # Student routes
├── scripts/
│   └── seedAdmin.ts          # Admin seeder script
├── services/
│   ├── attendanceService.ts  # IN/OUT business logic
│   └── notificationService.ts # Email notifications
├── types/
│   ├── express.d.ts          # Augmented Express types
│   └── models.ts             # Shared interfaces
├── utils/
│   └── errors.ts             # Custom error classes
├── app.ts                    # Express app setup
└── server.ts                 # HTTP server entry point
```

---

## 🧪 Running Tests

```bash
npm test
```

Test coverage includes:
- **authMiddleware**: JWT validation (9 tests)
- **apiKeyMiddleware**: API key validation (5 tests)
- **attendanceService**: IN/OUT determination logic (4 tests)
- Property-based tests for edge cases

---

## 🔄 Attendance Logic

The system automatically determines if a scan is an **IN** or **OUT** event:

1. **First scan of the day** → IN
2. **Last scan was IN** → OUT
3. **Last scan was OUT** → IN
4. **Duplicate prevention**: Scans within 5 minutes of the last scan are ignored

---

## 🌐 Frontend Integration

If running the Next.js frontend:

1. Make sure this backend is running on port 3001
2. Configure frontend `.env.local`:

```env
NEXT_PUBLIC_API_URL=http://localhost:3001/api/v1
```

3. Both servers should run simultaneously:
   - **Frontend**: http://localhost:3000
   - **Backend**: http://localhost:3001

---

## 🚀 Deployment

### Environment Variables

Ensure all environment variables are set in your production environment:

- Database credentials (production MySQL)
- Strong JWT_SECRET
- Production API_KEY
- Email service credentials
- Frontend URL (for CORS)

### Build and Run

```bash
# Build
npm run build

# Start production server
npm start
```

### Recommended Platforms

- **Railway**: Easy MySQL + Node.js deployment
- **Heroku**: With ClearDB MySQL addon
- **DigitalOcean**: App Platform with managed database
- **AWS**: EC2 + RDS
- **Azure**: App Service + Azure Database for MySQL

---

## 🔧 Troubleshooting

### Database Connection Issues

**Error**: `ER_ACCESS_DENIED_ERROR`

**Solution**: Check DB_USER and DB_PASSWORD in `.env`

---

**Error**: `ER_BAD_DB_ERROR: Unknown database`

**Solution**: The database will be created automatically. Ensure MySQL is running and credentials are correct.

---

### Port Already in Use

**Error**: `EADDRINUSE: address already in use :::3001`

**Solution**: Change PORT in `.env` or stop the process using port 3001

```bash
# Windows
netstat -ano | findstr :3001
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :3001
kill -9 <PID>
```

---

### JWT Token Issues

**Error**: `JsonWebTokenError: invalid token`

**Solution**: 
- Ensure token is included in `Authorization: Bearer <token>` header
- Check JWT_SECRET matches between environments
- Token may have expired (default: 24h)

---

## 📝 Example Requests

### Create a Student

```bash
curl -X POST http://localhost:3001/api/v1/students \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <your_token>" \
  -d '{
    "rfid_tag_uid": "04:A3:B2:11:22:33:44",
    "name": "John Doe",
    "grade_level": "Grade 10",
    "section": "Section A",
    "parent_name": "Jane Doe",
    "parent_email": "jane.doe@example.com",
    "parent_phone": "+1234567890"
  }'
```

### Get Today's Attendance

```bash
curl -X GET http://localhost:3001/api/v1/dashboard/attendance \
  -H "Authorization: Bearer <your_token>"
```

### Get Statistics

```bash
curl -X GET http://localhost:3001/api/v1/dashboard/stats \
  -H "Authorization: Bearer <your_token>"
```

---

## 📄 License

MIT License - Free for educational and commercial use.

---

## 🤝 Contributing

This is a boilerplate project. Feel free to:
- Fork and customize
- Report issues
- Submit pull requests
- Use for your own projects

---

## 📞 Support

For issues or questions:
- Check the main [README](../README.md)
- Review API documentation above
- Check database configuration
- Ensure all dependencies are installed

---

**Built with TypeScript, Express, and MySQL for robust attendance tracking** 🚀
