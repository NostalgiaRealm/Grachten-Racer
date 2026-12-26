# Releasing

1. Version in `package.json`, a section in `CHANGELOG.md`, notes in `docs/releases/VERSION.md`. Commit.
2. `npm run build`, the checks of [AGENTS.md](../AGENTS.md#checks), `npm run desktop:win`, `npm run desktop:linux`, and both Windows packages under Wine.
3. `tools/package-release.sh`: collects the files in `release/VERSION/` with the web build, the source and `SHA256SUMS.txt`.
4. Tag `vVERSION`, push to both hosts, make a draft release on GitHub, run the workflow *macOS release packages* for the tag. When it says "The job was not acquired by Runner of type hosted", GitHub had no Mac free: `gh run rerun ID --failed` until it has one (1.0.1 needed several hours).
5. `tools/publish-release.sh VERSION`: fetches the macOS packages, uploads everything to GitHub and GitLab, and compares every file there without signing in.
6. Website: [hosting.md](hosting.md).
