<%-- 
    Document   : User
    Created on : 28 Apr, 2021, 12:40:00 PM
    Author     : KishanVenky
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html lang="en" class="no-js">
   
    <head>
        <meta charset="utf-8"/>
        <title>Load Balancing Optimization in Cloud Computing Based on Task Scheduling</title>
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta content="width=device-width, initial-scale=1" name="viewport"/>
        <meta content="FlameOnePage freebie theme for web startups by FairTech SEO." name="description"/>
        <meta content="FairTech" name="author"/>
        <link href="http://fonts.googleapis.com/css?family=Hind:300,400,500,600,700" rel="stylesheet" type="text/css">
		<link href="//netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css" rel="stylesheet">
        <link href="vendor/simple-line-icons/simple-line-icons.min.css" rel="stylesheet" type="text/css"/>
        <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link href="css/animate.css" rel="stylesheet">
        <link href="vendor/swiper/css/swiper.min.css" rel="stylesheet" type="text/css"/>
        <link href="css/layout.min.css" rel="stylesheet" type="text/css"/>
         <link href="table.css" rel="stylesheet" type="text/css"/>
        <link rel="shortcut icon" href="favicon.ico"/>
    </head>
   
  
    <body id="body" data-spy="scroll" data-target=".header">

          <header class="header navbar-fixed-top">
              <nav class="navbar" role="navigation">
                <div class="container">
                      <div class="menu-container js_nav-item">
                        <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".nav-collapse">
                            <span class="sr-only">Toggle navigation</span>
                            <span class="toggle-icon"></span>
                        </button>

                          <div class="logo">
                            <a class="logo-wrap" href="#body">
                                <h2>Load Balancing</h2>
                            </a>
                        </div>
                    </div>

                    <div class="collapse navbar-collapse nav-collapse">
					
					
					
                        <div class="menu-container">
                            <ul class="nav navbar-nav navbar-nav-right">
                                <li class="js_nav-item nav-item"><a class="nav-item-child nav-item-hover" href="CloudHome.jsp">Home</a></li>
                                <li class="js_nav-item nav-item"><a class="nav-item-child nav-item-hover" href="ViewUsers.jsp">View User</a></li>
				<li class="js_nav-item nav-item"><a class="nav-item-child nav-item-hover" href="ViewAllVirtualServer.jsp">View All Virtual Servers</a></li>
           			
                                <li class="js_nav-item nav-item"><a class="nav-item-child nav-item-hover" href="Cloud.jsp">Logout</a></li>
                             </ul>
                        </div>
                    </div>
                </div>
            </nav>
			</header>
       
        <div id="carousel-example-generic" class="carousel slide" data-ride="carousel">
            <div class="container">
                <ol class="carousel-indicators">
                    <li data-target="#carousel-example-generic" data-slide-to="0" class="active"></li>
                    <li data-target="#carousel-example-generic" data-slide-to="1"></li>
                </ol>
            </div>

            <div class="carousel-inner" role="listbox">
                <div class="item active">
                    <img class="img-responsive" src="img/1920x1080/01.jpg" alt="Slider Image">
                    <div class="container">
                        <div class="carousel-centered">
                            <div class="margin-b-40">
                               <center><h1 style="color:whitesmoke;"> View All Users </h1></center>
                               
                               <% String uname=(String)session.getAttribute("uname");%>
<%@page import="java.sql.*" %>
<%@page import="com.database.DBCon" %>
<%
    try
     {
        Connection con=DBCon.getCon();
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select * from user ");
        %>
                               
           <table style="margin:50px; align-content: center; margin-top: 0px;border: solid black;" cellpadding="10px"  border="1px" align="center">
                    <tr>
                        <th><font style="bold" size="5" color="red">
                         Username
                        </th>
                        <th><font style="bold" size="5" color="red">Email Id</th>
                        <th><font style="bold" size="5" color="red">Age</th>
                        <th><font style="bold" size="5" color="red">Gender</th>
                        <th><font style="bold" size="5" color="red">Address</th>
                   
                        <th><font style="bold" size="5" color="red">Status</th>
                        <th><font style="bold" size="5" color="red">Action</th>
                    </tr>
                
                <%
                while(rs.next())
                {
                %>
                <tr>
                    <td><font color=""><%=rs.getString(1)%></font></td>
                    <td><font color=""><%=rs.getString(2)%></font></td>
                      <td><font color=""><%=rs.getString(4)%></font></td>
                       <td><font color=""><%=rs.getString(5)%></font></td>
                      
                        <td><font color=""><%=rs.getString("address")%></font></td>
                        <td><font style="bold" size="5" color="Blue"><%=rs.getString(7)%></td>
                        <td><a href="activate.jsp?uname=<%=rs.getString(1)%>&email=<%=rs.getString(2)%>"><font style="bold" size="5" color="green">Activate</font></a></td>
                        
                </tr>
               
                <%
                    }
}
catch(Exception e)
{
out.println(e);
}
%>
      </table>                     
                               
                               
                               
                     </div>
                            </div>
                    </div>
                </div>
               
            </div>
        </div>
       
        <div id="about">
            
        </div>
        
      
        <a href="javascript:void(0);" class="js-back-to-top back-to-top">Top</a>

        <!-- JAVASCRIPTS(Load javascripts at bottom, this will reduce page load time) -->
        <!-- CORE PLUGINS -->
        <script src="vendor/jquery.min.js" type="text/javascript"></script>
        <script src="vendor/jquery-migrate.min.js" type="text/javascript"></script>
        <script src="vendor/bootstrap/js/bootstrap.min.js" type="text/javascript"></script>

        <!-- PAGE LEVEL PLUGINS -->
        <script src="vendor/jquery.easing.js" type="text/javascript"></script>
        <script src="vendor/jquery.back-to-top.js" type="text/javascript"></script>
        <script src="vendor/jquery.smooth-scroll.js" type="text/javascript"></script>
        <script src="vendor/jquery.wow.min.js" type="text/javascript"></script>
        <script src="vendor/swiper/js/swiper.jquery.min.js" type="text/javascript"></script>
        <script src="vendor/masonry/jquery.masonry.pkgd.min.js" type="text/javascript"></script>
        <script src="vendor/masonry/imagesloaded.pkgd.min.js" type="text/javascript"></script>

        <!-- PAGE LEVEL SCRIPTS -->
        <script src="js/layout.min.js" type="text/javascript"></script>
        <script src="js/components/wow.min.js" type="text/javascript"></script>
        <script src="js/components/swiper.min.js" type="text/javascript"></script>
        <script src="js/components/masonry.min.js" type="text/javascript"></script>

    </body>
    <!-- END BODY -->
</html>