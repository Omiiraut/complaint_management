package com.cms.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String USER = "root";   // your MySQL username
    private static final String PASS = "omraut";   // your MySQL password
    private static final String DB   = "cms_db";
    private static final String PORT = "3306";

    private static final String URL =
        "jdbc:mysql://localhost:" + PORT + "/" + DB
        + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"
        + "&useUnicode=true&characterEncoding=UTF-8";

    private static boolean driverOk  = false;
    private static String  driverMsg = null;

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            driverOk = true;
        } catch (ClassNotFoundException e) {
            driverMsg = "MySQL JAR missing! Put mysql-connector-j.jar in WebContent/WEB-INF/lib/";
        }
    }

    public static Connection get() throws SQLException {
        if (!driverOk) throw new SQLException(driverMsg);
        return DriverManager.getConnection(URL, USER, PASS);
    }
}