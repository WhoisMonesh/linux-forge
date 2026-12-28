```bash
grep -n '-Xmx64m' /opt/tomcat-fix-downloads/bin/setenv.sh
sed -i 's|-Xmx64m|-Xmx1024m|g' /opt/tomcat-fix-downloads/bin/setenv.sh
cat /opt/tomcat-fix-downloads/bin/setenv.sh
```

**Root cause & fix:** Replacing `-Xmx64m` with `-Xmx1024m` restores valid configuration (`-Xmx1024m`) without duplicating keys or corrupting the file.
