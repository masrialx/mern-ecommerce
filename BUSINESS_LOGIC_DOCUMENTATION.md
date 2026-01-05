# MERN E-commerce Business Logic Documentation

## Overview
This document provides a comprehensive review of all business logic implemented in the MERN E-commerce application, as well as potential future enhancements.

---

## 1. USER MANAGEMENT & AUTHENTICATION

### Current Implementation

#### 1.1 User Registration
- **Email/Password Registration**
  - Email validation (required, unique)
  - Full name validation (firstName, lastName required)
  - Password hashing using bcrypt (salt rounds: 10)
  - Newsletter subscription integration (Mailchimp)
  - Welcome email sent via Mailgun
  - JWT token generation (7-day expiration)
  - Default role: ROLE MEMBER

#### 1.2 User Login
- **Email/Password Authentication**
  - Email and password validation
  - Provider check (prevents login if user registered via OAuth)
  - Password verification using bcrypt
  - JWT token generation
  - User profile returned (id, firstName, lastName, email, role)

#### 1.3 OAuth Authentication
- **Google OAuth**
  - Passport.js Google strategy
  - Profile and email scope
  - Token redirect to frontend
  - User creation if not exists

- **Facebook OAuth**
  - Passport.js Facebook strategy
  - Public profile and email scope
  - Token redirect to frontend
  - User creation if not exists

#### 1.4 Password Management
- **Forgot Password**
  - Email validation
  - Crypto token generation (48 bytes, hex)
  - Token expiration (1 hour)
  - Reset email sent via Mailgun

- **Reset Password (via token)**
  - Token validation and expiration check
  - Password hashing
  - Token cleanup after reset
  - Confirmation email

- **Change Password (authenticated)**
  - Old password verification
  - New password hashing
  - Confirmation email

#### 1.5 User Roles
- **ROLE ADMIN**: Full system access
- **ROLE MEMBER**: Regular customer
- **ROLE MERCHANT**: Seller with brand management

#### 1.6 User Profile Management
- Fetch user profile (with merchant and brand info)
- Update profile (firstName, lastName, phoneNumber, avatar)
- User search (Admin only: by firstName, lastName, email)
- User listing with pagination (Admin only)

---

## 2. PRODUCT MANAGEMENT

### Current Implementation

#### 2.1 Product Creation
- **Required Fields**
  - SKU (unique, required)
  - Name (required)
  - Description (required)
  - Quantity (required, number)
  - Price (required, number)
  - Brand (ObjectId reference)
  - Image upload (S3 storage)

- **Optional Fields**
  - Taxable (boolean, default: false)
  - isActive (boolean, default: true)
  - Auto-generated slug from name

- **Business Rules**
  - SKU uniqueness validation
  - Image uploaded to AWS S3
  - Image URL and key stored
  - Access: Admin and Merchant (own brand only)

#### 2.2 Product Listing
- **Store Front (Public)**
  - Active products only (isActive: true)
  - Active brand required
  - Advanced filtering:
    - Price range (min, max)
    - Rating filter
    - Category filter
    - Brand filter
  - Sorting options
  - Pagination (default: 10 per page)
  - Wishlist integration (if authenticated)

- **Admin/Merchant Dashboard**
  - All products (Merchant sees only own brand)
  - Brand population
  - Merchant information included

#### 2.3 Product Search
- **Name-based Search**
  - Case-insensitive regex search
  - Returns: name, slug, imageUrl, price
  - Active products only

#### 2.4 Product Details
- **Single Product View**
  - Slug-based lookup
  - Active product and brand validation
  - Brand information populated
  - Reviews included

#### 2.5 Product Updates
- **Edit Product**
  - SKU and slug uniqueness validation
  - All fields updatable
  - Access: Admin and Merchant (own brand)

- **Activate/Deactivate**
  - Toggle isActive status
  - Access: Admin and Merchant (own brand)

#### 2.6 Product Deletion
- **Delete Product**
  - Permanent deletion
  - Access: Admin and Merchant (own brand)

#### 2.7 Inventory Management
- **Stock Tracking**
  - Quantity field on product
  - Decreased when added to cart
  - Increased when order cancelled
  - Bulk operations for efficiency

- **Stock Validation**
  - Frontend displays "Out of stock" when quantity <= 0
  - Cart operations check availability

---

