defmodule WebinarPlatformWeb.PageController do
  use WebinarPlatformWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
