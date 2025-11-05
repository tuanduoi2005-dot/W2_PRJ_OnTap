/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dal.DBContext;
import java.util.List;
import model.Departments;
import java.sql.*;
import java.util.ArrayList;

/**
 *
 * @author minhtuan
 */
public class DepartmentsDAO extends DBContext {

    public List<Departments> getListDepartments() {
        List<Departments> list = new ArrayList<>();
        String sql = "SELECT s.id, s.name, s.birthdate, s.gender, s.country, d.Name AS department\n"
                   + "FROM Students s\n"
                   + "JOIN Departments d ON d.Code = s.department";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Departments department = new Departments(rs.getString("id"),
                        rs.getString("name"),
                        rs.getString("birthdate"),
                        rs.getString("gender"),
                        rs.getString("country"),
                        rs.getString("department"));

                list.add(department);
            }  
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
