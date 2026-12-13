FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    HF_HUB_DISABLE_TELEMETRY=1 \
    ASR_MODEL_PATH=/app/local_transcription/models/base \
    EMOTION_PYTHON=/opt/venv-emotion/bin/python \
    LD_LIBRARY_PATH=/opt/venv-asr/lib/python3.12/site-packages/nvidia/cublas/lib:/opt/venv-asr/lib/python3.12/site-packages/nvidia/cudnn/lib

RUN apt-get update \
    && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY local_transcription/requirements.txt local_transcription/requirements-gpu.txt local_transcription/requirements-emotion.txt /tmp/requirements/

RUN python -m venv /opt/venv-asr \
    && /opt/venv-asr/bin/pip install --upgrade pip \
    && cd /tmp/requirements \
    && /opt/venv-asr/bin/pip install -r requirements-gpu.txt

RUN python -m venv /opt/venv-emotion \
    && /opt/venv-emotion/bin/pip install --upgrade pip \
    && /opt/venv-emotion/bin/pip install --index-url https://download.pytorch.org/whl/cu118 torch==2.4.1 \
    && /opt/venv-emotion/bin/pip install -r /tmp/requirements/requirements-emotion.txt

COPY . /app

RUN test -s /app/whisper_ser_deployment/encoder/model.safetensors \
    || (echo "Missing whisper_ser_deployment/encoder/model.safetensors. Restore the emotion encoder weights before building." >&2 && exit 1)

RUN cd /app/local_transcription \
    && /opt/venv-asr/bin/python prepare_model.py

WORKDIR /app/local_transcription
EXPOSE 7860

CMD ["/opt/venv-asr/bin/uvicorn", "app:app", "--host", "0.0.0.0", "--port", "7860", "--ws-max-size", "384000"]
