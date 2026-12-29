# Adapter Pattern
# ===============
#
# An adapter translates one object's interface into the interface expected by
# its client. It lets otherwise incompatible objects work together without
# changing either one.
#
# Use it to integrate a legacy class or external library behind an
# application-friendly interface.
#
# class LegacyTemperatureSensor
#   def fahrenheit
#     68
#   end
# end
#
# class CelsiusSensorAdapter
#   def initialize(sensor)
#     @sensor = sensor
#   end
#
#   def temperature_celsius
#     (@sensor.fahrenheit - 32) * 5.0 / 9
#   end
# end
#
# sensor = CelsiusSensorAdapter.new(LegacyTemperatureSensor.new)
# sensor.temperature_celsius # => 20.0
#
# Keep the conversion at the boundary so the rest of the application can
# depend on one consistent interface.
