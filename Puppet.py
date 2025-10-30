import subprocess
import random
import string


class Puppet:
    """
    Clase para gestionar usuarios del sistema.
    """
    
    def __init__(self):
        """
        Inicializa la clase Puppet.
        """
        pass
    
    def crear_usuario(self, username, password=None, home=True):
        """
        Crea un nuevo usuario en el sistema.
        
        Args:
            username (str): Nombre del nuevo usuario
            password (str, optional): Contraseña para el usuario
            home (bool): Si se debe crear directorio home
            
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            # Comando para crear usuario
            cmd = ['useradd']
            if home:
                cmd.append('-m')  # Crear directorio home
            cmd.append(username)
            
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode == 0:
                # Si se proporciona contraseña, establecerla
                if password:
                    self.establecer_password(username, password)
                return True
            else:
                print(f"Error al crear usuario: {result.stderr}")
                return False
        except Exception as e:
            print(f"Excepción al crear usuario: {e}")
            return False
    
    def eliminar_usuario(self, username):
        """
        Elimina un usuario del sistema.
        
        Args:
            username (str): Nombre del usuario a eliminar
            
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd = ['userdel', '-r', username]  # -r para eliminar también el directorio home
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode == 0:
                return True
            else:
                print(f"Error al eliminar usuario: {result.stderr}")
                return False
        except Exception as e:
            print(f"Excepción al eliminar usuario: {e}")
            return False
    
    def listar_usuarios(self):
        """
        Lista todos los usuarios del sistema.
        
        Returns:
            list: Lista de nombres de usuarios
        """
        try:
            result = subprocess.run(['cut', '-d:', '-f1', '/etc/passwd'], 
                                  capture_output=True, text=True)
            if result.returncode == 0:
                users = result.stdout.strip().split('\n')
                return users
            else:
                print(f"Error al listar usuarios: {result.stderr}")
                return []
        except Exception as e:
            print(f"Excepción al listar usuarios: {e}")
            return []
    
    def usuario_existe(self, username):
        """
        Verifica si un usuario existe en el sistema.
        
        Args:
            username (str): Nombre del usuario a verificar
            
        Returns:
            bool: True si el usuario existe, False en caso contrario
        """
        try:
            result = subprocess.run(['id', username], 
                                  capture_output=True, text=True)
            return result.returncode == 0
        except:
            return False
    
    def establecer_password(self, username, password):
        """
        Establece la contraseña para un usuario.
        
        Args:
            username (str): Nombre del usuario
            password (str): Nueva contraseña
            
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            # Usamos chpasswd para establecer la contraseña
            cmd = f'echo "{username}:{password}" | chpasswd'
            result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
            
            if result.returncode == 0:
                return True
            else:
                print(f"Error al establecer contraseña: {result.stderr}")
                return False
        except Exception as e:
            print(f"Excepción al establecer contraseña: {e}")
            return False
    
    def cambiar_nombre_usuario(self, old_username, new_username):
        """
        Cambia el nombre de un usuario existente.
        
        Args:
            old_username (str): Nombre actual del usuario
            new_username (str): Nuevo nombre para el usuario
            
        Returns:
            bool: True si la operación fue exitosa, False en caso contrario
        """
        try:
            cmd = ['usermod', '-l', new_username, old_username]
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode == 0:
                # También cambiar el directorio home si existe
                try:
                    subprocess.run(['usermod', '-d', f'/home/{new_username}', 
                                  '-m', new_username], capture_output=True, text=True)
                except:
                    pass  # No es crítico si falla el cambio de directorio home
                return True
            else:
                print(f"Error al cambiar nombre de usuario: {result.stderr}")
                return False
        except Exception as e:
            print(f"Excepción al cambiar nombre de usuario: {e}")
            return False


# Ejemplo de uso
if __name__ == "__main__":
    puppet = Puppet()
    
    # Crear un usuario de ejemplo
    print("Usuarios actuales:")
    print(puppet.listar_usuarios())
    
    # Verificar si un usuario existe
    print(f"¿Existe el usuario 'testuser'? {puppet.usuario_existe('testuser')}")