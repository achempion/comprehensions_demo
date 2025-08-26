defmodule DemoWeb.TestLive do
  use Phoenix.LiveView

  def mount(_, _, socket) do
    items = [%{id: "test-1", name: "test1"}, %{id: "test-2", name: "test2"}]

    {:ok, assign(socket, :items, items)}
  end

  def handle_event("change", _, socket) do
    {:noreply, assign(socket, :items, Enum.reverse(socket.assigns.items))}
  end

  def render(assigns) do
    ~H"""
    <form phx-change="change">
      <input placeholder="enter new character to change order" /><br />

      <.items>
        <:rows :for={item <- @items} id={"item-#{item.id}"}>{item.name}</:rows>
      </.items>

      <div :for={item <- @items} :key={item[:id]} id={item[:id]}>
        {item.name}
      </div>
    </form>
    """
  end

  defp items(assigns) do
    ~H"""
    <div>
      <div :for={item_row <- @rows} :key={item_row[:id]} id={item_row[:id]}>
        {render_slot(item_row)}
      </div>
    </div>
    """
  end
end
