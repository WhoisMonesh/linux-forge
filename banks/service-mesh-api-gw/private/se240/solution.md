```bash
grep -n 'LEGACY_DRIFT_SE240' /etc/kong/routes/inv.yaml
sed -i 's|LEGACY_DRIFT_SE240|name: inv-svc|g' /etc/kong/routes/inv.yaml
cat /etc/kong/routes/inv.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
