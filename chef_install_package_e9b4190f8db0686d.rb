# Chef recipe to install a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install other packages by changing the package name
# For example, to install vim instead, change 'curl' to 'vim'