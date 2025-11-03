# Clase Puppet para gestionar usuarios del sistema
class Puppet
  # Constructor
  def initialize
    @users = {}
  end

  # Crear un nuevo usuario
  def create_user(username, options = {})
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    password = options[:password] || generate_random_password
    home_dir = options[:home_dir] || "/home/#{username}"
    shell = options[:shell] || "/bin/bash"
    groups = options[:groups] || []

    @users[username] = {
      password: password,
      home_dir: home_dir,
      shell: shell,
      groups: groups,
      created_at: Time.now
    }

    puts "Usuario #{username} creado exitosamente."
    true
  end

  # Eliminar un usuario
  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Verificar si un usuario existe
  def user_exists?(username)
    @users.key?(username)
  end

  # Obtener información de un usuario
  def get_user_info(username)
    if @users.key?(username)
      @users[username]
    else
      nil
    end
  end

  # Listar todos los usuarios
  def list_users
    @users.keys
  end

  # Modificar información de un usuario
  def modify_user(username, options = {})
    if @users.key?(username)
      options.each do |key, value|
        if @users[username].key?(key)
          @users[username][key] = value
        end
      end
      puts "Usuario #{username} modificado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Cambiar contraseña de un usuario
  def change_password(username, new_password)
    if @users.key?(username)
      @users[username][:password] = new_password
      puts "Contraseña del usuario #{username} cambiada exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  private

  # Generar una contraseña aleatoria
  def generate_random_password(length = 12)
    chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
    Array.new(length) { chars.sample }.join
  end
end

# Ejemplo de uso
if __FILE__ == $0
  # Crear una instancia de Puppet
  puppet = Puppet.new

  # Crear usuarios
  puppet.create_user("juan", { home_dir: "/home/juan", shell: "/bin/bash", groups: ["sudo", "users"] })
  puppet.create_user("ana", { home_dir: "/home/ana", shell: "/bin/zsh" })
  puppet.create_user("pedro")

  # Listar usuarios
  puts "\nUsuarios creados:"
  puppet.list_users.each { |user| puts "- #{user}" }

  # Obtener información de un usuario
  puts "\nInformación de juan:"
  info = puppet.get_user_info("juan")
  puts info if info

  # Modificar un usuario
  puppet.modify_user("ana", { shell: "/bin/bash", groups: ["users"] })

  # Cambiar contraseña
  puppet.change_password("pedro", "nueva_contraseña_segura")

  # Verificar si un usuario existe
  puts "\n¿Existe el usuario ana? #{puppet.user_exists?('ana')}"
  puts "¿Existe el usuario maria? #{puppet.user_exists?('maria')}"

  # Eliminar un usuario
  puppet.delete_user("pedro")
end