```bash
grep -n 'LEGACY_DRIFT_SE233' /etc/kong/routes/ha.yaml
sed -i 's|LEGACY_DRIFT_SE233|name: ha-svc|g' /etc/kong/routes/ha.yaml
cat /etc/kong/routes/ha.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
