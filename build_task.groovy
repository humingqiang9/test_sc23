// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define a simple build task structure
    task compile {
        description = "Compile source code"
        action = {
            println "Compiling source files..."
            // Simulated compilation process
        }
    }
    
    task test(dependsOn: compile) {
        description = "Run unit tests"
        action = {
            println "Running tests..."
            // Simulated testing process
        }
    }
    
    task packageApp(dependsOn: test) {
        description = "Package the application"
        action = {
            println "Packaging application..."
            // Simulated packaging process
        }
    }
    
    task build(dependsOn: packageApp) {
        description = "Complete build process"
        action = {
            println "Build completed successfully!"
        }
    }
}

// Execute the build task DSL
buildTask()

// Alternative: Define a more complex build task with configuration
class BuildTask {
    String name
    String description
    List<String> dependencies = []
    Closure action
    
    BuildTask(String name) {
        this.name = name
    }
    
    void description(String desc) {
        this.description = desc
    }
    
    void dependsOn(String... deps) {
        this.dependencies.addAll(deps)
    }
    
    void action(Closure closure) {
        this.action = closure
    }
    
    void execute() {
        println "Executing task: $name"
        if (action) {
            action()
        }
    }
}

// Example usage of the BuildTask class
def compileTask = new BuildTask("compile")
compileTask.description("Compile Java source files")
compileTask.action = {
    println "Compiling Java files..."
    // Actual compilation logic would go here
}

def testTask = new BuildTask("test")
testTask.description("Run unit tests")
testTask.dependsOn("compile")
testTask.action = {
    println "Running unit tests..."
    // Actual testing logic would go here
}

// Execute the tasks
compileTask.execute()
testTask.execute()