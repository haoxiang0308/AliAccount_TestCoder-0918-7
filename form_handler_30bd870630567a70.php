<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Initialize variables
$errors = [];
$success_message = '';
$form_data = [];

/**
 * Sanitize input data
 */
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

/**
 * Validate email format
 */
function validate_email($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

/**
 * Process form submission
 */
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form fields
    if (isset($_POST['name'])) {
        $name = sanitize_input($_POST['name']);
        if (empty($name)) {
            $errors[] = 'Name is required.';
        } else {
            $form_data['name'] = $name;
        }
    }
    
    if (isset($_POST['email'])) {
        $email = sanitize_input($_POST['email']);
        if (empty($email)) {
            $errors[] = 'Email is required.';
        } elseif (!validate_email($email)) {
            $errors[] = 'Invalid email format.';
        } else {
            $form_data['email'] = $email;
        }
    }
    
    if (isset($_POST['message'])) {
        $message = sanitize_input($_POST['message']);
        if (empty($message)) {
            $errors[] = 'Message is required.';
        } else {
            $form_data['message'] = $message;
        }
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you could save to database, send email, etc.
        
        // For demonstration, we'll just show a success message
        $success_message = 'Form submitted successfully!';
        
        // Log the form data (in real application, you might save to database)
        error_log('Form submission: ' . print_r($form_data, true));
    }
}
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
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <p><strong>Please correct the following errors:</strong></p>
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo $error; ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if ($success_message): ?>
        <div class="success">
            <p><?php echo $success_message; ?></p>
        </div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER['PHP_SELF']); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($form_data['name']) ? $form_data['name'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($form_data['email']) ? $form_data['email'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required><?php echo isset($form_data['message']) ? $form_data['message'] : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
</body>
</html>