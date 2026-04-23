# Naru

A social platform built as a learning-driven portfolio project.
Starting with a modular monolith, with a roadmap toward microservices.

## Tech Stack

### Backend
- **Spring Boot** (Java)
- **Spring Security** with JWT authentication
- **Spring Data JPA** (Hibernate)
- **MariaDB** (3 logical databases: auth, post, social)
- **Redis** (cache, sessions, refresh tokens)
- **MinIO** (S3-compatible object storage)
- **Gradle** build system

### Frontend
- **Next.js 16** (App Router)
- **React 19**
- **TypeScript**
- **Tailwind CSS 4**

### Infrastructure
- **Docker Compose** for local development
- Monolithic deployment, designed for future MSA split

## Project Structure

```
Naru/
├── Documents/          Design docs (Korean)
│   ├── 요구사항정의서.html
│   ├── 서비스설계서.html
│   ├── 모놀리식설계서.html
│   ├── 디렉토리구조설계서.html
│   ├── DB설계서.html
│   ├── API명세서.html
│   └── 인프라구성도.html
│
└── monolithic/
    ├── backend/        Spring Boot application
    ├── frontend/       Next.js application
    ├── docker-compose.yml
    └── init-db.sql     Database initialization
```

## Backend Module Layout (Domain-Driven)

```
com.naru/
├── auth/               Authentication domain
│   ├── controller/
│   ├── service/
│   ├── repository/
│   ├── entity/
│   └── dto/
└── global/             Shared infrastructure
    ├── config/         (SecurityConfig, JpaConfig)
    ├── security/       (JwtTokenProvider, JwtAuthenticationFilter)
    ├── exception/      (GlobalExceptionHandler, BusinessException)
    └── dto/            (ApiResponse)
```

## Getting Started

### Prerequisites
- Docker and Docker Compose
- JDK 17+ (for local backend development)
- Node.js 20+ (for frontend development)

### Environment Setup

```bash
cd monolithic
cp .env.example .env
# Edit .env with your own passwords
```

### Run Infrastructure

```bash
cd monolithic
docker compose up -d
```

This starts:
- Backend on port **515** (mapped to container's 8080)
- MariaDB on port **516**
- Redis on port **517**
- MinIO on ports **518** (API) and **519** (Console)

### Run Frontend (local dev)

```bash
cd monolithic/frontend
npm install
npm run dev
```

Frontend runs on `http://localhost:3000`.

## API Endpoints (Current)

| Method | Path | Description | Auth |
|--------|------|-------------|------|
| POST | `/api/auth/signup` | Register new user | Public |
| POST | `/api/auth/login` | Login, receive JWT | Public |

## Roadmap

### Phase 1 — Modular Monolith (current)
- [x] Design documents (7 documents)
- [x] Infrastructure (Docker Compose)
- [x] Authentication (signup, login)
- [ ] Refresh token rotation (Redis)
- [ ] User profile module
- [ ] Post module (CRUD, image upload with MinIO)
- [ ] Social module (follow, feed)

### Phase 2 — Event-driven evolution
- [ ] Domain events with `ApplicationEventPublisher`
- [ ] Migrate critical events to Kafka/RabbitMQ

### Phase 3 — Microservices migration
- [ ] Extract Auth service first
- [ ] API Gateway
- [ ] Service mesh (optional)

## Architecture Philosophy

**Monolith First** (Martin Fowler):
A well-modularized monolith is easier to split later than an incorrectly-sliced microservice architecture. Each module is designed with clear boundaries:

- Separate logical databases per domain
- No direct cross-module entity references
- Communication via service interfaces or domain events
- Future-proof for MSA migration

## License

Personal learning project.
