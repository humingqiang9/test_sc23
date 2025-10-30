// Advanced Groovy DSL for build tasks with Gradle-like syntax
class TaskManager {
    Map<String, Task> tasks = [:]
    
    def task(String name, Closure closure) {
        def task = new Task(name)
        closure.delegate = task
        closure()
        tasks[name] = task
        return task
    }
    
    def executeTask(String name) {
        if (tasks[name]) {
            tasks[name].execute()
        } else {
            println "Task $name not found!"
        }
    }
    
    def executeAll() {
        tasks.each { name, task ->
            executeTask(name)
        }
    }
}

class Task {
    String name
    String description = ""
    List<String> dependencies = []
    Closure action
    
    Task(String name) {
        this.name = name
    }
    
    def dependsOn(String... deps) {
        dependencies.addAll(deps)
    }
    
    def doLast(Closure closure) {
        action = closure
    }
    
    def execute() {
        println "Running task: $name"
        if (action) {
            action()
        } else {
            println "No action defined for task $name"
        }
    }
}

// Create a task manager instance
def project = new TaskManager()

// Define build tasks using DSL
project.task('clean') {
    description = 'Clean build directory'
    doLast {
        println 'Cleaning build artifacts...'
    }
}

project.task('compile') {
    description = 'Compile source code'
    dependsOn 'clean'
    doLast {
        println 'Compiling source files...'
    }
}

project.task('test') {
    description = 'Run unit tests'
    dependsOn 'compile'
    doLast {
        println 'Executing unit tests...'
    }
}

project.task('package') {
    description = 'Package the application'
    dependsOn 'test'
    doLast {
        println 'Creating application package...'
    }
}

project.task('deploy') {
    description = 'Deploy the application'
    dependsOn 'package'
    doLast {
        println 'Deploying application...'
    }
}

// Execute all tasks
println "Starting build process..."
project.executeTask('clean')
project.executeTask('compile')
project.executeTask('test')
project.executeTask('package')
project.executeTask('deploy')
println "Build process completed!"