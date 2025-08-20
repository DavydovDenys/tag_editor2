# frozen_string_literal: true

require 'taglib'
require 'streamio-ffmpeg'

class AudioProcessingController < ApplicationController
  def index
    @data
  end

  def data
    client = Api::DiscogsClient.call
    @data = client.search(params[:query], type: :all).results
    render :data if @data
  end

  def show_release
    client = Api::DiscogsClient.call
    match = params[:uri].match(%r{(?<resource>release|master)/(?<id>\d+)})
    if match['resource'] == 'release'
      @data = client.get_release(match['id'])
      # render :show_release
    else
      @data = client.get_master(match['id'])
      render :show_master
    end
    # @data = if match['resource'] == 'release'
    #           client.get_release(match['id'])
    #         else
    #           client.get_master(match['id'])
    #         end
    # render :show_release if @data
  end
end
