```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/orbit.yaml
sed -i 's|legacy_runner_stage|name: orbit|g' /opt/gitops/flux/orbit.yaml
cat /opt/gitops/flux/orbit.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/orbit.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
