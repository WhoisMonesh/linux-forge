```bash
grep -n 'LEGACY_DRIFT_FI243' /opt/idp/karpenter/kiosk.yaml
sed -i 's|LEGACY_DRIFT_FI243|name: pool-kiosk|g' /opt/idp/karpenter/kiosk.yaml
cat /opt/idp/karpenter/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
