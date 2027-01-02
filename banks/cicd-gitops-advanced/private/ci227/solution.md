```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/meadow.yaml
sed -i 's|legacy_runner_stage|name: meadow|g' /opt/gitops/flux/meadow.yaml
cat /opt/gitops/flux/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/meadow.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
