require "test_helper"

class UserLoginTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "valid credentials sign in and track" do
    user = User.create!(email: "tech@example.com", password: "Sup3rSecret!x", role: :tech)

    post user_session_path, params: { user: { email: user.email, password: "Sup3rSecret!x" } }

    assert_response :redirect
    assert_equal 1, user.reload.sign_in_count, "trackable should record the sign-in"
  end

  test "invalid credentials are rejected" do
    user = User.create!(email: "tech2@example.com", password: "Sup3rSecret!x", role: :tech)

    post user_session_path, params: { user: { email: user.email, password: "wrong-password" } }

    follow_redirect if response.redirect?
    assert_equal 0, user.reload.sign_in_count, "no sign-in should be recorded"
    assert_match(/Invalid Email or password/i, flash[:alert].to_s)
  end

  test "role enum works" do
    assert User.create!(email: "r@example.com", password: "Sup3rSecret!x").tech?
    assert User.create!(email: "a@example.com", password: "Sup3rSecret!x", role: :admin).admin?
  end
end
