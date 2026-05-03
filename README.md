# 🏥 Hospital Appointment Management System

A full-stack web application built with **Ruby on Rails** for managing hospital appointments between patients, doctors, and administrators. Features role-based access control, appointment scheduling, email notifications, and a clean responsive UI.

---

## 📸 Features

- 🔐 **Authentication** — Secure sign-up/login via Devise
- 👥 **Role-Based Access** — Admin, Doctor, and Patient roles
- 📅 **Appointment Booking** — Patients can book, view, and cancel appointments
- ✅ **Appointment Management** — Doctors can confirm and complete appointments
- 🛡️ **Double-Booking Prevention** — Validates no overlapping slots
- 🎟️ **Unique Booking Tokens** — Auto-generated reference token per appointment
- 📧 **Email Notifications** — Confirmation and cancellation emails
- 📋 **Admin Dashboard** — Full control over users, doctors, patients, appointments
- 📱 **Responsive UI** — Tailwind CSS styling

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Ruby on Rails 8.1 |
| Language | Ruby 4.0 |
| Database | PostgreSQL |
| Authentication | Devise |
| Authorization | CanCanCan |
| Styling | Tailwind CSS (CDN) |
| Pagination | Kaminari |
| Email | ActionMailer + Letter Opener (dev) |
| Server | Puma |

---

## 📁 Project Structure

```
hospital_app/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   ├── appointments_controller.rb
│   │   ├── dashboard_controller.rb
│   │   ├── doctors_controller.rb
│   │   ├── patients_controller.rb
│   │   └── users/
│   │       ├── registrations_controller.rb
│   │       └── sessions_controller.rb
│   ├── models/
│   │   ├── ability.rb
│   │   ├── appointment.rb
│   │   ├── doctor.rb
│   │   ├── patient.rb
│   │   └── user.rb
│   ├── mailers/
│   │   ├── application_mailer.rb
│   │   └── appointment_mailer.rb
│   └── views/
│       ├── appointments/
│       ├── dashboard/
│       ├── devise/
│       ├── doctors/
│       ├── layouts/
│       └── appointment_mailer/
├── config/
│   └── routes.rb
├── db/
│   ├── migrate/
│   └── seeds.rb
└── README.md
```

---

## ⚙️ Setup & Installation

### Prerequisites

Make sure you have the following installed:

- Ruby `>= 3.2`
- Rails `>= 7.1`
- PostgreSQL
- Bundler (`gem install bundler`)
- Node.js (for asset pipeline)

---

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/hospital_app.git
cd hospital_app
```

### 2. Install Dependencies

```bash
bundle install
```

### 3. Configure the Database

Copy and edit the database config:

```bash
cp config/database.yml.example config/database.yml
```

Update `config/database.yml` with your PostgreSQL credentials:

```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: 5
  username: your_postgres_username
  password: your_postgres_password
  host: localhost
```

### 4. Create & Migrate the Database

```bash
rails db:create
rails db:migrate
```

### 5. Seed Sample Data

```bash
rails db:seed
```

This creates:

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@hospital.com | password123 |
| Doctor 1 | doctor1@hospital.com | password123 |
| Doctor 2 | doctor2@hospital.com | password123 |
| Patient 1 | patient1@hospital.com | password123 |
| Patient 2 | patient2@hospital.com | password123 |

### 6. Start the Server

```bash
rails server
```

Visit **http://localhost:3000**

---

## 👤 User Roles & Permissions

### 🧑‍💼 Admin
- Full access to all records
- Manage users, doctors, patients, appointments
- View system-wide dashboard with stats

### 👨‍⚕️ Doctor
- View own appointment schedule
- Confirm, complete appointments
- View patient details

### 🧑‍🤝‍🧑 Patient
- Book appointments with available doctors
- View upcoming and past appointments
- Cancel pending appointments

---

## 🗺️ Key Routes

```
GET    /                          → Dashboard (role-based)
GET    /doctors                   → Browse all doctors
GET    /doctors/:id               → Doctor profile

GET    /appointments              → List appointments
GET    /appointments/new          → Book appointment
GET    /appointments/:id          → View appointment
PATCH  /appointments/:id/confirm  → Doctor confirms
PATCH  /appointments/:id/cancel   → Cancel appointment
PATCH  /appointments/:id/complete → Mark as complete
```

---

## 📧 Email Setup (Development)

Emails are previewed in the browser using `letter_opener`. No SMTP setup needed for development.

Add this to `config/environments/development.rb`:

```ruby
config.action_mailer.delivery_method = :letter_opener
config.action_mailer.perform_deliveries = true
config.action_mailer.default_url_options = { host: "localhost", port: 3000 }
```

---

## 🌱 Database Schema Overview

```
users
  ├── name, email, phone, role (patient/doctor/admin)

doctors
  ├── belongs_to :user
  ├── specialization, qualification, experience_years
  ├── available, available_from, available_to, consultation_fee

patients
  ├── belongs_to :user
  ├── date_of_birth, gender, blood_group
  ├── medical_history, allergies, emergency_contact

appointments
  ├── belongs_to :doctor
  ├── belongs_to :patient
  ├── appointment_date, status, reason, notes, token
```

---

## 🚀 Deploying to Production

For production deployment (e.g. Render, Heroku, Railway):

1. Set environment variables:
```bash
DATABASE_URL=your_production_db_url
RAILS_MASTER_KEY=your_master_key   # from config/master.key
```

2. Run:
```bash
rails db:migrate RAILS_ENV=production
rails assets:precompile RAILS_ENV=production
```

---

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch: `git checkout -b feature/my-feature`
3. Commit your changes: `git commit -m 'Add my feature'`
4. Push to the branch: `git push origin feature/my-feature`
5. Open a Pull Request

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👨‍💻 Author

Built with ❤️ using Ruby on Rails.
