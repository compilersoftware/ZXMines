# syntax=docker/dockerfile:1

# bas2tap (ZX Spectrum BASIC in ASCII -> TAP), v2.6.
#
# Source: https://github.com/speccyorg/bas2tap
ARG BAS2TAP_COMMIT=a2e7815d0554bd1d73c940ebeffc1269f8779565
ARG BAS2TAP_SHA256=d80fea77af2fe4aff525d60319ca59fa146438a0b6902ecfa187dbd47641fcba

# Build a static bas2tap binary so it can be copied into the final image.
# It is a single C file; flags mirror the upstream Makefile.
FROM debian:bookworm-slim AS bas2tap-build

ARG BAS2TAP_COMMIT
ARG BAS2TAP_SHA256

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /tmp/bas2tap

RUN curl -fsSL -o bas2tap.tar.gz \
        "https://github.com/speccyorg/bas2tap/archive/${BAS2TAP_COMMIT}.tar.gz" \
    && echo "${BAS2TAP_SHA256}  bas2tap.tar.gz" | sha256sum -c - \
    && mkdir src \
    && tar -xzf bas2tap.tar.gz --strip-components=1 -C src

# Exp is a double and the exponent byte is written as "(byte)Exp + 0x81".
# Converting a negative double to an unsigned char is undefined behaviour: it
# wraps around on x86 (as the author expected) but saturates to 0 on arm64,
# which corrupts every number below 1 (e.g. .0015). Convert to int first, and
# fail the build if the line is not found.
RUN cd src \
    && grep -q '(byte)Exp + 0x81' bas2tap.c \
    && sed -i 's/(byte)Exp + 0x81/(byte)((int)Exp + 0x81)/' bas2tap.c \
    && gcc -Wall -O2 -static -o bas2tap bas2tap.c -lm \
    && strip bas2tap

FROM debian:bookworm-slim

# Tool container: bas2tap lives in /usr/local/bin and is invoked explicitly:
#   docker run --rm IMAGE bas2tap ...
# There is no ENTRYPOINT, so adding more tools does not change how the image is
# launched.
COPY --from=bas2tap-build /tmp/bas2tap/src/bas2tap /usr/local/bin/bas2tap
