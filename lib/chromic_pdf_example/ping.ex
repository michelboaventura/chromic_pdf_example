defmodule ChromicPdfExample.Ping do
  use GenServer

  def start_link(opts) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl true
  def init(_opts) do
    send(self(), :ping)

    {:ok, nil}
  end

  @impl true
  def handle_info(:ping, nil) do
    IO.puts("ping")

    Process.send_after(self(), :ping, 1000)

    {:noreply, nil}
  end
end
