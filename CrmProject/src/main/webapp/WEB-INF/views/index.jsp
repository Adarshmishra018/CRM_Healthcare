<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<!-- bootstrap 5 links starts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- bootstrap 5 links ends -->
<link rel="stylesheet" type="text/css" href="css/style.css"/>

</head>
<body>
	<jsp:include page="header-crm.jsp"></jsp:include>
	
	<!-- <h3>  <c:out value="${'Hello'}"> </c:out> </h3> ///TAGLIB JSTL -->
	
    <!-- Navigation Menu -->
    <nav>
        
        
        
        
        
        <div class="sp">
        			<a href="#" class="ht1 dropdown-toggle" data-bs-toggle="dropdown">Speciality</a>
					<ul class="dropdown-menu">
					<li><a href="/index" class="dropdown-item bg-secondary text-light">Physicians</a></li>
					<li><a href="/login" class="dropdown-item">Cardiologists</a></li>
					<li><a href="/AboutUs" class="dropdown-item">Dermatologists</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Neurologists</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Gastroenterologists </a></li>
					<li><a href="/ContactUs" class="dropdown-item">Endocrinologists</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Oncologists</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Radiologists</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Psychiatrists</a></li>
					</ul>
		</div>
		
		<div class="tests">
        			<a href="#" class="ht2 dropdown-toggle" data-bs-toggle="dropdown">Tests</a>
					<ul class="dropdown-menu">
					<li><a href="/index" class="dropdown-item bg-secondary text-light">Blood Tests</a></li>
					<li><a href="/login" class="dropdown-item">Urine Tests (Urinalysis)</a></li>
					<li><a href="/login" class="dropdown-item">Stool Tests</a></li>
					<li><a href="/login" class="dropdown-item">Biopsy & Cytology</a></li>
					<li><a href="/login" class="dropdown-item">X-ray</a></li>
					<li><a href="/login" class="dropdown-item">CT Scan</a></li>
					<li><a href="/login" class="dropdown-item">MRI</a></li>
					<li><a href="/AboutUs" class="dropdown-item">Ultrasound</a></li>
					<li><a href="/ContactUs" class="dropdown-item">ECG / EKG</a></li>
					<li><a href="/ContactUs" class="dropdown-item">Echocardiography (Echo)</a></li>
					</ul>
		</div>
		
		
		
	
        <a href="login">Login</a>
        <a href="ContactUs">Contact Us</a>
        <a href="AboutUs">About Us</a>
    </nav>


<div>
<div>
<img alt="" src="images/tech3.jpg" height="300px" width="100%">
<span >Our CRM has it all: world-class features and capabilities, powerful automation and intelligence, expansive developer platform, and the entire assortment. In a market saturated with powerful, capable solutions, Our CRM continues to remain special. Because, what makes us priceless is not in the product; it's in the value created.</span>
</div>
	
</div>


    <!-- Main Content Section -->
    <div class="main-container">
        <!-- Left Sidebar -->
        <div class="left-panel">
            <div class="card">
                <h4>Upcoming Tasks</h4>
                <ul class="task-list">
                    <li class="task">Follow up with lead: John Doe</li>
                    <li class="task">Schedule meeting with client</li>
                    <li class="task">Send proposal to XYZ Corp.</li>
                </ul>
            </div>
            <div class="card">
                <h4>Recent Activities</h4>
                <ul class="activity-feed">
                    <li class="activity">Lead added: Sarah Miller</li>
                    <li class="activity">Deal status updated: Client ABC</li>
                    <li class="activity">Meeting scheduled with Client XYZ</li>
                </ul>
            </div>
        </div>

        <!-- Main Content Area -->
        <div class="main-content">
            <h2>Dashboard Overview</h2>

            <div class="metrics">
                <div class="metric">
                    <h3>Total Deals</h3>
                    <p>50</p>
                </div>
                <div class="metric">
                    <h3>Active Contacts</h3>
                    <p>120</p>
                </div>
                <div class="metric">
                    <h3>Tasks Pending</h3>
                    <p>8</p>
                </div>
            </div>

            <div class="card">
                <h4>Active Deals</h4>
                <ul>
                    <li>Deal with Company A - $15,000 (Negotiating)</li>
                    <li>Deal with Company B - $5,000 (Proposal Sent)</li>
                    <li>Deal with Company C - $10,000 (Closed-Won)</li>
                </ul>
            </div>

            <div class="card">
                <h4>Recent Contacts</h4>
                <ul>
                    <li>John Doe - (555) 123-4567</li>
                    <li>Sarah Miller - (555) 234-5678</li>
                    <li>Michael Smith - (555) 345-6789</li>
                </ul>
            </div>
        </div>

        <!-- Right Sidebar -->
        <div class="right-panel">
            <div class="card">
                <h4>Quick Actions</h4>
                <button>Add New Contact</button>
                <button>Create New Deal</button>
                <button>Log Activity</button>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2025 CRM Solutions. All rights reserved.</p>
    </footer>
	
	
	
	
</body>
</html>