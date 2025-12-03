# Customer CRUD (Java Web + JPA)

This is a Java Web Application (Jakarta EE / Servlet + JSP) that implements CRUD operations for a `Customer` entity using JPA (Hibernate) and PostgreSQL.

## Prerequisites

- **Java JDK 17** or higher.
- **Apache Maven** 3.6+.
- **Apache Tomcat 10.1+** or **Tomcat 11** (Required for Jakarta EE 10 support).
  - *Important:* Do NOT use Tomcat 9 (it uses `javax.*`). This project uses `jakarta.*`.
- **PostgreSQL** Database.

## Database Setup

1. Ensure PostgreSQL is running on port `5432`.
2. Create a database named `postgres` (or update `src/main/resources/META-INF/persistence.xml` to match your DB name).
3. Run the script `actividad-1-create-table.sql` (located in the parent directory) to create the `customer` table.
4. Update Credentials: If your database password is not `postgres`, edit `src/main/resources/META-INF/persistence.xml`:
   ```xml
   <property name="jakarta.persistence.jdbc.user" value="your_user"/>
   <property name="jakarta.persistence.jdbc.password" value="your_password"/>
   ```

## Building the Application

Open a terminal in the **project folder** (`customer-crud`) and run:

```bash
cd customer-crud
mvn clean package
```

This will generate a WAR file in the `target` directory (e.g., `customer-crud.war`).

> **Note:** If you see a "No POM in this directory" error, make sure you `cd` into `customer-crud` first.

## Deploying and Running

### macOS / Linux (Homebrew)

1. **Install Tomcat**:
   ```bash
   brew install tomcat
   ```
   *(Make sure it installs Tomcat 10 or 11)*.

2. **Clean old deployments** (Optional but recommended):
   ```bash
   rm -rf /opt/homebrew/Cellar/tomcat/*/libexec/webapps/customer-crud*
   ```

3. **Deploy the WAR**:
   ```bash
   # Check your Tomcat version path first (e.g., 11.0.14 or 10.1.x)
   cp target/customer-crud.war /opt/homebrew/Cellar/tomcat/*/libexec/webapps/
   ```

4. **Start Tomcat**:
   ```bash
   catalina run
   ```
   *If you get "Address already in use", kill the process on port 8080:* `lsof -ti :8080 | xargs kill -9`

5. **Open Browser**:
   [http://localhost:8080/customer-crud/customers](http://localhost:8080/customer-crud/customers)

### Windows

1. **Download & Install**: Download "Tomcat 10 (Core)" installer from [tomcat.apache.org](https://tomcat.apache.org/).
2. **Deploy**: Copy the `target\customer-crud.war` file to your Tomcat `webapps` folder.
   - Example: `C:\Program Files\Apache Software Foundation\Tomcat 10.1\webapps\`
3. **Start Server**: Run `bin\startup.bat` inside the Tomcat folder.
4. **Open Browser**:
   [http://localhost:8080/customer-crud/customers](http://localhost:8080/customer-crud/customers)

## Troubleshooting

- **HTTP 500 (NoClassDefFoundError: LoopTag)**: This means the JSTL library is missing. Ensure your `pom.xml` includes `jakarta.servlet.jsp.jstl-api` and `jakarta.servlet.jsp.jstl` (already included in this version).
- **HTTP 404 (Not Found)**:
  - The deployment might have failed. Check logs: `logs/catalina.out`.
  - Common cause: Database connection failed at startup. Check `persistence.xml` credentials.
- **Port 8080 in use**: Another Tomcat instance is running. Stop it or kill the process.
