defmodule TriviabuzzingWeb.PageController do
  use TriviabuzzingWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
