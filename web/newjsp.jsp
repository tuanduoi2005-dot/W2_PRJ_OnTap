<%-- 
    Document   : newjsp
    Created on : Nov 4, 2025, 10:11:25 AM
    Author     : minhtuan
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <form action="process">
            <table>
                <tr>
                    <td>ID:</td>
                    <td><input type="text" name="id" value="" /></td>
                    <td>Name:</td>
                    <td><input type="text" name="name" value="" /></td>
                </tr>

                <tr>
                    <td>Birthdate:</td>
                    <td><input type="date" name="birthdate" value="" /></td>
                    <td>Gender:</td>
                    <td><input type="radio" name="gender" value="Male" /> Male</td>                                     
                    <td><input type="radio" name="gender" value="Female" /> Female</td>
                    
                    
                </tr>

                <tr>
                    <td>Country:</td>
                    <td><input type="text" name="country" value="" /></td>
                    <td>Department:</td>
                    <td> <select name="department">
                            <option>Software Engineering</option>
                            <option>Computer Science</option>
                            <option>Artificial Intelligence</option>
                            <option>Business Administration</option>
                            <option>Multimedia Communications</option>                            
                        </select></td>
                </tr>

                <tr>
                    <td><input type="submit" value="ADD" /></td>
                </tr>


            </table>


        </form>

        <form action="process" method="get">
            <tr>
                <td>Filter by department:</td>
                <td><select name="department">
                        <option>All departments</option>
                        <option>Software Engineering</option>
                        <option>Computer Science</option>
                        <option>Artificial Intelligence</option>
                        <option>Business Administration</option>
                        <option>Multimedia Communications</option>
                    </select></td>
                <td><input type="submit" value="FILTER" /></td>
                <td><input type="submit" value="CLEAR FILTER" /></td>
            </tr>
        </form>
            
        <table border="1">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Birthdate</th>
                    <th>Gender</th>
                    <th>Country</th>
                    <th>Department</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="i" items="${list}"> 
                <tr>
                    <td>${i.getId()}</td>
                    <td>${i.getName()}</td>
                    <td>${i.getBirthDate()}</td>
                    <td>${i.getGender()}</td>
                    <td>${i.getCountry()}</td>
                    <td>${i.getDepartments()}</td>
                </tr>
                </c:forEach>
            </tbody>
        </table>

        
    </body>
</html>
