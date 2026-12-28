```bash
grep -n 'LEGACY_DRIFT_TC296' /etc/systemd/system/tomcat-mobile.service
sed -i 's|LEGACY_DRIFT_TC296|Description=Apache Tomcat for mobile|g' /etc/systemd/system/tomcat-mobile.service
cat /etc/systemd/system/tomcat-mobile.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-mobile.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
