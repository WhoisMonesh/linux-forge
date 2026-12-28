# Fix Tomcat Invalid Connector Port (fraud)

Tomcat for `fraud` fails to bind because `/opt/tomcat-fix-fraud/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
