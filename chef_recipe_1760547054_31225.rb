# Recipe to install a package
#
# This recipe installs the 'curl' package using Chef's package resource.

package 'curl' do
  action :install
end