# Ready-made Blender render machine. Same base as our rented machines, so hosts that have it cached
# only fetch the added layers. Contains public software only: no code of ours, no keys.
FROM runpod/pytorch:2.8.0-py3.11-cuda12.8.1-cudnn-devel-ubuntu22.04
RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends libice6 libsm6 libxi6 libxrender1 libxkbcommon0 libegl1 libgl1 libvulkan1 \
      libxfixes3 libxxf86vm1 libxrandr2 libxcursor1 curl xz-utils python3-pil \
 && rm -rf /var/lib/apt/lists/*
RUN set -eu; v=4.5.17; a=blender-$v-linux-x64.tar.xz; cd /tmp \
 && curl -fsSL --retry 3 "https://download.blender.org/release/Blender4.5/$a" -o "$a" \
 && curl -fsSL "https://download.blender.org/release/Blender4.5/blender-$v.sha256" -o sums \
 && awk -v f="$a" '$2 == f || $2 == "*"f {print}' sums | sha256sum -c - \
 && tar xJf "$a" -C /opt && ln -sfn "/opt/blender-$v-linux-x64/blender" /usr/local/bin/blender \
 && rm -f "$a" sums \
 && blender --version | head -1
