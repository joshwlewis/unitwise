module Unitwise
  # A prefix can be used with metric atoms to modify their scale.
  class Prefix < Base
    liner :scalar

    # UCUM uses Greek mu. Also accept the Unicode micro sign on input.
    GREEK_MU = "\u03BC".freeze
    MICRO_SIGN = "\u00B5".freeze

    def self.find(string, method = :primary_code)
      string = GREEK_MU if method == :symbol && string == MICRO_SIGN
      super
    end

    # The data loaded from the UCUM spec files
    # @api semipublic
    def self.data
      f = File.open(data_file)
      @data ||= ::YAML.respond_to?(:unsafe_load) ? ::YAML.unsafe_load(f) : ::YAML.load(f)
    end

    # The location of the UCUM spec prefix data file
    # @api semipublic
    def self.data_file
      Unitwise.data_file 'prefix'
    end
  end
end
