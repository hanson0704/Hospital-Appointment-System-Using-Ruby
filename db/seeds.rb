# Admin
admin = User.create!(
  name: "Admin User",
  email: "admin@hospital.com",
  password: "password123",
  role: :admin
)

# Doctors
doctors_data = [
  { name: "Dr. Sarah Patel",     specialization: "Cardiology",    experience_years: 12 },
  { name: "Dr. Rajan Kumar",     specialization: "Neurology",     experience_years: 8  },
  { name: "Dr. Anita Sharma",    specialization: "Pediatrics",    experience_years: 6  },
  { name: "Dr. James Wilson",    specialization: "Orthopedics",   experience_years: 15 },
  { name: "Dr. Priya Menon",     specialization: "Dermatology",   experience_years: 10 },
]

doctors_data.each_with_index do |data, i|
  user = User.create!(
    name: data[:name],
    email: "doctor#{i+1}@hospital.com",
    password: "password123",
    role: :doctor
  )
  user.doctor_profile.update!(
    specialization:    data[:specialization],
    experience_years:  data[:experience_years],
    available_from:    "09:00",
    available_to:      "17:00",
    consultation_fee:  "₹500",
    available: true
  )
end

# Patients
3.times do |i|
  user = User.create!(
    name: "Patient #{i+1}",
    email: "patient#{i+1}@hospital.com",
    password: "password123",
    role: :patient
  )
  user.patient_profile.update!(
    date_of_birth: (20 + i * 5).years.ago,
    gender: "Male",
    blood_group: "O+"
  )
end

puts "✅ Seed data created!"
puts "   Admin: admin@hospital.com / password123"
puts "   Doctors: doctor1@hospital.com ... doctor5@hospital.com / password123"
puts "   Patients: patient1@hospital.com ... patient3@hospital.com / password123"
