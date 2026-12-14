# RFID Attendance Monitoring System

A complete full-stack RFID-based student attendance tracking system with real-time monitoring, parent notifications, and comprehensive reporting.

## 📋 Features

- ✅ Real-time RFID attendance tracking (IN/OUT)
- ✅ Student management system
- ✅ Parent portal with email notifications
- ✅ Admin dashboard with statistics and analytics
- ✅ Attendance reports (CSV export)
- ✅ User role management (Admin, Staff, Parent)
- ✅ Email verification system
- ✅ Mobile-responsive design
- ✅ RESTful API architecture
- ✅ JWT-based authentication

## 🛠️ Technology Stack

### Backend
- **Runtime**: Node.js + Express
- **Language**: TypeScript
- **Database**: MySQL with Sequelize ORM
- **Authentication**: JWT (JSON Web Tokens)
- **Email**: SendGrid / Nodemailer
- **Storage**: Cloudinary (optional, for images)
- **Testing**: Jest with property-based testing

### Frontend
- **Framework**: Next.js 14 (React 18)
- **Language**: TypeScript
- **Styling**: TailwindCSS
- **Data Fetching**: React Query (TanStack Query)
- **HTTP Client**: Axios
- **Forms**: React Hook Form + Zod validation
- **UI Components**: Radix UI + Lucide Icons
- **Charts**: Recharts

## 📁 Project Structure

```
RFID-ATTENDANCE-BOILERPLATE/
├── backend/              # Backend API (Express + TypeScript)
│   ├── src/
│   │   ├── config/      # Database and app configuration
│   │   ├── controllers/ # Request handlers
│   │   ├── middleware/  # Authentication, validation, etc.
│   │   ├── models/      # Sequelize models
│   │   ├── routes/      # API routes
│   │   ├── services/    # Business logic
│   │   ├── scripts/     # Utility scripts (seed, migrate)
│   │   └── utils/       # Helper functions
│   ├── package.json
│   └── README.md
│
└── frontend/            # Frontend app (Next.js)
    ├── app/            # Next.js 14 app directory
    ├── components/     # Reusable components
    ├── hooks/          # Custom React hooks
    ├── lib/            # Utilities and API client
    ├── types/          # TypeScript types
    ├── public/         # Static assets
    ├── package.json
    └── README.md
```

## 🚀 Quick Start

### Prerequisites

- Node.js v18 or higher
- MySQL v8 or higher
- npm or yarn package manager
- Git

### Installation

#### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/rfid-attendance-system-boilerplate.git
cd rfid-attendance-system-boilerplate
```

#### 2. Backend Setup

```bash
cd backend

# Install dependencies
npm install

# Configure environment
cp .env.example .env
# Edit .env with your database credentials and API keys

# Start development server (auto-creates database and tables)
npm run dev

# In a new terminal, seed the admin user
npm run seed:admin
```

Default admin credentials:
- Email: dmin@example.com
- Password: Admin@1234

#### 3. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Configure environment
cp .env.example .env.local
# Edit .env.local with your backend API URL

# Start development server
npm run dev
```

#### 4. Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:3001
- **API Docs**: http://localhost:3001/api/v1

## 📚 Documentation

- [Backend README](./backend/README.md) - API documentation and backend setup
- [Frontend README](./frontend/README.md) - Frontend setup and structure
- [API Endpoints](./backend/README.md#api-endpoints) - Complete API reference

## 🔧 Configuration

### Backend Environment Variables

Create a .env file in the ackend folder:

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=attendance_system
DB_USER=root
DB_PASSWORD=your_password

JWT_SECRET=your_jwt_secret_key
API_KEY=your_api_key

PORT=3001
NODE_ENV=development

# Optional: Email configuration
SENDGRID_API_KEY=your_sendgrid_key
FROM_EMAIL=noreply@yourdomain.com
FRONTEND_URL=http://localhost:3000

# Optional: Image uploads
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

### Frontend Environment Variables

Create a .env.local file in the rontend folder:

```env
NEXT_PUBLIC_API_URL=http://localhost:3001/api/v1
```

## 🧪 Testing

### Backend Tests

```bash
cd backend
npm test
```

Includes:
- Unit tests for middleware (JWT, API key validation)
- Service tests for attendance logic
- Property-based tests using fast-check

## 📦 Building for Production

### Backend

```bash
cd backend
npm run build
npm start
```

### Frontend

```bash
cd frontend
npm run build
npm start
```

## 🎯 Key Features Explained

### 1. RFID Attendance Tracking
- Automatic IN/OUT detection based on timestamp logic
- Prevents duplicate scans within 5 minutes
- Real-time dashboard updates

### 2. User Roles
- **Admin**: Full system access
- **Staff**: Limited management access
- **Parent**: View their children's attendance only

### 3. Parent Portal
- Email verification required
- Link multiple children
- Receive attendance notifications
- View attendance history

### 4. Reporting
- Export attendance data as CSV
- Filter by date range, grade, section
- View statistics and trends

## 🤝 Contributing

This is an educational boilerplate project. Feel free to:
- Fork and customize for your institution
- Submit issues and feature requests
- Contribute improvements via pull requests

## 📄 License

MIT License - Free to use for educational and commercial purposes.

## 🙏 Acknowledgments

This system was built as a capstone project demonstrating:
- Full-stack TypeScript development
- RESTful API design
- Modern React patterns with Next.js
- Database modeling and relationships
- Authentication and authorization
- Real-time data synchronization

## 📞 Support

For questions or issues:
- Check the documentation in /backend/README.md and /frontend/README.md
- Review the code examples and comments
- Open an issue on GitHub

---

**Note**: This is a boilerplate/template version. All institution-specific branding and configuration has been removed. Configure it according to your needs.
