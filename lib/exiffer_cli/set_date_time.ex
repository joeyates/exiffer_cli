defmodule ExifferCLI.SetDateTime do
  @moduledoc """
  Documentation for `ExifferCLI.SetDateTime`.
  """

  alias Exiffer.Rewrite

  require Logger

  @spec run(String.t(), String.t(), map) :: :ok
  @doc """
  Rewrite an image's creation metadata.
  """
  def run(source, destination, opts) do
    Logger.info("Exiffer.CLI.SetDateTime.run/4")
    year = Map.fetch!(opts, :year)
    month = Map.get(opts, :month, 1)
    day = Map.get(opts, :day, 1)
    hour = Map.get(opts, :hour, 0)
    minute = Map.get(opts, :minute, 0)
    second = Map.get(opts, :second, 0)

    date_time = NaiveDateTime.new!(year, month, day, hour, minute, second)

    :ok = Rewrite.set_date_time(source, destination, date_time)
  end
end
