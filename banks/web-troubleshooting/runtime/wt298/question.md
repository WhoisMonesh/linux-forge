# Fix Tomcat Insufficient 64m Heap OOM (crm)

Tomcat for `crm` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-crm/bin/setenv.sh`.
