<?php
/**
 * PHP Script for Form Processing
 * This script handles form submission, validates input, and saves data
 */

// Generate a random filename for this script (for demonstration)
$random_filename = 'form_handler_' . bin2hex(random_bytes(4)) . '.php';

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Sanitize and validate input data
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Basic validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Save form data to a file (in real application, you might save to database)
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to JSON format
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        
        // Save to file
        $filename = 'form_submissions_' . date('Y-m-d') . '.json';
        if (file_exists($filename)) {
            // Append to existing file
            $existing_data = json_decode(file_get_contents($filename), true);
            $existing_data[] = $data;
            $json_data = json_encode($existing_data, JSON_PRETTY_PRINT);
        } else {
            // Create new file with array
            $json_data = json_encode([$data], JSON_PRETTY_PRINT);
        }
        
        file_put_contents($filename, $json_data);
        
        // Success response
        $success_message = 'Form submitted successfully!';
    }
}

// Generate a random name for the file when initially created
// This is just for the example - in practice the filename is set when the file is created
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 100%; padding: 8px; }
        .error { color: red; }
        .success { color: green; }
    </style>
</head>
<body>
    <h1>Form Processing Example</h1>
    
    <?php if (isset($errors) && !empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo htmlspecialchars($error); ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($success_message)): ?>
        <div class="success"><?php echo htmlspecialchars($success_message); ?></div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <p>This script was saved with a random filename: <?php echo basename(__FILE__); ?></p>
</body>
</html>