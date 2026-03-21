defmodule ExifferCLI.HasGPS do
  @moduledoc """
  Check whether a file has GPS metadata
  """

  alias Exiffer.JPEG

  require Logger

  @spec run(String.t()) :: :ok | {:error, String.t()}
  @doc """
  Check whether a file has GPS metadata
  """
  def run(file) do
    Logger.debug("ExifferCLI.HasGPS.run/1")

    with true <- File.exists?(file),
         %JPEG{} = jpeg <- Exiffer.parse(file),
         {:ok, _entry} <- JPEG.gps_entry(jpeg) do
      true
    else
      _ ->
        false
    end
  end
end
