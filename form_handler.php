<?php
/**
 * Form Processing Script
 * Handles form submissions and processes the data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    
    return $randomString . '.' . $extension;
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Collect all form fields
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
    }
    
    // Example: Save form data to a file or database
    $timestamp = date('Y-m-d H:i:s');
    $logEntry = "Form submitted at: {$timestamp}\n";
    $logEntry .= "Data: " . print_r($formData, true) . "\n";
    $logEntry .= "------------------------\n";
    
    // Append to a log file
    file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename for a new script
    $randomFileName = generateRandomFileName('php');
    $randomFilePath = $randomFileName;
    
    // Create a new PHP file with random name containing the form data
    $newFileContent = "<?php\n";
    $newFileContent .= "/* Auto-generated PHP file from form submission */\n";
    $newFileContent .= "/* Generated on: " . date('Y-m-d H:i:s') . " */\n\n";
    $newFileContent .= "// Form submission data:\n";
    
    foreach ($formData as $key => $value) {
        $newFileContent .= "\$$key = '" . addslashes($value) . "';\n";
    }
    
    $newFileContent .= "?>\n";
    
    // Save the new file
    file_put_contents($randomFilePath, $newFileContent);
    
    // Send response back to user
    echo "<h2>Form Submitted Successfully!</h2>";
    echo "<p>Your form has been processed.</p>";
    echo "<p>A new PHP file has been created with the name: <strong>{$randomFileName}</strong></p>";
    echo "<p>Form Data Received:</p><pre>" . print_r($formData, true) . "</pre>";
} else {
    // Display a sample form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            form { max-width: 500px; }
            label { display: block; margin: 10px 0 5px 0; }
            input, textarea, select { width: 100%; padding: 8px; margin-bottom: 10px; }
            input[type="submit"] { background-color: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Sample Form for Processing</h1>
        <form method="POST" action="">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="4"></textarea>
            
            <label for="subject">Subject:</label>
            <select id="subject" name="subject">
                <option value="general">General Inquiry</option>
                <option value="support">Support</option>
                <option value="feedback">Feedback</option>
            </select>
            
            <input type="submit" value="Submit Form">
        </form>
    </body>
    </html>
    <?php
}
?>