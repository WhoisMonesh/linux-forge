```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/jet.yaml
sed -i 's|deprecated_ci_target|name: jet|g' /opt/gitops/flux/jet.yaml
cat /opt/gitops/flux/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/jet.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
