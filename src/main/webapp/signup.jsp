<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Sign Up</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-purple-100 h-screen flex items-center justify-center">
  <form action="register" method="post" class="bg-white p-10 rounded-xl shadow-lg w-96 space-y-4">
    <h2 class="text-2xl font-bold text-center text-purple-700">Create Account</h2>
    <input type="text" name="username" placeholder="Full Name" required class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400" />
    <input type="text" name="userid" placeholder="User ID" required class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400" />
    <input type="email" name="email" placeholder="Email" required class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400" />
    <input type="password" name="password" placeholder="Password" required class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400" />
    <input type="password" name="confirm" placeholder="Confirm Password" required class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400" />
    <button type="submit" class="w-full bg-purple-600 text-white py-2 rounded-md hover:bg-purple-700">Sign Up</button>
    <p class="text-center text-sm text-gray-600">Already have an account? <a href="login.jsp" class="text-purple-600 font-semibold hover:underline">Login</a></p>
  </form>
</body>
</html>
