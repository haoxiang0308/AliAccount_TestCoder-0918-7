defmodule GreetingModule do
  @doc """
  Функция приветствия, которая выводит приветственное сообщение
  """
  def greet(name) do
    "Привет, #{name}!"
  end

  def greet() do
    "Привет, мир!"
  end
end