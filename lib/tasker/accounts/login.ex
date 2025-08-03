defmodule Tasker.Accounts.Login do
  use Ecto.Schema
  import Ecto.Changeset

  embedded_schema do
    field :email, :string
    field :password, :string
  end

  def changeset(login \\ %__MODULE__{}, attrs) do
    login
    |> cast(attrs, [:email, :password])
    |> validate_required([:email, :password], message: "This field is required")
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/,
      message: "Email must have the @ sign and no spaces"
    )
    |> validate_length(:password, min: 6, message: "Password must be at least 6 character(s)")
  end
end
