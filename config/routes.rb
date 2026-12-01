Rails.application.routes.draw do
  devise_for :users

  get "admins/sign_in", to: redirect("/users/sign_in")
  get "admins/sign_up", to: redirect("/users/sign_in")

  namespace :admin do
    resources :compensation_reports
    resources :mandates
    resources :newsletter_subscriptions, only: [:index, :create, :destroy]
    resources :newsletter_sends, only: [:index, :create, :show] do
      member do
        post :send_emails
        get  :status
      end
    end
    resources :clients do
      resources :roles, only: [:create, :destroy]
      resources :employers, only: [:create, :update, :destroy]
      resources :recommendations, only: [:new, :create, :edit, :update, :destroy] do
        member do
          post :send_to_client
          post :send_availability_link
        end
      end
    end
  end

  get  "clients/:slug",          to: "clients#show",         as: :client
  post "clients/:slug/authenticate", to: "clients#authenticate", as: :authenticate_client
  patch "clients/:slug/recommendations/:recommendation_id/status",
        to: "clients#update_recommendation_status", as: :update_client_recommendation_status
  post  "clients/:slug/recommendations/:recommendation_id/request_interview",
        to: "clients#request_interview", as: :request_client_recommendation_interview

  get  "availability/:token",      to: "availability#show",   as: :availability
  post "availability/:token",      to: "availability#submit",  as: :submit_availability
  get  "availability/:token/done", to: "availability#done",    as: :availability_done

  resources :mandates, only: [:index, :show] do
    member do
      post :apply
    end
  end

  resources :contacts, only: [:create]
  resources :talent_pool_applications, only: [:create]
  resources :newsletter_subscriptions, only: [:create] do
    collection do
      get 'confirm/:token', to: 'newsletter_subscriptions#confirm', as: :confirm
    end
  end

  get  'madrid-analyst-associate-comp-2026', to: 'blogs#madrid_analyst_associate_comp_2026', as: :madrid_analyst_associate_comp_2026
  post 'madrid-analyst-associate-comp-2026/unlock', to: 'blogs#madrid_unlock', as: :madrid_unlock

  post 'compensation_reports/download', to: 'compensation_reports#download'
  get  'compensation_reports/:id', to: 'compensation_reports#show', as: :compensation_report

  get "home/index"
  get  "gdpr", to: "pages#gdpr"
  post "year-in-review-2026/send", to: "pages#send_year_in_review", as: :send_year_in_review
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  root "home#index"
end
