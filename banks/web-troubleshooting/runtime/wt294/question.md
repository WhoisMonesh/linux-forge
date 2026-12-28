# Fix Tomcat Insufficient 64m Heap OOM (chat)

Tomcat for `chat` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-chat/bin/setenv.sh`.
