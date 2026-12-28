```bash
grep -n 'LEGACY_DRIFT_SE288' /etc/apisix/upstreams/form.yaml
sed -i 's|LEGACY_DRIFT_SE288|id: form-up|g' /etc/apisix/upstreams/form.yaml
cat /etc/apisix/upstreams/form.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
