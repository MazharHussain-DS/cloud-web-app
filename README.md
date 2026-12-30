# LUXE Time

A Flask-backed luxury watch e-commerce application with a customer storefront, product catalog, shopping cart, order placement, tracking lookup, contact form, and admin dashboard for product, stock, order, notification, and security management.

![LUXE Time storefront](docs/screenshots/storefront-home.png)

## Table of Contents

- [Overview](#overview)
- [Team](#team)
- [Screenshots](#screenshots)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Backend Responsibilities](#backend-responsibilities)
- [API Reference](#api-reference)
- [Requirements](#requirements)
- [Installation](#installation)
- [Run Locally](#run-locally)
- [Default Admin Access](#default-admin-access)
- [Project Structure](#project-structure)
- [Important Notes](#important-notes)
- [Main Files](#main-files)
- [Repository Contents](#repository-contents)
- [Simple Deployment](#simple-deployment)

## Overview

LUXE Time is a full-stack semester software engineering project focused on practical product delivery. The customer side provides a polished e-commerce experience for browsing watches, viewing product details, managing a cart, placing orders, and tracking order status. The admin side supports catalog management, stock updates, order workflow control, customer messages, notifications, and password management.

## Team

1. Muhammad Usman Khan
2. Mazhar Hussain
3. Sikandar Khan

## Screenshots

### Storefront Home

![Storefront home](docs/screenshots/storefront-home.png)

### Product Catalog

![Product catalog](docs/screenshots/product-catalog.png)

### Product Detail

![Product detail](docs/screenshots/product-detail.png)

### Shopping Cart

![Shopping cart](docs/screenshots/shopping-cart.png)

### Admin Login

![Admin login](docs/screenshots/admin-login.png)

### Admin Dashboard

![Admin dashboard](docs/screenshots/admin-dashboard.png)

### Admin Product Management

![Admin product management](docs/screenshots/admin-product-management.png)

### Admin Order Workflow

![Admin order workflow](docs/screenshots/admin-order-workflow.png)

### Admin Notifications

![Admin notifications](docs/screenshots/admin-notifications.png)

## Features

| Area | Details |
| --- | --- |
| Storefront | Landing page, featured products, product categories, search, product details, wishlist UI, and responsive layout. |
| Cart and checkout | Cart persistence, quantity updates, stock-aware order creation, shipping calculation, and order submission. |
| Tracking | Customer tracking ID lookup with status, total, ETA/detail, and order item summary. |
| Contact | Customer contact messages submitted through the backend and surfaced to admin notifications. |
| Admin authentication | Password-based admin session with hashed password storage and password update flow. |
| Product management | Create products with images, edit prices, stock, status, metadata, and category filters. |
| Order management | Review pending orders, approve or decline, apply stock updates, set shipment status, and write customer-facing notes. |
| Notifications | New order, contact message, and status update notifications for admin visibility. |
| Database initialization | SQLite schema and seed product loading run automatically when the app starts. |

## Technology Stack

| Layer | Technology |
| --- | --- |
| Backend | Flask, Python |
| Database | SQLite |
| Frontend | HTML, CSS, JavaScript |
| Authentication | Flask sessions and Werkzeug password hashing |
| File upload handling | Werkzeug secure filenames |
| Deployment entry | `wsgi.py` |

## Backend Responsibilities

The backend implements:

- SQLite schema creation and migration helpers
- Seed product loading from `data/seed_products.json`
- Product listing and admin product APIs
- Order validation, tracking ID generation, and order item storage
- Stock validation and stock update flow on approved orders
- Contact message storage
- Notification creation and read status updates
- Admin login, logout, session checks, and password change route

## API Reference

| Method | Route | Purpose |
| --- | --- | --- |
| `GET` | `/api/health` | Backend health check |
| `GET` | `/api/products` | Customer product listing |
| `POST` | `/api/orders` | Create customer order |
| `GET` | `/api/orders/track/<tracking_id>` | Track customer order |
| `POST` | `/api/contact` | Submit contact message |
| `GET` | `/api/admin/session` | Check admin session |
| `POST` | `/api/admin/login` | Admin login |
| `POST` | `/api/admin/logout` | Admin logout |
| `POST` | `/api/admin/change-password` | Update admin password |
| `GET` | `/api/admin/products` | Admin product listing |
| `POST` | `/api/admin/products` | Create product |
| `PATCH` | `/api/admin/products/<product_id>` | Update product |
| `DELETE` | `/api/admin/products/<product_id>` | Remove product from storefront |
| `GET` | `/api/admin/orders` | Admin order listing |
| `PATCH` | `/api/admin/orders/<tracking_id>` | Update order status |
| `GET` | `/api/admin/notifications` | Admin notifications |
| `POST` | `/api/admin/notifications/read` | Mark notifications as read |
| `GET` | `/api/admin/contact-messages` | View contact messages |

## Requirements

- Python 3.10+
- pip

## Installation

Create a virtual environment:

```bash
python -m venv .venv
```

Activate the virtual environment.

On Windows:

```bash
.venv\Scripts\activate
```

On macOS/Linux:

```bash
source .venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

## Run Locally

Start the Flask app:

```bash
python wsgi.py
```

Open the storefront:

```text
http://127.0.0.1:5000
```

Open the admin panel:

```text
http://127.0.0.1:5000/admin
```

## Default Admin Access

```text
Password: admin123
```

The admin password is stored as a hash in the local SQLite database. Change the default password from the admin security section after the first login.

## Project Structure

```text
backend/              Flask routes, database logic, validation, auth
frontend/             Storefront and admin HTML pages
static/               Product images and uploaded assets
static/images/seed/   Local seed product images
static/uploads/       Uploaded admin product images
data/                 Seed product catalog
docs/                 Screenshots and documentation
instance/             Runtime SQLite database location
wsgi.py               App runner
requirements.txt      Python dependencies
README.md             Project setup and documentation
```

## Important Notes

- Do not open `frontend/index.html` directly.
- Run `python wsgi.py` and open `http://127.0.0.1:5000`.
- The database is created automatically inside `instance/`.
- Uploaded admin product images are saved inside `static/uploads/`.
- Predefined product data comes from `data/seed_products.json`.
- Local sample images are inside `static/images/seed/`.
- The runtime SQLite database and uploaded admin product images should not be committed to the repository.

## Main Files

- `backend/app.py`: Backend routes, database setup, admin authentication, products, orders, tracking, and notifications.
- `frontend/index.html`: Customer storefront.
- `frontend/admin.html`: Admin dashboard.
- `data/seed_products.json`: Predefined product catalog.
- `wsgi.py`: Starts the Flask app.
- `requirements.txt`: Python package dependencies.

## Repository Contents

| Item | Included |
| --- | --- |
| Source code | Yes |
| Seed product data | Yes |
| Seed product images | Yes |
| Screenshots | Yes |
| Runtime SQLite database | No |
| Uploaded admin product images | No |

## Simple Deployment

Install production dependencies:

```bash
pip install -r requirements.txt
```

Run with Gunicorn on hosting platforms:

```bash
gunicorn wsgi:app
```

## Docker

Run these commands from the repository root.

1. Build the image:

```bash
docker build -t cloud-web-app:latest .
```

2. Start a container and publish port `80` on your machine to the app's port `8000`:

```bash
docker run -d --name cloud-web-app -p 80:8000 cloud-web-app:latest
```

3. Check the container logs:

```bash
docker logs cloud-web-app
```

4. Stop the container when finished:

```bash
docker stop cloud-web-app
```

5. Confirm the image is available locally:

```bash
docker images
```

6. Tag it for your Docker Hub repository:

```bash
docker tag cloud-web-app:latest mazharhussain804/cloud-web-app:latest
```

7. Sign in to Docker Hub, then push the image:

```bash
docker login
docker push mazharhussain804/cloud-web-app:latest
```

For production, set a strong `SECRET_KEY` and mount persistent writable storage at `/app/instance` for the SQLite database and `/app/static/uploads` for uploaded product images. The basic `docker run` command above does not preserve this data if the container is removed.

## GitHub Actions CI/CD to AWS EC2

The GitHub Actions workflow in `.github/workflows/ci-cd.yml` runs the unit tests and builds the Docker image for pull requests to `main`. On pushes to `main` or a manual run started on `main`, it also publishes an image tagged with the commit SHA and `latest` to Docker Hub, deploys that exact commit image to EC2, and checks `http://cloud-web-app.duckdns.org/api/health`. After deployment, the storefront is available at `http://cloud-web-app.duckdns.org/` and the admin panel at `http://cloud-web-app.duckdns.org/admin`. HTTPS is not configured by this setup.

### Connect to EC2 from your computer

Keep the replacement private key outside the repository, such as `~/.ssh/key-for-cloud-web-app.pem`. `.gitignore` and `.dockerignore` exclude PEM files as an additional safeguard. Make sure the key has owner-only permissions and run:

```bash
chmod 600 ~/.ssh/key-for-cloud-web-app.pem
./scripts/connect-ec2.sh
```

The script defaults to host `16.179.119.17`, SSH user `ubuntu`, and key path `~/.ssh/key-for-cloud-web-app.pem`. Set `EC2_USER` if the instance uses a different AMI login name, or `EC2_SSH_KEY_PATH` if the key is stored elsewhere. The script uses normal SSH host-key checking; confirm the host fingerprint on first connection. You can also pass a remote command, for example `./scripts/connect-ec2.sh 'docker --version'`. Never commit the private key or paste it into source files.

The public hostname points to the EC2 server and uses HTTP on port `80`. The EC2 security group must allow inbound TCP `80` for the storefront to be reachable there.

### Configure GitHub repository variables and secrets

In the repository, open **Settings → Secrets and variables → Actions** and add:

| Name | Type | Value |
| --- | --- | --- |
| `DOCKERHUB_USERNAME` | Variable | `mazharhussain804` |
| `EC2_HOST` | Variable | `16.179.119.17` |
| `EC2_USER` | Variable | `ubuntu` (change if the AMI uses another SSH user) |
| `EC2_KNOWN_HOSTS` | Variable | Verified SSH host-key line(s) for this EC2 host |
| `DOCKERHUB_TOKEN` | Secret | Docker Hub access token with permission to push to `cloud-web-app` |
| `EC2_SSH_PRIVATE_KEY` | Secret | The complete contents of `key-for-cloud-web-app.pem`; enter it directly in GitHub Settings, never commit it |
| `APP_SECRET_KEY` | Secret | A long, random Flask session-signing key |
| `ADMIN_DEFAULT_PASSWORD` | Secret | A strong initial admin password |
| `ADMIN_API_KEY` | Secret (optional) | Set only if you use the admin API-key authentication option |

Generate a Flask key locally with `python3 -c 'import secrets; print(secrets.token_hex(32))'`, then save its output directly as the `APP_SECRET_KEY` secret. `ADMIN_DEFAULT_PASSWORD` is applied only when the database is first initialized; changing the GitHub secret later does not change the password already stored in the persistent database.

To prepare `EC2_KNOWN_HOSTS`, obtain the SSH host key for the instance and verify its fingerprint through a trusted channel before saving the known-hosts line as a repository variable. The workflow requires strict host-key checking and will fail rather than trust an unknown host.

### EC2 prerequisites

- Use an Ubuntu EC2 instance. One-time Docker setup:

  ```bash
  sudo apt-get update
  sudo apt-get install -y docker.io
  sudo systemctl enable --now docker
  ```

  The workflow runs Docker through non-interactive `sudo`.
- Allow inbound TCP `80` for the application. Allow TCP `22` only from trusted source addresses. GitHub-hosted runner addresses change; do not expose SSH to `0.0.0.0/0`. Use an appropriately restricted runner egress range or a self-hosted runner with static egress.
- The workflow keeps the SQLite database and uploaded images in Docker volumes named `cloud-web-app-instance` and `cloud-web-app-uploads`, so container replacement does not discard them.
