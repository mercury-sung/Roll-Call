require 'sketchup.rb'

module FRZProductionTools
  module RollCall
    module Main
      extend self

      MENU_LABEL = 'List Selected Entities'.freeze

      def list_selected_entities
        model = Sketchup.active_model
        selection = model.selection

        if selection.empty?
          write_to_console("Roll Call\nNothing is selected.\n")
          return
        end

        lines = build_selection_lines(selection)

        output = []
        output << "Roll Call"
        output << "Selected entities: #{selection.length}"
        output << ''
        output.concat(lines)
        output_text = output.join("\n") + "\n"
        write_to_console(output_text)
      end

      def format_entity_line(index, entity)
        "#{index}. #{entity.typename} - entityID #{entity.entityID}"
      end

      def build_selection_lines(selection)
        lines = []
        curve_index = {}
        item_index = 0

        selection.each do |entity|
          curve = entity.respond_to?(:curve) ? entity.curve : nil

          if curve
            unless curve_index.key?(curve.entityID)
              item_index += 1
              curve_index[curve.entityID] = true
              lines.concat(format_curve_group(item_index, curve, selection))
            end
          else
            item_index += 1
            lines << format_entity_line(item_index, entity)
          end
        end

        lines
      end

      def format_curve_group(index, curve, selection)
        member_edges = curve.edges.select { |edge| selection.contains?(edge) }
        lines = []
        lines << "#{index}. #{curve_label(curve)} - entityID #{curve.entityID} (#{member_edges.length} selected edges)"

        member_edges.each_with_index do |edge, edge_index|
          lines << "   #{index}.#{edge_index + 1} Edge - entityID #{edge.entityID}"
        end

        lines
      end

      def curve_label(curve)
        return 'ArcCurve' if curve.is_a?(Sketchup::ArcCurve)

        'Curve'
      end

      def write_to_console(text)
        SKETCHUP_CONSOLE.show
        SKETCHUP_CONSOLE.write(text)
      rescue StandardError
        puts(text)
      end

      unless file_loaded?(__FILE__)
        menu = UI.menu('Plugins')
        menu.add_item(MENU_LABEL) do
          list_selected_entities
        end

        file_loaded(__FILE__)
      end
    end
  end
end
