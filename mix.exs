defmodule ExifferCLI.MixProject do
  use Mix.Project

  @app :exiffer_cli

  def project() do
    [
      app: :exiffer_cli,
      version: "0.1.0",
      elixir: "~> 1.19",
      aliases: aliases(),
      consolidate_protocols: Mix.env() != :test,
      deps: deps(),
      elixirc_paths: elixirc_paths(Mix.env()),
      releases: releases(Mix.env()),
      start_permanent: Mix.env() == :prod
    ]
  end

  def application() do
    if Mix.env() == :test do
      [
        extra_applications: [:logger]
      ]
    else
      [
        mod: {ExifferCLI, []},
        extra_applications: [:logger]
      ]
    end
  end

  defp deps() do
    [
      {:burrito, "~> 1.0"},
      {:exiffer, "~> 0.4.0"},
      {:helpful_options, ">= 0.4.4"}
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp aliases() do
    [
      "check.format": "format --check-formatted",
      check: [
        "check.format",
        "cmd mix test"
      ]
    ]
  end

  defp releases(:prod) do
    [
      {
        @app,
        [
          overwrite: true,
          cookie: "#{@app}_cookie",
          quiet: true,
          strip_beams: Mix.env() == :prod,
          steps: [:assemble, &Burrito.wrap/1],
          burrito: [
            targets: [
              linux: [os: :linux, cpu: :x86_64]
            ]
          ]
        ]
      }
    ]
  end

  defp releases(_env), do: []
end
