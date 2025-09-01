

<%@page import="java.sql.*"%>
<%@page import="com.database.DBCon" %>
<%
	String username=request.getParameter("username");
	String password=request.getParameter("password");
        
	
	try
	{
	
	Connection con=DBCon.getCon();
	Statement st=con.createStatement();
	ResultSet rs=st.executeQuery("select * from cloud where username='"+username+"' and password='"+password+"'");
	if(rs.next())
	{
	
             
%>
                <script type="text/javascript">
                    
                    window.alert("Login Sucess....!!!");
                    window.location="CloudHome.jsp";
                    </script>
                <%
                 
}

	
	else
	{
	%>
                <script type="text/javascript">
                    
                    window.alert("User Name Or Password Incorrect....!!!");
                    window.location="Cloud.jsp";
                    </script>
                <%
	}
}
	catch(Exception e)
	{
	System.out.println(e);
	}
%>