```bash
grep -n 'LEGACY_DRIFT_SE297' /etc/apisix/upstreams/hr.yaml
sed -i 's|LEGACY_DRIFT_SE297|id: hr-up|g' /etc/apisix/upstreams/hr.yaml
cat /etc/apisix/upstreams/hr.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
