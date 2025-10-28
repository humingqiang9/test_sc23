# Chef Recipe to install git package

package 'git' do
  action :install
end

# Log completion
log 'Git installation completed' do
  level :info
end