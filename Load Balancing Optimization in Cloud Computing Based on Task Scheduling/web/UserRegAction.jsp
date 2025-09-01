<%-- 
    Document   : UserRegAction
    Created on : 8 Jan, 2019, 3:59:32 PM
    Author     : VENKAT
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="java.sql.*" %>
<%@page import="com.database.DBCon" %>
<%
    String name=request.getParameter("name");
    String email=request.getParameter("email");
    String mobile=request.getParameter("mobile");
    String address=request.getParameter("address");
    String uname=request.getParameter("username");
    String password=request.getParameter("password");
   
    String status="Waiting";
    
     try
     {
        Connection con=DBCon.getCon();
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select count(*) from user where uname='"+uname+"'");
        while(rs.next())
        {
            int count=rs.getInt(1);
            if(count==0)
            {
               int i=st.executeUpdate("insert into user values('"+name+"','"+email+"','"+mobile+"','"+address+"','"+uname+"','"+password+"','"+status+"')");
               if(i>0)
               {
                 %>
                 <script type="text/javascript">
                     window.alert("Register Completed");
                     window.location="User.jsp";
                     </script>
                 <%
               }
else
{
%>
                 <script type="text/javascript">
                     window.alert("Register Fail");
                     window.location="UserReg.jsp";
                     </script>
                 <%
}
            }
else
{
%>
                 <script type="text/javascript">
                     window.alert("User Name Already Exists");
                     window.location="User.jsp";
                     </script>
                 <%
}
        }
        
     }
    catch(Exception e)
    {
        
    }

%>