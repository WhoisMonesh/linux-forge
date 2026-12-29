```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/fusion.yaml
sed -i 's|deprecated_ci_target|name: fusion|g' /opt/gitops/flux/fusion.yaml
cat /opt/gitops/flux/fusion.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/fusion.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
