defmodule D01DustyShed do
  @moduledoc """
  Advent of Code 2026 — Day 1: Dusty Shed.
  https://adventofcode.com/2026/day/1
  """

  @doc """
  Part 1.

  The puzzle statement says the example gives 186276 (76 * 57 * 43). Once this is solved,
  add the doctest:

      D01DustyShed.part1("files/example.txt")
      186276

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
