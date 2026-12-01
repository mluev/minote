# Contributing to Minote

Use [GitHub Issues](https://github.com/romaluev/minote/issues) for bugs and feature requests. Include the Minote build, OS version, and the smallest example someone else can reproduce. For layout or Markdown rendering, a sample `.md` file and a screenshot help. Replace private note content with sample text before attaching it.

Report security issues through the [private reporting process](SECURITY.md).

## Local development

See the [installation guide](docs/install.md) for toolchain setup and the [architecture guide](docs/architecture.md) to find the relevant code.

```bash
scripts/test.sh --no-parallel
scripts/build-app.sh --debug --run
```

For iOS UI checks, generate the Xcode project, select the `Minote-iOS` scheme, and run its tests against an installed iPhone simulator. CI runs the unit tests and builds the Mac and iOS targets on pull requests.

## Pull requests

Keep each change focused and describe the user-visible behavior it changes. In the pull request, include the checks you ran and screenshots for visible UI changes. Update the relevant guide and the [changelog](CHANGELOG.md) when behavior changes. Submit work you can contribute under Minote's [MIT License](LICENSE).

Discuss code and ideas respectfully. Keep reports factual, welcome questions, and avoid personal attacks or sharing someone else's private information.
