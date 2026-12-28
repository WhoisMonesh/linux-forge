Inspect `/opt/tomcat-gateway/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/gatewayDS"` without deleting the rest of the file.
