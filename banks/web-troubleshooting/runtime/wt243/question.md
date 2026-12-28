# Fix Tomcat Invalid Connector Port (analytics)

Tomcat for `analytics` fails to bind because `/opt/tomcat-fix-analytics/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
