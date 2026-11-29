FROM python:3.12-slim

WORKDIR /app

# Install uv and sync dependencies
RUN pip install uv
COPY pyproject.toml .
RUN uv sync --frozen

# Copy agent code
COPY main.py .

# Run the agent
ENTRYPOINT ["uv", "run", "agents", "serve", "--name", "coco-sensei", "--send-config"]
