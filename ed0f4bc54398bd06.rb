#
# Cookbook:: file_manager
# Resource:: manage_file
#
# Custom resource to manage files with various operations

provides :manage_file

property :path, String, name_property: true
property :content, String
property :source, String
property :mode, String, default: '0644'
property :owner, String
property :group, String
property :action_type, Symbol, default: :create, equal_to: [:create, :delete, :touch]
property :backup, Integer, default: 5
property :sensitive, [true, false], default: false

action :create do
  if new_resource.source
    remote_file new_resource.path do
      source new_resource.source
      mode new_resource.mode
      owner new_resource.owner if new_resource.owner
      group new_resource.group if new_resource.group
      backup new_resource.backup
      sensitive new_resource.sensitive
      action :create
    end
  else
    file new_resource.path do
      content new_resource.content
      mode new_resource.mode
      owner new_resource.owner if new_resource.owner
      group new_resource.group if new_resource.group
      backup new_resource.backup
      sensitive new_resource.sensitive
      action :create
    end
  end
end

action :delete do
  file new_resource.path do
    action :delete
  end
end

action :touch do
  execute "touch #{new_resource.path}" do
    not_if { ::File.exist?(new_resource.path) }
  end
end
