```bash
grep -n 'LEGACY_DRIFT_TC130' /opt/tomcat-booking/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC130|name="jdbc/bookingDS"|g' /opt/tomcat-booking/conf/context.xml
grep -n 'context' /opt/tomcat-booking/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-booking/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
