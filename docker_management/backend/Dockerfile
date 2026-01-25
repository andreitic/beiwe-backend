ARG PYTHON_VERSION=3.12
ARG PYTHON_SLIM_TAG=3.12-slim

FROM python:${PYTHON_SLIM_TAG} AS beiwe-server-base

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /usr/src/app

COPY ../../requirements.txt .
RUN apt-get update && \
    apt-get install -y git gcc && \
    pip install --upgrade pip && \
    pip wheel --no-cache-dir --no-deps --wheel-dir /usr/src/app/wheels -r requirements.txt

ARG PYTHON_VERSION
FROM python:${PYTHON_VERSION}

ENV APP_HOME=/home/app/web

RUN mkdir -p $APP_HOME && \
    addgroup --system app && adduser --system --group app

WORKDIR $APP_HOME

COPY --from=beiwe-server-base /usr/src/app/wheels /wheels
COPY --from=beiwe-server-base /usr/src/app/requirements.txt .

COPY . $APP_HOME

RUN pip install --upgrade pip && \
    pip install --no-cache /wheels/* && \
    chown -R app:app $APP_HOME

USER app
