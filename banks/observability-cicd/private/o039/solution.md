```bash
grep -n 'LEGACY_DRIFT_O039' /opt/logging/api-gateway.yml
sed -i 's|LEGACY_DRIFT_O039|name: api-gateway|g' /opt/logging/api-gateway.yml
cat /opt/logging/api-gateway.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/api-gateway.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
