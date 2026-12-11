FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
      python3.12 python3.12-venv python3.12-dev build-essential \
      libpq-dev libldap2-dev libsasl2-dev libxml2-dev libxslt1-dev \
      libjpeg-dev zlib1g-dev libfreetype6-dev libssl-dev libffi-dev \
      postgresql-client-16 fonts-dejavu-core ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN python3.12 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -U pip wheel && \
    pip install --no-cache-dir -r /tmp/requirements.txt

WORKDIR /opt/odoo
EXPOSE 8069
