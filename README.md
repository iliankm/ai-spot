# ai-spot
AI tools for software development

## Run locally

Install and authenticate the GitHub Copilot CLI, then run it from this
repository so it can load the agents, instructions, and skills in `.github`:

```sh
npm install --global @github/copilot
copilot
```

Install and authenticate the GitHub CLI (`gh auth login`) as well if your
workflow needs GitHub CLI/API operations.

## Environment variables

- `GH_TOKEN` — optional when GitHub CLI authentication is already configured;
  set this to a GitHub token when tools or workflows need token-based
  authentication without `gh auth login`.
- `GH_REPOS_FOR_COORDINATOR` — required only when using the coordinator agent.
  Set it to the exact `owner/repository` identities the coordinator is allowed
  to manage. For example:

```sh
export GH_REPOS_FOR_COORDINATOR="owner/repository"
```

- `COPILOT_HOME` — optional path for Copilot's home directory. The custom
  agents use `$COPILOT_HOME/docs/` for generated task documentation; set it to
  a writable directory if you want to choose where those files are stored.

Keep tokens out of the repository; configure them in your local shell or
approved secret manager.
