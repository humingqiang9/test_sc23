<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    } elseif (strlen($name) < 2) {
        $errors[] = "Name must be at least 2 characters long";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    } elseif (strlen($message) < 10) {
        $errors[] = "Message must be at least 10 characters long";
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        
        // For demonstration, we'll save to a text file
        $data = "Name: $name\n";
        $data .= "Email: $email\n";
        $data .= "Message: $message\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "------------------------\n";
        
        // Save to file
        $filename = 'form_submissions_' . date('Y-m-d') . '.txt';
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted Successfully</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .success { background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; border: 1px solid #c3e6cb; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Thank you for your submission!</h2>
                <p>Name: " . $name . "</p>
                <p>Email: " . $email . "</p>
                <p>Message: " . nl2br($message) . "</p>
                <p>Your form has been submitted successfully.</p>
                <a href='javascript:history.back()'>Go back</a>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .error { background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; border: 1px solid #f5c6cb; }
                .form { background-color: white; padding: 20px; border-radius: 5px; margin-top: 20px; }
            </style>
        </head>
        <body>
            <div class='error'>
                <h2>Please fix the following errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "      </ul>
                <a href='javascript:history.back()'>Go back to form</a>
            </div>
        </body>
        </html>";
    }
} else {
    // If not a POST request, show the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .form { background-color: white; padding: 20px; border-radius: 5px; max-width: 500px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type='text'], input[type='email'], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 100px; }
            input[type='submit'] { background-color: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            input[type='submit']:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class='form'>
            <h2>Contact Form</h2>
            <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
                <div class='form-group'>
                    <label for='name'>Name:</label>
                    <input type='text' id='name' name='name' required>
                </div>
                <div class='form-group'>
                    <label for='email'>Email:</label>
                    <input type='email' id='email' name='email' required>
                </div>
                <div class='form-group'>
                    <label for='message'>Message:</label>
                    <textarea id='message' name='message' placeholder='Please enter your message here...' required></textarea>
                </div>
                <input type='submit' value='Submit'>
            </form>
        </div>
    </body>
    </html>";
}
?>