defmodule GiftShop do

  def invalid_id(n) do
    s = Integer.to_string(n)
    len = String.length(s)
    mid = div(len, 2)
    fst = String.byte_slice(s, 0, mid)
    snd = String.byte_slice(s, mid, len)

    if fst == snd do
      n
    else
      0
    end

  end


  def invalids_in_range(a, b) do
    a..b
    |> Enum.map(&invalid_id/1)
    |> Enum.sum
  end


  def invalids_in_ranges(xs) do
    Enum.reduce(xs, 0,
      fn [a,b], acc ->
        acc + invalids_in_range(a, b)
    end)
  end


  def count_invalids_in_db() do
    ranges =
      File.read!("day02test.txt")
        |> String.trim()
        |> String.split(",")
        |> Enum.map(fn range ->
            range
            |> String.split("-")
            |> Enum.map(&String.to_integer/1)
        end)

    IO.inspect(invalids_in_ranges(ranges))
  end
end

GiftShop.count_invalids_in_db()
