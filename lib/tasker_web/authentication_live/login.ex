defmodule TaskerWeb.AuthenticationLive.Login do
  use TaskerWeb, :live_view

  alias Tasker.Accounts
  alias Tasker.Guardian
  import TaskerWeb.AuthenticationLive.Layout

  on_mount TaskerWeb.AuthenticationLive.SetupSession

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket, %{
       email: "",
       password: "",
       error_message: nil,
       form: to_form(%{"email" => "", "password" => ""})
     })}
  end

  def handle_event("validate", %{"user" => %{"email" => email, "password" => password}}, socket) do
    # Update form fields on input change (optional)
    {:noreply, assign(socket, email: email, password: password, error_message: nil)}
  end

  def handle_event("login", %{"user" => %{"email" => email, "password" => password}}, socket) do
    case Accounts.authenticate_user(email, password) do
      {:ok, user} ->
        {:ok, token, _claims} = Guardian.encode_and_sign(user)

        {:noreply,
         socket
         |> clear_flash()
         |> assign(:current_user, user)
         |> assign(:error_message, nil)
         |> assign(:user_token, token)
         |> redirect(to: ~p"/")}

      {:error, _reason} ->
        {:noreply, assign(socket, error_message: "Invalid email or password")}
    end
  end
end
