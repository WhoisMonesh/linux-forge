# Fix Tomcat Insufficient 64m Heap OOM (flags)

Production incident on **`flags`**: `/opt/tomcat-fix-flags/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
