```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/legacy.yaml
sed -i 's|deprecated_ci_target|name: legacy|g' /opt/gitops/flux/legacy.yaml
cat /opt/gitops/flux/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/legacy.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
