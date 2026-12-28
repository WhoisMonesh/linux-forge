# Fix Tomcat Insufficient 64m Heap OOM (feed)

Production incident on **`feed`**: `/opt/tomcat-fix-feed/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
