```bash
grep -n 'LEGACY_DRIFT_TC209' /opt/tomcat-finance/conf/tomcat-users.xml
sed -i 's|LEGACY_DRIFT_TC209|username="deploy-finance"|g' /opt/tomcat-finance/conf/tomcat-users.xml
chmod 0600 /opt/tomcat-finance/conf/tomcat-users.xml
cat /opt/tomcat-finance/conf/tomcat-users.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-finance/conf/tomcat-users.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
