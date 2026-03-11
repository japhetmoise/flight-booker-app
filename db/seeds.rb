Booking.delete_all
User.delete_all
Flight.delete_all
Airplane.delete_all
Airport.delete_all
Company.delete_all
Customer.delete_all

airports = [
	{ name: "Kigali International Airport", country: "Rwanda" },
	{ name: "Jomo Kenyatta International Airport", country: "Kenya" },
	{ name: "Bole International Airport", country: "Ethiopia" },
	{ name: "Heathrow Airport", country: "United Kingdom" },
	{ name: "John F. Kennedy International Airport", country: "United States" }
].map do |attrs|
	Airport.create!(attrs)
end

companies = ["RwandAir", "Kenya Airways", "Ethiopian Airlines", "SkyConnect"].map do |name|
	Company.create!(name: name)
end

airplanes = [
	{ seats_number: 120, model: "Boeing 737", company: companies[0] },
	{ seats_number: 180, model: "Airbus A320", company: companies[1] },
	{ seats_number: 250, model: "Boeing 787 Dreamliner", company: companies[2] },
	{ seats_number: 150, model: "Embraer E195", company: companies[3] }
].map do |attrs|
	Airplane.create!(attrs)
end

customers = [
	{ first_name: "Alice", last_name: "Niyonsaba", email: "alice@example.com", identification_number: "ID1001", phone: "+250700000001" },
	{ first_name: "Daniel", last_name: "Mwangi", email: "daniel@example.com", identification_number: "ID1002", phone: "+254700000002" },
	{ first_name: "Sophia", last_name: "Smith", email: "sophia@example.com", identification_number: "ID1003", phone: "+12020000003" }
].map do |attrs|
	Customer.create!(attrs)
end

customers.each_with_index do |customer, index|
	User.create!(
		email: customer.email,
		password: "customer123#{index + 1}",
		user_type: "customer",
		customer: customer
	)
end

base_time = Time.current.change(min: 0)

flight_rows = [
	[0, 1, 1, 2, 0],
	[1, 0, 2, 3, 1],
	[0, 2, 4, 7, 2],
	[2, 3, 8, 14, 0],
	[3, 4, 18, 27, 1],
	[4, 0, 30, 39, 2]
]

flight_rows.each do |from_idx, to_idx, dep_offset, arr_offset, airplane_idx|
	departure = base_time + dep_offset.hours
	arrival = base_time + arr_offset.hours

	Flight.create!(
		airport_from: airports[from_idx],
		airport_to: airports[to_idx],
		departure_time: departure,
		arrival_time: arrival,
		customer: customers.sample,
		airplane: airplanes[airplane_idx]
	)
end

admin_user = User.find_or_initialize_by(email: "admin@flightbooker.local")
admin_user.password = "admin1234"
admin_user.user_type = "admin"
admin_user.customer = nil
admin_user.save!

Booking.create!(
	customer: customers.first,
	flight: Flight.first,
	total_amount: 260,
	status: "paid",
	payment_method: "paypal_express",
	payment_reference: "SIM-SEED-1001"
)

puts "Seeded #{Airport.count} airports, #{Airplane.count} airplanes, #{Customer.count} customers, #{Flight.count} flights."
