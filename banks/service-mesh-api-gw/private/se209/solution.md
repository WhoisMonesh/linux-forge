```bash
grep -n 'LEGACY_DRIFT_SE209' /etc/kong/routes/cms.yaml
sed -i 's|LEGACY_DRIFT_SE209|name: cms-svc|g' /etc/kong/routes/cms.yaml
cat /etc/kong/routes/cms.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
