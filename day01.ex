defmodule RotationState do
  defstruct zeros: 0, iteration: 0, rotation: 0
end


defmodule Dialer do
  def bounded(c) do
    r = rem(c, 100)
    if r < 0, do: r + 100, else: r
  end


  def count_passes(rotation, row) do
    if row == 0 do
      0
    else
      # as in steps to rotate
      steps = abs(row)
      # as in distance to the next 0
      dist =
        cond do
          rotation == 0 -> 100
          row > 0 -> 100 - rotation
          true -> rotation
        end

      if dist > steps do
        0
      else
        # e.g for L68 50
        # (68 - 50) / 100 + 1 = 1
        div(steps - dist, 100) + 1
      end
    end
  end


  def rotate_once(row, state) do
    %{
      # p1
      # zeros: state.zeros + if(state.rotation == 0, do: 1, else: 0),
      # p2
      zeros: state.zeros + count_passes(state.rotation, row),
      iteration: state.iteration + 1,
      rotation: bounded(state.rotation + row)
    }
  end


  def rotate(state, rows) do
    Enum.reduce(rows, state, &rotate_once/2)
  end


  def parse("L" <> n), do: -String.to_integer(n)
  def parse("R" <> n), do: String.to_integer(n)


  def crack do
    rows = File.read!("day01.txt")
        |> String.trim()
        |> String.split("\n")

    rotations = Enum.map(rows, &parse/1)
    initial_state = %RotationState{
      zeros: 0,
      iteration: 0,
      rotation: 50,
    }

    IO.inspect(rotate(initial_state, rotations).zeros)
  end
end

Dialer.crack()
