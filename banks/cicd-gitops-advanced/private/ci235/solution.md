```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/oasis.yaml
sed -i 's|deprecated_ci_target|name: oasis|g' /opt/gitops/flux/oasis.yaml
cat /opt/gitops/flux/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/oasis.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
