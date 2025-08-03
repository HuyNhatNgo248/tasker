defmodule TaskerWeb.AuthenticationLive.Signup do
  use TaskerWeb, :live_view

  alias Tasker.Accounts
  alias Tasker.Accounts.User
  alias Tasker.Guardian
  import TaskerWeb.AuthenticationLive.Layout

  def mount(_params, _session, socket) do
    changeset = Accounts.change_user_registration(%User{})
    {:ok, assign(socket, changeset: changeset, error_message: nil)}
  end

  def handle_event("validate", %{"user" => user_params}, socket) do
    changeset =
      %User{}
      |> Accounts.change_user_registration(user_params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, changeset: changeset, error_message: nil)}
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

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply,
         assign(socket, changeset: changeset, error_message: "Please fix the errors below")}
    end
  end
end
