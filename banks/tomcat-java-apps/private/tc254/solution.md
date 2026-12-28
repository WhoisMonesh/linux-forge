```bash
grep -n 'LEGACY_DRIFT_TC254' /etc/systemd/system/tomcat-chat.service
sed -i 's|LEGACY_DRIFT_TC254|Description=Apache Tomcat for chat|g' /etc/systemd/system/tomcat-chat.service
cat /etc/systemd/system/tomcat-chat.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-chat.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
