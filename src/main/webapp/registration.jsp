<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">
<title>Registeration form</title>

<!-- Font Icon -->
<link rel="stylesheet"
	href="fonts/material-icon/css/material-design-iconic-font.min.css">

<!-- Main css -->
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<input type="hidden" id="Status" value="${Status}">

	<div class="main">

		<!-- Sign up form -->
		<section class="signup">
			<div class="container">
				<div class="signup-content">
					<div class="signup-form">
						<h2 class="form-title">Sign up</h2>
					
						<form method="post" action="Register" class="register-form"
							id="register-form">
							<div class="form-group">
								<label for="name"><i
									class="zmdi zmdi-account material-icons-name"></i></label> <input
									type="text" name="name" id="name" placeholder="Your Name" />
							</div>
							<div class="form-group">
								<label for="email"><i class="zmdi zmdi-email"></i></label> <input
									type="email" name="email" id="email" placeholder="Your Email" />
							</div>
							<div class="form-group">
								<label for="pass"><i class="zmdi zmdi-lock"></i></label> <input
									type="password" name="pass" id="pass" placeholder="Password" />
							</div>
							<div class="form-group">
								<label for="re-pass"><i class="zmdi zmdi-lock-outline"></i></label>
								<input type="password" name="re_pass" id="re_pass"
									placeholder="Repeat your password" />
							</div>
							<div class="form-group">
								<label for="contact"><i class="zmdi zmdi-lock-outline"></i></label>
								<input type="text" name="contact" id="contact"
									placeholder="Contact no" />
							</div>
							<div class="form-group">
								<input type="checkbox" name="agree-term" id="agree-term"
									class="agree-term" /> <label for="agree-term"
									class="label-agree-term"><span><span></span></span>I
									agree all statements in <a href="#" class="term-service">Terms
										of service</a></label>
							</div>
							<div class="form-group form-button">
								<input type="submit" name="signup" id="signup"
									class="form-submit" value="Register" />
							</div>
						</form>
					</div>
					<div class="signup-image">
						<figure>
							<img src="images/signup-image.jpeg" alt="sing up image">
						</figure>
						<a href="login.jsp" class="signup-image-link">I am already
							member</a>
					</div>
				</div>
			</div>
		</section>


	</div>
	<!-- JS -->
	<script src="vendor/jquery/jquery.min.js"></script>
	<script src="js/main.js"></script>
	<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
	<link rel="stylesheet" href="alert/dist/sweetalert.css">
	
	
	<script type="text/javascript">
	var Status = document.getElementById("Status").value;
	if(Status =="success"){
		swal("Congrats","Account Created Successfully","success").then(() => {
            window.location.href = "login.jsp"; // Redirect to login
        });
		
	}
	
	const nameField = document.getElementById("name");
	const emailField = document.getElementById("email");
	const passField = document.getElementById("pass");
	const rePassField = document.getElementById("re_pass");
	const contactField = document.getElementById("contact");
	const agreeCheckbox = document.getElementById("agree-term");
	const signupBtn = document.getElementById("signup");

	// Regex patterns
	const emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
	const contactPattern = /^[0-9]{10}$/;

	// Show error message below field
	function showError(field, message) {
    let errorElem = field.nextElementSibling;
    if (!errorElem || !errorElem.classList.contains("error-msg")) {
        errorElem = document.createElement("div");
        errorElem.classList.add("error-msg");
        field.parentNode.insertBefore(errorElem, field.nextSibling);
    }
    errorElem.textContent = message;
    field.classList.add("invalid"); // Add red border
}

function clearError(field) {
    let errorElem = field.nextElementSibling;
    if (errorElem && errorElem.classList.contains("error-msg")) {
        errorElem.textContent = "";
    }
    field.classList.remove("invalid"); // Remove red border
}


	// Enable next field if current valid
	nameField.addEventListener("input", () => {
	    if(nameField.value.trim() === "") {
	        emailField.disabled = true;
	        showError(nameField, "Name cannot be empty");
	    } else {
	        emailField.disabled = false;
	        clearError(nameField);
	    }
	});

	emailField.addEventListener("input", () => {
	    if(!emailPattern.test(emailField.value.trim())) {
	        passField.disabled = true;
	        showError(emailField, "Invalid email format");
	    } else {
	        passField.disabled = false;
	        clearError(emailField);
	    }
	});

	passField.addEventListener("input", () => {
	    if(passField.value.length < 6) {
	        rePassField.disabled = true;
	        showError(passField, "Password must be at least 6 characters");
	    } else {
	        rePassField.disabled = false;
	        clearError(passField);
	    }
	});

	rePassField.addEventListener("input", () => {
	    if(rePassField.value !== passField.value || rePassField.value === "") {
	        contactField.disabled = true;
	        showError(rePassField, "Passwords do not match");
	    } else {
	        contactField.disabled = false;
	        clearError(rePassField);
	    }
	});

	contactField.addEventListener("input", () => {
	    if(!contactPattern.test(contactField.value.trim())) {
	        agreeCheckbox.disabled = true;
	        showError(contactField, "Enter a valid 10-digit number");
	    } else {
	        agreeCheckbox.disabled = false;
	        clearError(contactField);
	    }
	});

	agreeCheckbox.addEventListener("change", () => {
	    signupBtn.disabled = !agreeCheckbox.checked;
	});

	// Form submission validation
	document.getElementById("register-form").addEventListener("submit", function(e){
	    let valid = true;

	    if(nameField.value.trim() === "") { showError(nameField, "Enter your name"); valid=false; }
	    if(!emailPattern.test(emailField.value.trim())) { showError(emailField, "Enter a valid email"); valid=false; }
	    if(passField.value.length < 6) { showError(passField, "Password min 6 chars"); valid=false; }
	    if(rePassField.value !== passField.value || rePassField.value==="") { showError(rePassField, "Passwords do not match"); valid=false; }
	    if(!contactPattern.test(contactField.value.trim())) { showError(contactField, "Enter valid 10-digit number"); valid=false; }
	    if(!agreeCheckbox.checked) { swal("Error", "You must agree to the terms", "error"); valid=false; }

	    if(!valid) e.preventDefault();
	});
	</script>



</body>
<!-- This templates was made by Colorlib (https://colorlib.com) -->
</html>