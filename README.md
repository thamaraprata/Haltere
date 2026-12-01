# Arquitetura de Software

# Haltere - Software de Gestão de Academia
O software de Gestão de Academia - Haltere é um programa completo desenvolvido para atender às necessidades de criação e gerenciamento de treinamentos, usuários, pagamentos e relatórios de desempenho em academias. Com uma abordagem centrada no usuário e funcionalidades abrangentes, o software proporciona uma solução completa para a administração da academia. Com ele, é possível facilitar a criação de treinamentos personalizados, simplificar o processo de criação de novos usuários, obter informações detalhadas sobre cada usuário, automatizar o cálculo do IMC, listar treinamentos disponíveis, agendar treinamentos para usuários específicos, registrar histórico de treinamentos, gerar relatórios de desempenho personalizados, gerenciar planos de pagamento e atualizar informações dos usuários de forma fácil e segura.

Os benefícios do software de Gestão de Academia - Haltere são diversos. Ele melhora a eficiência na criação e gerenciamento de treinamentos e usuários, facilita o acesso às informações dos usuários e agiliza o atendimento, oferece uma análise rápida e precisa do IMC para avaliação da condição física, facilita a busca por treinamentos disponíveis, otimiza o uso dos recursos da academia por meio de agendamentos eficientes, permite o acompanhamento detalhado do histórico de treinamentos de cada usuário, fornece relatórios de desempenho personalizados para incentivar e orientar os usuários em sua jornada fitness, simplifica o gerenciamento dos planos de pagamento e possibilita a atualização fácil e segura das informações dos usuários, mantendo os dados precisos.

O software de Gestão de Academia - Haltere será um software completo, desenvolvido para funcionar em ambiente web. Ele fornecerá uma interface intuitiva e fácil de usar, permitindo a interação dos administradores e usuários com as funcionalidades de maneira simples e eficiente. Além disso, o software será projetado para garantir a segurança dos dados, oferecendo recursos de autenticação e criptografia para proteger informações pessoais e confidenciais.

Para o desenvolvimento do software de Gestão de Academia - Haltere, são estabelecidos requisitos essenciais. O software deve se conectar a um banco de dados funcional para armazenar e recuperar informações relacionadas a treinamentos, usuários e planos de pagamento. Os dados fornecidos devem ser validados para garantir sua integridade e consistência. O desempenho do software deve ser adequado mesmo com uma grande quantidade de dados armazenados no banco de dados. Medidas de segurança robustas devem ser implementadas para proteger os dados do usuário. A usabilidade do software deve ser priorizada, com uma interface de usuário bem projetada. A arquitetura do software deve ser escalável, permitindo o aumento do número de usuários e volume de dados. O software deve estar disponível e acessível aos usuários durante a maior parte do tempo, com um plano de backup e recuperação de desastres. A manutenibilidade do software deve ser considerada, utilizando uma estrutura modular e práticas de desenvolvimento orientadas a testes. O software deve ser capaz de integrar-se com outros sistemas relevantes.

O desenvolvimento do software de Gestão de Academia - Haltere seguirá uma linha do tempo com diferentes etapas, incluindo levantamento de requisitos, definição do escopo, design da interface do usuário, desenvolvimento das funcionalidades básicas, testes e refinamentos, desenvolvimento das funcionalidades adicionais, testes e refinamentos finais, desenvolvimento das funcionalidades avançadas, testes finais e preparação para a implantação.

Durante o desenvolvimento do projeto, é importante considerar os riscos envolvidos, como possíveis atrasos no cronograma, falta de adesão dos usuários, questões de segurança, desempenho inadequado e desafios de integração com sistemas externos.

No geral, o software de Gestão de Academia - Haltere oferece uma solução abrangente para a administração de academia, visando melhorar a eficiência operacional, fornecer um serviço personalizado aos usuários e promover a obtenção de resultados satisfatórios em suas jornadas fitness.


# Discentes
-Rafaela Lorena Marques Oliveira (202601319)
-Thâmara Cordeiro de Castro (202009585)
-Caio Barbosa Dias (202108693)

---

# Execução e CI/CD

Este projeto é um **release OTP (Elixir/Phoenix 1.5)** com banco PostgreSQL.
A aplicação fica em `software_structure/` e a pipeline de CI/CD está em
`.github/workflows/ci.yml`.

## Requisitos

- Elixir 1.14 / OTP 25
- PostgreSQL 15
- Docker (para a imagem de produção)

## Execução local

```bash
cd software_structure
mix deps.get
mix ecto.create && mix ecto.migrate
mix phx.server
```

- API GraphQL: <http://localhost:4000/api/graphql>
- GraphiQL: <http://localhost:4000/api/graphiql>
- Saúde da aplicação: <http://localhost:4000/api/health>

## Testes e análise estática

```bash
mix test --cover          # suíte de testes com cobertura (limiar de 60%)
mix quality              # formatação + Credo (estrito) + Sobelow
mix analyze              # Credo + Sobelow + Dialyzer
```

Estado atual: 34 testes, 0 falhas, 66,04% de cobertura, 0 apontamentos do
Credo e 0 achados do Sobelow.

## Pipeline de CI/CD

A cada commit e a cada Pull Request para `main` são executados quatro jobs:

| Job | O que faz | Portão |
| --- | --- | --- |
| `quality` | formatação, Credo, Sobelow, `mix hex.audit` | bloqueante (formatação, Credo e Sobelow) |
| `test` | PostgreSQL como serviço, `mix test --cover` | obrigatório |
| `build` | `mix release` + imagem de container no GHCR | obrigatório |
| `deploy` | `flyctl deploy` no Fly.io (só em `main`) | obrigatório |

**Entrega Contínua**: todo commit aprovado é promovido automaticamente para o
Fly.io, com a migração do banco executada em `release_command` antes do start.
Segredos necessários no repositório (Settings → Secrets): `FLY_API_TOKEN`,
`DATABASE_URL` e `SECRET_KEY_BASE`.
