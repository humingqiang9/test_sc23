<?php

class MagicClass {
    private $properties = [];
    
    // Magic method to set property value
    public function __set($name, $value) {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }
    
    // Magic method to get property value
    public function __get($name) {
        echo "Getting property '$name'\n";
        if (isset($this->properties[$name])) {
            return $this->properties[$name];
        } else {
            echo "Property '$name' does not exist\n";
            return null;
        }
    }
    
    // Magic method to check if property exists
    public function __isset($name) {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }
    
    // Magic method to unset property
    public function __unset($name) {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }
    
    // Magic method called when object is treated as string
    public function __toString() {
        return "MagicClass instance with properties: " . implode(', ', array_keys($this->properties));
    }
    
    // Magic method called when object is called as function (if implementing callable)
    public function __invoke($param = null) {
        echo "Object invoked as function with parameter: $param\n";
        return "Invoked with: $param";
    }
    
    // Magic method called when object is cloned
    public function __clone() {
        echo "Object is being cloned\n";
        $this->properties = $this->properties; // Copy properties to new instance
    }
    
    // Magic method called when object is serialized
    public function __sleep() {
        echo "Object is being serialized\n";
        return array_keys($this->properties); // Return property names to be serialized
    }
    
    // Magic method called when object is unserialized
    public function __wakeup() {
        echo "Object has been unserialized\n";
        if (!isset($this->properties)) {
            $this->properties = [];
        }
    }
    
    // Magic method called when calling method that doesn't exist
    public function __call($name, $arguments) {
        echo "Calling method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Method $name does not exist but was called with: " . implode(', ', $arguments);
    }
    
    // Magic method called when calling static method that doesn't exist
    public static function __callStatic($name, $arguments) {
        echo "Calling static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Static method $name does not exist but was called with: " . implode(', ', $arguments);
    }
}

// Example usage:
/*
$magic = new MagicClass();

// Using __set
$magic->name = "John";
$magic->age = 30;

// Using __get
echo $magic->name . "\n";

// Using __isset
var_dump(isset($magic->name));

// Using __unset
unset($magic->age);

// Using __toString
echo $magic . "\n";

// Using __invoke (if the class was designed to be invoked)
// $result = $magic("test");

// Using __call
$magic->someMethod("arg1", "arg2");

// Using __callStatic
MagicClass::someStaticMethod("staticArg1", "staticArg2");
*/