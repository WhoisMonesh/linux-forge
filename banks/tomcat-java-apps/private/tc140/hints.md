Inspect `/opt/tomcat-data/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/dataDS"` without deleting the rest of the file.
