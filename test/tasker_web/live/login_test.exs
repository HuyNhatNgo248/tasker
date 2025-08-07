defmodule TaskerWeb.AuthenticationLive.LoginTest do
  use TaskerWeb.ConnCase, async: true
  import Phoenix.LiveViewTest

  alias Tasker.Accounts

  setup do
    # Create a user for login tests
    {:ok, user} =
      Accounts.register_user(%{
        email: "test@example.com",
        password: "password123",
        password_confirmation: "password123"
      })

    %{user: user}
  end

  test "renders login form", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/authentication/login")
    assert html =~ "Sign in to continue to your tasks"
    assert html =~ "Email"
    assert html =~ "Password"
  end

  test "shows validation error on invalid input", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/authentication/login")

    view
    |> form("#login_form", login: %{email: "", password: ""})
    |> render_change()

    assert render(view) =~ "This field is required"
  end

  test "shows error on invalid credentials", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/authentication/login")

    view
    |> form("#login_form", login: %{email: "wrong@example.com", password: "wrongpass"})
    |> render_submit()

    assert render(view) =~ "Invalid email or password"
  end

  test "successful login pushes set_auth_cookie event", %{conn: conn, user: user} do
    {:ok, view, _html} = live(conn, ~p"/authentication/login")

    result =
      view
      |> form("#login_form", login: %{email: user.email, password: user.password})
      |> render_submit()

    assert_push_event(view, "set_auth_cookie", %{token: _token, max_age: _max_age})
    assert {:error, {:redirect, %{to: "/"}}} = result
  end
end
