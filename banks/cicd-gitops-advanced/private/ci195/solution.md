```bash
grep -n 'LEGACY_DRIFT_CI195' /opt/gitops/flux/cipher.yaml
sed -i 's|LEGACY_DRIFT_CI195|name: cipher|g' /opt/gitops/flux/cipher.yaml
cat /opt/gitops/flux/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cipher.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