## 3. CATEGORY MANAGEMENT

### Current Implementation

#### 3.1 Category Creation
- **Required Fields**
  - Name (required)
  - Description (required)
  - Auto-generated slug from name

- **Optional Fields**
  - Products array (ObjectId references)
  - isActive (boolean, default: true)
  - Image (Buffer storage)

- **Access**: Admin only

#### 3.2 Category Listing
- **Store Front**: Active categories only
- **Admin**: All categories

#### 3.3 Category Updates
- **Edit Category**
  - Slug uniqueness validation
  - Access: Admin only

- **Activate/Deactivate**
  - When deactivated, all associated products are deactivated
  - Access: Admin only

#### 3.4 Category Deletion
- **Delete Category**
  - Permanent deletion
  - Access: Admin only

---

## 4. BRAND MANAGEMENT

### Current Implementation

#### 4.1 Brand Creation
- **Admin-created Brands**
  - Name (required)
  - Description (required)
  - Auto-generated slug
  - isActive (default: true)
  - Image (Buffer storage)
  - Access: Admin only

- **Merchant-created Brands**
  - Created automatically when merchant is approved
  - Linked to merchant
  - Initially inactive

#### 4.2 Brand Listing
- **Store Front**: Active brands only
- **Admin/Merchant**: All brands (Merchant sees only own)

#### 4.3 Brand Updates
- **Edit Brand**
  - Slug uniqueness validation
  - Access: Admin and Merchant (own brand)

- **Activate/Deactivate**
  - When deactivated, all associated products are deactivated
  - Access: Admin and Merchant (own brand)

#### 4.4 Brand Deletion
- **Delete Brand**
  - Deactivates associated merchant
  - Removes brand reference from merchant
  - Access: Admin only

---

## 5. MERCHANT MANAGEMENT

### Current Implementation

#### 5.1 Merchant Application
- **Application Fields**
  - Name (required)
  - Email (required, unique)
  - Phone Number (required)
  - Business Description (required)
  - Brand Name (required)

- **Business Rules**
  - Email uniqueness validation
  - Application email sent via Mailgun
  - Status: "Waiting Approval" (default)

#### 5.2 Merchant Approval Workflow
- **Approval Process**
  - Admin approves merchant
  - Status changed to "Approved"
  - isActive set to true
  - User account created (if not exists) or updated
  - Role set to ROLE MERCHANT
  - Brand created automatically
  - Welcome email sent

- **Rejection Process**
  - Status changed to "Rejected"
  - No user account created

#### 5.3 Merchant Signup
- **Token-based Signup**
  - Token sent via email
  - Password creation
  - User account finalized
  - Brand creation completed

#### 5.4 Merchant Account Management
- **Activate/Deactivate**
  - When deactivated:
    - Brand is deactivated
    - Deactivation email sent
  - Access: Admin

- **Merchant Search**
  - Search by: phoneNumber, email, name, brandName, status
  - Access: Admin only

- **Merchant Listing**
  - Pagination support
  - Brand information populated
  - Access: Admin only

#### 5.5 Merchant Deletion
- **Delete Merchant**
  - Brand deactivated
  - Merchant record deleted
  - Access: Admin only

---

## 6. SHOPPING CART MANAGEMENT

### Current Implementation

#### 6.1 Cart Creation
- **Add to Cart**
  - User authentication required
  - Product validation
  - Quantity validation
  - Tax calculation (if taxable)
  - Price calculations:
    - purchasePrice
    - totalPrice (price × quantity)
    - totalTax (if taxable)
    - priceWithTax (totalPrice + totalTax)
  - Product quantity decreased in inventory
  - Cart saved with user reference

#### 6.2 Cart Operations
- **Add Item to Existing Cart**
  - Product added to cart products array
  - No quantity decrease (handled separately)

- **Remove Item from Cart**
  - Product removed from cart
  - Quantity restored to inventory

- **Delete Cart**
  - Entire cart deleted
  - Quantities restored

#### 6.3 Cart Item Status
- **Status Types**
  - Not processed (default)
  - Processing
  - Shipped
  - Delivered
  - Cancelled

---

## 7. ORDER MANAGEMENT

### Current Implementation

#### 7.1 Order Creation
- **Place Order**
  - Cart ID required
  - Total amount calculated
  - Order created with cart reference
  - Order confirmation email sent
  - Cart remains (for order history)

