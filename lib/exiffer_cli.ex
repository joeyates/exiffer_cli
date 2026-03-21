defmodule ExifferCLI do
  @moduledoc """
  Command-line interface for Exiffer.
  """
  use Application

  alias __MODULE__.{FixGPS, HasGPS, Read, SetDateTime, SetGPS}

  @command_definitions [
    %{
      description: "fix errors in GPS metadata",
      commands: ["fix-gps", :file]
    },
    %{
      description: "returns non-error (0) if the file has GPS metadata",
      commands: ["has-gps", :file]
    },
    %{
      description: "set date and time in image metadata",
      commands: ["set-date-time", :source, :destination],
      switches: [
        year: %{type: :integer, required: true, short: :t, description: "Year"},
        month: %{type: :integer, short: :m, description: "Month"},
        day: %{type: :integer, short: :d, description: "Day"},
        hour: %{type: :integer, short: :H, description: "Hour"},
        minute: %{type: :integer, short: :M, description: "Minute"},
        second: %{type: :integer, short: :S, description: "Second"}
      ]
    },
    %{
      description: "set GPS coordinates in image metadata",
      commands: ["set-gps", :source, :destination],
      switches: [
        latitude: %{type: :float, required: true, short: :t, description: "Latitude"},
        longitude: %{type: :float, required: true, short: :n, description: "Longitude"},
        altitude: %{type: :float, short: :a, description: "Altitude"}
      ]
    },
    %{
      description: "read image metadata",
      commands: ["read", :file],
      switches: [
        format: %{
          type: :string,
          short: :o,
          default: "text",
          description: "Output format ('text' or 'json')"
        }
      ]
    }
  ]

  @impl Application
  def start(_type, _args) do
    result =
      Burrito.Util.Args.argv()
      |> HelpfulOptions.parse_commands(@command_definitions)
      |> handle_command()

    case result do
      :ok ->
        System.halt(0)

      {:error, reason} ->
        IO.puts(:stderr, inspect(reason))
        System.halt(1)
    end
  end

  defp handle_command({:ok, %HelpfulOptions.ParsedCommand{commands: ["fix-gps", file]}}) do
    FixGPS.run(file)
  end

  defp handle_command({:ok, %HelpfulOptions.ParsedCommand{commands: ["has-gps", file]}}) do
    if HasGPS.run(file) do
      System.halt(0)
    else
      System.halt(1)
    end
  end

  defp handle_command(
         {:ok,
          %HelpfulOptions.ParsedCommand{
            commands: ["set-date-time", source, destination],
            switches: switches
          }}
       ) do
    SetDateTime.run(source, destination, switches)
  end

  defp handle_command(
         {:ok,
          %HelpfulOptions.ParsedCommand{
            commands: ["set-gps", source, destination],
            switches: switches
          }}
       ) do
    SetGPS.run(source, destination, switches)
  end

  defp handle_command(
         {:ok, %HelpfulOptions.ParsedCommand{commands: ["read", file], switches: switches}}
       ) do
    Read.run(file, switches)
  end

  defp handle_command(other) do
    list_top_level_commands()
    {:error, other}
  end

  defp list_top_level_commands() do
    help = HelpfulOptions.help_commands!("exiffer-cli", @command_definitions)
    IO.puts(help)
  end
end
