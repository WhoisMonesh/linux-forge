# Fix Tomcat Invalid Connector Port (gateway)

Tomcat for `gateway` fails to bind because `/opt/tomcat-fix-gateway/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
