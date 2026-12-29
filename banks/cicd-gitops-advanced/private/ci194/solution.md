```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/cedar.yaml
sed -i 's|deprecated_ci_target|name: cedar|g' /opt/gitops/flux/cedar.yaml
cat /opt/gitops/flux/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cedar.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
