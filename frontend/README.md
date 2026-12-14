# RFID Attendance System - Frontend

A modern, responsive Next.js frontend for the RFID-based student attendance tracking system.

---

## 📋 Features

- 🎨 Modern UI with TailwindCSS
- 📊 Real-time attendance dashboard
- 👨‍🎓 Student management interface
- 👪 Parent portal with email verification
- 📈 Statistics and analytics with charts
- 📱 Mobile-responsive design
- 🔐 JWT-based authentication
- 📄 CSV export functionality
- 📸 QR code scanning support
- 🎯 Role-based access control
- ⚡ Server-side rendering with Next.js 14

---

## 🛠️ Technology Stack

- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: TailwindCSS + CSS Modules
- **State Management**: React Query (TanStack Query)
- **HTTP Client**: Axios
- **Forms**: React Hook Form + Zod validation
- **UI Components**: Radix UI primitives
- **Icons**: Lucide React
- **Charts**: Recharts
- **QR/Barcode**: html5-qrcode, jsbarcode
- **Date Handling**: date-fns

---

## 📦 Prerequisites

Before you begin, ensure you have:

- [Node.js](https://nodejs.org/) v18 or higher
- npm or yarn package manager
- Backend API running (see [Backend README](../backend/README.md))

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd frontend
```

### 2. Install dependencies

```bash
npm install
# or
yarn install
```

### 3. Configure environment variables

Copy the example environment file:

```bash
# Windows
copy .env.example .env.local

# macOS/Linux
cp .env.example .env.local
```

Open `.env.local` and set the backend API URL:

```env
NEXT_PUBLIC_API_URL=http://localhost:3001/api/v1
```

> **Note**: Change this to your production API URL when deploying

### 4. Run the development server

```bash
npm run dev
# or
yarn dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## 📜 Available Scripts

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server (hot reload enabled) |
| `npm run build` | Build for production |
| `npm start` | Start production server |
| `npm run lint` | Run ESLint |

---

## 🗺️ Application Routes

### Public Routes

| Route | Description |
|-------|-------------|
| `/` | Landing page |
| `/login` | Login page (admin, staff, parent) |
| `/parent/register` | Parent registration |
| `/parent/verify` | Email verification for parents |

### Protected Routes (Requires Authentication)

#### Admin & Staff Dashboard

| Route | Description |
|-------|-------------|
| `/dashboard` | Main attendance dashboard |
| `/dashboard/students` | Student management |
| `/dashboard/students/[id]` | Student details & edit |
| `/dashboard/settings` | User management & settings |
| `/scan` | RFID/QR scanning interface |
| `/mobile-rfid` | Mobile NFC scanning |

#### Parent Portal

| Route | Description |
|-------|-------------|
| `/parent/dashboard` | Parent's children attendance view |
| `/parent/add-student` | Link student to parent account |

---

## 🎨 Project Structure

```
app/
├── api/                      # API route handlers (if any)
├── dashboard/                # Admin/Staff dashboard
│   ├── page.tsx             # Main dashboard
│   ├── layout.tsx           # Dashboard layout
│   ├── students/            # Student management
│   │   ├── page.tsx         # Students list
│   │   └── [id]/            # Student details
│   └── settings/            # Settings pages
│       └── components/      # Settings components
├── login/                    # Login page
├── parent/                   # Parent portal
│   ├── dashboard/           # Parent dashboard
│   ├── register/            # Parent registration
│   ├── verify/              # Email verification
│   └── add-student/         # Link student
├── mobile-rfid/              # Mobile NFC interface
├── scan/                     # Desktop scanning
├── globals.css              # Global styles
├── layout.tsx               # Root layout
├── page.tsx                 # Landing page
└── providers.tsx            # React Query provider

components/
├── ui/                      # Reusable UI components
│   ├── button.tsx
│   ├── dialog.tsx
│   ├── dropdown-menu.tsx
│   └── ...
├── AttendanceTable.tsx      # Attendance records table
├── Header.tsx               # App header
├── Navbar.tsx               # Navigation bar
├── StatsCards.tsx           # Statistics cards
├── StudentBarcode.tsx       # Student barcode component
└── StudentForm.tsx          # Student form

hooks/
├── useAttendance.ts         # Attendance data hook
├── useStats.ts              # Statistics hook
├── useStudentOptions.ts     # Student dropdown hook
└── useStudents.ts           # Students data hook

lib/
├── api.ts                   # API client configuration
├── auth.ts                  # Authentication utilities
├── studentUtils.ts          # Student helper functions
└── utils.ts                 # General utilities

types/
└── index.ts                 # TypeScript type definitions

public/
└── manifest.json            # PWA manifest
```

---

## 🔐 Authentication

The app uses JWT-based authentication:

1. User logs in via `/login`
2. JWT token is stored in localStorage
3. Token is attached to all API requests
4. Protected routes check for valid token
5. Automatic redirect to login if unauthorized

### Role-Based Access

- **Admin**: Full access to all features
- **Staff**: Limited to viewing and managing students
- **Parent**: Only their children's attendance

---

## 🎯 Key Features

### 1. Dashboard

- Real-time attendance overview
- Today's attendance statistics
- Recent scans list
- Quick actions

### 2. Student Management

- Add, edit, delete students
- RFID tag assignment
- Profile image upload
- Grade and section organization
- Student search and filtering

### 3. Parent Portal

- Self-registration with email verification
- Link multiple children
- View attendance history
- Receive email notifications

### 4. Attendance Tracking

- Real-time IN/OUT status
- Attendance history
- CSV export
- Filter by date range, grade, section

### 5. Scanning Interfaces

- Desktop RFID scanner integration
- Mobile NFC support
- QR code scanning backup

---

## 🌐 API Integration

The frontend communicates with the backend via REST API:

```typescript
// Example: lib/api.ts
import axios from 'axios';

const api = axios.create({
  baseURL: process.env.NEXT_PUBLIC_API_URL,
});

// Auto-attach JWT token
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

export default api;
```

---

## 🎨 Styling

### TailwindCSS

The project uses Tailwind for utility-first styling:

```tsx
<button className="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
  Click me
</button>
```

### CSS Modules

Component-specific styles use CSS Modules:

```tsx
// LandingPage.module.css
import styles from './LandingPage.module.css';

<div className={styles.container}>
  <h1 className={styles.title}>Welcome</h1>
</div>
```

---

## 📱 Responsive Design

The app is fully responsive:

- **Mobile**: Optimized navigation and compact layouts
- **Tablet**: Adaptive grid layouts
- **Desktop**: Full-featured interface with side navigation

---

## 🚀 Deployment

### Environment Variables

Ensure the production API URL is set:

```env
NEXT_PUBLIC_API_URL=https://your-api-domain.com/api/v1
```

### Build for Production

```bash
npm run build
npm start
```

### Deployment Platforms

#### Vercel (Recommended)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel
```

#### Netlify

```bash
# Install Netlify CLI
npm i -g netlify-cli

# Build
npm run build

# Deploy
netlify deploy --prod
```

#### Other Platforms

- **AWS Amplify**: Connect GitHub repo
- **DigitalOcean App Platform**: Deploy from GitHub
- **Azure Static Web Apps**: GitHub Actions deployment
- **Self-hosted**: Use `npm run build` and serve `out` folder

---

## 🔧 Configuration

### Next.js Config

The `next.config.js` allows customization:

```javascript
/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  images: {
    domains: ['res.cloudinary.com'], // For Cloudinary images
  },
};

