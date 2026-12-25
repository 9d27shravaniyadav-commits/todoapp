
<%@ page import="java.sql.*" %>
<html>
	<head>
		<title> Todo Application</title>
		<link rel="stylesheet" href="mystyle.css" />
	</head>
	<body>
		<div class="nav">
			<a href="index.jsp">Home</a>
			<a href="view.jsp">View</a>
		</div>
		<br/>
		<form method="POST">
			<textarea
					name="task"
					rows=4
					cols=30
					placeholder="Enter Task"
			></textarea>
			<br/><br/>
			<input type="submit"
					name="btn"
			/>	
		</form>
		<%
			if(request.getParameter("btn") !=null)
			{
				String task = request.getParameter("task");
				try
				{
					DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
					String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843067";

					Connection con = DriverManager.getConnection(url, "sql12843067", "udIdrUimWv");
					String sql = "insert into todo(task) values(?)";

					PreparedStatement pst = con.prepareStatement(sql);
					pst.setString(1, task);
					pst.executeUpdate();
					out.println("task created");

					pst.close();
					con.close();
				}
				catch(SQLException e)
				{
					out.println("sql issue " + e);
				}
				catch(Exception e)
				{
					out.println("issue " + e);
				}
			}
		%>
	</body>
</html>
