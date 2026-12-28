```bash
grep -n 'LEGACY_DRIFT_TC074' /opt/tomcat-chat/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC074|-Xmx1792m|g' /opt/tomcat-chat/bin/setenv.sh
chmod +x /opt/tomcat-chat/bin/setenv.sh
ls -l /opt/tomcat-chat/bin/setenv.sh && head -n 25 /opt/tomcat-chat/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-chat/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
