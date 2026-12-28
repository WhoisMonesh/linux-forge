# Fix Tomcat Invalid Connector Port (forum)

Tomcat for `forum` fails to bind because `/opt/tomcat-fix-forum/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
