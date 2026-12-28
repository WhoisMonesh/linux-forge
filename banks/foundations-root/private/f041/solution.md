```bash
mkdir -p /srv/ci-artifacts
chown root:docker /srv/ci-artifacts
chmod 1777 /srv/ci-artifacts
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Sticky CI Artifact Drop`. Executing this command enforces the required configuration cleanly.
