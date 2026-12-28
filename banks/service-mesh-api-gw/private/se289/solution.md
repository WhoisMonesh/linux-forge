```bash
grep -n 'LEGACY_DRIFT_SE289' /etc/apisix/upstreams/fw.yaml
sed -i 's|LEGACY_DRIFT_SE289|id: fw-up|g' /etc/apisix/upstreams/fw.yaml
cat /etc/apisix/upstreams/fw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
