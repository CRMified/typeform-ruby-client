# frozen_string_literal: true

module Typeform # :nodoc:
  module Api
    # users
    class Response < Client
      class << self
        # retrieve reponses by a form_id
        def retrieve_responses(form_id, response_type: 'completed', included_response_ids: '', page_size: 1000)
          parse(JSON.parse(connection.get("forms/#{form_id}/responses?page_size=#{page_size}&response_type=#{response_type}&included_response_ids=#{included_response_ids}").body))
        end
      end
    end
  end
end
