defmodule D00Example do
  @moduledoc """
  Template for a new day. Copy `apps/d00_example` to `apps/dNN_puzzle_name` and rename
  `D00Example` / `d00_example` in `mix.exs`, `lib/`, `test/` and `.gitignore`.
  """

  @doc """
  Part 1.

  ## Examples

      iex> D00Example.part1("files/example.txt")
      :todo

  """
  def part1(path) do
    _lines = read_lines(path)
    :todo
  end

  @doc """
  Part 2.
  """
  def part2(path) do
    _lines = read_lines(path)
    :todo
  end

  defp read_lines(path) do
    path
    |> File.read!()
    |> String.split(~r/\R/, trim: true)
  end
end
