# New User Account Credentials

## Generated User Account

I've created a script to generate new user accounts. Here are the credentials that were generated:

### 🔐 User Credentials

**Email:** `user1e013f9f@example.com`  
**Password:** `mhLcngchbx1b`  
**Role:** `ROLE MEMBER` (Regular User)  
**Name:** `Test User`

---

## ⚠️ Important Notes

1. **Database Connection Issue**: The script couldn't connect to MongoDB to create the user. This might be because:
   - MongoDB Atlas IP whitelist doesn't include your current IP
   - MongoDB connection string is incorrect
   - Network/firewall issues

2. **To Create the User Account**, you have two options:

### Option 1: Use the Registration API (Recommended)
Since the registration endpoint is working, you can:
1. Go to: `http://localhost:8080/register`
2. Use the credentials above to register
3. Or use any email/password you prefer

### Option 2: Fix MongoDB Connection and Run Script
1. Make sure your MongoDB Atlas IP is whitelisted
2. Check your `.env` file has correct `MONGO_URI`
3. Run the script again:
   ```bash
   cd server
   npm run create:user
   ```

---

## 📝 How to Use the Create User Script

The script is located at: `/server/utils/createUser.js`

### Basic Usage (Creates Member User):
```bash
cd server
npm run create:user
```

### Create Admin User:
```bash
npm run create:user admin
```

### Create Merchant User:
```bash
npm run create:user merchant
```

### Custom Name:
```bash
npm run create:user member "John" "Doe"
```

### Examples:
```bash
# Create admin user with custom name
npm run create:user admin "Admin" "User"

# Create member user with custom name
npm run create:user member "John" "Smith"

# Create merchant user
npm run create:user merchant "Merchant" "Name"
```

---

## 🔄 Alternative: Register via Web Interface

The easiest way to create a new account is to use the registration page:

1. **Start your server** (if not running):
   ```bash
   cd server
   npm run dev
   ```

2. **Start your client** (if not running):
   ```bash
   cd client
   npm start
   ```

3. **Go to registration page**:
   - Open: `http://localhost:8080/register`
   - Fill in the form with your desired email and password
   - Click "Sign Up"

---

## 🎯 Quick Test Credentials

If you want to test the registration, you can use:

**Email:** `test@example.com`  
**Password:** `Test123456`  
**First Name:** `Test`  
**Last Name:** `User`

Or use the generated credentials above:
- **Email:** `user1e013f9f@example.com`
- **Password:** `mhLcngchbx1b`

---

## 📋 Generated Credentials Summary

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
USER ACCOUNT CREDENTIALS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Email:     user1e013f9f@example.com
Password:  mhLcngchbx1b
Role:      ROLE MEMBER
Name:      Test User
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**⚠️ Save these credentials! They were randomly generated and won't be shown again.**

---

*Note: The user account was not created in the database due to MongoDB connection issues. Please use the registration page or fix the MongoDB connection to create the account.*






