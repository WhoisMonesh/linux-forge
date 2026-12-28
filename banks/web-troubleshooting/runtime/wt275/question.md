# Fix Tomcat Invalid Connector Port (geo)

Tomcat for `geo` fails to bind because `/opt/tomcat-fix-geo/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
