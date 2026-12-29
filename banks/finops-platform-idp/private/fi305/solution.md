```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/kiosk.yaml
sed -i 's|deprecated_policy_val|team: kiosk|g' /opt/idp/finops/kiosk.yaml
cat /opt/idp/finops/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/kiosk.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
