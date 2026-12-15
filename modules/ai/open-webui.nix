{ ... }:
{
  # Open WebUI: a ChatGPT-style frontend for Ollama, at http://localhost:8081.
  # The first account created there becomes the admin. Data (chats, settings,
  # users) lives in /var/lib/open-webui.
  services.open-webui = {
    enable = true;
    # 8080 (the default) is taken by qBittorrent's web UI.
    port = 8081;
    environment = {
      OLLAMA_BASE_URL = "http://127.0.0.1:11434";
      # Setting `environment` replaces the module's defaults, so keep its
      # telemetry opt-outs.
      SCARF_NO_ANALYTICS = "True";
      DO_NOT_TRACK = "True";
      ANONYMIZED_TELEMETRY = "False";
    };
  };
}
