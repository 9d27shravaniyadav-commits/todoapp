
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
	<%
		if(request.getParameter("id") !=null)
		{
			int id = Integer.parseInt(request.getParameter("id"));
			try
			{
				DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
				String url = "jdbc:mysql://localhost:3306/todo251226";
				Connection con = DriverManager.getConnection(url, "root", "abc123");
				String sql = "delete from todo where id=?";

				PreparedStatement pst = con.prepareStatement(sql);
				pst.setInt(1, id);
				pst.executeUpdate();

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
		<table border="3">
			<thead>
				<tr>
					<th>Task</th>
					<th> Delete</th>
				</tr>
			</thead>
		<%
				try
				{
					DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
					String url = "jdbc:mysql://localhost:3306/todo251226";
					Connection con = DriverManager.getConnection(url, "root", "abc123");
					String sql = "select id, task from todo";

					PreparedStatement pst = con.prepareStatement(sql);
					ResultSet rs = pst.executeQuery();
					while(rs.next())
					{
						int id = rs.getInt(1);
						String task = rs.getString(2);

		%>
				<tr>
					<td><%=task %></td>
					<td><a href="?id=<%=id%>" onclick="return confirm('Are you sure?')">Delete</a></td>
				</tr>
			<%
				}
				rs.close();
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

			%>
			</tbody>
		</table>
	</body>
</html>
