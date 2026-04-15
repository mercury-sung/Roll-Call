require 'sketchup.rb'
require 'extensions.rb'

module FRZProductionTools
  module RollCall
    EXTENSION_NAME = 'Roll Call'.freeze
    EXTENSION_VERSION = '1.0.0'.freeze
    EXTENSION_CREATOR = 'OpenAI Codex'.freeze

    unless file_loaded?(__FILE__)
      extension = SketchupExtension.new(EXTENSION_NAME, 'roll_call/main')
      extension.description = 'Lists all currently selected entities by type and entityID.'
      extension.version = EXTENSION_VERSION
      extension.creator = EXTENSION_CREATOR

      Sketchup.register_extension(extension, true)
      file_loaded(__FILE__)
    end
  end
end
