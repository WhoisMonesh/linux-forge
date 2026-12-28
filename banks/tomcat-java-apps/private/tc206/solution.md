```bash
grep -n 'LEGACY_DRIFT_TC206' /opt/tomcat-export/conf/tomcat-users.xml
sed -i 's|LEGACY_DRIFT_TC206|username="deploy-export"|g' /opt/tomcat-export/conf/tomcat-users.xml
chmod 0600 /opt/tomcat-export/conf/tomcat-users.xml
cat /opt/tomcat-export/conf/tomcat-users.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-export/conf/tomcat-users.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
