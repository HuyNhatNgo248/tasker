defmodule TaskerWeb.AuthenticationLive.Login do
  use TaskerWeb, :live_view

  alias Tasker.Accounts
  alias Tasker.Guardian
  alias Tasker.Accounts.Login
  import TaskerWeb.AuthenticationLive.Layout

  on_mount TaskerWeb.AuthenticationLive.SetupSession

  def mount(_params, _session, socket) do
    form =
      %Login{}
      |> Login.changeset(%{})
      |> to_form()

    {:ok, assign(socket, form: form, error_message: nil)}
  end

  def handle_event("validate", %{"login" => params}, socket) do
    form =
      %Login{}
      |> Login.changeset(params)
      |> Map.put(:action, :validate)
      |> to_form()

    {:noreply, assign(socket, form: form)}
  end

  def handle_event("login", %{"login" => params}, socket) do
    changeset = Login.changeset(%Login{}, params)

    # Log authentication result
    IO.inspect(Accounts.authenticate_user(params["email"], params["password"]),
      label: "🔥 Auth Result"
    )

    if changeset.valid? do
      case Accounts.authenticate_user(params["email"], params["password"]) do
        {:ok, user} ->
          {:ok, token, _claims} = Guardian.encode_and_sign(user)

          {:noreply,
           socket
           |> clear_flash()
           |> assign(:current_user, user)
           |> assign(:error_message, nil)
           |> push_event("set_auth_cookie", %{
             token: token,
             # 30 days in seconds
             max_age: 30 * 24 * 60 * 60
           })
           |> redirect(to: ~p"/")}

        {:error, _reason} ->
          form =
            changeset
            |> Map.put(:action, :insert)
            |> to_form()

          {:noreply,
           socket
           |> assign(:error_message, "Invalid email or password")
           |> assign(:form, form)}
      end
    else
      form =
        changeset
        |> Map.put(:action, :insert)
        |> to_form()

      {:noreply, assign(socket, :form, form)}
    end
  end
end
