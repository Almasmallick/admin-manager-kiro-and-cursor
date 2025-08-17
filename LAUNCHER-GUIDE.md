# 🚀 School Management System - Launcher Guide

Welcome to your School Management System! This guide will help you easily launch and access your admin portal.

## 📁 Available Launcher Files

In your project directory (`E:\nexus timetabel admin view\admin-management`), you now have **4 different ways** to launch your application:

### 1. 🖥️ **preview.bat** (Recommended for Windows)
- **What it does**: Command-line launcher with colored output
- **How to use**: Double-click the file
- **Best for**: Users who prefer command-line interface

### 2. ⚡ **preview.ps1** (PowerShell Version)
- **What it does**: PowerShell launcher with better error handling
- **How to use**: Right-click → "Run with PowerShell"
- **Best for**: Advanced users who prefer PowerShell

### 3. 🌐 **preview.html** (Visual Launcher)
- **What it does**: Beautiful web interface launcher
- **How to use**: Double-click to open in browser, then click "Launch Application"
- **Best for**: Users who prefer visual interface

### 4. 📋 **preview.vbs** (VBScript Launcher)
- **What it does**: Windows script with popup dialogs
- **How to use**: Double-click the file
- **Best for**: Users who want step-by-step guidance

## 🎯 **Quick Start - Choose Your Method**

### **Method 1: Simple Double-Click (Easiest)**
1. Navigate to: `E:\nexus timetabel admin view\admin-management`
2. Double-click **`preview.vbs`**
3. Follow the popup instructions
4. Your browser will open automatically

### **Method 2: Visual Interface**
1. Navigate to: `E:\nexus timetabel admin view\admin-management`
2. Double-click **`preview.html`**
3. Click the "🚀 Launch Application" button
4. Wait for the server to start

### **Method 3: Command Line**
1. Navigate to: `E:\nexus timetabel admin view\admin-management`
2. Double-click **`preview.bat`**
3. Watch the colorful output
4. Server will start automatically

## 🖥️ **Create Desktop Shortcut (One-Time Setup)**

For the ultimate convenience, create a desktop shortcut:

1. Navigate to: `E:\nexus timetabel admin view\admin-management`
2. Double-click **`create-shortcut.bat`**
3. A shortcut will be created on your desktop
4. From now on, just double-click the desktop shortcut!

## 🔧 **What Each Launcher Does**

### **Automatic Setup Process:**
1. ✅ **Checks Node.js** - Ensures Node.js is installed
2. ✅ **Checks MongoDB** - Verifies MongoDB is running
3. ✅ **Installs Dependencies** - Runs `npm install` if needed
4. ✅ **Creates Environment File** - Sets up `.env` configuration
5. ✅ **Initializes Database** - Creates default admin user
6. ✅ **Starts Server** - Launches the development server
7. ✅ **Opens Browser** - Automatically opens the admin portal

### **Default Admin Credentials:**
- **Email**: `admin@school.com`
- **Password**: `admin123`

## 🌐 **Access URLs**

Once the server is running, you can access:

- **Main Application**: http://localhost:5000
- **Admin Login**: http://localhost:5000/admin/login
- **Admin Dashboard**: http://localhost:5000/admin/dashboard

## 🛠️ **Troubleshooting**

### **If the launcher doesn't work:**

1. **Check Node.js Installation**
   ```bash
   node --version
   ```
   If not installed, download from: https://nodejs.org/

2. **Check MongoDB Installation**
   ```bash
   mongosh --version
   ```
   If not installed, download from: https://www.mongodb.com/try/download/community

3. **Manual Start**
   ```bash
   cd "E:\nexus timetabel admin view\admin-management"
   npm install
   npm run init-db
   npm run dev
   ```

### **Common Issues:**

- **"Node.js not found"**: Install Node.js from https://nodejs.org/
- **"MongoDB not running"**: Start MongoDB service or install MongoDB
- **"Port 5000 in use"**: Close other applications using port 5000
- **"Dependencies failed"**: Check internet connection and try again

## 📱 **Mobile Access**

Once the server is running, you can also access from your phone:

1. Find your computer's IP address
2. On your phone, go to: `http://[YOUR_IP]:5000/admin/login`
3. Use the same admin credentials

## 🎉 **Success Indicators**

When everything is working correctly, you should see:

1. ✅ **Server Started**: "serving on port 5000"
2. ✅ **Database Connected**: "Connected to MongoDB successfully"
3. ✅ **Browser Opens**: Admin login page loads
4. ✅ **Login Works**: Can log in with admin credentials

## 🔄 **Stopping the Server**

To stop the server:
- Press `Ctrl + C` in the command prompt/terminal
- Or close the command prompt window

## 📞 **Need Help?**

If you encounter any issues:

1. **Check the console output** for error messages
2. **Verify requirements** (Node.js, MongoDB)
3. **Try different launcher methods**
4. **Check the README.md** for detailed setup instructions

---

## 🎯 **Recommended Workflow**

1. **First Time**: Use `preview.vbs` for guided setup
2. **Daily Use**: Use the desktop shortcut
3. **Troubleshooting**: Use `preview.bat` for detailed output
4. **Visual Interface**: Use `preview.html` for a modern experience

**Happy Administering! 🚀** 