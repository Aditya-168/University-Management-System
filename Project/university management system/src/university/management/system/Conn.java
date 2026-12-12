package university.management.system;

import java.sql.*;

public class Conn {
    Connection connection;
    Statement statement;

    Conn() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = System.getenv().getOrDefault("UMS_DB_URL", "jdbc:mysql://localhost:3306/university");
            String user = System.getenv("UMS_DB_USER");
            String password = System.getenv("UMS_DB_PASSWORD");
            if (user == null || password == null) {
                throw new IllegalStateException("Set UMS_DB_USER and UMS_DB_PASSWORD before launching.");
            }
            connection = DriverManager.getConnection(url, user, password);
            statement = connection.createStatement();
        } catch (SQLException | ClassNotFoundException e) {
            throw new IllegalStateException("Unable to connect to the configured database", e);
        }
    }

    private PreparedStatement prepare(String sql, Object... args) throws SQLException {
        PreparedStatement ps = connection.prepareStatement(sql);
        try {
            for (int i = 0; i < args.length; i++) ps.setObject(i + 1, args[i]);
            return ps;
        } catch (SQLException e) {
            ps.close();
            throw e;
        }
    }

    ResultSet query(String sql, Object... args) throws SQLException {
        PreparedStatement ps = prepare(sql, args);
        try {
            ps.closeOnCompletion();
            return ps.executeQuery();
        } catch (SQLException e) {
            ps.close();
            throw e;
        }
    }

    int update(String sql, Object... args) throws SQLException {
        try (PreparedStatement ps = prepare(sql, args)) {
            return ps.executeUpdate();
        }
    }

    void transaction(String first, Object[] firstArgs, String second, Object[] secondArgs) throws SQLException {
        boolean autoCommit = connection.getAutoCommit();
        connection.setAutoCommit(false);
        try {
            update(first, firstArgs);
            update(second, secondArgs);
            connection.commit();
        } catch (SQLException e) {
            connection.rollback();
            throw e;
        } finally {
            connection.setAutoCommit(autoCommit);
        }
    }
}
