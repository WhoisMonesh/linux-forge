```bash
grep -n 'LEGACY_DRIFT_SE195' /etc/kong/routes/bak.yaml
sed -i 's|LEGACY_DRIFT_SE195|name: bak-svc|g' /etc/kong/routes/bak.yaml
cat /etc/kong/routes/bak.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
