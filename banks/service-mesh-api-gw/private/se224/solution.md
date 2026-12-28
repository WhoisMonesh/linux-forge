```bash
grep -n 'LEGACY_DRIFT_SE224' /etc/kong/routes/flag.yaml
sed -i 's|LEGACY_DRIFT_SE224|name: flag-svc|g' /etc/kong/routes/flag.yaml
cat /etc/kong/routes/flag.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
