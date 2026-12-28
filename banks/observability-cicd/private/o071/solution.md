```bash
mkdir -p /opt/cicd/.github/workflows
cat <<'EOF' > /opt/cicd/.github/workflows/docs-publish.yml
name: docs-publish
on: [push]
jobs:
  run:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
EOF
```
