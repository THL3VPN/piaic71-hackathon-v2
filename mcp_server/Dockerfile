# [Task]: T017
# [From]: specs/021-build-local-images/spec.md §Requirements
FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    UV_LINK_MODE=copy \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen

COPY mcp_server ./mcp_server
COPY src ./src

ENV PYTHONPATH=/app

EXPOSE 9000

CMD ["uv", "run", "python", "mcp_server/app.py"]
