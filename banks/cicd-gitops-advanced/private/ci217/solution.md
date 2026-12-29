```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/jade.yaml
sed -i 's|deprecated_ci_target|name: jade|g' /opt/gitops/flux/jade.yaml
cat /opt/gitops/flux/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/jade.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
