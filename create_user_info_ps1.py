import os
import random
import string
import getpass
import pwd
import socket

def get_current_user_info():
    """Get current user information similar to what PowerShell would get"""
    username = getpass.getuser()
    user_info = pwd.getpwnam(username)
    
    current_user_info = {
        'UserName': username,
        'UserID': user_info.pw_uid,
        'UserGroupID': user_info.pw_gid,
        'HomeDirectory': user_info.pw_dir,
        'Shell': user_info.pw_shell,
        'FullName': user_info.pw_gecos,
        'ComputerName': socket.gethostname(),
    }
    
    return current_user_info

def generate_random_filename():
    """Generate a random filename with .ps1 extension"""
    random_num = random.randint(1000, 9999)
    return f"UserInfo_{random_num}.ps1"

def create_ps1_content(user_info):
    """Create the content for the PowerShell script"""
    content = f"""# Current User Information
UserName: {user_info['UserName']}
UserID: {user_info['UserID']}
UserGroupID: {user_info['UserGroupID']}
HomeDirectory: {user_info['HomeDirectory']}
Shell: {user_info['Shell']}
FullName: {user_info['FullName']}
ComputerName: {user_info['ComputerName']}
"""
    return content

def main():
    # Get current user information
    user_info = get_current_user_info()
    
    # Create PowerShell script content
    ps1_content = create_ps1_content(user_info)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(ps1_content)
    
    print(f"Current user information has been saved to {random_filename}")
    print(ps1_content)

if __name__ == "__main__":
    main()