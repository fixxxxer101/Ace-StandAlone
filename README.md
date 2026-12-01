# Ace-StandAlone

One-click Windows setup for [acestep.cpp](https://github.com/ServeurpersoCom/acestep.cpp) —
a portable C++17 / GGML implementation of ACE-Step 1.5. Text + lyrics in,
stereo 48 kHz MP3/WAV out, running locally on CPU, CUDA, or Vulkan.
No Python runtime.

## Install

Put **`install-acestep-cpp.bat`** in the folder where you want ACE-Step
installed, then double-click it. That's it — the installer sets up in
whatever folder it is run from.

It installs into that folder and:

1. Downloads the prebuilt Windows binaries from the upstream author's site
   (serveurperso.com) — `ace-server.exe` plus the GGML backends.
2. Downloads the default GGUF model set (~7.7 GB) from
   [Serveurperso/ACE-Step-1.5-GGUF](https://huggingface.co/Serveurperso/ACE-Step-1.5-GGUF)
   on Hugging Face:
   - `acestep-5Hz-lm-4B-Q8_0.gguf` — language model (lyrics + audio codes)
   - `Qwen3-Embedding-0.6B-Q8_0.gguf` — text encoder
   - `acestep-v15-turbo-Q8_0.gguf` — DiT (turbo, 8 steps)
   - `vae-BF16.gguf` — audio VAE
3. Puts an **ACE-Step CPP** shortcut on the desktop.

The installer is idempotent: finished files are kept, partial downloads
resume, and re-running it repairs an incomplete install. Nothing is stored
in this repo except the scripts — models and binaries are far too big for
git and are always fetched from their sources.

## Run

Double-click the desktop shortcut (or `start-ace-standalone.cmd` in the
install folder). It starts the server with full paths and opens
**http://localhost:8085** in your browser for you. Write a caption, set
lyrics and metadata, generate, play, download.

Models load on first request and swap automatically when you pick a
different one in the WebUI.

## LoRA adapters

Drop adapter files into the `adapters` folder inside the install folder
and restart the server. Both flavours work:

- ComfyUI single-file `.safetensors`
- PEFT folders (`adapter_model.safetensors` + `adapter_config.json`)

Select the active adapter in the WebUI.

## More models

Other GGUF variants (the 0.6B / 1.7B language models, the `sft` DiT at
50 steps for higher quality, the XL models, other quants) are on the same
Hugging Face page. Download any of them into the `models` folder and pick
them in the WebUI.

## Updating the program

The upstream prebuilt binaries carry no version stamp, and the installer
skips files that already exist. To refresh the program itself: delete the
`build` folder inside the install folder and re-run the installer. Your
models and adapters are untouched.

## Credits and license

- acestep.cpp — MIT license, by ServeurpersoCom and contributors.
  An independent native backend; all model weights belong to their authors.
- ACE-Step 1.5 — by ACE Studio and StepFun.
- GGUF model packaging — Serveurperso on Hugging Face.

This repo is just the installer wrapper around those projects.
