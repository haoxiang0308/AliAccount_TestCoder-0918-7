<?php
// Form processing script
// This script handles form data submission and validation

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = $email = $message = "";
    $nameErr = $emailErr = "";
    
    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
        }
    }
    
    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
        }
    }
    
    // Sanitize message if provided
    if (isset($_POST["message"])) {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If there are no errors, process the data
    if (empty($nameErr) && empty($emailErr)) {
        // In a real application, you would save to database or send email here
        echo "<h2>Form Submission Successful</h2>";
        echo "<p><strong>Name:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Message:</strong> " . $message . "</p>";
        
        // Optional: Save data to file or database
        $data = "Name: $name\nEmail: $email\nMessage: $message\nTime: " . date('Y-m-d H:i:s') . "\n---\n";
        file_put_contents("form_submissions.txt", $data, FILE_APPEND | LOCK_EX);
        
        echo "<p>Your form has been submitted successfully!</p>";
    } else {
        // Display errors
        echo "<h2>Form Submission Error</h2>";
        echo "<p>Name Error: " . $nameErr . "</p>";
        echo "<p>Email Error: " . $emailErr . "</p>";
        
        // Provide a link back to the form
        echo '<p><a href="#" onclick="window.history.back();">Go back to form</a></p>';
    }
} else {
    // If not a POST request, show a simple form for testing
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            .error { color: #FF0000; }
            body { font-family: Arial, sans-serif; margin: 40px; }
            form { max-width: 500px; }
            input, textarea { width: 100%; padding: 8px; margin: 5px 0; }
            input[type="submit"] { background: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type="submit"]:hover { background: #45a049; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="' . htmlspecialchars($_SERVER["PHP_SELF"]) . '">
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" required><br>
            
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br>
            
            <label for="message">Message:</label><br>
            <textarea id="message" name="message" rows="5"></textarea><br>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>';
}
?>