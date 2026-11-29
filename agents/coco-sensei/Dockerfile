FROM python:3.12-slim

WORKDIR /app

# Copy all files
COPY pyproject.toml main.py ./

# Install the agent package
RUN pip install mistralai-agents

# Run the agent
ENTRYPOINT ["agents", "serve", "--name", "coco-sensei"]
