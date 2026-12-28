```bash
grep -n 'LEGACY_DRIFT_SE296' /etc/apisix/upstreams/hook.yaml
sed -i 's|LEGACY_DRIFT_SE296|id: hook-up|g' /etc/apisix/upstreams/hook.yaml
cat /etc/apisix/upstreams/hook.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
