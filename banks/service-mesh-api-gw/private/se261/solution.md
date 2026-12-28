```bash
grep -n 'LEGACY_DRIFT_SE261' /etc/apisix/upstreams/boot.yaml
sed -i 's|LEGACY_DRIFT_SE261|id: boot-up|g' /etc/apisix/upstreams/boot.yaml
cat /etc/apisix/upstreams/boot.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
