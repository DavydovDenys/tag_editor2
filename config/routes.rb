# frozen_string_literal: true

Rails.application.routes.draw do
  root 'audio_processing#index'

  get 'audio_processing/data'
  get 'audio_processing/show_release'
end
