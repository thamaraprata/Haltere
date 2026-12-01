defmodule Haltere.UserTest do
  @moduledoc """
  Testes das regras de validação do usuário.
  """

  use Haltere.DataCase, async: true

  alias Haltere.User

  @params_validos %{
    "name" => "Ana Souza",
    "email" => "ana.souza@exemplo.com",
    "password" => "senha123"
  }

  describe "changeset/1" do
    test "monta um changeset válido com todos os parâmetros" do
      changeset = User.changeset(@params_validos)

      assert changeset.valid?
      assert changeset.changes.name == "Ana Souza"
      assert changeset.changes.email == "ana.souza@exemplo.com"
      assert String.starts_with?(changeset.changes.password, "$argon2")
    end

    test "exige nome, e-mail e senha" do
      changeset = User.changeset(%{})

      refute changeset.valid?

      assert %{name: ["can't be blank"], email: ["can't be blank"], password: ["can't be blank"]} =
               errors_on(changeset)
    end

    test "exige senha com ao menos 6 caracteres" do
      changeset = User.changeset(%{@params_validos | "password" => "123"})

      refute changeset.valid?
      assert %{password: ["should be at least 6 character(s)"]} = errors_on(changeset)
    end

    test "exige nome com ao menos 2 caracteres" do
      changeset = User.changeset(%{@params_validos | "name" => "A"})

      refute changeset.valid?
      assert %{name: ["should be at least 2 character(s)"]} = errors_on(changeset)
    end

    test "exige e-mail em formato válido" do
      changeset = User.changeset(%{@params_validos | "email" => "ana.souza"})

      refute changeset.valid?
      assert %{email: ["has invalid format"]} = errors_on(changeset)
    end
  end
end
