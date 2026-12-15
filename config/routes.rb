Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Admin (HTTP basic auth: ADMIN_USER / ADMIN_PASSWORD)
  namespace :admin do
    root "dashboard#show"
    get "docs", to: "docs#show"
    resources :ads do
      patch :toggle, on: :member
    end
  end

  # Public API used by apps and websites
  namespace :api do
    namespace :v1 do
      get "ads", to: "ads#index"
      post "ads/:id/impression", to: "ads#impression", as: :ad_impression
    end
  end
  match "api/*path", to: "api/base#preflight", via: :options

  # Puzzle packs moved to the games server (Kotoba API). Keeps Fléchéo builds
  # that still use ads.galernestudio.com/packs/... working. Static files in
  # public/packs would win over this route, so that folder must stay deleted.
  get "packs/*path", to: redirect("https://games.galernestudio.com/packs/%{path}"), format: false

  # Tracked click redirect
  get "r/:id", to: "clicks#show", as: :click

  root to: redirect("/admin")
end
