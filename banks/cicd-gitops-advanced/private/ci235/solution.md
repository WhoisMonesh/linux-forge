```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/oasis.yaml
sed -i 's|legacy_runner_stage|name: oasis|g' /opt/gitops/flux/oasis.yaml
cat /opt/gitops/flux/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/oasis.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
