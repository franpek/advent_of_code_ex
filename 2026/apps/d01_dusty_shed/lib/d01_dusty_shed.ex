defmodule DustyShed do
  @moduledoc """
  Documentation for `DustyShed`.
  """

  @doc """
  Method to find the IDs of the gizmos, contraptions and apparatuses, knowing that they are the three most common IDs
  in the list, and multiply them together

  ## Examples

      iex> DustyShed.multiply_most_common("files/example.txt")
      186276

      iex> DustyShed.multiply_most_common("files/sample.txt")
      136963232

  """
  def multiply_most_common(path) do
    input =
      File.read!(path)
      |> String.split("\n", trim: true)
      |> Enum.map(&String.to_integer/1)

    sorted_freqs =
      input
      |> Enum.frequencies()
      |> Enum.sort_by(fn {_num, count} -> count end, :desc)

    most_common =
      sorted_freqs
      |> Enum.take(3)

    most_common
    |> Enum.map(fn {n, _t} -> n end)
    |> Enum.product()
  end

  @doc """
  Method to find the IDs of the thingamabobs, thingamajigs and screws, knowing that they are the three least common
  IDs in the list, and multiply them together

  ## Examples

      iex> DustyShed.multiply_less_common("files/example.txt")
      193050

      iex> DustyShed.multiply_less_common("files/sample.txt")
      482478000

  """
  def multiply_less_common(path) do
    input =
      File.read!(path)
      |> String.split("\n", trim: true)
      |> Enum.map(&String.to_integer/1)

    sorted_freqs =
      input
      |> Enum.frequencies()
      |> Enum.sort_by(fn {_num, count} -> count end, :desc)

    less_common =
      sorted_freqs
      |> Enum.take(-3)

    less_common
    |> Enum.map(fn {n, _t} -> n end)
    |> Enum.product()
  end
end
