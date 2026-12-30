# LUXE Time Documentation

LUXE Time is a semester software engineering project for a luxury watch e-commerce system. It includes a complete customer-facing store and an admin operations dashboard backed by Flask APIs.

## Screenshots

### Storefront Home

![Storefront home](screenshots/storefront-home.png)

### Product Catalog

![Product catalog](screenshots/product-catalog.png)

### Product Detail

![Product detail](screenshots/product-detail.png)

### Shopping Cart

![Shopping cart](screenshots/shopping-cart.png)

### Admin Login

![Admin login](screenshots/admin-login.png)

### Admin Dashboard

![Admin dashboard](screenshots/admin-dashboard.png)

### Product Management

![Admin product management](screenshots/admin-product-management.png)

### Order Workflow

![Admin order workflow](screenshots/admin-order-workflow.png)

### Notifications

![Admin notifications](screenshots/admin-notifications.png)

## Backend Responsibilities

The Flask backend handles:

- Product listing and admin product management
- Order creation with generated tracking IDs
- Order item validation against available stock
- Customer tracking lookup
- Contact message submission
- Admin login, logout, and password changes
- Notification creation for new orders and contact messages
- SQLite schema creation and seed product loading

## Main API Areas

| Route area | Purpose |
| --- | --- |
| `/api/products` | Customer product listing |
| `/api/orders` | Customer order placement |
| `/api/orders/track/<tracking_id>` | Customer tracking lookup |
| `/api/contact` | Customer contact messages |
| `/api/admin/login` | Admin authentication |
| `/api/admin/products` | Product and stock management |
| `/api/admin/orders` | Order workflow management |
| `/api/admin/notifications` | Admin notification center |

## Local Application Flow

1. Start the server with `python wsgi.py`.
2. Browse products from the customer storefront.
3. Add a product to the cart.
4. Place an order and receive a tracking ID.
5. Login to `/admin` with `admin123`.
6. Review pending orders, update statuses, and monitor notifications.

## Team Credit

Team members: Hisham Khan, Malaika Waris, Roha Gul, Manahil Noor, and Syed M. Asees Shah.

My specific contribution was the overall Flask/Python backend and API/database workflow.
