# lib/event.rb
# Classe représentant un événement
class Event
  attr_accessor :start_date, :duration, :title, :attendees # Accesseurs pour les attributs

  # Initialisation d'un nouvel événement
  def initialize(start_date, duration, title, attendees = [])
    # Convertir la string en objet Time manuellement
    date_time_parts = start_date.split(' ') # Séparer la date et l'heure
    date_parts = date_time_parts[0].split('-') # Séparer année, mois, jour
    time_parts = date_time_parts[1].split(':') # Séparer heure, minute
    
    # Extraire les parties de la date et de l'heure
    year = date_parts[0].to_i
    month = date_parts[1].to_i
    day = date_parts[2].to_i
    hour = time_parts[0].to_i
    min = time_parts[1].to_i
    
    # Créer l'objet Time
    @start_date = Time.new(year, month, day, hour, min) # Attribuer la date de début
    @duration = duration # Attribuer la durée en minutes
    @title = title # Attribuer le titre
    @attendees = attendees # Attribuer la liste des invités
  end

  # Décaler la date de début de 24 heures
  def postpone_24h
    @start_date += 24 * 60 * 60
  end

  # Calculer la date de fin de l'événement
  def end_date
    @start_date + (@duration * 60)
  end

  # Méthodes temporelles
  def is_past? # Vérifier si l'événement est dans le passé
    @start_date < Time.now
  end

  def is_future? # Vérifier si l'événement est dans le futur
    !is_past?
  end

  def is_soon? # Vérifier si l'événement est dans les 30 prochaines minutes
    time_until_start = @start_date - Time.now
    time_until_start <= 30 * 60 && time_until_start >= 0
  end

  def to_s # Afficher les détails de l'événement
    puts "Titre : #{@title}"
    puts "Date de début : #{@start_date.strftime('%Y-%m-%d %H:%M')}"
    puts "Durée : #{@duration} minutes"
    puts "Invités : #{@attendees.join(', ')}"
  end
end