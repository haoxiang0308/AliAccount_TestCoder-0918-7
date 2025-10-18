<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Process form data if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate random filename for saving form data
    $randomFilename = generateRandomFilename('txt');
    $filePath = '/workspace/' . $randomFilename;
    
    // Save form data to file
    $fileContent = "Form Submission Data:\n";
    $fileContent .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
    $fileContent .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $fileContent .= "$field: $value\n";
    }
    
    $fileContent .= "------------------------\n";
    
    if (file_put_contents($filePath, $fileContent)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Form data saved to file: <strong>$randomFilename</strong></p>";
        echo "<p>File location: $filePath</p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not save form data to file.</p>";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="5" cols="40"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>