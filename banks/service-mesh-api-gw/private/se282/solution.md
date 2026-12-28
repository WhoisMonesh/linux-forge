```bash
grep -n 'LEGACY_DRIFT_SE282' /etc/apisix/upstreams/exp.yaml
sed -i 's|LEGACY_DRIFT_SE282|id: exp-up|g' /etc/apisix/upstreams/exp.yaml
cat /etc/apisix/upstreams/exp.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
