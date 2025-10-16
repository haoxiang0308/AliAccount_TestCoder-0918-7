# Recipe for installing a package using Chef

# Install the 'curl' package
package 'curl' do
  action :install
end

# Ensure the package is up to date
package 'curl' do
  action :upgrade
end