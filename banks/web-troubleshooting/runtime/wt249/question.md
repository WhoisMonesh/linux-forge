# Fix Tomcat Invalid Connector Port (blog)

Tomcat for `blog` fails to bind because `/opt/tomcat-fix-blog/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
