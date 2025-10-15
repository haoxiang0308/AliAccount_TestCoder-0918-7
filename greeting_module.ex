defmodule GreetingModule do
  @doc """
  Функция приветствия, которая возвращает строку приветствия.
  """
  def greet(name) do
    "Привет, #{name}!"
  end
end