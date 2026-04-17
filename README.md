# StudentRegister-WebApp
student and course management system built with Java EE

# Student Management System – Separate EJB and Web Modules

A student and course management system built with Java EE, consisting of two independent modules:

- **StudentEJB** – Contains JPA entities, EJB facades, and business logic. Packaged as a `.jar` file.
- **StudentWeb** – Contains Servlets, JSPs, and static resources. Packaged as a `.war` file. It communicates with the EJB module via `@EJB` injection (JNDI).

## Features

- Register courses (name, code, duration)
- Register students (personal details + course assignment)
- Search students by student number
- View all students
- View students by course

## Technology Stack

- Java EE 7 (Servlet, JSP, EJB, JPA)
- GlassFish 4.1.1 (or any Java EE 7 server)
- Database: JavaDB (Derby) – built into GlassFish
- Maven (optional, but recommended)
- HTML5/CSS3 – responsive red/black gradient theme

## Project Structure

### StudentEJB (EJB module)


> **Note:** All JSPs (except the dashboard `index.jsp`) are stored under the `pages/` directory. Servlets forward to these JSPs using `request.getRequestDispatcher("/pages/...")`.

## Prerequisites

- JDK 8 or later
- GlassFish 4.1.1 (or any Java EE 7 server) – running and accessible at `http://localhost:4848`
- A Java IDE (NetBeans, Eclipse, or IntelliJ) – optional but recommended

## Database Setup (JavaDB / Derby)

GlassFish includes JavaDB (Derby). Follow these steps to create a database and a connection pool.

### Step 1: Start JavaDB and create a new database

1. Open GlassFish Admin Console: `http://localhost:4848`
2. Log in (default credentials: admin / no password, or whatever you set).
3. On the left menu, go to **Resources** → **JDBC** → **JDBC Connection Pools**.
4. Click **New** to create a connection pool.
   - **Name**: `DerbyPool` (or any name you prefer)
   - **Resource Type**: `javax.sql.DataSource`
   - **Database Driver Vendor**: `Derby`
   - Click **Next**.
5. In the **Additional Properties** section, set:
   - `databaseName`: `StudentDB` (this will create a new database named StudentDB)
   - `User`: `app`
   - `Password`: `app`
   - `serverName`: `localhost`
   - `portNumber`: `1527`
   - `connectionAttributes`: `;create=true`
6. Click **Finish**.
7. **Test the connection**: select the new pool `DerbyPool` and click **Ping**. You should see "Ping succeeded".

### Step 2: Create a JDBC Resource

1. Still under **Resources** → **JDBC** → **JDBC Resources**.
2. Click **New**.
   - **JNDI Name**: `jdbc/StudentDB` (this must match the name in `persistence.xml`)
   - **Pool Name**: select `DerbyPool` (the pool you just created)
3. Click **OK**.

Now the database is ready. The first time your application runs, JPA will create the tables automatically if you set `javax.persistence.schema-generation.database.action` to `create` in `persistence.xml`.

## Build & Deployment Instructions

### 1. Build the EJB module (StudentEJB)

Open the **StudentEJB** project in your IDE (NetBeans recommended) or use the command line.

**Using NetBeans:**
- Right-click the project → **Clean and Build**.
- The EJB JAR file will be generated in the `dist` folder (e.g., `StudentEJB/dist/StudentEJB.jar`).

**Using Maven (if you have a pom.xml):**
```bash
cd StudentEJB
mvn clean package


2. Add the EJB JAR to the Web module's library
Copy the StudentEJB.jar file (from the dist or target folder of StudentEJB).

Paste it into StudentWeb's library folder. In NetBeans:

Right-click StudentWeb → Properties → Libraries → Add JAR/Folder.

Browse and select the StudentEJB.jar.

Alternatively, manually place the JAR under StudentWeb/src/main/webapp/WEB-INF/lib/.

3. Build the Web module (StudentWeb)
Right-click StudentWeb → Clean and Build.

The WAR file will be generated in the dist folder (e.g., StudentWeb/dist/StudentWeb.war).

4. Deploy the application
Option A – Auto‑deployment (if configured)
Copy StudentWeb.war to glassfish/domains/domain1/autodeploy/.

Wait a few seconds – the application should appear at http://localhost:8080/StudentWeb/.

Option B – Manual deployment via Admin Console (if auto‑deploy fails)
Go to http://localhost:4848.

On the left menu, click Applications.

Click Deploy.

Choose Locate the file to be uploaded, browse and select StudentWeb.war.

Accept the default context root (/StudentWeb).

Click OK.

The application will be deployed. Access it at http://localhost:8080/StudentWeb/.
