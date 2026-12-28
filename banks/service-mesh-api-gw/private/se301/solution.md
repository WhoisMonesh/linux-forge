```bash
grep -n 'LEGACY_DRIFT_SE301' /etc/apisix/upstreams/ing.yaml
sed -i 's|LEGACY_DRIFT_SE301|id: ing-up|g' /etc/apisix/upstreams/ing.yaml
cat /etc/apisix/upstreams/ing.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
