```bash
grep -n 'LEGACY_DRIFT_SR022' /opt/chaos/pod/cli.yaml
sed -i 's|LEGACY_DRIFT_SR022|name: kill-cli|g' /opt/chaos/pod/cli.yaml
cat /opt/chaos/pod/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
