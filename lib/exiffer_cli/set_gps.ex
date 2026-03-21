defmodule ExifferCLI.SetGPS do
  @moduledoc """
  Documentation for `ExifferCLI.SetGPS`.
  """

  alias Exiffer.{GPS, Rewrite}

  require Logger

  @spec run(String.t(), String.t(), map) :: :ok
  @doc """
  Rewrite an image's GPS metadata.
  """
  def run(source, destination, opts) do
    Logger.info("ExifferCLI.SetGPS.run/4")
    latitude = Map.fetch!(opts, :latitude)
    longitude = Map.fetch!(opts, :longitude)
    altitude = Map.get(opts, :altitude, 0)

    {:ok, gps} =
      GPS.parse(%{
        latitude: latitude,
        longitude: longitude,
        altitude: altitude
      })

    :ok = Rewrite.set_gps(source, destination, gps)
  end
end
