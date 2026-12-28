defmodule Jido.Chat.Telegram.WebhookSecretWarningTest do
  # Not async: the warning is tracked once per VM.
  use ExUnit.Case, async: false

  import ExUnit.CaptureLog

  alias Jido.Chat.Telegram.Adapter
  alias Jido.Chat.WebhookRequest

  @warned_key {Adapter, :missing_webhook_secret_warned}

  setup do
    :persistent_term.erase(@warned_key)
    on_exit(fn -> :persistent_term.erase(@warned_key) end)
  end

  defp request(headers \\ %{}) do
    WebhookRequest.new(%{adapter_name: :telegram, headers: headers, payload: %{}})
  end

  test "warns once when webhooks are accepted without a secret" do
    first = capture_log(fn -> assert :ok = Adapter.verify_webhook(request(), []) end)
    assert first =~ "accepting webhooks without verifying a secret token"

    second = capture_log(fn -> assert :ok = Adapter.verify_webhook(request(), []) end)
    refute second =~ "secret token"
  end

  test "does not warn when a secret is configured" do
    headers = %{"x-telegram-bot-api-secret-token" => "expected"}

    log =
      capture_log(fn ->
        assert :ok = Adapter.verify_webhook(request(headers), secret_token: "expected")
      end)

    refute log =~ "secret token"
  end
end
