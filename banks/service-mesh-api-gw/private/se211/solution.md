```bash
grep -n 'LEGACY_DRIFT_SE211' /etc/kong/routes/crm.yaml
sed -i 's|LEGACY_DRIFT_SE211|name: crm-svc|g' /etc/kong/routes/crm.yaml
cat /etc/kong/routes/crm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
