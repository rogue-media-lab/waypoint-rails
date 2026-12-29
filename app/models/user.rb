class User < ApplicationRecord
  # Lean email/password set — no registerable (admin-created accounts) and
  # no recoverable (no email delivery yet). Add later with a migration.
  devise :database_authenticatable, :rememberable,
         :trackable, :validatable

  enum :role, { tech: "tech", admin: "admin" }, default: :tech
end
