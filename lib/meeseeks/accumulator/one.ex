defmodule Meeseeks.Accumulator.One do
  use Meeseeks.Accumulator
  @moduledoc false

  alias Meeseeks.{Accumulator, Result}

  defstruct value: nil

  @impl true
  def add(%Accumulator.One{value: %Result{id: first_id}} = acc, _document, id)
      when first_id <= id do
    acc
  end

  def add(%Accumulator.One{} = acc, document, id) do
    result = %Result{document: document, id: id}
    %{acc | value: result}
  end

  @impl true
  def return(%Accumulator.One{value: value}), do: value
end
