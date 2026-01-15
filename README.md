# EtnAir

A modern accommodation booking platform inspired by Airbnb, built with cutting-edge technologies.

## Description

EtnAir is a full-stack web application that allows users to search, book, and manage property rentals. The platform features property listings, user authentication, booking management, real-time notifications, and payment processing.

**Key Features:**
- Secure user authentication (JWT-based)
- Property listing and search functionality
- Booking management system
- User roles (Guest, Host, Admin)
- Search properties by filters
- Update user profile
- Responsive frontend

## Technology Stack

### Frontend
- **Framework:** Next.js 14
- **Language:** TypeScript
- **Styling:** Tailwind CSS
- **State Management:** React Query (@tanstack/react-query)
- **HTTP Client:** Axios
- **UI Icons:** Lucide React
- **Payments:** Stripe React

### Backend
- **Runtime:** Node.js
- **Framework:** Express.js
- **Language:** TypeScript
- **ORM:** Prisma
- **Database:** PostgreSQL
- **Authentication:** JWT (jsonwebtoken) + bcrypt
- **File Upload:** Multer
- **Email:** Nodemailer
- **API Documentation:** Swagger

### DevOps & Infrastructure
- **Containerization:** Docker & Docker Compose
- **Orchestration:** Kubernetes (K8s)
- **Database Admin:** pgAdmin
- **Container Management:** Portainer

## Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (v20.x or higher)
- **npm** or **yarn**
- **Docker** and **Docker Compose**
- **Git**

## Getting Started

### Option 1: Using Docker Compose (Recommended)

1. **Clone the repository**
```bash
git clone https://rendu-git.etna-alternance.net/module-10092/activity-54705/group-1068668.git
cd group-1068668
```

2. **Configure environment variables**
```bash
# Copy the example env file
cp api/.env.example api/.env
# Edit the .env file with your configuration
```

3. **Start all services with Docker Compose**
```bash
# Start backend services (Database + API)
docker-compose up -d

# Start all services including Frontend
docker-compose --profile full up -d
```

4. **Run database migrations and seed**
```bash
docker exec -it etnair_api npm run prisma:migrate
docker exec -it etnair_api npm run prisma:seed
```

5. **Access the application**
- **Frontend:** http://localhost:3001
- **API:** http://localhost:3000
- **API Documentation:** http://localhost:3000/api-docs
- **pgAdmin:** http://localhost:5050 (admin@etnair.com / admin)

### Option 2: Local Development

#### Backend (API)

1. **Navigate to the API directory**
```bash
cd api
```

2. **Install dependencies**
```bash
npm install
```

3. **Set up environment variables**
```bash
cp .env.example .env
# Edit .env with your database credentials
```

4. **Start PostgreSQL** (using Docker or local installation)
```bash
docker run -d \
  --name etnair_postgres \
  -e POSTGRES_USER=etnair_user \
  -e POSTGRES_PASSWORD=etnair_pass \
  -e POSTGRES_DB=etnair_db \
  -p 5432:5432 \
  postgres:16
```

5. **Run migrations and seed**
```bash
npm run prisma:migrate
npm run prisma:seed
```

6. **Start the API**
```bash
npm start          # Production mode
npm run dev        # Development mode with hot-reload
```

The API will be available at http://localhost:4000

#### Frontend

1. **Navigate to the frontend directory**
```bash
cd front
```

2. **Install dependencies**
```bash
npm install
```

3. **Configure environment variables**
```bash
# Create .env.local file
echo "NEXT_PUBLIC_API_URL=http://localhost:4000" > .env.local
```

4. **Start the development server**
```bash
npm run dev
```

The frontend will be available at http://localhost:3001

## Available Scripts

### API (Backend)
```bash
npm start              # Start the server
npm run dev            # Start with hot-reload
npm test               # Run tests
npm run test:coverage  # Run tests with coverage
npm run prisma:studio  # Open Prisma Studio (DB GUI)
npm run lint           # Lint code
npm run format         # Format code with Prettier
```

### Frontend
```bash
npm run dev            # Start development server
npm run build          # Build for production
npm start              # Start production server
npm run lint           # Lint code
npm test               # Run unit tests
npm run test:e2e       # Run end-to-end tests
```

## Project Structure

```
group-1068668/
├── api/                    # Backend API
│   ├── controllers/        # Route controllers
│   ├── middlewares/        # Express middlewares
│   ├── routes/            # API routes
│   ├── prisma/            # Database schema & migrations
│   ├── types/             # TypeScript type definitions
│   └── utils/             # Utility functions
├── front/                 # Frontend application
│   └── src/
│       ├── app/           # Next.js app directory
│       ├── components/    # React components
│       ├── lib/           # Utility libraries
│       └── types/         # TypeScript types
├── k8s/                   # Kubernetes configuration
├── docker-compose.yml     # Docker Compose configuration
└── README.md
```

## API Endpoints

Base URL: `http://localhost:4000` (local) or `http://localhost:3000` (Docker)

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/refresh` - Refresh access token
- `POST /api/auth/logout` - User logout

### Properties
- `GET /api/properties` - List all properties
- `GET /api/properties/:id` - Get property details
- `POST /api/properties` - Create property (Host only)
- `PUT /api/properties/:id` - Update property (Host only)
- `DELETE /api/properties/:id` - Delete property (Host only)

### Bookings
- `GET /api/bookings` - List user bookings
- `POST /api/bookings` - Create a booking
- `PUT /api/bookings/:id` - Update booking
- `DELETE /api/bookings/:id` - Cancel booking

### Users
- `GET /api/users/profile` - Get current user profile
- `PUT /api/users/profile` - Update user profile

For complete API documentation, visit http://localhost:4000/api-docs (Swagger UI)

## Testing

### Backend Tests
```bash
cd api
npm test                    # Run all tests
npm run test:watch          # Watch mode
npm run test:coverage       # With coverage report
```

### Frontend Tests
```bash
cd front
npm test                    # Unit tests
npm run test:e2e            # E2E tests with Cypress
```

## Deployment

### Using Kubernetes
```bash
cd k8s
kubectl apply -f postgresql-deployment.yaml
kubectl apply -f postgresql-service.yaml
kubectl apply -f api-deployment.yaml
kubectl apply -f api-service.yaml
```

See [k8s/README.md](k8s/README.md) for detailed Kubernetes deployment instructions.

## Additional Documentation

- [GUIDE_BDD_PARTAGEE.md](GUIDE_BDD_PARTAGEE.md) - Shared database guide
- [QUICK_START_K8S.md](QUICK_START_K8S.md) - Kubernetes quick start
- [TUTORIEL_CONNEXION_LOGIN.md](TUTORIEL_CONNEXION_LOGIN.md) - Authentication tutorial
- [RAPPORT_FRONTEND.md](RAPPORT_FRONTEND.md) - Frontend report

## Authors

- **Mathyss LAGREE**
- **Tiago GAMEIRO**
- **Amaury BOOMS**
- **Clément MARTIN-FASQUEL**

## License

This project is licensed under the MIT License.

```
MIT License

Copyright (c) 2026 EtnAir Team

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page.

## Important Notes

- Make sure to change default passwords and secrets in production
- Never commit `.env` files to version control
- For production deployment, use proper SSL/TLS certificates
- Configure CORS settings appropriately for production

---

**Made with care by the EtnAir Team at ETNA**
d
