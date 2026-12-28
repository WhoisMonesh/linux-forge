```bash
grep -n 'LEGACY_DRIFT_SE269' /etc/apisix/upstreams/ci.yaml
sed -i 's|LEGACY_DRIFT_SE269|id: ci-up|g' /etc/apisix/upstreams/ci.yaml
cat /etc/apisix/upstreams/ci.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
