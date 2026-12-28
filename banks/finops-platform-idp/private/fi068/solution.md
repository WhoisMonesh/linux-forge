```bash
grep -n 'LEGACY_DRIFT_FI068' /opt/idp/crossplane/arch.yaml
sed -i 's|LEGACY_DRIFT_FI068|name: arch-db|g' /opt/idp/crossplane/arch.yaml
cat /opt/idp/crossplane/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
