<?php
/**
 * PHP script to handle form processing
 * This script demonstrates how to process form data, validate it, and save it.
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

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
    $isValid = true;

    // Process name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Validate name (only letters and whitespace)
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }

    // Process email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Validate email
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }

    // Process message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $isValid = false;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If all data is valid, save to file
    if ($isValid) {
        // Create a unique filename based on timestamp and random number
        $filename = "form_submission_" . date('Y-m-d_H-i-s') . "_" . rand(1000, 9999) . ".txt";
        
        // Prepare data to save
        $data = "Form Submission Data\n";
        $data .= "------------------\n";
        $data .= "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "IP Address: " . $_SERVER['REMOTE_ADDR'] . "\n";
        
        // Save to file
        if (file_put_contents($filename, $data)) {
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you for your submission. Your data has been saved to: <strong>$filename</strong></p>";
            echo "<p>Details:</p>";
            echo "<ul>";
            echo "<li><strong>Name:</strong> " . $name . "</li>";
            echo "<li><strong>Email:</strong> " . $email . "</li>";
            echo "<li><strong>Message:</strong> " . $message . "</li>";
            echo "</ul>";
        } else {
            echo "<h2>Error!</h2>";
            echo "<p>There was an error saving your data.</p>";
        }
    } else {
        // Display errors if validation failed
        echo "<h2>Form Submission Error</h2>";
        echo "<ul>";
        if (!empty($nameErr)) echo "<li>Name: " . $nameErr . "</li>";
        if (!empty($emailErr)) echo "<li>Email: " . $emailErr . "</li>";
        if (!empty($messageErr)) echo "<li>Message: " . $messageErr . "</li>";
        echo "</ul>";
        echo "<p><a href='javascript:history.back()'>Go back and fix the errors</a></p>";
    }
} else {
    // Display the form if the page is accessed directly
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type="text"], input[type="email"], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            input[type="submit"]:hover { background-color: #45a049; }
            .error { color: red; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" required></textarea>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>