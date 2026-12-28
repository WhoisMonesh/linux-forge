# Fix Tomcat Insufficient 64m Heap OOM (finance)

Tomcat for `finance` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-finance/bin/setenv.sh`.
