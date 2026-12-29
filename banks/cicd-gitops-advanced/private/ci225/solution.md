```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/lunar.yaml
sed -i 's|deprecated_ci_target|name: lunar|g' /opt/gitops/flux/lunar.yaml
cat /opt/gitops/flux/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lunar.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
