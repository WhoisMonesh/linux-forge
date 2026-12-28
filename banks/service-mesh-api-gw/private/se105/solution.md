```bash
grep -n 'LEGACY_DRIFT_SE105' /opt/mesh/mtls/pa-git.yaml
sed -i 's|LEGACY_DRIFT_SE105|name: git-strict|g' /opt/mesh/mtls/pa-git.yaml
cat /opt/mesh/mtls/pa-git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
