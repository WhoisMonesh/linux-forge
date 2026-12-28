```bash
grep -n 'LEGACY_DRIFT_SE278' /etc/apisix/upstreams/docs.yaml
sed -i 's|LEGACY_DRIFT_SE278|id: docs-up|g' /etc/apisix/upstreams/docs.yaml
cat /etc/apisix/upstreams/docs.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
