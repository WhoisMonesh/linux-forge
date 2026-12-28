```bash
grep -n 'LEGACY_DRIFT_SE271' /etc/vault/policies/cms.hcl
sed -i 's|LEGACY_DRIFT_SE271|secret/data/cms/*|g' /etc/vault/policies/cms.hcl
cat /etc/vault/policies/cms.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cms.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
