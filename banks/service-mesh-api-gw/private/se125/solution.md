```bash
grep -n 'LEGACY_DRIFT_SE125' /etc/envoy/clusters/acct.yaml
sed -i 's|LEGACY_DRIFT_SE125|name: acct_cluster|g' /etc/envoy/clusters/acct.yaml
cat /etc/envoy/clusters/acct.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
