```bash
grep -n 'LEGACY_DRIFT_TC278' /etc/systemd/system/tomcat-helpdesk.service
sed -i 's|LEGACY_DRIFT_TC278|Description=Apache Tomcat for helpdesk|g' /etc/systemd/system/tomcat-helpdesk.service
cat /etc/systemd/system/tomcat-helpdesk.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-helpdesk.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
