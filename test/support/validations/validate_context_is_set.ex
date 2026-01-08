defmodule AshPhoenix.Test.ValidateContextIsSet do
  use Ash.Resource.Validation

  @impl true
  def validate(_changeset, opts, context) do
    key = opts[:key] || :context_key
    value = opts[:value] || "context_value"

    if context.source_context[key] == value do
      :ok
    else
      {:error,
       "Expected the context key '#{key}' to have value '#{value}', but got: #{inspect(context.source_context[key])}"}
    end
  end
end
