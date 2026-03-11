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
Default user credentials
_______________________
Admin
    email: admin@flightbooker.local
    password: admin1234
Customer