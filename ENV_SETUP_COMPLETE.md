# Environment Variables Setup - Complete

## ✅ All Hardcoded API Keys Removed

All hardcoded API keys, secrets, and credentials have been removed from the codebase and moved to environment variables.

---

## Changes Made

### 1. ✅ Server Configuration (`server/config/keys.js`)
- **Removed**: Hardcoded Stripe secret key
- **Removed**: Hardcoded Stripe publishable key
- **Updated**: All Stripe keys now read from environment variables:
  - `STRIPE_SECRET_KEY`
  - `STRIPE_PUBLISHABLE_KEY`

### 2. ✅ Client Configuration (`client/app/components/Store/StripeCheckout/index.js`)
- **Removed**: Hardcoded Stripe publishable key fallback
- **Updated**: Now requires environment variable `REACT_APP_STRIPE_PUBLISHABLE_KEY` or fetches from backend
- **Improved**: Better error handling when keys are missing

### 3. ✅ Docker Compose (`docker-compose.yml`)
- **Updated**: All environment variables now use `${VARIABLE_NAME}` syntax
- **Added**: Support for all API keys via environment variables
- **Improved**: Better configuration management

### 4. ✅ README Documentation
- **Added**: Comprehensive environment variables setup section
- **Added**: Instructions for obtaining API keys
- **Added**: Security best practices
- **Updated**: Clear instructions for both server and client

---

## Required Environment Variables

### Server (`.env` in `server/` directory)

#### Required:
```env
MONGO_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret_key
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

#### Optional:
```env
MAILGUN_KEY=your_mailgun_api_key
MAILGUN_DOMAIN=your_mailgun_domain
MAILGUN_EMAIL_SENDER=noreply@yourdomain.com
MAILCHIMP_KEY=your_mailchimp_api_key
MAILCHIMP_LIST_KEY=your_mailchimp_list_id
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_REGION=us-east-1
AWS_BUCKET_NAME=your_bucket_name
```

### Client (`.env` in `client/` directory)

#### Required:
```env
API_URL=http://localhost:3000/api
```

#### Optional:
```env
REACT_APP_STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

---

## Setup Instructions

### Step 1: Create Server `.env` File

1. Navigate to `server/` directory
2. Create a `.env` file
3. Copy the template from README.md or use this:

```env
PORT=3000
BASE_API_URL=api
CLIENT_URL=http://localhost:8080
MONGO_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret_key
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

### Step 2: Create Client `.env` File

1. Navigate to `client/` directory
2. Create a `.env` file
3. Add:

```env
API_URL=http://localhost:3000/api
REACT_APP_STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

### Step 3: Get Your API Keys

See the README.md for detailed instructions on obtaining:
- MongoDB connection string
- JWT secret (generate with `openssl rand -base64 32`)
- Stripe keys (from Stripe Dashboard)
- Mailgun keys (optional)
- Mailchimp keys (optional)
- AWS S3 keys (optional)

---

## Security Improvements

✅ **No hardcoded credentials** - All keys are in environment variables  
✅ **Git ignored** - `.env` files are in `.gitignore`  
✅ **Documentation** - Clear instructions in README  
✅ **Error handling** - Better error messages when keys are missing  
✅ **Flexibility** - Easy to switch between development and production keys  

---

## Testing

After setting up environment variables:

1. **Start Server**:
   ```bash
   cd server
   npm run dev
   ```
   - Should start without errors
   - Check console for any missing key warnings

2. **Start Client**:
   ```bash
   cd client
   npm start
   ```
   - Should connect to API
   - Payment functionality should work if Stripe keys are configured

3. **Test Payment**:
   - Add items to cart
   - Proceed to checkout
   - Payment form should load (if Stripe keys are configured)

---

## Troubleshooting

### Error: "Stripe publishable key not found"
- **Solution**: Add `REACT_APP_STRIPE_PUBLISHABLE_KEY` to client `.env` file
- **Alternative**: Ensure backend is configured and can serve the key via `/api/payment/publishable-key`

### Error: "Missing mailgun keys"
- **Solution**: This is a warning, not an error. Registration will work without Mailgun.
- **To fix**: Add Mailgun keys to server `.env` file (optional)

### Error: "MongoDB Connection Error"
- **Solution**: Check `MONGO_URI` in server `.env` file
- **Ensure**: MongoDB Atlas IP whitelist includes your IP address

### Error: "JWT_SECRET is not defined"
- **Solution**: Add `JWT_SECRET` to server `.env` file
- **Generate**: Use `openssl rand -base64 32` to generate a secure secret

---

## Files Modified

1. ✅ `server/config/keys.js` - Removed hardcoded Stripe keys
2. ✅ `client/app/components/Store/StripeCheckout/index.js` - Removed hardcoded key fallback
3. ✅ `docker-compose.yml` - Updated to use environment variables
4. ✅ `README.md` - Added comprehensive environment variables documentation

---

## Next Steps

1. ✅ Create `.env` files for both server and client
2. ✅ Add your actual API keys to the `.env` files
3. ✅ Test the application
4. ✅ Verify no hardcoded keys remain in the codebase

---

*All hardcoded API keys have been successfully removed and moved to environment variables. The application is now more secure and follows best practices.*

