```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/crown.yaml
sed -i 's|deprecated_ci_target|name: crown|g' /opt/gitops/flux/crown.yaml
cat /opt/gitops/flux/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/crown.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
