import java.sql.*;
import java.util.Scanner;
public class BankApp {
    static final String DB_URL = "jdbc:sqlite:bank.db";
    public static Connection getConnection() {
        try {
// TODO: Establish connection
            Connection conn = DriverManager.getConnection(DB_URL);
            System.out.println("Connected to database");

            return conn;
        } catch (SQLException e) {
            System.out.println("Connection error: " + e.getMessage());
            return null;
        }
    }
    public static void createTables(Connection conn) throws SQLException {
        Statement stmt = conn.createStatement();
// TODO: Create all required tables
        stmt.execute("""
CREATE TABLE IF NOT EXISTS Branches (
    branchID INTEGER PRIMARY KEY,
    branchName TEXT,
    location TEXT,
    isActive BOOLEAN
);
""");

         // this is account table
        stmt.execute("""
    CREATE TABLE IF NOT EXISTS Accounts (
        accountID INTEGER PRIMARY KEY,
        accountType TEXT,
        branchID INTEGER,
        balance REAL,
        interestRate REAL,
        accountDescription TEXT,
        openDate TEXT,
        minimumBalance REAL,
        isActive BOOLEAN,
        FOREIGN KEY (branchID) REFERENCES Branches(branchID)
    );
    """);

         // customers table
        stmt.execute("""
    CREATE TABLE IF NOT EXISTS Customers (
        customerID INTEGER PRIMARY KEY,
        firstName TEXT,
        lastName TEXT,
        email TEXT UNIQUE,
        phone TEXT,
        registrationDate TEXT,
        isActive BOOLEAN
    );
    """);

         // transactions table
        stmt.execute("""
    CREATE TABLE IF NOT EXISTS Transactions (
        transactionID INTEGER PRIMARY KEY,
        accountID INTEGER,
        transactionDate TEXT,
        amount REAL,
        transactionType TEXT,
        recipient TEXT,
        paymentMethod TEXT,
        FOREIGN KEY (accountID) REFERENCES Accounts(accountID)
    );
    """);

         // accountHolders table
        stmt.execute("""
    CREATE TABLE IF NOT EXISTS AccountHolders (
        accountID INTEGER,
        customerID INTEGER,
        accountRole TEXT,
        joinDate TEXT,
        depositAmount REAL,
        PRIMARY KEY (accountID, customerID),
        FOREIGN KEY (accountID) REFERENCES Accounts(accountID),
        FOREIGN KEY (customerID) REFERENCES Customers(customerID)
    );
    """);

        // accountReviews table
        stmt.execute("""
    CREATE TABLE IF NOT EXISTS AccountReviews (
        reviewID INTEGER PRIMARY KEY,
        customerID INTEGER,
        accountID INTEGER,
        rating INTEGER CHECK (rating >= 1 AND rating <= 5),
        reviewText TEXT,
        reviewDate TEXT,
        isVerified BOOLEAN,
        FOREIGN KEY (customerID) REFERENCES Customers(customerID),
        FOREIGN KEY (accountID) REFERENCES Accounts(accountID)
    );
    """);

 // TODO: Add remaining tables (Accounts, Customers, Transactions, etc.)
//        System.out.println("Tables created (partial)");
    }
   public static void insertSampleData(Connection conn) throws SQLException {
        Statement stmt = conn.createStatement();
// TODO: Insert sample branch, customer, account

        stmt.execute("INSERT OR IGNORE INTO Branches VALUES (1, 'Main Branch', 'Jacksonville', 1)");

        stmt.execute("INSERT OR IGNORE INTO Accounts VALUES (1001, 'Checking', 1, 2500.00, 0.10, 'Checking', '2022-01-15', 100.00, 1)");

        stmt.execute("INSERT OR IGNORE INTO Accounts VALUES (1002, 'Savings', 1, 15000.00, 2.50, 'Savings', '2022-02-20', 500.00, 1)");

         stmt.execute("INSERT OR IGNORE INTO Customers VALUES (5001, 'John', 'Smith', 'john@email.com', '9045550000', '2022-01-10', 1)");

        stmt.execute("INSERT OR IGNORE INTO AccountHolders VALUES (1001, 5001, 'Primary', '2022-01-15', 1000.00)");

         System.out.println("Sample data inserted (partial)");
   }
    public static double getBalance(Connection conn, int accountID) throws
            SQLException {
// TODO: Write query to get balance

        String sql = "SELECT balance FROM Accounts WHERE accountID = ?";

        PreparedStatement stmt = conn.prepareStatement(sql);

        stmt.setInt(1, accountID);

        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {

            double balance = rs.getDouble("balance");
            rs.close();
            stmt.close();
            return balance;

        }

        rs.close();
        stmt.close();

        return -1;

        //return 0; // placeholder
    }
    public static void performTransaction(Connection conn, int accountID, double
            amount, String type) throws SQLException {
// TODO:
// 1. Normalize amount (+ for deposit, - for withdrawal)
// 2. Check sufficient balance
// 3. Insert into Transactions table
// 4. Update Accounts balance

        String balance = "SELECT balance FROM Accounts WHERE accountID = ?";

        PreparedStatement bal = conn.prepareStatement(balance);

        bal.setInt(1, accountID);

        ResultSet rs = bal.executeQuery();

        if (!rs.next()) {

            System.out.println("account not found");
            return;

        }

        double currentBalance = rs.getDouble("balance");


        if (type.equalsIgnoreCase("withdrawal")) {
            if (currentBalance < amount) {

                System.out.println("Insufficient funds. Available balance: " + currentBalance);
                return;

            }

            amount = -amount;

        }

        String update = "UPDATE Accounts SET balance = balance + ? WHERE accountID = ?";

        PreparedStatement change = conn.prepareStatement(update);

        change.setDouble(1, amount);

        change.setInt(2, accountID);

        change.executeUpdate();


        String insert = "INSERT INTO Transactions (accountID, transactionDate, amount, transactionType) VALUES (?, DATE('now'), ?, ?)";

        PreparedStatement put = conn.prepareStatement(insert);

        put.setInt(1, accountID);

        put.setDouble(2, amount);

        put.setString(3, type);

        put.executeUpdate();

        System.out.println("transaction successful");

        rs.close();

        bal.close();

        change.close();

        put.close();


        //System.out.println("Transaction logic not implemented");
}
    public static void transferMoney(Connection conn, int fromAcc, int toAcc,
                                     double amount) throws SQLException {
// TODO:
// 1. Check balance of fromAcc
// 2. Deduct from sender
// 3. Add to receiver
// 4. Insert BOTH transactions

        double balance = getBalance(conn, fromAcc);

        if (balance < amount) {

            System.out.println("Insufficient funds");
            return;

        }

        String subtract = "UPDATE Accounts SET balance = balance - ? WHERE accountID = ?";

        PreparedStatement sub = conn.prepareStatement(subtract);

        sub.setDouble(1, amount);

        sub.setInt(2, fromAcc);

        sub.executeUpdate();

        String add = "UPDATE Accounts SET balance = balance + ? WHERE accountID = ?";

        PreparedStatement plus = conn.prepareStatement(add);

        plus.setDouble(1, amount);

        plus.setInt(2, toAcc);

        plus.executeUpdate();

        String insert = "INSERT INTO Transactions (accountID, transactionDate, amount, transactionType) VALUES (?, DATE('now'), ?, ?)";

        PreparedStatement from = conn.prepareStatement(insert);

        from.setInt(1, fromAcc);

        from.setDouble(2, -amount);

        from.setString(3, "Transfer");

        from.executeUpdate();

        PreparedStatement too = conn.prepareStatement(insert);

        too.setInt(1, toAcc);

        too.setDouble(2, amount);

        too.setString(3, "Transfer");

        too.executeUpdate();

        System.out.println("Transfer successful");

        sub.close();
        plus.close();
        from.close();
        too.close();



        //System.out.println("Transfer not implemented");
    }
    public static void accountSummary(Connection conn, int accountID) throws
            SQLException {
// TODO:
// Return:
// - Current balance
// - Total deposits
// - Total withdrawals
// - Transaction count

        String sql = """
            SELECT 
                a.balance,
                COUNT(t.transactionID) AS transactionCount,
                SUM(CASE WHEN t.amount > 0 THEN t.amount ELSE 0 END) AS totalDeposits,
                SUM(CASE WHEN t.amount < 0 THEN ABS(t.amount) ELSE 0 END) AS totalWithdrawals
        FROM Accounts a
        LEFT JOIN Transactions t
        ON a.accountID = t.accountID
        WHERE a.accountID = ?
        GROUP BY a.accountID
        """;

        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, accountID);

        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {

            System.out.println("Account ID: " + accountID);
            System.out.println("Balance: " + rs.getDouble("balance"));
            System.out.println("Total Deposits: " + rs.getDouble("totalDeposits"));
            System.out.println("Total Withdrawals: " + rs.getDouble("totalWithdrawals"));
            System.out.println("Transaction Count: " + rs.getInt("transactionCount"));

        } else {

            System.out.println("account not found");

        }

