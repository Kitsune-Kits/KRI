FROM python:3.12-slim

WORKDIR /app

RUN pip install mistralai-agents

COPY pyproject.toml main.py ./

ENTRYPOINT ["agents", "serve", "--name", "zaku"]
