<?php
// Simple form handler script
if ($_POST) {
    // Sanitize input data
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');
    $message = htmlspecialchars($_POST['message'] ?? '');
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        $error = "Name and email are required fields.";
    } else {
        // Process the form data (in this case just display it)
        $success = true;
        $submitted_data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Optional: Save to file or database
        // file_put_contents('form_submissions.json', json_encode($submitted_data) . "\n", FILE_APPEND);
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Handler</title>
</head>
<body>
    <?php if (isset($error)): ?>
        <div style="color: red;"><?php echo $error; ?></div>
    <?php endif; ?>
    
    <?php if (isset($success)): ?>
        <div style="color: green;">Form submitted successfully!</div>
        <h3>Submitted Data:</h3>
        <ul>
            <li>Name: <?php echo $submitted_data['name']; ?></li>
            <li>Email: <?php echo $submitted_data['email']; ?></li>
            <li>Message: <?php echo $submitted_data['message']; ?></li>
            <li>Time: <?php echo $submitted_data['timestamp']; ?></li>
        </ul>
    <?php endif; ?>
    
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
            <textarea id="message" name="message"></textarea>
        </p>
        <p>
            <input type="submit" value="Submit">
        </p>
    </form>
</body>
</html>