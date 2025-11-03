<?php
// PHP Form Processing Script

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Define variables and initialize with empty values
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";

    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
        }
    }

    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
        }
    }

    // Process message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If no errors, process the form data
    if (empty($nameErr) && empty($emailErr) && empty($messageErr)) {
        // Here you would typically save to database, send email, etc.
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p><strong>Name:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Message:</strong> " . $message . "</p>";
        
        // Example: Save to file
        $logData = date('Y-m-d H:i:s') . " - Name: $name, Email: $email, Message: $message\n";
        file_put_contents("form_submissions.txt", $logData, FILE_APPEND | LOCK_EX);
    } else {
        // Display errors
        echo "<h2>Form Submission Error</h2>";
        echo "<p>" . $nameErr . "</p>";
        echo "<p>" . $emailErr . "</p>";
        echo "<p>" . $messageErr . "</p>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            .error {color: #FF0000;}
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <p><span class="error">* required field</span></p>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
            Name: <input type="text" name="name" required>
            <span class="error">* </span>
            <br><br>
            
            E-mail: <input type="text" name="email" required>
            <span class="error">* </span>
            <br><br>
            
            Message: <textarea name="message" rows="5" cols="40" required></textarea>
            <span class="error">* </span>
            <br><br>
            
            <input type="submit" name="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>