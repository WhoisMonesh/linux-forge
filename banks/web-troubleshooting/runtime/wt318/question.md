# Fix Tomcat Insufficient 64m Heap OOM (helpdesk)

Tomcat for `helpdesk` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-helpdesk/bin/setenv.sh`.
