# School Management System - Admin Portal

A comprehensive school management system with a modern admin portal built with React, TypeScript, Node.js, and MongoDB.

## 🚀 Features

### Admin Portal
- **Authentication System**: JWT-based login with role-based access
- **Dashboard**: Real-time statistics and quick actions
- **User Management**: Add, edit, and manage students and teachers
- **Timetable Management**: Create and manage class schedules
- **Reports & Analytics**: Comprehensive reporting system
- **System Settings**: Academic year and configuration management

### Technical Stack
- **Frontend**: React 18 + TypeScript + Tailwind CSS
- **Backend**: Node.js + Express + MongoDB
- **Authentication**: JWT + bcrypt
- **UI Components**: Radix UI + Lucide Icons
- **Database**: MongoDB with Mongoose ODM

## 📋 Prerequisites

Before running this project, make sure you have:

- **Node.js** (v16 or higher)
- **MongoDB** (local installation or MongoDB Atlas)
- **Git**

## 🛠️ Installation & Setup

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd admin-management
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Environment Configuration
Create a `.env` file in the root directory:

```env
# Database Configuration
MONGODB_URI=mongodb://localhost:27017/school_management
# For MongoDB Atlas: mongodb+srv://username:password@cluster.mongodb.net/school_management

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_EXPIRES_IN=7d

# Server Configuration
PORT=5000
NODE_ENV=development

# Session Configuration
SESSION_SECRET=your-session-secret-key-change-this-in-production
```

### 4. Database Setup

#### Option A: Local MongoDB
1. Install MongoDB locally
2. Start MongoDB service
3. The database will be created automatically

#### Option B: MongoDB Atlas
1. Create a MongoDB Atlas account
2. Create a new cluster
3. Get your connection string
4. Update `MONGODB_URI` in `.env`

### 5. Initialize Database
```bash
npm run init-db
```

This will create the default admin user:
- **Email**: admin@school.com
- **Password**: admin123

### 6. Start Development Server
```bash
npm run dev
```

The application will be available at:
- **Frontend**: http://localhost:5000
- **Admin Portal**: http://localhost:5000/admin/login

## 🎯 Quick Start Guide

### 1. Access Admin Portal
1. Open your browser and go to `http://localhost:5000/admin/login`
2. Login with default credentials:
   - Email: `admin@school.com`
   - Password: `admin123`

### 2. Explore Features
- **Dashboard**: View school statistics and quick actions
- **Students**: Manage student records
- **Teachers**: Manage teacher profiles
- **Classes**: Create and manage classes
- **Timetables**: Schedule management
- **Reports**: Analytics and reporting
- **Settings**: System configuration

## 📁 Project Structure

```
admin-management/
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/     # UI components
│   │   ├── pages/         # Page components
│   │   ├── contexts/      # React contexts
│   │   └── lib/           # Utilities
├── server/                # Node.js backend
│   ├── routes.ts          # API routes
│   ├── admin-routes.ts    # Admin-specific routes
│   ├── auth.ts           # Authentication middleware
│   └── database.ts       # Database connection
├── shared/               # Shared schemas
│   └── mongo-schemas.ts  # MongoDB schemas
└── package.json
```

## 🔧 Available Scripts

```bash
# Development
npm run dev              # Start development server
npm run build           # Build for production
npm run preview         # Preview production build

# Database
npm run init-db         # Initialize database with default admin

# Type checking
npm run check           # TypeScript type checking
```

## 🔐 Authentication & Security

### JWT Authentication
- Tokens are stored in localStorage
- Automatic token validation on protected routes
- Role-based access control (admin/super_admin)

### Password Security
- Passwords are hashed using bcrypt
- Salt rounds: 12
- Secure password comparison

## 📊 Database Schema

### Collections
- **admins**: Admin users and authentication
- **students**: Student information and records
- **teachers**: Teacher profiles and details
- **subjects**: Course and subject information
- **classes**: Class management and assignments
- **timetables**: Schedule and timetable data
- **academic_years**: Academic year configuration

## 🚀 Deployment

### Production Build
```bash
npm run build
npm start
```

### Environment Variables for Production
Make sure to update these in production:
- `JWT_SECRET`: Use a strong, unique secret
- `MONGODB_URI`: Your production database URL
- `NODE_ENV`: Set to "production"

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License.

## 🆘 Support

If you encounter any issues:

1. Check the console for error messages
2. Verify MongoDB connection
3. Ensure all environment variables are set
4. Check if the database is initialized

## 🎉 What's Next?

### Planned Features
- [ ] Bulk import functionality
- [ ] Advanced timetable editor
- [ ] Real-time notifications
- [ ] Mobile responsive design
- [ ] API documentation
- [ ] Unit tests
- [ ] E2E testing

### Learning Resources
- [React Documentation](https://react.dev/)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [Tailwind CSS](https://tailwindcss.com/docs)

---

**Happy Coding! 🚀** 