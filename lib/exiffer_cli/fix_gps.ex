defmodule ExifferCLI.FixGPS do
  @moduledoc """
  Fix any errors in the SPG metadata of a JPEG file
  """

  alias Exiffer.GPS
  alias Exiffer.Rewrite

  require Logger

  @spec run(String.t()) :: :ok | {:error, String.t()}
  @doc """
  Rewrite an image's GPS metadata.
  """
  def run(file) do
    Logger.debug("ExifferCLI.FixGPS.run/2")

    with :ok <- exists?(file),
         metadata = Exiffer.parse(file),
         {:ok, entry} <- gps_entry(file, metadata) do
      {:ok, gps} = GPS.from_entry(entry)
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

  defp gps_entry(file, metadata) do
    case Rewrite.gps_entry(metadata) do
      {:ok, entry} ->
        {:ok, entry}

      _ ->
        {:error, "The file '#{file}' does not contain GPS metadata"}
    end
  end
end
