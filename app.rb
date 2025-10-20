require './lib/user'
require './lib/event'

# Tests pour la classe User
puts "=== TESTS CLASSE USER ==="

# Création d'utilisateurs
julie = User.new("julie@julie.com", 35)
jean = User.new("jean@jean.com", 23)
claude = User.new("claude@claude.com", 75)

# Affichage de tous les utilisateurs
puts "Tous les utilisateurs :"
User.all.each do |user|
  puts "- #{user.email}, #{user.age} ans"
end

# Recherche par email
puts "\nRecherche par email :"
found_user = User.find_by_email("claude@claude.com")
if found_user
  puts "Utilisateur trouvé : #{found_user.email}, #{found_user.age} ans"
end

# Tests pour la classe Event
puts "\n=== TESTS CLASSE EVENT ==="

# Création d'événements
event1 = Event.new("2024-01-15 14:00", 30, "Réunion importante", ["julie@julie.com", "jean@jean.com"])
event2 = Event.new("2024-01-10 09:00", 60, "Standup quotidien", ["truc@machin.com", "bidule@chose.fr"])

# Test des méthodes
puts "\nÉvénement 1 :"
event1.to_s

puts "\nÉvénement 2 :"
event2.to_s

# Test des méthodes temporelles
puts "\n=== TESTS TEMPORELS ==="
puts "Événement 1 dans le passé ? #{event1.is_past?}"
puts "Événement 1 dans le futur ? #{event1.is_future?}"
puts "Événement 1 bientôt ? #{event1.is_soon?}"

puts "\nDate de fin de l'événement 1 : #{event1.end_date.strftime('%Y-%m-%d %H:%M')}"

# Test du décalage de 24h
puts "\nAvant décalage : #{event1.start_date.strftime('%Y-%m-%d %H:%M')}"
event1.postpone_24h
puts "Après décalage : #{event1.start_date.strftime('%Y-%m-%d %H:%M')}"