```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/theta.yaml
sed -i 's|deprecated_ci_target|name: theta|g' /opt/gitops/flux/theta.yaml
cat /opt/gitops/flux/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/theta.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
