# ai-spot
AI tools for software development

## Copilot development container

Build and start the interactive Copilot CLI session from this directory:

re-build the image without cache, in order to update and re-install all contained packages:
```sh
./build.sh
```

start the copilot container in interactive mode:
```sh
./start.sh
```

Press `Ctrl+C` to stop the session. The container uses Ubuntu 24.04 and
starts in `/workspace`. Compose mounts the host `~/.copilot` configuration,
this repo's `.github` directory, and the parent directory of this repo at
`/workspace/repositories`.
