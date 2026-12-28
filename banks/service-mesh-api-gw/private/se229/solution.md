```bash
grep -n 'LEGACY_DRIFT_SE229' /etc/kong/routes/git.yaml
sed -i 's|LEGACY_DRIFT_SE229|name: git-svc|g' /etc/kong/routes/git.yaml
cat /etc/kong/routes/git.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
