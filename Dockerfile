FROM haskell:9.10 as builder

WORKDIR /app

COPY stack.yaml package.yaml ./
COPY hbook.cabal ./

RUN stack build --only-dependencies

COPY . .

RUN stack build --copy-bins

FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    libpq-dev \
    ca-certificates \
    netbase \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /root/.local/bin/hbook-exe /usr/local/bin/hbook-exe

EXPOSE 8080

CMD ["hbook-exe"]