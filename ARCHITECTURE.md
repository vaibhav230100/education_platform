# Architecture Overview

This is a Rails-based education management platform.  
UI and API are separated, but both use the same core models.  
Roles are Admin, SchoolAdmin, and Student with clear access rules.

education_platform/
├── app/
│ ├── controllers/
│ │ ├── api/
│ │ │ └── v1/
│ │ │ ├── auth_controller.rb
│ │ │ ├── admin/
│ │ │ ├── school_admin/
│ │ │ └── students/
│ │ ├── admin/
│ │ ├── school_admin/
│ │ ├── students/
│ │ ├── concerns/
│ │ │ ├── authenticatable.rb
│ │ │ └── api_authenticatable.rb
│ │ ├── application_controller.rb
│ │ ├── dashboards_controller.rb
│ │ └── sessions_controller.rb
│ ├── models/
│ │ ├── user.rb
│ │ ├── school.rb
│ │ ├── course.rb
│ │ ├── batch.rb
│ │ └── enrollment.rb
│ └── views/
├── config/
│ └── routes.rb
└── db/
├── migrate/
└── seeds.rb



## Authentication

### UI (Session-Based)
- Users log in through the UI (`/login`)
- `SessionsController` handles authentication
- User ID stored in session cookie
- `Authenticatable` provides `current_user` helper
- Access controlled via role-based before-actions

### API (JWT-Based)
- Users log in via `/api/v1/auth/login`
- Server returns JWT token valid for 24h
- Token sent in `Authorization: Bearer <token>` header
- `ApiAuthenticatable` decodes token and sets `current_api_user`
- Role-based access enforced in controllers

## Authorization Matrix

| Resource | Admin | SchoolAdmin | Student |
|----------|-------|-------------|---------|
| Schools (all) | ✅ CRUD | ❌ | ❌ |
| Own School | ✅ | ✅ Update | ❌ |
| Courses (all) | ✅ | ❌ | ❌ |
| Own School Courses | ✅ | ✅ CRUD | ❌ |
| Batches (all) | ✅ | ❌ | ❌ |
| Own School Batches | ✅ | ✅ CRUD | View enrolled only |
| Enrollments (all) | ✅ | ❌ | ❌ |
| Own School Enrollments | ✅ | ✅ Approve/Deny | ❌ |
| Own Enrollments | ✅ | ❌ | ✅ Request/View |

## Enrollment Flow


Student SchoolAdmin Database
| | |
|-- POST /students/batches ->| |
| |-- Create Enrollment ----|
| | (status: pending) |
| | |
| |<-- Enrollment created --|
| | |
| |-- GET /dashboard -------|
| | |
| |<-- See pending request -|
| | |
| |-- PATCH /enrollment ----|
| | (approve/deny) |
| | |
| |<-- Status updated ------|
| | |
|<-- Enrollment status ------| |


- SchoolAdmins can also directly add students to a batch (auto-approved).

##Key Design Decisions

  One school per SchoolAdmin for simpler scoping

  Batches nested under courses for clear hierarchy

  Enrollment status as enum: pending → approved/denied

  Separate UI/API controllers for clarity and different auth

  SchoolAdmin queries always scoped to school_id

  Direct student addition to batch allowed for convenience

  Eager loading applied to avoid N+1 queries