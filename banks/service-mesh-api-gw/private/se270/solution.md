```bash
grep -n 'LEGACY_DRIFT_SE270' /etc/apisix/upstreams/cli.yaml
sed -i 's|LEGACY_DRIFT_SE270|id: cli-up|g' /etc/apisix/upstreams/cli.yaml
cat /etc/apisix/upstreams/cli.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
