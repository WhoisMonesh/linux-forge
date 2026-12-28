```bash
grep -n 'LEGACY_DRIFT_SE273' /etc/apisix/upstreams/crm.yaml
sed -i 's|LEGACY_DRIFT_SE273|id: crm-up|g' /etc/apisix/upstreams/crm.yaml
cat /etc/apisix/upstreams/crm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
