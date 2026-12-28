```bash
grep -n 'LEGACY_DRIFT_TC241' /etc/systemd/system/tomcat-accounts.service
sed -i 's|LEGACY_DRIFT_TC241|Description=Apache Tomcat for accounts|g' /etc/systemd/system/tomcat-accounts.service
cat /etc/systemd/system/tomcat-accounts.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-accounts.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
