```bash
grep -n 'LEGACY_DRIFT_SE287' /etc/apisix/upstreams/flow.yaml
sed -i 's|LEGACY_DRIFT_SE287|id: flow-up|g' /etc/apisix/upstreams/flow.yaml
cat /etc/apisix/upstreams/flow.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