#### 7.2 Order Listing
- **All Orders (Admin)**
  - All orders with pagination
  - Cart and product details populated
  - Tax calculations included
  - Sorted by creation date (newest first)

- **My Orders (Customer)**
  - User-specific orders
  - Pagination support
  - Tax calculations included

#### 7.3 Order Search
- **Order ID Search**
  - ObjectId validation
  - Admin: all orders
  - Customer: own orders only
  - Returns order details with tax

#### 7.4 Order Details
- **Single Order View**
  - Order ID lookup
  - Admin: all orders
  - Customer: own orders only
  - Cart and product details populated
  - Tax calculations included

#### 7.5 Order Cancellation
- **Cancel Entire Order**
  - Order deleted
  - Cart deleted
  - Product quantities restored
  - Access: Customer and Admin

#### 7.6 Order Item Status Management
- **Update Item Status**
  - Individual item status update
  - Status options: Processing, Shipped, Delivered, Cancelled
  - If cancelled:
    - Product quantity restored
    - If all items cancelled, order is deleted
  - Access: Admin

#### 7.7 Tax Calculation
- **Tax Logic**
  - Tax rate: 5% (California - configurable)
  - Applied only to taxable products
  - Calculated per item:
    - totalTax = (price × taxRate) × quantity
    - priceWithTax = totalPrice + totalTax
  - Order total tax = sum of all item taxes
  - totalWithTax = order.total + order.totalTax

---

## 8. REVIEW & RATING SYSTEM

### Current Implementation

#### 8.1 Review Submission
- **Add Review**
  - User authentication required
  - Product reference required
  - Fields:
    - Title (required)
    - Rating (number, default: 0)
    - Review text (required)
    - isRecommended (boolean, default: true)
  - Status: "Waiting Approval" (default)
  - Review saved but not visible until approved

#### 8.2 Review Approval Workflow
- **Approve Review**
  - Status changed to "Approved"
  - Review becomes visible on product page
  - Access: Admin

- **Reject Review**
  - Status changed to "Rejected"
  - Review not visible
  - Access: Admin

#### 8.3 Review Listing
- **Product Reviews (Public)**
  - Approved reviews only
  - Sorted by creation date (newest first)
  - User information included (firstName)

- **All Reviews (Admin)**
  - All reviews with pagination
  - Product and user information populated
  - Status visible

#### 8.4 Review Management
- **Update Review**
  - All fields updatable
  - Access: Admin

- **Delete Review**
  - Permanent deletion
  - Access: Admin

---

## 9. WISHLIST MANAGEMENT

### Current Implementation

#### 9.1 Add/Remove from Wishlist
- **Toggle Wishlist**
  - User authentication required
  - Product reference required
  - isLiked boolean flag
  - Upsert operation (create or update)
  - Updated timestamp tracked

#### 9.2 Wishlist Retrieval
- **Get User Wishlist**
  - User authentication required
  - Returns only liked items (isLiked: true)
  - Product details populated (name, slug, price, imageUrl)
  - Sorted by updated date (newest first)

---

## 10. ADDRESS MANAGEMENT

### Current Implementation

#### 10.1 Address Creation
- **Add Address**
  - User authentication required
  - Fields:
    - address (required)
    - city (required)
    - state (required)
    - country (required)
    - zipCode (required)
    - isDefault (boolean, default: false)
  - Linked to user

#### 10.2 Address Operations
- **List Addresses**
  - User-specific addresses
  - User authentication required

- **Get Address**
  - Address ID lookup
  - Returns address details

- **Update Address**
  - All fields updatable
  - Address ID required

- **Delete Address**
  - Permanent deletion
  - Address ID required

---

## 11. CONTACT & SUPPORT

### Current Implementation

#### 11.1 Contact Form
- **Submit Contact**
  - Name (required)
  - Email (required, unique per submission)
  - Message (required)
  - Email uniqueness check (prevents duplicate submissions)
  - Confirmation email sent via Mailgun

#### 11.2 Live Support (Socket.io)
- **Real-time Chat**
  - User connection tracking
  - Admin notification when user connects
  - User notification when admin connects
  - Message exchange
  - Message history
  - Online status tracking
  - Disconnect handling

---

## 12. NEWSLETTER MANAGEMENT

### Current Implementation

