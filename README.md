# Education Management Platform

	A Ruby on Rails app to manage schools, courses, batches, students,
	and enrollments with role-based access.

## Architecture
	- Rails MVC structure
	- Models: User, School, Course, Batch, Enrollment
	- UI uses session-based authentication
	- API uses JWT-based authentication
	- Controllers separated by roles

## Roles
	Admin
		- Full system access
		- Manages schools and school admins

	SchoolAdmin
		- Belongs to one school
		- Manages courses and batches
		- Approves or denies enrollments
		- Can directly add students to batches

	Student
		- Requests batch enrollment
		- Views approved batches and classmates

## Enrollment Flow
	1. Student requests enrollment (pending)
	2. SchoolAdmin reviews request
	3. Enrollment approved or denied
	4. Approved students can view batch details

## Database
	- Users have roles: admin, school_admin, student
	- Enrollments have status: pending, approved, denied
	- Duplicate enrollments are restricted
	- Indexed foreign keys for performance

## Authentication
	UI
		- Rails session-based login

	API
		- JWT token authentication
		- Token expires in 24 hours

## API
	- All endpoints under /api/v1
	- Separate APIs for Admin, SchoolAdmin, Student
	- Uses standard HTTP status codes
  - Add Postman api collection

## Testing
	- Model specs for validations
	- Request specs for auth and permissions
	- System specs for full user flows

## Assumptions
	- One school per SchoolAdmin
	- Enrollment needs approval
	- Simple authorization logic
	- Minimal UI styling

## Future Improvements
	- Password reset
	- Email notifications
	- Pagination and search
