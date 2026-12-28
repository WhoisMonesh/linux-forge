# Fix Tomcat Insufficient 64m Heap OOM (config)

Tomcat for `config` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-config/bin/setenv.sh`.
