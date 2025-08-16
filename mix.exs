defmodule Voyager.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/paulsullivanjr/voyager"

  def project do
    [
      app: :voyager,
      name: "Voyager",
      version: @version,
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: description(),
      package: package(),
      docs: docs(),
      dialyzer: [
        plt_add_app: [:ex_unit]
      ]
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:tesla, "~> 1.15"},
      {:jason, "~> 1.4"},
      {:ex_json_schema, "~> 0.11.1"},
      {:yaml_elixir, "~> 2.11"},
      {:ex_doc, "~> 0.38.2", only: :dev, runtime: false},
      {:dialyxir, "~> 1.4", only: :dev, runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:excoveralls, "~> 0.18.5", only: :test}

      # {:dep_from_hexpm, "~> 0.3.0"},
      # {:dep_from_git, git: "https://github.com/elixir-lang/my_dep.git", tag: "0.1.0"}
    ]
  end

  defp description do
    """
    HTTP abstraction library for Elixir supporting OpenAPI/Swagger specs.
    Navigate APIs with ease using generated clients from OpenAPI definitions.
    """
  end

  defp package do
    [
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE CHANGELOG.md),
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => "#{@source_url}/blob/main/CHANGELOG.md"
      },
      maintainers: ["Paul Sullivan"]
    ]
  end

  defp docs do
    [
      main: "Voyager",
      source_url: @source_url,
      source_ref: "v#{@version}",
      extras: ["README.md", "CHANGELOG.md"]
    ]
  end
end
