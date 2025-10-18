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
    
    // Process form data
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $valid = true;
    
    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $valid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $valid = false;
        }
    }
    
    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $valid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $valid = false;
        }
    }
    
    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $valid = false;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If all data is valid, save to file
    if ($valid) {
        // Prepare data to save
        $formData = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON format
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to a file
        $filename = "form_submissions_" . date('Y-m-d') . ".json";
        $file = fopen($filename, "a");
        fwrite($file, $jsonString . "\n");
        fclose($file);
        
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for your message.</p>";
        echo "<p>We will contact you at <strong>" . $email . "</strong>.</p>";
    } else {
        // Display errors
        echo "<h2>Form Submission Failed</h2>";
        echo "<p style='color: red;'>Please correct the following errors:</p>";
        if (!empty($nameErr)) {
            echo "<p style='color: red;'>Name: " . $nameErr . "</p>";
        }
        if (!empty($emailErr)) {
            echo "<p style='color: red;'>Email: " . $emailErr . "</p>";
        }
        if (!empty($messageErr)) {
            echo "<p style='color: red;'>Message: " . $messageErr . "</p>";
        }
    }
} else {
    // Display form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type="text"], input[type="email"], textarea {
                width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;
            }
            textarea { height: 100px; }
            .error { color: red; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
                <span class="error"></span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
                <span class="error"></span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" required></textarea>
                <span class="error"></span>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>