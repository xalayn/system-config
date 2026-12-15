{ ... }:
{
  # SillyTavern: a frontend made for roleplay and interactive fiction (character
  # cards, lorebooks, group chats), at http://localhost:8000.
  # Connect it to Ollama once, in the UI: API Connections (plug icon) ->
  # API: Text Completion -> API Type: Ollama -> URL http://127.0.0.1:11434.
  # Data (characters, chats, settings) lives in /var/lib/SillyTavern.
  services.sillytavern = {
    enable = true;
    port = 8000;
    # Only reachable from this machine.
    listen = false;
  };
}
