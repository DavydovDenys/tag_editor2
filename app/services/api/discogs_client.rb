# frozen_string_literal: true

module Api
  class DiscogsClient < BaseService
    def initialize
      @client = Discogs::Wrapper.new('Tag editor', user_token: ENV.fetch('DISCOGS_USER_TOKEN', nil))
    end

    def call
      client
    end

    private

    attr_reader :client
  end
end
