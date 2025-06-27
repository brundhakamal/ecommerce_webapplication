<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body {
  font-family: Arial, sans-serif;
  background-color: #f0f2f5;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  margin: 0;
  background-image: url("https://th.bing.com/th?q=Login+Background+Blue+Dark&w=120&h=120&c=1&rs=1&qlt=90&cb=1&dpr=1.3&pid=InlineBlock&mkt=en-IN&cc=IN&setlang=en&adlt=moderate&t=1&mw=247");
  background-repeat: no-repeat;
    background-size: cover;
    }
form {
  background-color: #ffffff;
  padding: 30px 40px;
  border-radius: 10px;
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
  width: 320px;
}


input[type="password"],
input[type="text"] {
  width: 100%;
  padding: 10px 12px;
  margin-bottom: 18px;
  border: 1px solid #ccc;
  border-radius: 6px;
  font-size: 14px;
  transition: border-color 0.3s ease;
}

input[type="password"]:focus,
input[type="text"]:focus {
  border-color: #4CAF50;
  outline: none;
}

input[type="submit"] {
  width: 100%;
  padding: 11px;
  background-color:fuchsia;
  color: white;
  font-size: 16px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

input[type="submit"]:hover {
  background-color: #1E90FF;
}

</style>
</head>
<body>


<form action="cusupdatepassword" onsubmit=" validatePasswords()">
Employee New Password:<input type="text" name="newpassword" min=8 id="newpassword" autocomplete="off"><br>
Confirm password:<input type="text" min=8 id="confirmpassword"  autocomplete="off"><br>
<input type="submit"  value="reset">
</form>
<script>
function validatePasswords() {
  let newPassword = document.getElementById("newpassword").value;
  let confirmPassword = document.getElementById("confirmpassword").value;

  if (newPassword !== confirmPassword) {
    alert("Passwords do not match!");
    return false;
  }

  return true; 
}
</script>
</body>
</html>