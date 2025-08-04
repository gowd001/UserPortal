<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<%
  String username = (String) session.getAttribute("username");
  if (username == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Home</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-tr from-purple-100 via-pink-100 to-yellow-100 h-screen flex items-center justify-center">
  <div class="bg-white p-10 rounded-xl shadow-lg text-center space-y-6 w-96">
    <h1 class="text-3xl font-bold text-purple-700">Hello, <%= username %>!</h1>
    <p class="text-gray-600">Welcome to your dashboard.</p>
    <form action="logout" method="post">
      <button type="submit" class="bg-red-500 text-white px-4 py-2 rounded hover:bg-red-600">Logout</button>
    </form>
  </div>
</body>
</html>
