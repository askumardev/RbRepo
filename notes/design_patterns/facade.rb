# Facade Pattern
# ==============
#
# A facade provides a small, convenient interface over a subsystem that has
# several components or steps. It hides coordination details from its client.
#
# Use it to give callers a simple entry point to a complicated subsystem. A
# facade should delegate the work, not become a new home for all business logic.
#
# class Television
#   def on
#     puts "TV on"
#   end
#
#   def select_input(input)
#     puts "Input: #{input}"
#   end
# end
#
# class SoundSystem
#   def on
#     puts "Sound on"
#   end
#
#   def set_volume(level)
#     puts "Volume: #{level}"
#   end
# end
#
# class MovieNight
#   def initialize(television, sound_system)
#     @television = television
#     @sound_system = sound_system
#   end
#
#   def start
#     @television.on
#     @television.select_input("HDMI")
#     @sound_system.on
#     @sound_system.set_volume(5)
#   end
# end
#
# MovieNight.new(Television.new, SoundSystem.new).start
