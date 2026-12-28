```bash
grep -n 'LEGACY_DRIFT_TC178' /opt/tomcat-oauth/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC178|name="jdbc/oauthDS"|g' /opt/tomcat-oauth/conf/context.xml
grep -n 'context' /opt/tomcat-oauth/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-oauth/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
