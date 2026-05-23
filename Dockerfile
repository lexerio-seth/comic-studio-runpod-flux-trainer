FROM runpod/pytorch:1.0.3-cu1290-torch290-ubuntu2204

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1 \
    COMIC_STUDIO_REMOTE_MODE=training \
    COMIC_STUDIO_TRAINER_FAMILY=flux \
    COMIC_STUDIO_SD_SCRIPTS_ROOT=/opt/sd-scripts \
    HF_HOME=/workspace/hf-cache

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      git \
      openssh-server \
      rsync \
      curl \
      ca-certificates \
      libgl1 \
      libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/run/sshd /root/.ssh /workspace/hf-cache /workspace/comic-studio-training \
    && chmod 700 /root/.ssh \
    && git clone --depth 1 https://github.com/kohya-ss/sd-scripts.git /opt/sd-scripts

WORKDIR /opt/sd-scripts

RUN python -m pip install --upgrade pip setuptools wheel \
    && python -m pip install -r requirements.txt \
    && python -m pip install \
      accelerate \
      bitsandbytes \
      huggingface_hub \
      lycoris_lora \
      prodigyopt \
      safetensors \
      sentencepiece \
      toml

WORKDIR /workspace/comic-studio-training

COPY entrypoint.sh /usr/local/bin/comic-studio-trainer-entrypoint
RUN chmod +x /usr/local/bin/comic-studio-trainer-entrypoint

EXPOSE 22

ENTRYPOINT ["/usr/local/bin/comic-studio-trainer-entrypoint"]
CMD ["tail", "-f", "/dev/null"]
