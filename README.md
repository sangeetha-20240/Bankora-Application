# Bankora – Banking Management System

Bankora is a web-based banking management application built using Java, JSP, Servlets, JDBC and MySQL. The uploaded source code follows the Model–View–Controller (MVC) pattern and separates request handling, database operations and application data models.

## Project Features

The Java source files in the uploaded project implement the following functionality:

### Customer
- Customer registration and login
- Customer dashboard data retrieval
- View and update customer profile information
- Create and view bank account information
- Deposit money
- Withdraw money
- Transfer money between accounts
- View transaction history
- Submit service requests and view submitted requests

### Administrator
- Admin dashboard data retrieval
- View customer information
- View and manage bank account information
- View transaction information
- View and respond to customer requests
- View and update admin profile information

> Feature availability in the running application depends on the corresponding JSP pages and database tables being present and configured. The uploaded ZIP contains Java source files only; it does not include the JSP pages or a database export.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java | Application programming |
| JSP | Presentation layer |
| Jakarta Servlets | Request handling and application control |
| JDBC | Database connectivity |
| MySQL | Relational database |
| Apache Tomcat 11 | Web application server |
| HTML, CSS, Bootstrap | User interface (as used by the application pages) |
| Eclipse IDE | Suggested development environment |

## Architecture

The application uses the MVC design pattern:

- **Model:** Java classes that represent application data, such as `User`, `Account`, `CustomerProfile`, `CustomerRequest` and `Transaction`.
- **View:** JSP pages that display forms, dashboards and application information. These pages were not included in the uploaded ZIP.
- **Controller:** Jakarta Servlet classes that receive HTTP requests, validate input and coordinate application operations.
- **DAO (Data Access Object):** Classes that contain JDBC operations for reading and updating MySQL data.
- **Utility:** `DbConnection.java` creates the MySQL database connection.

## Project Structure

The uploaded ZIP contains the following Java source structure:

```text
Bankora/
├── controller/
│   ├── AccountController.java
│   ├── AdminCustomerRequestsController.java
│   ├── AdminDashboardController.java
│   ├── AdminProfileController.java
│   ├── AdminRequestController.java
│   ├── AdminRequestResponseController.java
│   ├── AdminTransactionsController.java
│   ├── CreateAccountController.java
│   ├── CustomerDashboardController.java
│   ├── CustomerListController.java
│   ├── CustomerProfileController.java
│   ├── CustomerRequestController.java
│   ├── DepositeController.java
│   ├── EditProfileController.java
│   ├── LoginController.java
│   ├── LogoutController.java
│   ├── ManageBankAccountsController.java
│   ├── ProfileSaveController.java
│   ├── RegisterController.java
│   ├── TransactionHistoryController.java
│   ├── TransferController.java
│   └── WithDrawController.java
├── Dao/
│   ├── AdminProfileDao.java
│   ├── CustomerAccountDao.java
│   ├── CustomerDashboardDao.java
│   ├── CustomerRequestDao.java
│   ├── CustomerTransactionHistoryDao.java
│   ├── Daointerfcae.java
│   ├── DepositeDao.java
│   ├── TransactionDao.java
│   ├── TransferDao.java
│   ├── UserDao.java
│   └── withdrawDao.java
├── Model/
│   ├── Account.java
│   ├── CustomerProfile.java
│   ├── CustomerRequest.java
│   ├── Transaction.java
│   └── User.java
└── utily/
    └── DbConnection.java
```

The Java package declarations use names such as `com.controller`, `com.Dao`, `com.Model` and `com.utily`. Keep the source files in matching Java package folders in the IDE project.

## Database Configuration

The connection utility in the uploaded source code uses:

- Database: `bankingsystem`
- Host: `localhost`
- Port: `3306`
- MySQL username currently configured: `root`
- MySQL password currently configured: `root`
- JDBC driver: `com.mysql.cj.jdbc.Driver`

The connection URL is:

```text
jdbc:mysql://localhost:3306/bankingsystem
```

### Configure the database

1. Install and start MySQL Server.
2. Create a database named `bankingsystem`.
3. Create the tables required by the DAO classes.
4. Add the MySQL Connector/J JAR to the web application's library/build path.
5. Update the username and password in `utily/DbConnection.java` to match your local MySQL configuration.

The DAO source refers to these database tables:

- `users`
- `customer_profile`
- `accounts`
- `transactions`
- `customer_requests`

**Important:** The SQL `CREATE TABLE` statements and sample data were not present in the uploaded ZIP. Column definitions and relationships must be taken from your actual database or SQL script; they are not reproduced here.

## How to Run the Project

The following is the general setup process for the supplied Java web application:

1. Install the JDK, Eclipse IDE for Enterprise Java and Web Developers, Apache Tomcat 11 and MySQL Server.
2. Open Eclipse and import or create the Bankora Dynamic Web Project.
3. Place the Java files in their matching packages under the Java source folder.
4. Add the JSP pages and other web resources from your complete project.
5. Add the MySQL Connector/J library to the project build path and deployment assembly.
6. Create and configure the `bankingsystem` database.
7. Check the connection details in `DbConnection.java`.
8. Configure Apache Tomcat 11 in Eclipse and add the Bankora project to the server.
9. Start Tomcat and open the application's context path in your browser.

The previously used application context path was:

```text
http://localhost:8080/BankoraApplication/
```

Use the actual context path configured in your Eclipse/Tomcat project if it is different. The JSP entry page and deployment configuration were not included in this ZIP, so the exact startup URL and page cannot be confirmed from the uploaded files alone.

## Servlet Endpoints

The uploaded controller source declares these servlet mappings:

| Function | Servlet mapping |
|---|---|
| Registration | `/RegisterController` |
| Login | `/LoginController` |
| Logout | `/LogoutController` |
| Customer dashboard | `/CustomerDashboardController` |
| Customer profile | `/CustomerProfileController` |
| Save profile | `/ProfileSaveController` |
| Edit profile | `/EditProfileController` |
| Account details | `/AccountController` |
| Create account | `/CreateAccountController` |
| Deposit | `/DepositeController` |
| Withdraw | `/WithDrawController` |
| Transfer | `/TransferController` |
| Transaction history | `/TransactionHistoryController` |
| Customer requests | `/CustomerRequestController` |
| Admin dashboard | `/AdminDashboardController` |
| Customer list | `/CustomerListController` |
| Admin transactions | `/AdminTransactionsController` |
| Admin customer requests | `/AdminCustomerRequestsController` |
| Admin request response | `/AdminRequestResponseController` |
| Admin profile | `/AdminProfileController` |
| Manage bank accounts | `/ManageBankAccounts` |

## Security Notes

- Replace the sample database credentials in `DbConnection.java` with credentials suitable for your environment.
- Do not commit real database passwords or other secrets to a public repository.
- The uploaded login DAO compares the stored password value directly. For a production application, use a suitable password-hashing approach and verify passwords securely.
- Validate user permissions on the server for every customer and administrator operation.

## Future Enhancements

Possible improvements include:

- Secure password hashing and account recovery
- Improved input validation and error handling
- Audit logging and stronger transaction controls
- Automated unit and integration tests
- Deployment configuration and environment-based database credentials

## Author

**Project:** Bankora – Banking Management System

**Author:** Sangeetha

---

*README prepared from the Java source files supplied in the project ZIP. Add the project's JSP pages, SQL database script and any additional dependencies to the repository so other developers can reproduce the complete application.*
