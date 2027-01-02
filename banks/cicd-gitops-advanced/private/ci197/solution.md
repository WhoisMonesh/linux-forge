```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/cobalt.yaml
sed -i 's|legacy_runner_stage|name: cobalt|g' /opt/gitops/flux/cobalt.yaml
cat /opt/gitops/flux/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cobalt.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
