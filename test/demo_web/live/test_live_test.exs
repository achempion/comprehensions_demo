defmodule DemoWeb.TestLiveTest do
  use DemoWeb.ConnCase
  import Phoenix.LiveViewTest


  test "swap items", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    view |> element("form") |> render_change(%{}) |> IO.inspect
  end
end
