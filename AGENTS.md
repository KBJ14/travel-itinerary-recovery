# Agent Guide

## 개발 환경

- 저장소는 WSL에 있고, Cursor는 WSL 원격으로 이 저장소를 연다.
- Claude Code, Codex, Node.js, npm은 WSL에서 실행한다. 파일은 WSL의 저장소에서 직접 수정한다.
- Python 3.12와 uv는 Docker Compose 서비스 `dev` 안에만 있다. 호스트(WSL)에 Python 패키지나 uv를 설치하지 말고, Python 관련 명령은 아래처럼 `dev` 컨테이너에서 실행한다.
- 저장소 루트는 컨테이너의 `/workspace`에 bind mount되며, 이곳이 작업 디렉터리다.
- 컨테이너는 WSL 사용자와 같은 UID/GID의 `dev` 사용자로 실행되므로 생성된 파일이 root 소유가 되지 않는다.
- 호스트의 인증 파일, API 키, 개인 설정(`~/.claude`, `~/.codex`, `~/.ssh`, `.env` 등)을 컨테이너에 복사하거나 마운트하지 않는다.

## 명령 (WSL의 저장소 루트에서 실행)

| 작업 | 명령 |
| --- | --- |
| 개발 컨테이너 시작 | `docker compose up -d --build dev` |
| 의존성 설치 | `docker compose exec -T dev uv sync --locked` |
| Python 실행 | `docker compose exec -T dev uv run python ...` |
| 의존성 추가 | `docker compose exec -T dev uv add <패키지>` |
| lockfile 갱신 | `docker compose exec -T dev uv lock` |

- 의존성은 `pyproject.toml`과 `uv.lock`으로 관리한다. 두 파일은 함께 커밋한다.
- `pyproject.toml`의 의존성을 직접 고치기보다 `uv add`/`uv remove`를 사용한다.
- uv가 만드는 `.venv`는 저장소 안에 생기지만 Git에서 제외되어 있다. WSL에서 `.venv`의 Python을 직접 실행하지 않는다.
