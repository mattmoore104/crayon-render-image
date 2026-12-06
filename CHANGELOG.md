# Image versions

Each version is published once as `ghcr.io/mattmoore104/blender-render:vN` and never overwritten. Renters pin the exact digest. Rolling back means pinning the previous digest.

- **v1**: small Ubuntu 22.04 base, Blender 4.5.17 (checksum verified), the graphics libraries it needs, key-only sign-in.
- Before v1: the `4.5.17` tag, built on a 10 GB base. Not used.
