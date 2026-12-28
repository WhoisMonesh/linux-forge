```bash
grep -n 'LEGACY_DRIFT_TC218' /opt/tomcat-helpdesk/conf/tomcat-users.xml
sed -i 's|LEGACY_DRIFT_TC218|username="deploy-helpdesk"|g' /opt/tomcat-helpdesk/conf/tomcat-users.xml
chmod 0600 /opt/tomcat-helpdesk/conf/tomcat-users.xml
cat /opt/tomcat-helpdesk/conf/tomcat-users.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-helpdesk/conf/tomcat-users.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
