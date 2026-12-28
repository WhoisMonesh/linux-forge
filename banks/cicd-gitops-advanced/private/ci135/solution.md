```bash
grep -n 'LEGACY_DRIFT_CI135' /opt/gitops/argocd/cipher.yaml
sed -i 's|LEGACY_DRIFT_CI135|name: cipher|g' /opt/gitops/argocd/cipher.yaml
cat /opt/gitops/argocd/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cipher.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
