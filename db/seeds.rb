# Seeds the first admin account. Accounts are admin-created (no public
# registration); this runs only when the users table is empty.
if User.count.zero?
  email    = ENV.fetch("WAYPOINT_ADMIN_EMAIL", "mason@roguemedialab.com")
  password = ENV.fetch("WAYPOINT_ADMIN_PASSWORD") { SecureRandom.hex(12) }

  User.create!(email: email, password: password,
               password_confirmation: password, role: :admin)

  puts "Seeded admin: #{email}"
  puts "Password: #{password}"
  puts "(Set WAYPOINT_ADMIN_PASSWORD to control it; note it now — no reset flow yet.)"
end
