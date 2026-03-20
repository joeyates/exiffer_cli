defmodule ExifferCLI.Read do
  @moduledoc """
  Documentation for `ExifferCLI.Read`.
  """

  require Logger

  @known_formats ~w(text json)

  @doc """
  Dump image file metadata.
  """
  @spec run(String.t(), map) :: {:ok}
  def run(filename, opts \\ %{}) do
    format = Map.get(opts, :format, "text")

    cond do
      not File.exists?(filename) ->
        {:error, :noent}

      format not in @known_formats ->
        {:error, :unknown_format}

      true ->
        read(filename, format)
    end
  end

  defp read(filename, format) do
    metadata = Exiffer.parse(filename)

    case format do
      "text" ->
        metadata |> Exiffer.Serialize.text() |> IO.puts()

      "json" ->
        metadata |> Jason.encode!(pretty: true) |> IO.puts()
    end

    :ok
  end
end
