<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style >
 body {
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #f4f4f4;
    }

    .header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      background-color: #2c3e50;
      padding: 10px 20px;
      color: white;
    }

    .logo {
      display: flex;
      align-items: center;
    }

    .logo img {
      height: 40px;
      margin-right: 10px;
    }

    .logo-text {
      font-size: 20px;
      font-weight: bold;
    }

    .admin-name {
      font-size: 16px;
      opacity: 0.9;
    }
</style>
</head>
<body>
<div class="container-fluid bg-primary header_design">
		<div class="container">
			<div class="row">
				<div class="col-3">
				
				<a href="/index" class="navbar-brand text-light"> 
				<img alt="" src="images/crmlogo.png" height="50px" width="50px">
				CRM Application</a></div>
				<div class="col-6"></div>
				<div class="col-3">
				<div>
					<div class="logo">
						<!-- You can use a local or external image -->
						<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
							alt="Admin Logo">
						<div class="logo-text">Admin Panel</div>
					</div>
					<div class="admin-name">Hello Admin  &nbsp; &nbsp; &nbsp; 
					<a href="/login"  class="navbar-brand text-light">Logout🚪</a>
					 </div>
				  
					<!--  <button type="button" class="btn btn-info dropdown-toggle" data-bs-toggle="dropdown">More</button>
					<ul class="dropdown-menu">
					<li><a href="/index" class="dropdown-item bg-secondary text-light">Home</a></li>
					<li><a href="/login" class="dropdown-item">Login</a></li>
					<li><a href="/AboutUs" class="dropdown-item">About Us</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Contact Us</a></li>
					</ul> -->
				</div>
				</div>
				
			</div>
		</div>
	</div>
</body>
</html>