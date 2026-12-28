```bash
grep -n 'LEGACY_DRIFT_SE068' /opt/mesh/mtls/pa-arch.yaml
sed -i 's|LEGACY_DRIFT_SE068|name: arch-strict|g' /opt/mesh/mtls/pa-arch.yaml
cat /opt/mesh/mtls/pa-arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
