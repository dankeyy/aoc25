defmodule GiftShop do

  def invalid_id(n, p2 \\ true) do
    s = Integer.to_string(n)
    len = byte_size(s)

    candidates = if p2 do
        for i <- 2..(len + 1), rem(len, i) == 0, do: i
      else
        [2]
    end

    any_equal_slices = Enum.any?(candidates,
      fn chunk_count ->
        chunk_len = div(len, chunk_count)
        first_chunk = binary_part(s, 0, chunk_len)
        chunk_range = 1..(chunk_count - 1)
        equal_to_first_chunk =
          fn chunk_size ->
            binary_part(s, chunk_size * chunk_len, chunk_len) == first_chunk
          end

        Enum.all?(chunk_range, equal_to_first_chunk)
      end
    )

    if any_equal_slices do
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
      File.read!("day02.txt")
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
