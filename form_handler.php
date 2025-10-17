<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and saves data.
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form processing function
function processForm() {
    $errors = [];
    $success = false;
    $formData = [];

    // Check if the request method is POST
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        return ['success' => false, 'errors' => ['Method not allowed']];
    }

    // Process and validate form fields
    if (isset($_POST['name']) && !empty(trim($_POST['name']))) {
        $formData['name'] = htmlspecialchars(trim($_POST['name']));
    } else {
        $errors[] = 'Name is required';
    }

    if (isset($_POST['email']) && !empty(trim($_POST['email']))) {
        $email = trim($_POST['email']);
        if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $formData['email'] = htmlspecialchars($email);
        } else {
            $errors[] = 'Invalid email format';
        }
    } else {
        $errors[] = 'Email is required';
    }

    if (isset($_POST['message']) && !empty(trim($_POST['message']))) {
        $formData['message'] = htmlspecialchars(trim($_POST['message']));
    } else {
        $errors[] = 'Message is required';
    }

    // If no errors, save the data
    if (empty($errors)) {
        $success = saveFormData($formData);
        if (!$success) {
            $errors[] = 'Failed to save form data';
        }
    }

    return [
        'success' => $success,
        'errors' => $errors,
        'data' => $formData
    ];
}

// Function to save form data to a file
function saveFormData($data) {
    $timestamp = date('Y-m-d H:i:s');
    $entry = "Date: {$timestamp}\n";
    $entry .= "Name: {$data['name']}\n";
    $entry .= "Email: {$data['email']}\n";
    $entry .= "Message: {$data['message']}\n";
    $entry .= "-------------------------\n\n";

    $filename = 'form_submissions_' . date('Y-m') . '.txt'; // Monthly log file
    $result = file_put_contents($filename, $entry, FILE_APPEND | LOCK_EX);
    
    return $result !== false;
}

// Process the form
$result = processForm();

// Output response
if ($result['success']) {
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <title>Form Submission Result</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .success { color: green; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2 class='success'>Form Submitted Successfully!</h2>
            <p>Thank you, <strong>{$result['data']['name']}</strong>, for your message. We'll get back to you at <strong>{$result['data']['email']}</strong> soon.</p>
            <p><a href='#' onclick='window.history.back();'>Submit another form</a></p>
        </div>
    </body>
    </html>";
} else {
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <title>Form Submission Result</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .error { color: red; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2 class='error'>Form Submission Failed</h2>
            <ul>";
    foreach ($result['errors'] as $error) {
        echo "<li>{$error}</li>";
    }
    echo "      </ul>
            <p><a href='#' onclick='window.history.back();'>Try again</a></p>
        </div>
    </body>
    </html>";
}
?>