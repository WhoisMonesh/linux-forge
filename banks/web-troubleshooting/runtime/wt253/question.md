# Fix Tomcat Invalid Connector Port (cdn)

Tomcat for `cdn` fails to bind because `/opt/tomcat-fix-cdn/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