#### 12.1 Newsletter Subscription
- **Subscribe**
  - Email validation (required)
  - Mailchimp integration
  - Subscription confirmation email via Mailgun
  - Error handling for invalid emails

---

## 13. EMAIL NOTIFICATIONS

### Current Implementation

#### 13.1 Email Types (Mailgun)
- **User Emails**
  - Signup confirmation
  - Password reset
  - Password reset confirmation
  - Order confirmation

- **Merchant Emails**
  - Application received
  - Welcome email
  - Signup invitation
  - Account deactivation

- **General Emails**
  - Contact form confirmation
  - Newsletter subscription confirmation

---

## 14. FILE STORAGE

### Current Implementation

#### 14.1 Image Upload
- **AWS S3 Integration**
  - Product images uploaded to S3
  - Image URL stored in database
  - Image key stored for future operations
  - Multer for file handling
  - Memory storage before upload

---

## 15. SECURITY & AUTHORIZATION

### Current Implementation

#### 15.1 Authentication Middleware
- **JWT Authentication**
  - Passport.js JWT strategy
  - Token validation
  - User object attached to request
  - Session: false (stateless)

#### 15.2 Role-Based Access Control
- **Role Middleware**
  - Role checking middleware
  - Supports multiple roles
  - 401 for unauthenticated
  - 403 for unauthorized

#### 15.3 Data Protection
- **Password Security**
  - Bcrypt hashing (10 salt rounds)
  - Passwords never returned in responses

- **Data Filtering**
  - Password fields excluded from user listings
  - Sensitive data filtered in responses

---

## 16. BUSINESS RULES & VALIDATIONS

### Current Implementation

#### 16.1 Product Rules
- SKU must be unique
- Slug must be unique
- Product must have active brand to be visible
- Quantity cannot go negative (handled at cart level)

#### 16.2 Order Rules
- Order requires authenticated user
- Order requires valid cart
- Cancelled items restore inventory
- All items cancelled = order cancelled

#### 16.3 Merchant Rules
- Email must be unique
- Merchant must be approved before brand creation
- Deactivated merchant = deactivated brand = deactivated products

#### 16.4 Category Rules
- Slug must be unique
- Deactivated category = deactivated products

#### 16.5 Review Rules
- One review per user per product (not enforced in code)
- Reviews require approval before visibility
- Only approved reviews shown on product page

---

## FUTURE BUSINESS LOGIC ENHANCEMENTS

### 1. PAYMENT PROCESSING
**Status**: Not Implemented
- **Recommended Features**:
  - Payment gateway integration (Stripe, PayPal, etc.)
  - Payment method storage
  - Transaction history
  - Refund processing
  - Payment status tracking
  - Invoice generation
  - Payment webhooks handling

### 2. SHIPPING MANAGEMENT
**Status**: Not Implemented
- **Recommended Features**:
  - Shipping address selection
  - Shipping method selection
  - Shipping cost calculation
  - Shipping provider integration (FedEx, UPS, etc.)
  - Tracking number management
  - Delivery confirmation
  - Shipping status updates

### 3. INVENTORY ALERTS
**Status**: Not Implemented
- **Recommended Features**:
  - Low stock alerts
  - Out of stock notifications
  - Inventory replenishment reminders
  - Automated reorder points
  - Stock level monitoring dashboard

### 4. DISCOUNTS & COUPONS
**Status**: Not Implemented
- **Recommended Features**:
  - Coupon code system
  - Percentage discounts
  - Fixed amount discounts
  - Category-based discounts
  - Brand-based discounts
  - User-specific discounts
  - Expiration dates
  - Usage limits
  - Minimum purchase requirements

### 5. PRODUCT VARIANTS
**Status**: Not Implemented
- **Recommended Features**:
  - Size variants
  - Color variants
  - Material variants
  - Variant-specific pricing
  - Variant-specific inventory
  - Variant images

### 6. ADVANCED SEARCH & FILTERS
**Status**: Partially Implemented
- **Current**: Basic price, rating, category, brand filters
- **Recommended Enhancements**:
  - Full-text search
  - Search suggestions
  - Search history
  - Saved searches
  - Advanced filters (material, size, color, etc.)
  - Sort by relevance
  - Faceted search

