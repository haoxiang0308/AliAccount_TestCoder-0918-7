# Chef recipe to create a user

# Create a user with specified attributes
user 'newuser' do
  comment 'A new user account'
  uid 1001
  gid 'users'
  home '/home/newuser'
  shell '/bin/bash'
  password '$6$randomsalt$hashedpassword'  # This is a placeholder hash
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/newuser' do
  owner 'newuser'
  group 'users'
  mode '0755'
  action :create
  not_if { ::Dir.exist?('/home/newuser') }
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'newuser'
  append true
end