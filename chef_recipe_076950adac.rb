# Chef recipe to create a user

# Create a user with specified attributes
user 'demo_user' do
  comment 'Demo user created by Chef'
  uid 1002
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  manage_home true
  action :create
end

# Ensure the user's group exists
group 'demo_user' do
  gid 1002
  action :create
end

# Set up proper permissions for the home directory
directory '/home/demo_user' do
  owner 'demo_user'
  group 'demo_user'
  mode '0755'
  recursive true
  action :create
end