# Анализ тональности с BERT

## Описание

Проект по анализу тональности англоязычных текстов. Демо на Gradio определяет, положительный текст или отрицательный, и показывает вероятность каждого класса.

## Структура

- [`fine_tuned_model/`](fine_tuned_model/) — дообученная модель BERT и её токенизатор.
- [`app.py`](app.py) — демо-приложение на Gradio.
- [`reports/error_analysis.txt`](reports/error_analysis.txt) — анализ ошибок модели.
- [`reports/comparison_results.txt`](reports/comparison_results.txt) — сравнение дообученной и базовой моделей.

## Запуск демо

Соберите и запустите демо на Gradio через Docker из корня проекта. После публикации весов в Git LFS Docker скачает и проверит их при сборке.

```bash
docker build -t bert-demo .
docker run --rm -p 127.0.0.1:7860:7860 bert-demo
```

Откройте <http://127.0.0.1:7860>.

## Результаты

### Дообученная модель (fine-tuned)

- F1 (macro) — 0,9256.
- Accuracy — 0,9257.

### Базовая модель (baseline)

- F1 (macro) — 0,8615.
- Accuracy — 0,8616.

**Улучшение F1 (macro) относительно базовой модели — 7,44%.**

## Использование в коде

Для запуска примера установите зависимости командой `python -m pip install -r requirements.txt` и скачайте веса в каталог `fine_tuned_model/` командой `git lfs pull` после их публикации.

```python
import torch
from transformers import AutoModelForSequenceClassification, AutoTokenizer

model = AutoModelForSequenceClassification.from_pretrained("./fine_tuned_model")
tokenizer = AutoTokenizer.from_pretrained("./fine_tuned_model")

inputs = tokenizer("I loved this movie.", return_tensors="pt", truncation=True, max_length=128)
with torch.no_grad():
    outputs = model(**inputs)
pred = torch.argmax(outputs.logits, dim=1)
```

## Требования

- Docker для запуска демо в контейнере.
- Python 3.12 для локального запуска.
- `transformers`, `torch` и `numpy` для работы модели, `gradio` для демо. Версии указаны в [requirements.txt](requirements.txt).
