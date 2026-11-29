FROM python:3.12-slim

WORKDIR /app

# Install uv
RUN pip install uv

# Copy lock file and pyproject
COPY uv.lock pyproject.toml ./

# Sync dependencies
RUN uv sync --frozen

# Copy agent code
COPY main.py .

# Run the agent
ENTRYPOINT ["uv", "run", "agents", "serve", "--name", "coco-sensei", "--send-config"]
