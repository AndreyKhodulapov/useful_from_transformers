# syntax=docker/dockerfile:1
FROM python:3.12-slim-bookworm

WORKDIR /app

COPY requirements.txt ./
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY app.py ./
COPY fine_tuned_model/config.json fine_tuned_model/tokenizer.json fine_tuned_model/tokenizer_config.json ./fine_tuned_model/

ARG MODEL_URL=https://media.githubusercontent.com/media/AndreyKhodulapov/useful_from_transformers/8ff70f0fc81d8f9192af9cb153c3408ffd5877cf/fine_tuned_model/model.safetensors
ADD --checksum=sha256:86a80a541a9999017f2242089074c66441fc48c4d77b49d16369e1ff190deea5 \
    ${MODEL_URL} ./fine_tuned_model/model.safetensors

ENV GRADIO_SERVER_NAME=0.0.0.0
EXPOSE 7860
CMD ["python", "app.py"]
