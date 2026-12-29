```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/mercury.yaml
sed -i 's|deprecated_ci_target|name: mercury|g' /opt/gitops/flux/mercury.yaml
cat /opt/gitops/flux/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/mercury.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
