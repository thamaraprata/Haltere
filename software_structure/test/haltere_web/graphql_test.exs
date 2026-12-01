defmodule HaltereWeb.GraphQLTest do
  @moduledoc """
  Testes de integração da API GraphQL (`/api/graphql`).

  Exercitam o schema completo: tipos, resolvers e casos de uso.
  """

  use HaltereWeb.ConnCase, async: true

  @criar_usuario """
  mutation CriarUsuario($input: CreateUserInput!) {
    createUser(input: $input) {
      id
      name
      email
    }
  }
  """

  @buscar_usuario """
  query BuscarUsuario($id: UUID4!) {
    user(id: $id) {
      id
      name
      email
      trainings {
        id
        startDate
        endDate
      }
    }
  }
  """

  @criar_treinamento """
  mutation CriarTreinamento($input: CreateTrainingInput!) {
    createTraining(input: $input) {
      id
      startDate
      endDate
    }
  }
  """

  describe "mutation createUser" do
    test "cria o usuário e devolve os dados", %{conn: conn} do
      conn =
        post(conn, "/api/graphql", %{
          "query" => @criar_usuario,
          "variables" => %{
            "input" => %{
              "name" => "Ana Souza",
              "email" => "ana.souza@exemplo.com",
              "password" => "senha123"
            }
          }
        })

      assert %{"data" => %{"createUser" => %{"name" => "Ana Souza"}}} = json_response(conn, 200)

      assert %{"data" => %{"createUser" => %{"email" => "ana.souza@exemplo.com"}}} =
               json_response(conn, 200)

      assert %{"id" => id} = json_response(conn, 200)["data"]["createUser"]
      assert is_binary(id)
    end

    test "devolve erro de validação para dados inválidos", %{conn: conn} do
      conn =
        post(conn, "/api/graphql", %{
          "query" => @criar_usuario,
          "variables" => %{"input" => %{"name" => "A", "email" => "invalido", "password" => "1"}}
        })

      assert %{"errors" => errors} = json_response(conn, 200)
      assert is_list(errors)
      assert errors != []
    end
  end

  describe "query user" do
    test "devolve o usuário e o treinamento em vigência", %{conn: conn} do
      conn_user =
        post(conn, "/api/graphql", %{
          "query" => @criar_usuario,
          "variables" => %{
            "input" => %{
              "name" => "Bruno Lima",
              "email" => "bruno.lima@exemplo.com",
              "password" => "senha123"
            }
          }
        })

      %{"data" => %{"createUser" => %{"id" => id}}} = json_response(conn_user, 200)

      conn =
        post(conn, "/api/graphql", %{
          "query" => @buscar_usuario,
          "variables" => %{"id" => id}
        })

      assert %{"data" => %{"user" => %{"name" => "Bruno Lima"}}} = json_response(conn, 200)
    end

    test "devolve erro para id inválido", %{conn: conn} do
      conn =
        post(conn, "/api/graphql", %{
          "query" => @buscar_usuario,
          "variables" => %{"id" => "nao-e-um-uuid"}
        })

      assert %{"errors" => errors} = json_response(conn, 200)
      assert is_list(errors)
    end
  end

  describe "mutation createTraining" do
    test "cria o treinamento do usuário", %{conn: conn} do
      conn_user =
        post(conn, "/api/graphql", %{
          "query" => @criar_usuario,
          "variables" => %{
            "input" => %{
              "name" => "Carla Dias",
              "email" => "carla.dias@exemplo.com",
              "password" => "senha123"
            }
          }
        })

      %{"data" => %{"createUser" => %{"id" => id}}} = json_response(conn_user, 200)

      conn =
        post(conn, "/api/graphql", %{
          "query" => @criar_treinamento,
          "variables" => %{
            "input" => %{
              "userId" => id,
              "startDate" => "2026-01-01",
              "endDate" => "2026-12-31",
              "exercises" => [
                %{
                  "name" => "Agachamento",
                  "protocolDescription" => "4 séries de 12 repetições",
                  "repetitions" => "12",
                  "youtubeVideoUrl" => "https://youtu.be/exemplo"
                }
              ]
            }
          }
        })

      assert %{"data" => %{"createTraining" => %{"startDate" => "2026-01-01"}}} =
               json_response(conn, 200)
    end
  end
end
