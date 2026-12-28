```bash
grep -n 'LEGACY_DRIFT_SE264' /etc/apisix/upstreams/calc.yaml
sed -i 's|LEGACY_DRIFT_SE264|id: calc-up|g' /etc/apisix/upstreams/calc.yaml
cat /etc/apisix/upstreams/calc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
