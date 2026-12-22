FROM python:3.11-slim-bookworm
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 HF_HOME=/home/speech/.cache/huggingface
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 ffmpeg \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -u 10001 speech && mkdir -p "$HF_HOME" && chown -R speech /home/speech
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app ./app
COPY main.py .
USER speech
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
