// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define task dependencies
    dependsOn 'clean', 'compile', 'test'
    
    // Configuration closure
    configuration {
        sourceDir = 'src/main/groovy'
        outputDir = 'build/classes'
        testDir = 'src/test/groovy'
    }
    
    // Execute build steps
    clean {
        description = 'Cleans the build directory'
        actions = [
            { println 'Cleaning build directory...' },
            { new File('build').deleteDir() }
        ]
    }
    
    compile {
        description = 'Compiles source code'
        actions = [
            { println 'Compiling source code...' },
            { 
                // Simulate compilation
                def srcDir = new File(configuration.sourceDir)
                def outDir = new File(configuration.outputDir)
                outDir.mkdirs()
                println "Compiled files from ${srcDir} to ${outDir}"
            }
        ]
    }
    
    test {
        description = 'Runs unit tests'
        actions = [
            { println 'Running tests...' },
            { 
                // Simulate test execution
                println 'All tests passed!'
            }
        ]
    }
    
    build {
        description = 'Main build task'
        actions = [
            { println 'Building final artifact...' },
            { 
                // Simulate final build
                def artifact = new File('build/artifact.jar')
                artifact.parentFile.mkdirs()
                artifact.text = 'Simulated build artifact'
                println "Created artifact: ${artifact.absolutePath}"
            }
        ]
    }
    
    // Execute all tasks in order
    ['clean', 'compile', 'test', 'build'].each { taskName ->
        def task = getTask(taskName)
        if (task) {
            println "Executing ${taskName} task..."
            task.actions.each { action -> action() }
        }
    }
    
    println "Build process completed successfully!"
}

// Helper method to get a task by name
def getTask(name) {
    return this.&"${name}"
}

// Execute the build task
buildTask()