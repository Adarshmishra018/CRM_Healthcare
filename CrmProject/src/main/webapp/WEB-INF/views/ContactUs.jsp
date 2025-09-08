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
<link rel="stylesheet" type="text/css" href="css/styleContactUs.css"/>

</head>
<body>
<jsp:include page="header-crm.jsp"></jsp:include>



<!-- Header Section -->
    <header>
        <h1>Contact Us</h1>
    </header>

    <!-- Main Content -->
    <div class="container">
        <!-- Contact Info Section -->
        <div class="contact-info">
            <h2>Get in Touch</h2>
            <p>If you have any questions or need assistance, feel free to contact us. We are here to help you!</p>

            <div class="contact-item">
                <i class="fas fa-map-marker-alt"></i>
                <span>123 CRM Street, Suite 456, Business City, ABC Country</span>
            </div>

            <div class="contact-item">
                <i class="fas fa-phone-alt"></i>
                <span>+1 234 567 890</span>
            </div>

            <div class="contact-item">
                <i class="fas fa-envelope"></i>
                <span>support@crm-solutions.com</span>
            </div>
        </div>

        <!-- Contact Form Section -->
        <div class="contact-form">
            <h2>Send Us a Message</h2>
            <form action="mailto:support@crm-solutions.com" method="post" enctype="text/plain">
                <!-- Name Field -->
                <label for="name">Your Name</label>
                <input type="text" id="name" name="name" required placeholder="Enter your full name">

                <!-- Email Field -->
                <label for="email">Your Email</label>
                <input type="email" id="email" name="email" required placeholder="Enter your email address">

                <!-- Message Field -->
                <label for="message">Your Message</label>
                <textarea id="message" name="message" required placeholder="Type your message here..."></textarea>

                <!-- Submit Button -->
                <button type="submit">Send Message</button>
            </form>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2025 CRM Solutions. All Rights Reserved.</p>
    </footer>

</body>
</html>