defmodule HaltereWeb.Schema.Types.Training do
  @moduledoc """
  Tipos GraphQL do treinamento: o tipo de saída `Training` e o tipo de
  entrada `CreateTrainingInput`.
  """

  use Absinthe.Schema.Notation

  import_types(HaltereWeb.Schema.Types.Exercise)

  @desc "Logic training representation"
  object :training do
    field :id, non_null(:uuid4)
    field :start_date, non_null(:string)
    field :end_date, non_null(:string)
    field :exercises, list_of(:exercise)
  end

  input_object :create_training_input do
    field :user_id, non_null(:uuid4)
    field :start_date, non_null(:string)
    field :end_date, non_null(:string)
    field :exercises, list_of(:create_exercise_input)
  end
end
