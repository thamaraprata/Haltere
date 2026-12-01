defmodule Wabanex.Users.GetTest do
  @moduledoc """
  Testes da consulta de usuários e do treinamento vigente.
  """

  use Wabanex.DataCase, async: true

  alias Wabanex.Repo
  alias Wabanex.Training
  alias Wabanex.User
  alias Wabanex.Users.Get

  setup do
    {:ok, user} =
      User.changeset(%{
        "name" => "Ana Souza",
        "email" => "ana.souza@exemplo.com",
        "password" => "senha123"
      })
      |> Repo.insert()

    %{user: user}
  end

  describe "call/1" do
    test "devolve o usuário com o treinamento em vigência", %{user: user} do
      hoje = Date.utc_today()

      {:ok, _training} =
        Training.changeset(%{
          "start_date" => Date.add(hoje, -1),
          "end_date" => Date.add(hoje, 1),
          "user_id" => user.id
        })
        |> Repo.insert()

      assert {:ok, %{id: id, trainings: [training]}} = Get.call(user.id)
      assert id == user.id
      assert training.user_id == user.id
    end

    test "devolve o usuário sem treinamento quando não há treino em vigência", %{user: user} do
      assert {:ok, %{id: id, trainings: []}} = Get.call(user.id)
      assert id == user.id
    end

    test "devolve erro para id inválido" do
      assert {:error, "Invalid UUID"} = Get.call("nao-e-um-uuid")
    end

    test "devolve erro quando o usuário não existe" do
      assert {:error, "User not found"} = Get.call("3f2b1c4d-0000-0000-0000-000000000000")
    end
  end
end
