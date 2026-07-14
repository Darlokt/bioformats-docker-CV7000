# bioformats2raw CV7000 container

This repository packages the checked-in CV7000 build of bioformats2raw
`0.13.0-CV7000-SNAPSHOT` as a single-platform OCI image.

## Use the published image

```bash
docker pull ghcr.io/darlokt/bioformats2raw-cv7000:0.13.0-cv7000-snapshot
docker run --rm \
  ghcr.io/darlokt/bioformats2raw-cv7000:0.13.0-cv7000-snapshot \
  bioformats2raw --help
```

The image targets `linux/amd64`, uses Java 17, and has no restrictive
entrypoint so it can be used by Nextflow.

## Build locally

```bash
(cd bioformats2raw-release && sha256sum -c SHA256SUMS)
docker build --platform linux/amd64 \
  --build-arg OCI_SOURCE=https://github.com/Darlokt/bioformats-docker-CV7000 \
  --tag bioformats2raw-cv7000:0.13.0-cv7000-snapshot .
docker run --rm bioformats2raw-cv7000:0.13.0-cv7000-snapshot java -version
docker run --rm bioformats2raw-cv7000:0.13.0-cv7000-snapshot bioformats2raw --help
```

The application is installed at `/opt/bioformats2raw`; use `/work` for mounted
inputs and outputs.

## Publish

Run the **Publish OCI image** workflow manually from GitHub Actions. It builds
and publishes:

```text
ghcr.io/darlokt/bioformats2raw-cv7000:0.13.0-cv7000-snapshot
```

The workflow uses the repository `GITHUB_TOKEN`, publishes OCI media types, and
does not update a `latest` tag.
