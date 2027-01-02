```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/core.yaml
sed -i 's|legacy_runner_stage|name: core|g' /opt/gitops/flux/core.yaml
cat /opt/gitops/flux/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/core.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
