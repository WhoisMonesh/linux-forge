```bash
grep -n 'LEGACY_DRIFT_SE192' /etc/kong/routes/arch.yaml
sed -i 's|LEGACY_DRIFT_SE192|name: arch-svc|g' /etc/kong/routes/arch.yaml
cat /etc/kong/routes/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
