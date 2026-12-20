FROM python:3.13-slim

WORKDIR /app

# fpcalc (Chromaprint) computes audio fingerprints for AcoustID lookups.
RUN apt-get update \
    && apt-get install -y --no-install-recommends libchromaprint-tools \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir aiohttp watchfiles mutagen zhconv

COPY app/ ./
COPY static/ /static/

# Shown in the tagger and served at /tagger/version; set by CI from VERSION and the commit.
ARG VERSION=dev
ARG BUILD=
ARG BUILD_DATE=
ENV APP_VERSION=$VERSION APP_BUILD=$BUILD APP_BUILD_DATE=$BUILD_DATE
LABEL org.opencontainers.image.title="metube-mod" \
      org.opencontainers.image.source="https://github.com/therepos/metube-mod" \
      org.opencontainers.image.version=$VERSION

EXPOSE 3010

CMD ["python", "server.py"]