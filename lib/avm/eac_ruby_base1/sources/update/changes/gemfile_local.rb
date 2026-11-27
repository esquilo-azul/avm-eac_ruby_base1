# frozen_string_literal: true

module Avm
  module EacRubyBase1
    module Sources
      module Update
        module Changes
          class GemfileLocal < ::Avm::Sources::Change
            enable_memoized

            # @return [String]
            def commit_message
              i18n_translate(
                __method__,
                gemfile_local_path: builder.target_path.relative_path_from(source.path)
              )
            end

            # @return [void]
            def perform
              builder.run_bundle
              builder.write_target_file
            end

            protected

            # @return [Avm::EacRubyBase1::Sources::GemfileLocal]
            memoize def builder
              ::Avm::EacRubyBase1::Sources::GemfileLocal.new(source)
            end
          end
        end
      end
    end
  end
end
