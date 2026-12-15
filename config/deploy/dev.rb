set :stage, :dev

set :ssh_username, ask("login:")

set :branch, "deploy-dev"

set :linked_files, %w{ db/csp-golocal-development.sqlite3 }

server 'hal.andrew.cmu.edu', user: fetch(:ssh_username, "login:"), roles: [:web]

role :web, %w{hal.andrew.cmu.edu}
