Request response cycle

where does rack come into picture

what type of authentication provided at controller level and at rack level

million records and how to update a  column

includes

eager_load vs includes

slow query improvement

indexes

instance_eval vs class_eval and where they are used

metaprogramming --> define_method

how redis executes the job queued

"aabccd" --> find frequency and first non repeating character #b

proc vs lambda

service objects vs concerns

#################29122026##############################

users = User.all

users.each do |user|
  puts user.posts.count
end

class UsersController < ApplicationController
  def create
    user = User.create(params[:user])
    render json: user
  end

  def search
    User.where("email LIKE '#{params[:email]}'")
  end
end



str = "ruby ror rails ruby ror ruby"
arr = str.split
# ["ruby",...."ruby"]
hsh = arr.tally
p hsh
max = hsh.values.max
p max
p hsh.select{|k,v| v==max}.keys


req resp life cycle
resources in routes.rb
collection vs member

million records and how to update a  column
.all vs find_by_batches


eager_load vs includes

slow query improvement

instance_eval vs class_eval and where they are used

2 users try to book a item. wht to do?

after_save vs after_commit
