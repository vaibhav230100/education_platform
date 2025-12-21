# Clear existing data
Enrollment.destroy_all
Batch.destroy_all
Course.destroy_all
User.where.not(role: :admin).destroy_all
School.destroy_all

# Create admin user
admin = User.create!(
  email: 'admin@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :admin
)

puts "Created admin user: #{admin.email}"

# Create school
school = School.create!(
  name: 'Rails Academy',
  email: 'contact@railsacademy.com',
  phone: '+1-555-0123',
  address: '123 Education Street, Learning City, LC 12345'
)

puts "Created school: #{school.name}"

# Create school admin
school_admin = User.create!(
  email: 'admin@railsacademy.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :school_admin,
  school: school
)

puts "Created school admin: #{school_admin.email}"

# Create courses
course1 = Course.create!(
  name: 'Ruby on Rails Fundamentals',
  description: 'Learn the fundamentals of Ruby on Rails web development',
  school: school
)

course2 = Course.create!(
  name: 'Advanced Rails Patterns',
  description: 'Deep dive into advanced patterns and best practices',
  school: school
)

puts "Created courses: #{course1.name}, #{course2.name}"

# Create batches
batch1 = Batch.create!(
  name: 'Fall 2024',
  start_date: Date.new(2024, 9, 1),
  end_date: Date.new(2024, 12, 15),
  course: course1
)

batch2 = Batch.create!(
  name: 'Spring 2025',
  start_date: Date.new(2025, 1, 15),
  end_date: Date.new(2025, 5, 30),
  course: course1
)

batch3 = Batch.create!(
  name: 'Summer 2025',
  start_date: Date.new(2025, 6, 1),
  end_date: Date.new(2025, 8, 31),
  course: course2
)

puts "Created batches: #{batch1.name}, #{batch2.name}, #{batch3.name}"

# Create students
student1 = User.create!(
  email: 'student1@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :student
)

student2 = User.create!(
  email: 'student2@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :student
)

student3 = User.create!(
  email: 'student3@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :student
)

puts "Created students: #{student1.email}, #{student2.email}, #{student3.email}"

# Create enrollments
Enrollment.create!(
  batch: batch1,
  student: student1,
  status: :approved
)

Enrollment.create!(
  batch: batch1,
  student: student2,
  status: :approved
)

Enrollment.create!(
  batch: batch2,
  student: student3,
  status: :pending
)

puts "Created enrollments"
puts "\nSeeding complete!"
puts "\nYou can login with:"
puts "  Admin: admin@example.com / password123"
puts "  School Admin: admin@railsacademy.com / password123"
puts "  Student: student1@example.com / password123"
