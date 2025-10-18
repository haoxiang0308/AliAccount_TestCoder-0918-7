<?php
// Form processing script
// This script handles form submission, validates input, sanitizes data, and provides feedback

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define an array to store errors
$errors = array();

// Define variables to store form data
$name = $email = $message = "";

// Check if the form has been submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $errors[] = "Name is required";
    } else {
        $name = sanitize_input($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/",$name)) {
            $errors[] = "Only letters and white space allowed in name";
        }
    }
    
    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $errors[] = "Email is required";
    } else {
        $email = sanitize_input($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        }
    }
    
    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $errors[] = "Message is required";
    } else {
        $message = sanitize_input($_POST["message"]);
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // In a real application, you would save to database or send email here
        // For this example, we'll just show a success message
        $success = true;
    }
}

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);           // Remove leading/trailing whitespace
    $data = stripslashes($data);   // Remove backslashes
    $data = htmlspecialchars($data); // Convert special characters to HTML entities
    return $data;
}

// Display the form (with results if submitted)
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .error { color: red; }
        .success { color: green; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 300px; padding: 8px; }
        .submit-btn { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php
    // Display errors if any
    if (!empty($errors)) {
        echo "<div class='error'>";
        foreach ($errors as $error) {
            echo "<p>$error</p>";
        }
        echo "</div>";
    }
    
    // Display success message if form was processed successfully
    if (isset($success) && $success) {
        echo "<div class='success'>";
        echo "<h3>Form submitted successfully!</h3>";
        echo "<p>Name: " . $name . "</p>";
        echo "<p>Email: " . $email . "</p>";
        echo "<p>Message: " . $message . "</p>";
        echo "</div>";
    }
    ?>
    
    <!-- Display the form -->
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo $name; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="text" id="email" name="email" value="<?php echo $email; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" cols="40"><?php echo $message; ?></textarea>
        </div>
        
        <input type="submit" value="Submit" class="submit-btn">
    </form>
</body>
</html>