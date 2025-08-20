FROM postgres:16

RUN apt-get update \
    && apt-get install -y build-essential postgresql-server-dev-16 git \
    && git clone https://github.com/postgresml/postgresml.git /tmp/postgresml \
    && cd /tmp/postgresml \
    && make && make install \
    && rm -rf /var/lib/apt/lists/*
