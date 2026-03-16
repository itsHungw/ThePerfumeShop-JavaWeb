/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletContext;

/**
 *
 * @author vinhung
 */
public class ConnectDB {

    private String hostName;
    private String port;
    private String dbName;
    private String user;
    private String pass;
    protected Connection connection;


    public ConnectDB() {
        this.hostName = "localhost";
        this.port = "1433";
        this.dbName = "ProductIntroduction";
        this.user = "sa";
        this.pass = "123"; // password
        try {
            this.connection = getConnection();
        } catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(ConnectDB.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    public ConnectDB(ServletContext sc) {
        this.hostName = sc.getInitParameter("hostAddress");
        this.port = sc.getInitParameter("dbPort");
        this.dbName = sc.getInitParameter("dbName");
        this.user = sc.getInitParameter("userName");
        this.pass = sc.getInitParameter("userPass");
        try {
            this.connection = getConnection();
        } catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(ConnectDB.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    private String getURLString() {
        return "jdbc:sqlserver://" + hostName + ":" + port
                + ";databaseName=" + dbName
                + ";encrypt=false";
    }

    public Connection getConnection() throws ClassNotFoundException, SQLException {

        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

        return DriverManager.getConnection(getURLString(), user, pass);
    }

    public static void main(String[] args) {
        ConnectDB conn = new ConnectDB();
        try {
            conn.getConnection();
        } catch (ClassNotFoundException ex) {
            Logger.getLogger(ConnectDB.class.getName()).log(Level.SEVERE, null, ex);
        } catch (SQLException ex) {
            Logger.getLogger(ConnectDB.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
}
