# Script to generate a random filename and save the Nim template
import std/[random, times, os, strutils]

# Initialize random seed
randomize()

# Generate a random string for the filename
proc generateRandomName(): string =
  result = "nim_template_"
  for i in 0..7:  # Add 8 random characters
    let c = chr(rand(int('a')..int('z')))
    result.add(c)
  result.add(".nim")

# Generate the random filename
let randomFileName = generateRandomName()
echo "Generated random filename: ", randomFileName

# Read the original template content
const originalContent = staticRead("nim_template.nim")

# Write the content to the new file with random name
writeFile(randomFileName, originalContent)

echo "Template saved to: ", randomFileName