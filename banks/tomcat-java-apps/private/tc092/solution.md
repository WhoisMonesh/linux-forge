```bash
grep -n '-Xmx128m' /opt/tomcat-forum/bin/setenv.sh
sed -i 's|-Xmx128m|-Xmx2304m|g' /opt/tomcat-forum/bin/setenv.sh
chmod +x /opt/tomcat-forum/bin/setenv.sh
ls -l /opt/tomcat-forum/bin/setenv.sh && head -n 25 /opt/tomcat-forum/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-forum/bin/setenv.sh` contained a drifted/misconfigured value (`-Xmx128m`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
