FROM python:3.11-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       build-essential \
       git \
       libpq-dev \
       curl \
    && rm -rf /var/lib/apt/lists/* \
    && git config --global --add safe.directory '*'

RUN curl -LsSf https://astral.sh/uv/install.sh | sh && \
    mv /root/.local/bin/uv /usr/local/bin/uv

COPY pyproject.toml .python-version uv.lock ./

RUN uv sync --frozen

COPY app ./app

ENV DBT_ARTIFACTS_PATH=/app/data/artifacts
ENV BACKEND_PORT=8000
ENV PATH="/app/.venv/bin:$PATH"

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
