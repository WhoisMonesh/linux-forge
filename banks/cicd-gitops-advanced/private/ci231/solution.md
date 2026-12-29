```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/nexus.yaml
sed -i 's|deprecated_ci_target|name: nexus|g' /opt/gitops/flux/nexus.yaml
cat /opt/gitops/flux/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nexus.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
