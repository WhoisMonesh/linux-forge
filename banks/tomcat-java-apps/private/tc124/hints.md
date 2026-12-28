Inspect `/opt/tomcat-api/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/apiDS"` without deleting the rest of the file.
