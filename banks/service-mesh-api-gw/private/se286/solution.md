```bash
grep -n 'LEGACY_DRIFT_SE286' /etc/apisix/upstreams/flag.yaml
sed -i 's|LEGACY_DRIFT_SE286|id: flag-up|g' /etc/apisix/upstreams/flag.yaml
cat /etc/apisix/upstreams/flag.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
