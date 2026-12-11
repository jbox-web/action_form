# frozen_string_literal: true

module ActionForm
  class Engine < ::Rails::Engine

    initializer 'action_form.initialize' do
      ActiveSupport.on_load(:action_view) do
        include ActionForm::ViewHelpers
      end
    end

    # Run by Rails::Application#ractorize!, once the application is configured
    ActiveSupport.on_load(:before_ractorize) do
      ActionForm.make_shareable!
    end

  end
end
