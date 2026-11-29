FROM python:3.12-slim

WORKDIR /app

# Install uv and the agent
RUN pip install uv && \
    uv pip install mistralai-agents

# Copy files
COPY pyproject.toml main.py ./

# Run the agent
ENTRYPOINT ["agents", "serve", "--name", "coco-sensei"]
