FROM rust:1.85-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends zip \
 && rustup target add wasm32-unknown-unknown

WORKDIR /plugin
COPY Cargo.toml ./
COPY src ./src
RUN cargo build --release --target wasm32-unknown-unknown

COPY manifest.json AGENTS.md ./
RUN cp target/wasm32-unknown-unknown/release/s3_storage.wasm plugin.wasm \
 && zip -j s3-storage.oxid manifest.json plugin.wasm AGENTS.md

FROM scratch
COPY --from=build /plugin/s3-storage.oxid /
