import psutil
import random
import string
from datetime import datetime

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}{extension}"

def get_processes_and_save():
    """Get list of processes and save to a file with random name"""
    # Generate random filename
    filename = generate_random_filename()
    
    # Get list of processes
    processes = psutil.process_iter(['pid', 'name', 'username', 'status'])
    
    # Write process information to file
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(f"Process List - Generated at {datetime.now()}\n")
        f.write(f"{'PID':<10} {'Name':<30} {'User':<20} {'Status':<15}\n")
        f.write("-" * 80 + "\n")
        
        for process in processes:
            try:
                proc_info = process.info
                f.write(f"{proc_info['pid']:<10} {proc_info['name'][:29]:<30} {str(proc_info['username'])[:19]:<20} {proc_info['status']:<15}\n")
            except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
                # Handle cases where process might have terminated or is inaccessible
                continue
    
    print(f"Process list saved to {filename}")

if __name__ == "__main__":
    get_processes_and_save()