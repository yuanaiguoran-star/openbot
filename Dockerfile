# ── Stage 1: Build ────────────────────────────────────────────
FROM rust:1.83-slim AS builder

WORKDIR /app
COPY Cargo.toml Cargo.lock ./
COPY src/ src/

RUN cargo build --release --locked && \
    strip target/release/openbot

# ── Stage 2: Runtime (distroless — no shell, no OS, tiny) ────
FROM gcr.io/distroless/cc-debian12

COPY --from=builder /app/target/release/openbot /usr/local/bin/openbot

# Default workspace
VOLUME ["/workspace"]
ENV OPENBOT_WORKSPACE=/workspace

ENTRYPOINT ["openbot"]
CMD ["gateway"]
