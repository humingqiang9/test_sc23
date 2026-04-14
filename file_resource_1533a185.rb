#
# Cookbook Name:: file_manager
# Resource Name:: file_resource
# Description:: Custom resource for managing files
#

provides :file_resource

property :path, String, name_property: true
property :content, String
property :source, String
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :mode, String, default: '0644'
property :action_type, Symbol, equal_to: [:create, :delete, :touch], default: :create
property :backup, [Integer, FalseClass], default: 5
property :sensitive, [true, false], default: false

action :create do
  if new_resource.action_type == :create
    file new_resource.path do
      content new_resource.content
      source new_resource.source
      owner new_resource.owner
      group new_resource.group
      mode new_resource.mode
      backup new_resource.backup
      sensitive new_resource.sensitive
      action :create
    end
  elsif new_resource.action_type == :delete
    file new_resource.path do
      action :delete
    end
  elsif new_resource.action_type == :touch
    file new_resource.path do
      action :touch
    end
  end
end

action_class do
  def validate_path
    raise Chef::Exceptions::ValidationFailed, "Path must be absolute" unless new_resource.path.start_with?('/')
  end
end
