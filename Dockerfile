FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /opt/dagster/code_loc_2

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

COPY src ./src
RUN uv sync --frozen --no-dev

ENV PATH="/opt/dagster/code_loc_2/.venv/bin:$PATH"

EXPOSE 3001

CMD ["dagster", "api", "grpc", "--host", "0.0.0.0", "-p", "3001"]