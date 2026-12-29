```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/meadow.yaml
sed -i 's|deprecated_ci_target|name: meadow|g' /opt/gitops/flux/meadow.yaml
cat /opt/gitops/flux/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/meadow.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
