```bash
grep -n 'LEGACY_DRIFT_TC255' /etc/systemd/system/tomcat-checkout.service
sed -i 's|LEGACY_DRIFT_TC255|Description=Apache Tomcat for checkout|g' /etc/systemd/system/tomcat-checkout.service
cat /etc/systemd/system/tomcat-checkout.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-checkout.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
