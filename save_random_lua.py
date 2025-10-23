import random
import string
import subprocess
import os

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}.lua"

# Generate random filename
random_filename = generate_random_filename()
full_path = os.path.join("/workspace", random_filename)

# Read the original Lua script
with open("/workspace/student_grades.lua", "r") as original_file:
    lua_content = original_file.read()

# Modify the content to save the result to the random file
# We need to remove the return statement and instead save the data to a new file
modified_content = lua_content.replace("return resultTable", f"""
-- Convert the result table to a string representation for saving
function tableToString(t, indent)
    indent = indent or 0
    local str = "{{\\n"
    local spacing = string.rep("  ", indent + 1)
    
    for k, v in pairs(t) do
        str = str .. spacing
        if type(k) == "string" then
            str = str .. '["' .. k .. '"] = '
        else
            str = str .. "[" .. k .. "] = "
        end
        
        if type(v) == "table" then
            str = str .. tableToString(v, indent + 1)
        elseif type(v) == "string" then
            str = str .. '"' .. v .. '"'
        elseif type(v) == "number" then
            str = str .. v
        else
            str = str .. tostring(v)
        end
        
        str = str .. ",\\n"
    end
    
    str = str .. string.rep("  ", indent) .. "}}"
    return str
end

-- Save the result to the random file
local file = io.open("{random_filename}", "w")
if file then
    file:write("local resultTable = " .. tableToString(resultTable) .. "\\n")
    file:write("return resultTable\\n")
    file:close()
    print("Data saved to " .. "{random_filename}")
else
    print("Error: Could not open file for writing")
end
""")

# Write the modified content to a temporary file
temp_file = "/workspace/temp_script.lua"
with open(temp_file, "w") as temp:
    temp.write(modified_content)

# Execute the temporary Lua script
try:
    result = subprocess.run(["lua", temp_file], 
                          cwd="/workspace", 
                          capture_output=True, 
                          text=True)
    print("Script output:", result.stdout)
    if result.stderr:
        print("Errors:", result.stderr)
except FileNotFoundError:
    print("Lua interpreter not found. Installing Lua...")
    subprocess.run(["apt-get", "update"])
    subprocess.run(["apt-get", "install", "-y", "lua5.3"])
    
    # Try running the script again
    result = subprocess.run(["lua", temp_file], 
                          cwd="/workspace", 
                          capture_output=True, 
                          text=True)
    print("Script output:", result.stdout)
    if result.stderr:
        print("Errors:", result.stderr)

# Clean up the temporary file
os.remove(temp_file)