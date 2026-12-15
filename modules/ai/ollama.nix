{ pkgs, ... }:
{
  # Ollama: runs local LLMs on the RTX 4050, serving an API on
  # http://127.0.0.1:11434 (Open WebUI talks to it, see ./open-webui.nix).
  #   ollama pull <model>   download a model (e.g. qwen3:8b)
  #   ollama run <model>    chat in the terminal
  #   ollama ps             loaded models, and whether they're on the GPU or CPU
  # Models live in /var/lib/ollama. The 4050 has 6 GB of VRAM: ~7-8B models
  # (Q4) fit on the GPU; bigger ones spill into system RAM and get slow.
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;

    environmentVariables = {
      # Longer stories need more context than Ollama's default. Raising this
      # costs VRAM; if `ollama ps` shows a model partly on the CPU, lower it.
      OLLAMA_CONTEXT_LENGTH = "8192";
      # Smaller KV cache (the memory context uses), so more context fits.
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
    };
  };
  # Prebuilt CUDA packages come from the CUDA binary cache (see ../cuda.nix).
}
