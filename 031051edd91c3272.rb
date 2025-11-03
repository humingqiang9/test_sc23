# Chef recipe for installing a package

package 'curl' do
  action :install
end

# Additional example with conditional installation
package 'vim' do
  action :install
  not_if { ::File.exist?('/usr/bin/vim') }
end