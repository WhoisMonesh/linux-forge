```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/bridge.yaml
sed -i 's|deprecated_ci_target|name: bridge|g' /opt/gitops/flux/bridge.yaml
cat /opt/gitops/flux/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/bridge.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