### 7. RECOMMENDATION ENGINE
**Status**: Not Implemented
- **Recommended Features**:
  - Product recommendations based on:
    - Purchase history
    - Browsing history
    - Similar products
    - Frequently bought together
  - Personalized homepage
  - Email recommendations

### 8. LOYALTY PROGRAM
**Status**: Not Implemented
- **Recommended Features**:
  - Points system
  - Points earning rules
  - Points redemption
  - Tiered membership levels
  - Rewards catalog
  - Referral program

### 9. MULTI-CURRENCY SUPPORT
**Status**: Not Implemented
- **Recommended Features**:
  - Currency selection
  - Exchange rate management
  - Price conversion
  - Currency-specific pricing

### 10. MULTI-LANGUAGE SUPPORT
**Status**: Not Implemented
- **Recommended Features**:
  - Language selection
  - Product translations
  - Category translations
  - Brand translations
  - UI translations

### 11. ANALYTICS & REPORTING
**Status**: Not Implemented
- **Recommended Features**:
  - Sales reports
  - Product performance
  - Customer analytics
  - Revenue tracking
  - Order statistics
  - Inventory reports
  - Merchant performance
  - Dashboard widgets

### 12. NOTIFICATION SYSTEM
**Status**: Partially Implemented (Email only)
- **Current**: Email notifications via Mailgun
- **Recommended Enhancements**:
  - In-app notifications
  - Push notifications
  - SMS notifications
  - Notification preferences
  - Notification history

### 13. ORDER TRACKING
**Status**: Partially Implemented
- **Current**: Order status updates
- **Recommended Enhancements**:
  - Real-time tracking
  - Shipping provider integration
  - Estimated delivery dates
  - Delivery confirmation
  - Tracking number lookup

### 14. RETURN & REFUND MANAGEMENT
**Status**: Not Implemented
- **Recommended Features**:
  - Return request system
  - Return reason tracking
  - Refund processing
  - Return authorization
  - Return shipping labels
  - Refund status tracking

### 15. PRODUCT COMPARISON
**Status**: Not Implemented
- **Recommended Features**:
  - Compare products side-by-side
  - Comparison history
  - Share comparisons

### 16. GIFT CARDS
**Status**: Not Implemented
- **Recommended Features**:
  - Gift card purchase
  - Gift card redemption
  - Gift card balance tracking
  - Gift card expiration

### 17. SUBSCRIPTION PRODUCTS
**Status**: Not Implemented
- **Recommended Features**:
  - Recurring orders
  - Subscription management
  - Auto-renewal
  - Subscription cancellation
  - Billing cycle management

### 18. BULK OPERATIONS
**Status**: Partially Implemented (Inventory only)
- **Current**: Bulk inventory updates
- **Recommended Enhancements**:
  - Bulk product import/export
  - Bulk price updates
  - Bulk status changes
  - CSV import/export

### 19. AUDIT LOGGING
**Status**: Not Implemented
- **Recommended Features**:
  - Action logging
  - User activity tracking
  - Change history
  - Admin action logs
  - Data modification tracking

### 20. RATE LIMITING & FRAUD PREVENTION
**Status**: Not Implemented
- **Recommended Features**:
  - API rate limiting
  - Fraud detection
  - Suspicious activity alerts
  - IP blocking
  - Account lockout

### 21. PRODUCT BUNDLES
**Status**: Not Implemented
- **Recommended Features**:
  - Bundle creation
  - Bundle pricing
  - Bundle discounts
  - Bundle inventory management

### 22. WAITLIST / BACKORDER
**Status**: Not Implemented
- **Recommended Features**:
  - Out of stock notifications
  - Waitlist management
  - Backorder processing
  - Restock alerts

### 23. SOCIAL FEATURES
**Status**: Partially Implemented (Social login only)
- **Current**: Google and Facebook OAuth
- **Recommended Enhancements**:
  - Social sharing
  - Social login (already implemented)
  - Social proof (recent purchases)
  - User-generated content

### 24. MOBILE APP API
**Status**: Not Implemented
- **Recommended Features**:
  - Mobile-optimized endpoints
  - Push notifications
  - Mobile-specific features
  - Offline support

### 25. ADMIN DASHBOARD ENHANCEMENTS
**Status**: Partially Implemented
- **Current**: Basic CRUD operations
- **Recommended Enhancements**:
  - Advanced analytics dashboard
  - Real-time statistics
  - Quick actions
  - Bulk operations UI
  - Export functionality
  - Custom reports

