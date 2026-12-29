```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/cipher.yaml
sed -i 's|deprecated_ci_target|name: cipher|g' /opt/gitops/flux/cipher.yaml
cat /opt/gitops/flux/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cipher.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
