# Small Blender render machine for rented GPUs. Public software only: no code of ours, no keys.
# Any change here needs a new number in image/VERSION and a line in CHANGELOG.md.
FROM ubuntu:22.04@sha256:b000e69a50ff940390233025e7a337fb8469b509e2334fa4d018ac30f3e18cdb
ENV NVIDIA_VISIBLE_DEVICES=all NVIDIA_DRIVER_CAPABILITIES=all
RUN apt-get update -qq \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
      openssh-server ca-certificates curl xz-utils procps python3 python3-pil \
      libgomp1 libice6 libsm6 libxi6 libxrender1 libxkbcommon0 libegl1 libgl1 libvulkan1 \
      libxfixes3 libxxf86vm1 libxrandr2 libxcursor1 \
 && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_*
RUN set -eu; v=4.5.17; a=blender-$v-linux-x64.tar.xz; cd /tmp \
 && curl -fsSL --retry 3 "https://download.blender.org/release/Blender4.5/$a" -o "$a" \
 && curl -fsSL "https://download.blender.org/release/Blender4.5/blender-$v.sha256" -o sums \
 && awk -v f="$a" '$2 == f || $2 == "*"f {print}' sums | sha256sum -c - \
 && tar xJf "$a" -C /opt && ln -sfn "/opt/blender-$v-linux-x64/blender" /usr/local/bin/blender \
 && rm -f "$a" sums \
 && blender --version | head -1
COPY start.sh /start.sh
EXPOSE 22
CMD ["/bin/sh", "/start.sh"]
