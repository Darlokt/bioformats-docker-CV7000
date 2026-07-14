# syntax=docker/dockerfile:1

ARG BIOFORMATS2RAW_VERSION=0.13.0-CV7000-SNAPSHOT

FROM eclipse-temurin:17-jre-noble AS unpack

ARG BIOFORMATS2RAW_VERSION
ARG RELEASE_ARCHIVE=bioformats2raw-0.13.0-CV7000-SNAPSHOT.zip

RUN apt-get update \
    && apt-get install --yes --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*

COPY bioformats2raw-release/${RELEASE_ARCHIVE} /tmp/${RELEASE_ARCHIVE}
COPY bioformats2raw-release/SHA256SUMS /tmp/SHA256SUMS

WORKDIR /tmp
RUN sha256sum -c SHA256SUMS \
    && unzip -q "${RELEASE_ARCHIVE}" -d /opt \
    && mv "/opt/bioformats2raw-${BIOFORMATS2RAW_VERSION}" /opt/bioformats2raw \
    && chmod -R a+rX /opt/bioformats2raw \
    && chmod +x /opt/bioformats2raw/bin/bioformats2raw \
    && test -x /opt/bioformats2raw/bin/bioformats2raw

FROM eclipse-temurin:17-jre-noble

ARG BIOFORMATS2RAW_VERSION
ARG OCI_SOURCE

LABEL org.opencontainers.image.title="bioformats2raw CV7000" \
      org.opencontainers.image.description="bioformats2raw packaged as an OCI image for CV7000 workflows" \
      org.opencontainers.image.version="${BIOFORMATS2RAW_VERSION}" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.source="${OCI_SOURCE}"

COPY --from=unpack /opt/bioformats2raw /opt/bioformats2raw

RUN ln -s /opt/bioformats2raw/bin/bioformats2raw /usr/local/bin/bioformats2raw

ENV PATH="/opt/bioformats2raw/bin:${PATH}"

WORKDIR /work

ENTRYPOINT []

CMD ["bioformats2raw", "--help"]
