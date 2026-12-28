# Fix Tomcat Insufficient 64m Heap OOM (blog)

Production incident on **`blog`**: `/opt/tomcat-fix-blog/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
