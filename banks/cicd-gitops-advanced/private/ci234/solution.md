```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/nova.yaml
sed -i 's|deprecated_ci_target|name: nova|g' /opt/gitops/flux/nova.yaml
cat /opt/gitops/flux/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nova.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
