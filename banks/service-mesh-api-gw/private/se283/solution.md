```bash
grep -n 'LEGACY_DRIFT_SE283' /etc/apisix/upstreams/fed.yaml
sed -i 's|LEGACY_DRIFT_SE283|id: fed-up|g' /etc/apisix/upstreams/fed.yaml
cat /etc/apisix/upstreams/fed.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
