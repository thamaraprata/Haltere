defmodule Wabanex.Users.CreateTest do
  @moduledoc """
  Testes da criação de usuários.
  """

  use Wabanex.DataCase, async: true

  alias Wabanex.Users.Create

  @params_validos %{
    "name" => "Ana Souza",
    "email" => "ana.souza@exemplo.com",
    "password" => "senha123"
  }

  describe "call/1" do
    test "cria o usuário quando os parâmetros são válidos" do
      assert {:ok, %Wabanex.User{} = user} = Create.call(@params_validos)
      assert user.name == "Ana Souza"
      assert user.email == "ana.souza@exemplo.com"
      assert user.id != nil
    end

    test "devolve changeset com erros quando os parâmetros são inválidos" do
      assert {:error, %Ecto.Changeset{} = changeset} = Create.call(%{"name" => "A"})
      refute changeset.valid?
    end
  end
end
