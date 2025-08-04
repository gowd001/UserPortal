<!DOCTYPE html>
<html>
<head>
  <title>Register</title>
  <link rel="stylesheet" href="css/styles.css" />
</head>
<body>
  <div class="container">
    <h2>Sign Up</h2>
    <form action="register" method="post">
      <input type="text" name="username" placeholder="Full Name" required />
      <input type="text" name="userid" placeholder="User ID" required />
      <input type="email" name="email" placeholder="Email" required />
      <input type="password" name="password" placeholder="Password" required />
      <input type="password" name="confirm" placeholder="Confirm Password" required />
      <input type="submit" value="Sign Up" />
    </form>
    <a href="login.jsp">Already have an account? Login</a>
  </div>
</body>
</html>
