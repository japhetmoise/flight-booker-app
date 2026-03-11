# Flight Booker App

## Setup

1. Install dependencies:
    bundle install
2. Create and migrate the database:
    bundle exec rails db:create db:migrate
3. Seed sample data:
    bundle exec rails db:seed
4. Start server:
    bundle exec rails server

## Customer Interface

Customer features implemented:

- Search flights by route and date
- Book a selected flight
- Billing page with PayPal Express checkout flow (with simulation fallback)
- Payment success/cancel callbacks
- My Bookings page with persisted booking records
- Signup and login/logout

Main routes:

- / (flight search)
- /signup
- /login
- /bookings
- /billing

## Admin Interface

- Manage flights: create, edit, delete
- Route: /admin/flights
- Access restricted to admin user type

## Demo Accounts (from seeds)

- Admin:
  - Email: admin@flightbooker.local
  - Password: admin1234

- Customers:
  - alice@example.com / customer1231
  - daniel@example.com / customer1232
  - sophia@example.com / customer1233

## PayPal Express Configuration

Set these environment variables to enable real PayPal Express checkout.
If not provided, checkout will fall back to a simulation callback.

- PAYPAL_USERNAME
- PAYPAL_PASSWORD
- PAYPAL_SIGNATURE

## REST API (v1)

Complete CRUD API endpoints available at `/api/v1/` for all resources. All endpoints return JSON.

### Resources

#### Airports
- `GET /api/v1/airports` — List all airports
- `POST /api/v1/airports` — Create airport
- `GET /api/v1/airports/:id` — Get airport
- `PATCH /api/v1/airports/:id` — Update airport
- `PUT /api/v1/airports/:id` — Update airport
- `DELETE /api/v1/airports/:id` — Delete airport

Airport body:
```json
{
  "airport": {
    "name": "Kigali International",
    "country": "Rwanda"
  }
}
```

#### Companies
- `GET /api/v1/companies` — List all companies
- `POST /api/v1/companies` — Create company
- `GET /api/v1/companies/:id` — Get company
- `PATCH /api/v1/companies/:id` — Update company
- `DELETE /api/v1/companies/:id` — Delete company

Company body:
```json
{
  "company": {
    "name": "RwandAir"
  }
}
```

#### Airplanes
- `GET /api/v1/airplanes` — List all airplanes
- `POST /api/v1/airplanes` — Create airplane
- `GET /api/v1/airplanes/:id` — Get airplane
- `PATCH /api/v1/airplanes/:id` — Update airplane
- `DELETE /api/v1/airplanes/:id` — Delete airplane

Airplane body:
```json
{
  "airplane": {
    "model": "Boeing 737",
    "seats_number": 180,
    "company_id": 1
  }
}
```

#### Customers
- `GET /api/v1/customers` — List all customers
- `POST /api/v1/customers` — Create customer
- `GET /api/v1/customers/:id` — Get customer
- `PATCH /api/v1/customers/:id` — Update customer
- `DELETE /api/v1/customers/:id` — Delete customer

Customer body:
```json
{
  "customer": {
    "first_name": "Alice",
    "last_name": "Smith",
    "email": "alice@example.com",
    "identification_number": "ID12345",
    "phone": "+250788000000"
  }
}
```

#### Users
- `GET /api/v1/users` — List all users
- `POST /api/v1/users` — Create user
- `GET /api/v1/users/:id` — Get user
- `PATCH /api/v1/users/:id` — Update user
- `DELETE /api/v1/users/:id` — Delete user

User body:
```json
{
  "user": {
    "email": "admin@example.com",
    "password": "securepassword",
    "user_type": "admin",
    "customer_id": null
  }
}
```

User types: `"customer"` or `"admin"`

#### Flights
- `GET /api/v1/flights` — List all flights
- `POST /api/v1/flights` — Create flight
- `GET /api/v1/flights/:id` — Get flight
- `PATCH /api/v1/flights/:id` — Update flight
- `DELETE /api/v1/flights/:id` — Delete flight

Flight body:
```json
{
  "flight": {
    "airport_from_id": 1,
    "airport_to_id": 2,
    "departure_time": "2026-03-15T10:00:00",
    "arrival_time": "2026-03-15T12:30:00",
    "airplane_id": 1,
    "customer_id": 1
  }
}
```

#### Bookings
- `GET /api/v1/bookings` — List all bookings
- `POST /api/v1/bookings` — Create booking
- `GET /api/v1/bookings/:id` — Get booking
- `PATCH /api/v1/bookings/:id` — Update booking
- `DELETE /api/v1/bookings/:id` — Delete booking

Booking body:
```json
{
  "booking": {
    "customer_id": 1,
    "flight_id": 1,
    "total_amount": 4200,
    "status": "pending",
    "payment_method": "paypal_express",
    "payment_reference": null
  }
}
```

Booking statuses: `"pending"`, `"processing"`, `"paid"`, `"cancelled"`, `"failed"`

### Response Format

Success response (200 OK):
```json
{
  "data": {
    "id": 1,
    "name": "Kigali International",
    "country": "Rwanda"
  }
}
```

List response (200 OK):
```json
{
  "data": [
    { "id": 1, "name": "Kigali International", "country": "Rwanda" },
    { "id": 2, "name": "Nairobi Jomo Kenyatta", "country": "Kenya" }
  ],
  "count": 2
}
```

Error response (422 Unprocessable Entity):
```json
{
  "error": "Validation failed",
  "details": {
    "name": ["can't be blank"]
  }
}
```

### Example Queries

List all flights:
```bash
curl http://localhost:3000/api/v1/flights
```

Create an airport:
```bash
curl -X POST http://localhost:3000/api/v1/airports \
  -H "Content-Type: application/json" \
  -d '{"airport":{"name":"Heathrow","country":"UK"}}'
```

Update a booking:
```bash
curl -X PATCH http://localhost:3000/api/v1/bookings/1 \
  -H "Content-Type: application/json" \
  -d '{"booking":{"status":"paid","payment_reference":"PP-123456"}}'
```

Delete a company:
```bash
curl -X DELETE http://localhost:3000/api/v1/companies/1
```

## Default user credentials
_______________________
Admin
    email: admin@flightbooker.local
    password: admin1234
Customer