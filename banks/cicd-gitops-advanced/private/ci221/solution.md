```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/lantern.yaml
sed -i 's|deprecated_ci_target|name: lantern|g' /opt/gitops/flux/lantern.yaml
cat /opt/gitops/flux/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lantern.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
