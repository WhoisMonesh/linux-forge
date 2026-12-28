```bash
grep -n 'LEGACY_DRIFT_SE168' /etc/falco/rules.d/gql.yaml
sed -i 's|LEGACY_DRIFT_SE168|Detect gql Shell|g' /etc/falco/rules.d/gql.yaml
cat /etc/falco/rules.d/gql.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
