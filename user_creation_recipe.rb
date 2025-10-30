# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User for Testing'
  uid 1234
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed_password$example'  # This is a placeholder hash
  action [:create, :manage]
end

# Ensure the user's home directory exists
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Create an example file in the user's home directory
file '/home/demo_user/README.txt' do
  content 'This is a demo user created by Chef recipe.'
  owner 'demo_user'
  group 'users'
  mode '0644'
  action :create
end