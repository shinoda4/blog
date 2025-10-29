require 'rails_helper'

RSpec.describe "Users", type: :request do
  describe "GET /index" do
    it "GET root page" do
      get "/"
      expect(response).to render_template("posts/index")
    end
  end
end
