# Single-image build running both the Flask API (:5000) and Node.js server (:3000).
# For larger production deployments, split these into separate containers or use a process supervisor.
FROM python:3.12-slim

WORKDIR /app

# Install Node.js (for frontend static/proxy server) and curl (for healthcheck)
RUN apt-get update && apt-get install -y --no-install-recommends \
    nodejs \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Python backend dependencies
COPY questflow-backend/requirements.txt ./backend/
RUN pip install --no-cache-dir -r ./backend/requirements.txt

# Copy application source
COPY questflow-backend/ ./backend/
COPY questflow-frontend/ ./frontend/
COPY docs/ ./docs/
COPY tests/ ./tests/

ENV PORT=3000
ENV FLASK_PORT=5000
ENV PYTHONUNBUFFERED=1

EXPOSE 3000 5000

CMD ["sh", "-c", "python ./backend/app.py & node ./frontend/server.js"]