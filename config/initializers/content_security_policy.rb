# Be sure to restart your server when you modify this file.

# Define an application-wide content security policy.
# See the Securing Rails Applications Guide for more information:
# https://guides.rubyonrails.org/security.html#content-security-policy-header

Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src :self, :https, :unsafe_inline
    policy.font_src    :self, :https, :data
    policy.img_src     :self, :https, :data
    policy.object_src  :none
    policy.script_src  :self, :https, :unsafe_inline, "https://ga.jspm.io"
    policy.style_src   :self, :https, :unsafe_inline
    policy.connect_src :self, :https, "ws://localhost:3001", "wss://localhost:3001", "ws://localhost:3000"
  end
end
