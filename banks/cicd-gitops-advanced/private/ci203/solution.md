```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/edge.yaml
sed -i 's|deprecated_ci_target|name: edge|g' /opt/gitops/flux/edge.yaml
cat /opt/gitops/flux/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/edge.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
