<?php
/**
 * PHP script to handle form processing
 * This script processes form data and saves it to a file
 */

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
if ($_POST) {
    // Sanitize input data
    $formData = array();
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Generate a random filename
    $randomFileName = generateRandomFilename('txt');
    
    // Save form data to the randomly named file
    $fileContent = "Form Data Received at: " . date('Y-m-d H:i:s') . "\n";
    $fileContent .= "----------------------------------------\n";
    foreach ($formData as $key => $value) {
        $fileContent .= $key . ": " . $value . "\n";
    }
    
    // Write to file
    if (file_put_contents($randomFileName, $fileContent)) {
        echo "Form processed successfully! Data saved to file: " . $randomFileName . "<br>";
    } else {
        echo "Error saving form data to file.<br>";
    }
    
    // Display the received data
    echo "<h3>Received Form Data:</h3>";
    foreach ($formData as $key => $value) {
        echo "<strong>" . $key . ":</strong> " . $value . "<br>";
    }
} else {
    // Display a sample form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
    </head>
    <body>
        <h2>Sample Form for Testing</h2>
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
    <?php
}
?>