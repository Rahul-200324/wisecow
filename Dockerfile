
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    dos2unix \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

WORKDIR /app

COPY wisecow.sh /app/wisecow.sh

RUN dos2unix /app/wisecow.sh && \
    chmod +x /app/wisecow.sh

EXPOSE 4499

CMD ["/bin/bash", "/app/wisecow.sh"]
