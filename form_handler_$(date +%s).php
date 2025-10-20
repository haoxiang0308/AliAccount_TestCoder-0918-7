<?php
/**
 * Form Processing Script
 * Handles form submission, validates data, and saves to file
 */

// Generate a random filename for the script
$random_filename = 'form_data_' . time() . '_' . rand(1000, 9999) . '.txt';

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validate_email($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = sanitize_input($_POST["name"] ?? '');
    $email = sanitize_input($_POST["email"] ?? '');
    $message = sanitize_input($_POST["message"] ?? '');
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!validate_email($email)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data for saving
        $form_data = "Name: " . $name . "\n";
        $form_data .= "Email: " . $email . "\n";
        $form_data .= "Message: " . $message . "\n";
        $form_data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $form_data .= "------------------------\n";
        
        // Save to file
        if (file_put_contents($random_filename, $form_data, FILE_APPEND | LOCK_EX)) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Data saved to: " . $random_filename . "</p>";
            echo "<p><a href='?view=" . urlencode($random_filename) . "'>View saved data</a></p>";
        } else {
            echo "<h2>Error saving data!</h2>";
            echo "<p>Could not save form data to file.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form submission failed!</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='javascript:history.back()'>Go back and fix errors</a></p>";
    }
} elseif (isset($_GET['view']) && file_exists($_GET['view'])) {
    // View saved form data
    echo "<h2>Saved Form Data:</h2>";
    echo "<pre>" . htmlspecialchars(file_get_contents($_GET['view'])) . "</pre>";
    echo "<p><a href='./'>Submit another form</a></p>";
} else {
    // Display the form
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="">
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
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>