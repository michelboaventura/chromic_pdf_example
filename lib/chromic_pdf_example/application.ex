defmodule ChromicPdfExample.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ChromicPdfExample.Ping,
      {ChromicPDF, chromic_pdf_opts()}
      # Starts a worker by calling: ChromicPdfExample.Worker.start_link(arg)
      # {ChromicPdfExample.Worker, arg}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: ChromicPdfExample.Supervisor]
    Supervisor.start_link(children, opts)
  end

  defp chromic_pdf_opts do
    [chrome_address: {"localhost", 9222}]
  end
end