        rs.close();
        stmt.close();


        //System.out.println("Summary not implemented");
    }
    public static void lowBalanceAlert(Connection conn, double threshold) throws
            SQLException {
// TODO:
// Query accounts where balance < threshold

        String sql = "SELECT * FROM Accounts WHERE balance < ?";

        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setDouble(1, threshold);

        ResultSet rs = stmt.executeQuery();

        System.out.println("Low Balance Accounts:");

        boolean found = false;

        while (rs.next()) {

            found = true;

            System.out.println("Account ID: " + rs.getInt("accountID"));
            System.out.println("Type: " + rs.getString("accountType"));
            System.out.println("Balance: " + rs.getDouble("balance"));
            System.out.println("Minimum Balance: " + rs.getDouble("minimumBalance"));
            System.out.println();

        }

        if (!found) {

            System.out.println("no accounts below that amount.");

        }

        rs.close();
        stmt.close();

        //System.out.println("Low balance alert not implemented");
    }
    public static void viewAccounts(Connection conn) throws SQLException {
// TODO: Display all accounts

        String query = "SELECT * FROM Accounts";

        Statement stmt = conn.createStatement();

        ResultSet rs = stmt.executeQuery(query);

        System.out.println("\nAccounts:\n");

        while (rs.next()) {
            System.out.println("Account ID: " + rs.getInt("accountID"));

            System.out.println("Type: " + rs.getString("accountType"));

            System.out.println("Branch ID: " + rs.getInt("branchID"));

            System.out.println("Balance: " + rs.getDouble("balance"));

            System.out.println("Interest Rate: " + rs.getDouble("interestRate"));

            System.out.println("Minimum Balance: " + rs.getDouble("minimumBalance"));

            System.out.println("Active: " + rs.getBoolean("isActive"));

            System.out.println();
        }

        rs.close();
        stmt.close();

    }
    public static void addCustomer(Connection conn, Scanner sc) throws SQLException
    {
// TODO:
// Take input and insert into Customers table

        System.out.print("Customer ID: ");

        int id = sc.nextInt();

        sc.nextLine();

        System.out.print("First Name: ");

        String first = sc.nextLine();

        System.out.print("Last Name: ");

        String last = sc.nextLine();

        System.out.print("Email: ");

        String email = sc.nextLine();

        System.out.print("Phone: ");

        String phone = sc.nextLine();

        String sql = "INSERT INTO Customers (customerID, firstName, lastName, email, phone, registrationDate, isActive) VALUES (?, ?, ?, ?, ?, DATE('now'), 1)";

        PreparedStatement stmt = conn.prepareStatement(sql);

        stmt.setInt(1, id);

        stmt.setString(2, first);

        stmt.setString(3, last);

        stmt.setString(4, email);

        stmt.setString(5, phone);

        stmt.executeUpdate();

        System.out.println("Customer added successfully!\n");

        stmt.close();

    }

    public static void menu(Connection conn) throws SQLException {
        Scanner sc = new Scanner(System.in);
        while (true) {
            System.out.println("1. Add Customer");
            System.out.println("2. View Accounts");
            System.out.println("3. Deposit/Withdraw");
            System.out.println("4. Transfer");
            System.out.println("5. Account Summary");
            System.out.println("6. Low Balance Alert");
            System.out.println("0. Exit");
            int choice = sc.nextInt();
            switch (choice) {
                case 1 -> addCustomer(conn, sc);
                case 2 -> viewAccounts(conn);
                case 3 -> {
                    System.out.print("Account ID: ");
                    int id = sc.nextInt();
                    System.out.print("Amount: ");
                    double amt = sc.nextDouble();
                    System.out.print("Type (Deposit/Withdrawal): ");
                    String type = sc.next();
                    performTransaction(conn, id, amt, type);
                }
                case 4 -> {
                    System.out.print("From Account: ");
                    int from = sc.nextInt();
                    System.out.print("To Account: ");
                    int to = sc.nextInt();
                    System.out.print("Amount: ");
                    double amt = sc.nextDouble();
                    transferMoney(conn, from, to, amt);
                }
                case 5 -> {
                    System.out.print("Account ID: ");
                    int id = sc.nextInt();
                    accountSummary(conn, id);
                }
                case 6 -> {
                    System.out.print("Threshold: ");
                    double t = sc.nextDouble();
                    lowBalanceAlert(conn, t);
                }
                case 0 -> {
                    System.out.println("Exiting...");
                    return;
                }
                default -> System.out.println("Invalid choice");
            }
        }
    }
    public static void main(String[] args) {
        try {
            Connection conn = getConnection();
            if (conn != null) {
                createTables(conn);
                insertSampleData(conn);
// TODO: Uncomment when ready
                menu(conn);
                conn.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
