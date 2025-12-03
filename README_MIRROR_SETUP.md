# Mirror Setup Instructions

This repository is set up to mirror `guhakashyap/orky-artifishul-intelligence` to `Rta-Forge/orky-artifishul-intelligence`.

## Initial Setup

1. **Create the repository on GitHub:**
   - Go to https://github.com/Rta-Forge
   - Click "New repository"
   - Name it: `orky-artifishul-intelligence`
   - Do NOT initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Run the setup script:**
   ```bash
   ./setup-mirror.sh
   ```

## Remote Configuration

- **origin**: Points to `Rta-Forge/orky-artifishul-intelligence` (where we push)
- **upstream**: Points to `guhakashyap/orky-artifishul-intelligence` (where we pull from)

## Syncing Updates

To sync updates from the original repository:

```bash
git fetch upstream
git checkout main
git merge upstream/main
git push origin main
```

Or in one command:
```bash
git fetch upstream && git checkout main && git merge upstream/main && git push origin main
```

## Automatic Syncing

You can set up automatic syncing using:
- GitHub Actions (recommended)
- Webhooks
- Cron job on a server

Example GitHub Action workflow (`.github/workflows/sync.yml`):
```yaml
name: Sync from upstream

on:
  schedule:
    - cron: '0 * * * *'  # Every hour
  workflow_dispatch:

jobs:
  sync:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
        with:
          fetch-depth: 0
      - name: Sync from upstream
        run: |
          git remote add upstream https://github.com/guhakashyap/orky-artifishul-intelligence.git || true
          git fetch upstream
          git checkout main
          git merge upstream/main
          git push origin main
```
