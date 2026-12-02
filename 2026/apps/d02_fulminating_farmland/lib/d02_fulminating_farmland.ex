defmodule FulminatingFarmland do
  @moduledoc """
  Documentation for `FulminatingFarmland`.
  """

  @doc """
  Method to calculate the total distance the robot travels following its program, starting at a red waypoint

  ## Examples

      iex> FulminatingFarmland.calculate_travel_distance("files/example.txt")
      16

      iex> FulminatingFarmland.calculate_travel_distance("files/sample.txt")
      3714

  """
  def calculate_travel_distance(path) do
    program =
      File.read!(path)
      |> String.split("\n", trim: true)
      |> hd()
      |> String.graphemes()

    indexed_filtered_waypoints =
      "roygbv"
      |> String.duplicate(length(program))
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.filter(fn {waypoint, _idx} -> waypoint in program end)
      |> tl()

    {_rest, _last_pos, total_steps} =
      Enum.reduce(program, {indexed_filtered_waypoints, 0, 0}, fn target,
                                                                  {waypoints, current_idx, steps} ->
        [{^target, target_idx} | rest] =
          Enum.drop_while(waypoints, fn {wp, _idx} -> wp != target end)

        {rest, target_idx, steps + (target_idx - current_idx)}
      end)

    total_steps
  end
end
