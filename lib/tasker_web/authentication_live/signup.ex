defmodule TaskerWeb.AuthenticationLive.Signup do
  use TaskerWeb, :live_view

  alias Tasker.Accounts
  alias Tasker.Accounts.User
  alias Tasker.Guardian
  import TaskerWeb.AuthenticationLive.Layout

  def mount(_params, _session, socket) do
    form =
      %User{}
      |> Accounts.change_user_registration(%{})
      |> to_form()

    {:ok, assign(socket, form: form, error_message: nil)}
  end

  def handle_event("validate", %{"user" => user_params}, socket) do
    form =
      %User{}
      |> Accounts.change_user_registration(user_params)
      |> Map.put(:action, :validate)
      |> to_form()

    {:noreply, assign(socket, form: form, error_message: nil)}
  end

  def handle_event("save", %{"user" => user_params}, socket) do
    case Accounts.register_user(user_params) do
      {:ok, user} ->
        {:ok, _token, _claims} = Guardian.encode_and_sign(user)

        # Redirect to a protected page or dashboard, passing the token in session
        {:noreply,
         socket
         |> put_flash(:info, "Registration successful! Welcome.")
         |> push_navigate(to: ~p"/")}

      {:error, changeset} ->
        {:noreply,
         socket
         |> assign(:form, to_form(changeset))
         |> assign(:error_message, "Please fix the errors below")}
    end
  end
end
