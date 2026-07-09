# Ruby Sinatra newsletter app (build variant 2)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-newsletter-123"

ITEMS = []

get "/newsletters" do
  ITEMS.join("\n")
end

post "/newsletters" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
