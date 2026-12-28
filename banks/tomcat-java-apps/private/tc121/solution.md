```bash
grep -n 'LEGACY_DRIFT_TC121' /opt/tomcat-accounts/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC121|name="jdbc/accountsDS"|g' /opt/tomcat-accounts/conf/context.xml
grep -n 'context' /opt/tomcat-accounts/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-accounts/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
