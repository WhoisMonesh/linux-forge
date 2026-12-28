```bash
grep -n 'LEGACY_DRIFT_TC113' /opt/tomcat-media/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC113|-Xmx1536m|g' /opt/tomcat-media/bin/setenv.sh
chmod +x /opt/tomcat-media/bin/setenv.sh
ls -l /opt/tomcat-media/bin/setenv.sh && head -n 25 /opt/tomcat-media/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-media/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
