package 'nginx' do
  action :install
end

service 'nginx' do
  action [:enable, :start]
end

file '/usr/share/nginx/html/index.html' do
  content '<h1>Hello from Chef + Jenkins!</h1>'
  action :create
end
