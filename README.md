# Comic Studio RunPod FLUX Trainer Image

This image is the default RunPod trainer environment used by Comic Studio:

```text
ghcr.io/comic-studio/flux-trainer:latest
```

It provides:

- CUDA/PyTorch base from `runpod/pytorch`
- `kohya-ss/sd-scripts` installed at `/opt/sd-scripts`
- FLUX LoRA training dependencies
- SSH server startup with `SSH_PUBLIC_KEY` injection
- `/workspace/comic-studio-training` as the remote training workspace
- `/workspace/hf-cache` as the default Hugging Face cache path

Build locally:

```bash
pnpm run runpod:flux-image:build
```

Basic local smoke check:

```bash
pnpm run runpod:flux-image:smoke
```

Publish to GitHub Container Registry:

```bash
pnpm run runpod:flux-image:publish
```

The publish script defaults to:

```text
ghcr.io/<your-github-login>/comic-studio-flux-trainer:latest
```

Override it when publishing to an organization or a repo-specific package:

```bash
COMIC_STUDIO_GHCR_OWNER=<github-user-or-org> pnpm run runpod:flux-image:publish
```

If the published image ref differs from the built-in app default, set:

```bash
COMIC_STUDIO_RUNPOD_TRAINER_IMAGE_REF=ghcr.io/<owner>/comic-studio-flux-trainer:latest
```

GPU smoke check on a CUDA machine:

```bash
docker run --rm --gpus all ghcr.io/comic-studio/flux-trainer:latest \
  python -c "import torch; print(torch.cuda.is_available())"
```

RunPod should receive `SSH_PUBLIC_KEY` through pod environment injection. Comic Studio then syncs the staged dataset and trainer config over SSH/SCP.