module.exports = nextConfig;
```

### Tailwind Config

Customize theme in `tailwind.config.ts`:

```typescript
import type { Config } from 'tailwindcss';

const config: Config = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        // Custom colors
      },
    },
  },
  plugins: [],
};

export default config;
```

---

## 🐛 Troubleshooting

### API Connection Issues

**Error**: `Network Error` or `CORS Error`

**Solution**:
1. Ensure backend is running on the correct port
2. Check `NEXT_PUBLIC_API_URL` in `.env.local`
3. Verify backend CORS configuration allows frontend origin

---

### Authentication Errors

**Error**: `401 Unauthorized`

**Solution**:
1. Clear localStorage and log in again
2. Check if JWT token is expired
3. Verify backend JWT_SECRET matches

---

### Build Errors

**Error**: `Module not found`

**Solution**:
```bash
# Clear cache and reinstall
rm -rf node_modules .next
npm install
npm run build
```

---

## 📝 Example Usage

### Fetching Attendance Data

```typescript
import api from '@/lib/api';

const fetchAttendance = async () => {
  try {
    const response = await api.get('/dashboard/attendance');
    return response.data;
  } catch (error) {
    console.error('Error fetching attendance:', error);
  }
};
```

### Creating a Student

```typescript
const createStudent = async (studentData) => {
  try {
    const response = await api.post('/students', studentData);
    return response.data;
  } catch (error) {
    console.error('Error creating student:', error);
  }
};
```

---

## 🤝 Contributing

This is a boilerplate project. Feel free to:
- Customize for your needs
- Report bugs
- Suggest features
- Submit pull requests

---

## 📄 License

MIT License - Free for educational and commercial use.

---

## 📞 Support

For issues or questions:
- Check the main [README](../README.md)
- Review the [Backend README](../backend/README.md)
- Ensure API connection is configured correctly
- Check browser console for errors

---

**Built with Next.js 14, React, and TailwindCSS for a modern attendance tracking experience** 🚀
