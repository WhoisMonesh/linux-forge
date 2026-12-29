```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/orbit.yaml
sed -i 's|deprecated_ci_target|name: orbit|g' /opt/gitops/flux/orbit.yaml
cat /opt/gitops/flux/orbit.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/orbit.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
