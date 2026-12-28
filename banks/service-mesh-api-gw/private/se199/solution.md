```bash
grep -n 'LEGACY_DRIFT_SE199' /etc/kong/routes/boot.yaml
sed -i 's|LEGACY_DRIFT_SE199|name: boot-svc|g' /etc/kong/routes/boot.yaml
cat /etc/kong/routes/boot.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