### 26. MERCHANT DASHBOARD ENHANCEMENTS
**Status**: Partially Implemented
- **Current**: Product and brand management
- **Recommended Enhancements**:
  - Sales analytics
  - Performance metrics
  - Inventory alerts
  - Order management
  - Revenue tracking

### 27. CUSTOMER SERVICE FEATURES
**Status**: Partially Implemented (Live chat only)
- **Current**: Socket.io live support
- **Recommended Enhancements**:
  - Ticket system
  - FAQ management
  - Knowledge base
  - Chat history
  - Customer service dashboard

### 28. MARKETING FEATURES
**Status**: Partially Implemented (Newsletter only)
- **Current**: Newsletter subscription
- **Recommended Enhancements**:
  - Email campaigns
  - Promotional banners
  - Flash sales
  - Abandoned cart recovery
  - Customer segmentation

### 29. REVIEW ENHANCEMENTS
**Status**: Basic Implementation
- **Current**: Review submission and approval
- **Recommended Enhancements**:
  - Review moderation queue
  - Review helpfulness voting
  - Review images
  - Review replies (merchant responses)
  - Review analytics

### 30. TAX ENHANCEMENTS
**Status**: Basic Implementation (Fixed rate)
- **Current**: 5% California tax rate
- **Recommended Enhancements**:
  - Multi-state tax calculation
  - Tax-exempt customers
  - Tax class management
  - International tax handling
  - Tax reporting

---

## TECHNICAL DEBT & IMPROVEMENTS

### 1. Error Handling
- **Current**: Basic try-catch blocks
- **Recommended**: Centralized error handling, error codes, detailed logging

### 2. Input Validation
- **Current**: Basic validation in routes
- **Recommended**: Schema validation (Joi, Yup), middleware validation

### 3. Database Indexing
- **Current**: Basic indexes on ObjectIds
- **Recommended**: Indexes on frequently queried fields (email, slug, status, etc.)

### 4. Caching
- **Current**: No caching
- **Recommended**: Redis for frequently accessed data, product listings, categories

### 5. API Documentation
- **Current**: No API documentation
- **Recommended**: Swagger/OpenAPI documentation

### 6. Testing
- **Current**: No tests visible
- **Recommended**: Unit tests, integration tests, E2E tests

### 7. Logging
- **Current**: Basic console.log
- **Recommended**: Structured logging (Winston, Pino), log aggregation

### 8. Monitoring
- **Current**: No monitoring
- **Recommended**: Application monitoring, error tracking (Sentry), performance monitoring

### 9. Database Transactions
- **Current**: No explicit transactions
- **Recommended**: Transaction support for multi-step operations (order creation, inventory updates)

### 10. Rate Limiting
- **Current**: No rate limiting
- **Recommended**: API rate limiting, brute force protection

---

## SUMMARY

### Implemented Features
✅ User authentication (Email, Google, Facebook)
✅ Product management (CRUD)
✅ Category management
✅ Brand management
✅ Merchant management with approval workflow
✅ Shopping cart
✅ Order management
✅ Review system with approval
✅ Wishlist
✅ Address management
✅ Contact form
✅ Newsletter subscription
✅ Live support chat
✅ Email notifications
✅ Tax calculation
✅ Inventory management
✅ Image upload (S3)
✅ Role-based access control

### Missing Critical Features
❌ Payment processing
❌ Shipping management
❌ Discounts/coupons
❌ Product variants
❌ Advanced analytics
❌ Return/refund management
❌ Multi-currency
❌ Multi-language
❌ Gift cards
❌ Subscription products

### Priority Recommendations
1. **Payment Gateway Integration** - Critical for e-commerce
2. **Shipping Management** - Essential for order fulfillment
3. **Discount/Coupon System** - Important for marketing
4. **Advanced Analytics** - Needed for business insights
5. **Return/Refund Management** - Required for customer satisfaction
6. **Product Variants** - Needed for product diversity
7. **Inventory Alerts** - Important for stock management
8. **Enhanced Search** - Improves user experience
9. **Recommendation Engine** - Increases sales
10. **Loyalty Program** - Customer retention

---

*Document Generated: Comprehensive Business Logic Review*
*Last Updated: Based on current codebase analysis*






