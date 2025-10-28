<?php
/**
 * PHP Form Handler Script
 * Processes form data and saves it to a file
 */

// Generate a random filename
$random_filename = 'form_data_' . uniqid() . '.txt';

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $form_data = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $form_data[$key] = implode(', ', $value);
        } else {
            $form_data[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Add timestamp
    $form_data['timestamp'] = date('Y-m-d H:i:s');
    
    // Convert to string for saving
    $data_string = "Form Submission Data:\n";
    foreach ($form_data as $field => $value) {
        $data_string .= "$field: $value\n";
    }
    $data_string .= "\n---\n\n";
    
    // Save to file
    $result = file_put_contents($random_filename, $data_string, FILE_APPEND | LOCK_EX);
    
    if ($result !== false) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to: <strong>$random_filename</strong></p>";
        echo "<h3>Submitted data:</h3><pre>";
        print_r($form_data);
        echo "</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file: $random_filename</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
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
                <textarea id="message" name="message" rows="4" cols="50"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>