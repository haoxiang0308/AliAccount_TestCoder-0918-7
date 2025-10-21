<?php
// Form processing script

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // In a real application, you would save to database or send an email
        // For this example, we'll just save to a file
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "--------------------------\n";
        
        // Save to file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you, <strong>" . $name . "</strong>, for your message. We'll get back to you soon.</p>
                <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        displayForm($errors, $name, $email, $message);
    }
} else {
    // Display the form
    displayForm();
}

// Function to display the form
function displayForm($errors = array(), $name = "", $email = "", $message = "") {
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type='text'], input[type='email'], textarea { width: 300px; padding: 8px; }
            textarea { height: 100px; }
            .error { color: red; margin-bottom: 15px; }
            .btn { padding: 10px 20px; background-color: #4CAF50; color: white; border: none; cursor: pointer; }
        </style>
    </head>
    <body>";
    
    if (!empty($errors)) {
        echo "<div class='error'><strong>Please fix the following errors:</strong><br>";
        foreach ($errors as $error) {
            echo "- " . $error . "<br>";
        }
        echo "</div>";
    }
    
    echo "<h2>Contact Form</h2>
    <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
        <div class='form-group'>
            <label for='name'>Name:</label>
            <input type='text' id='name' name='name' value='" . htmlspecialchars($name) . "' required>
        </div>
        
        <div class='form-group'>
            <label for='email'>Email:</label>
            <input type='email' id='email' name='email' value='" . htmlspecialchars($email) . "' required>
        </div>
        
        <div class='form-group'>
            <label for='message'>Message:</label>
            <textarea id='message' name='message' required>" . htmlspecialchars($message) . "</textarea>
        </div>
        
        <button type='submit' class='btn'>Submit</button>
    </form>
    </body>
    </html>";
}
?>