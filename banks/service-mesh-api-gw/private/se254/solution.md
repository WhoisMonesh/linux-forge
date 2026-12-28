```bash
grep -n 'LEGACY_DRIFT_SE254' /etc/apisix/upstreams/arch.yaml
sed -i 's|LEGACY_DRIFT_SE254|id: arch-up|g' /etc/apisix/upstreams/arch.yaml
cat /etc/apisix/upstreams/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
