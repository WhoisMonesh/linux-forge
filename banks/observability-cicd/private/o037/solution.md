```bash
grep -n 'deprecated_alert_val' /opt/logging/waf-blocks.yml
sed -i 's|deprecated_alert_val|name: waf-blocks|g' /opt/logging/waf-blocks.yml
cat /opt/logging/waf-blocks.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/waf-blocks.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
