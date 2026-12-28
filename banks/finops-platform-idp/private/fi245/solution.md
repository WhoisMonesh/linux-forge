```bash
grep -n 'LEGACY_DRIFT_FI245' /opt/idp/karpenter/mail.yaml
sed -i 's|LEGACY_DRIFT_FI245|name: pool-mail|g' /opt/idp/karpenter/mail.yaml
cat /opt/idp/karpenter/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
