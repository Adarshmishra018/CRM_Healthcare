<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<!-- bootstrap 5 links starts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- bootstrap 5 links ends -->
<link rel="stylesheet" type="text/css" href="css/styleAboutUs.css"/>

</head>
<body>
<jsp:include page="header-crm.jsp"></jsp:include>


 <!-- Header Section -->
    <header>
        <h1>About Us</h1>
    </header>

    <!-- Main Content -->
    <div class="container">
        <!-- About Us Section -->
        <div class="about-section">
            <h2>Who We Are</h2>
            <p>
                At CRM Solutions, we are dedicated to helping businesses improve their customer relationships through innovative CRM software. 
                Our platform enables teams to manage interactions with customers, streamline workflows, and drive business growth.
            </p>

            <h3>Our Mission</h3>
            <p>
                Our mission is to provide an intuitive, powerful CRM solution that supports businesses of all sizes in managing and growing 
                their customer base. We are committed to enhancing customer experiences and improving team efficiency.
            </p>

            <h3>Our Values</h3>
            <ul>
                <li>Customer-Centricity</li>
                <li>Innovation</li>
                <li>Integrity</li>
                <li>Collaboration</li>
                <li>Excellence</li>
            </ul>
        </div>

        <!-- Team Section -->
        <div class="team-section">
            <h2>Meet Our Team</h2>
            <div class="team-members">
                <!-- Team Member 1 -->
                <div class="team-member">
                    <img src="https://via.placeholder.com/100" alt="Team Member 1">
                    <h4>Jane Doe</h4>
                    <p>CEO & Founder</p>
                    <p>Jane is the visionary behind CRM Solutions, with over 15 years of experience in the tech industry.</p>
                </div>
                <!-- Team Member 2 -->
                <div class="team-member">
                    <img src="https://via.placeholder.com/100" alt="Team Member 2">
                    <h4>John Smith</h4>
                    <p>Chief Technical Officer</p>
                    <p>John leads our engineering team and ensures our product remains cutting-edge and reliable.</p>
                </div>
                <!-- Team Member 3 -->
                <div class="team-member">
                    <img src="https://via.placeholder.com/100" alt="Team Member 3">
                    <h4>Emily Davis</h4>
                    <p>Marketing Director</p>
                    <p>Emily oversees marketing strategies, helping us expand our reach and deliver value to customers.</p>
                </div>
                <!-- Team Member 4 -->
                <div class="team-member">
                    <img src="https://via.placeholder.com/100" alt="Team Member 4">
                    <h4>Michael Brown</h4>
                    <p>Customer Support Lead</p>
                    <p>Michael ensures that our customers receive the best possible support and guidance.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2025 CRM Solutions. All Rights Reserved.</p>
    </footer>
</body>
</html>