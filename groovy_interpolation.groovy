#!/usr/bin/env groovy

// Define some variables for interpolation
def name = "Groovy"
def date = new Date()
def number = 42

// Create an interpolated string
def interpolatedString = "Hello, ${name}! Today is ${date}, and the answer is ${number}."

// Create a temporary file (which has a random-like name) and write the string to it
def tempFile = File.createTempFile("interpolated_output_", ".txt")
tempFile.withWriter('UTF-8') { writer ->
    writer.writeLine(interpolatedString)
}

println "Interpolated string saved to: ${tempFile.getAbsolutePath()}"