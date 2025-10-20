# lib/user.rb
# Classe représentant un utilisateur
class User
  attr_accessor :email, :age # Accesseurs pour email et age
  @@all_users = [] # Variable de classe pour stocker tous les utilisateurs

  # Initialisation d'un nouvel utilisateur
  def initialize(email, age)
    @email = email # Attribuer l'email
    @age = age # Attribuer l'âge
    @@all_users << self # Ajouter l'utilisateur à la liste des utilisateurs
  end

  # Méthode de classe pour obtenir tous les utilisateurs
  def self.all
    @@all_users # Retourner la liste de tous les utilisateurs
  end

    # Méthode de classe pour trouver un utilisateur par email
  def self.find_by_email(email)
    @@all_users.find { |user| user.email == email } # Rechercher et retourner l'utilisateur avec l'email donné
  end
end