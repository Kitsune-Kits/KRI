FROM python:3.12-slim
WORKDIR /app
RUN pip install uv
COPY pyproject.toml .
COPY main.py .
RUN uv sync --frozen
ENTRYPOINT ["uv", "run", "agents", "serve", "--name", "coco-sensei", "--send-config"]
