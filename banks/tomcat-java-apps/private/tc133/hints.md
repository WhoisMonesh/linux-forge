Inspect `/opt/tomcat-cdn/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/cdnDS"` without deleting the rest of the file.
