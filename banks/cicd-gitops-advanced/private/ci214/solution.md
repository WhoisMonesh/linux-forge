```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/helix.yaml
sed -i 's|legacy_runner_stage|name: helix|g' /opt/gitops/flux/helix.yaml
cat /opt/gitops/flux/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/helix.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
