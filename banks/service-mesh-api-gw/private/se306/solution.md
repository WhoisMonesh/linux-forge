```bash
grep -n 'LEGACY_DRIFT_SE306' /etc/apisix/upstreams/log.yaml
sed -i 's|LEGACY_DRIFT_SE306|id: log-up|g' /etc/apisix/upstreams/log.yaml
cat /etc/apisix/upstreams/log.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
