```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/jet.yaml
sed -i 's|legacy_runner_stage|name: jet|g' /opt/gitops/flux/jet.yaml
cat /opt/gitops/flux/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/jet.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
