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


# Authorization Explained

- **Schools (all)**: Admin can do everything (CRUD). SchoolAdmin and Student cannot access.  
- **Own School**: Admin has full access. SchoolAdmin can update their school. Student cannot access.  
- **Courses (all schools)**: Only Admin has full access. SchoolAdmin and Student cannot access.  
- **Own School Courses**: Admin full access. SchoolAdmin can create, read, update, delete courses for their school. Student cannot access.  
- **Batches (all schools)**: Only Admin has full access. SchoolAdmin and Student cannot access.  
- **Own School Batches**: Admin full access. SchoolAdmin can manage batches for their school. Student can only view batches they are enrolled in.  
- **Enrollments (all schools)**: Only Admin has full access. SchoolAdmin and Student cannot access.  
- **Own School Enrollments**: Admin full access. SchoolAdmin can approve or deny enrollment requests. Student cannot access.  
- **Own Enrollments**: Admin full access. SchoolAdmin cannot access. Student can request new enrollments and view their own approved enrollments.  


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