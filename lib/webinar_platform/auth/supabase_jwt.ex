defmodule WebinarPlatform.Auth.SupabaseJwt do
  use Joken.Config

  @impl true
  def token_config do
    default_claims(skip: [:aud, :iss])
    |> add_claim("aud", fn -> "authenticated" end, &(&1 == "authenticated"))
    |> add_claim(
      "iss",
      fn -> supabase_url() <> "/auth/v1" end,
      &(&1 == supabase_url() <> "/auth/v1")
    )
  end

  defp supabase_url do
    Application.get_env(:webinar_platform, :supabase_url)
  end

  defp load_jwk do
    path = Application.get_env(:webinar_platform, :supabase_public_key_path)

    with {:ok, content} <- File.read(path),
         {:ok, jwks} <- Jason.decode(content),
         %{"keys" => [jwk | _]} <- jwks do
      {:ok, jwk}
    else
      error -> {:error, "Failed to load JWK: #{inspect(error)}"}
    end
  end

  def verify_token(token) do
    with {:ok, jwk} <- load_jwk(),
         signer <- create_signer(jwk),
         {:ok, claims} <- verify_and_validate(token, signer) do
      {:ok, claims}
    end
  end

  defp create_signer(jwk) do
    Joken.Signer.create("ES256", jwk)
  end
end
