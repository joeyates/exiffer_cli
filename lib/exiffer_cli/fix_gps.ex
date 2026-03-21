defmodule ExifferCLI.FixGPS do
  @moduledoc """
  Fix any errors in the GPS metadata of a JPEG file
  """

  alias Exiffer.GPS
  alias Exiffer.JPEG
  alias Exiffer.Rewrite

  require Logger

  @spec run(String.t()) :: :ok | {:error, String.t()}
  @doc """
  Rewrite an image's GPS metadata.
  """
  def run(file) do
    Logger.debug("ExifferCLI.FixGPS.run/2")

    with :ok <- exists?(file),
         %JPEG{} = jpeg <- Exiffer.parse(file),
         {:ok, entry} <- gps_entry(file, jpeg),
         {:ok, gps} = GPS.from_entry(entry) do
      :ok = Rewrite.set_gps(file, file, gps)
    end
  end

  defp exists?(file) do
    if File.exists?(file) do
      :ok
    else
      {:error, "The file '#{file}' does not exist"}
    end
  end

  defp gps_entry(file, jpeg) do
    case JPEG.gps_entry(jpeg) do
      {:ok, entry} ->
        {:ok, entry}

      _ ->
        {:error, "The file '#{file}' does not contain GPS metadata"}
    end
  end
end
