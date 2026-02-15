defmodule WebinarPlatformWeb.Plugs.AuthPlug do
  import Plug.Conn
  import Phoenix.Controller

  def init(opts), do: opts

  def call(conn, _opts) do
    case get_req_header(conn, "authorization") do
      ["Bearer " <> token] ->
        verify_token(conn, token)

      _ ->
        unauthorized(conn)
    end
  end

  defp verify_token(conn, token) do
    case WebinarPlatform.Auth.SupabaseJwt.verify_token(token) do
      {:ok, claims} ->
        conn
        |> assign(:current_user, claims)
        |> assign(:user_id, claims["sub"])

      {:error, _reason} ->
        unauthorized(conn)
    end
  end

  defp unauthorized(conn) do
    conn
    |> put_status(:unauthorized)
    |> json(%{error: "Unauthorized"})
    |> halt()
  end
end
