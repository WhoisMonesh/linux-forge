# Fix Tomcat Insufficient 64m Heap OOM (hr)

Production incident on **`hr`**: `/opt/tomcat-fix-hr/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
