# Development image: Python 3.12 + uv. The repository is bind-mounted at
# /workspace by compose.yaml, so no project files are copied into the image.
FROM python:3.12-slim

# uv binaries from the official image (pin the minor version for reproducibility).
COPY --from=ghcr.io/astral-sh/uv:0.9 /uv /uvx /usr/local/bin/

# Non-root user whose UID/GID match the WSL user, so files created in the
# bind mount (including .venv) are owned by you on the host, not by root.
ARG USER_UID=1000
ARG USER_GID=1000
RUN groupadd --non-unique --gid "${USER_GID}" dev \
    && useradd --non-unique --uid "${USER_UID}" --gid "${USER_GID}" \
       --create-home --shell /bin/bash dev

# Use the image's Python 3.12 instead of downloading one, and copy files from
# the uv cache (in the container home) into .venv on the bind mount.
ENV UV_PYTHON_DOWNLOADS=never \
    UV_LINK_MODE=copy

WORKDIR /workspace
USER dev

# Keep the container running so commands can be run with `docker compose exec`.
CMD ["sleep", "infinity"]
