# Image Template

This repository is a template for building and publishing Docker images to GitHub Container Registry (GHCR).

## What Child Repositories Usually Edit

- [Dockerfile](Dockerfile): choose a base image and install only what that image needs.
- [README.md](README.md): describe what the image is for and what is installed.

The workflow in [.github/workflows/build-and-push.yml](.github/workflows/build-and-push.yml) tags images as:

- `ghcr.io/<org>/<repo>:latest`
- `ghcr.io/<org>/<repo>:<commit-sha>`

with org and repo names normalized to lowercase.

## Template Conventions

- Keep defaults lean. Only install tools required by almost all use cases.
- Keep `git` installed if the image is intended for Codespaces workflows.
- Do not set a non-root `remoteUser` in [.devcontainer/devcontainer.json](.devcontainer/devcontainer.json) unless that user is created in [Dockerfile](Dockerfile).
- Add language/runtime-specific dependencies only in child repositories.

## Local Image Development

The dev container in [.devcontainer/devcontainer.json](.devcontainer/devcontainer.json) builds from [Dockerfile](Dockerfile), so local testing uses your current Dockerfile changes.

## Notes for This Template Repository

- Keep GitHub Actions disabled in this template repository if you do not want the template itself to publish.
- Child repositories can keep Actions enabled to publish automatically.

# Adapting this README for Child Repositories

It is advised to delete the content of this README and replace it with a description of what the image is for and what is installed. The content above is more relevant to maintainers of the template than to users of child repositories.