FROM haskell:9.4
WORKDIR /app
RUN stack upgrade
