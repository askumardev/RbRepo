rails generate model CallbackDemo name:string status:string
rails db:migrate

class CallbackDemo < ApplicationRecord
  # 1. Initialization callbacks
  after_initialize do
    puts "01. after_initialize"
  end

  after_find do
    puts "02. after_find"
  end

  # 2. Validation callbacks
  before_validation do
    puts "03. before_validation"
  end

  after_validation do
    puts "04. after_validation"
  end

  # 3. Save callbacks
  before_save do
    puts "05. before_save"
  end

  around_save do |_record, block|
    puts "06. around_save - before yield"
    block.call
    puts "07. around_save - after yield"
  end

  after_save do
    puts "08. after_save"
  end

  # 4. Create callbacks
  before_create do
    puts "09. before_create"
  end

  around_create do |_record, block|
    puts "10. around_create - before yield"
    block.call
    puts "11. around_create - after yield"
  end

  after_create do
    puts "12. after_create"
  end

  # 5. Update callbacks
  before_update do
    puts "13. before_update"
  end

  around_update do |_record, block|
    puts "14. around_update - before yield"
    block.call
    puts "15. around_update - after yield"
  end

  after_update do
    puts "16. after_update"
  end

  # 6. Destroy callbacks
  before_destroy do
    puts "17. before_destroy"
  end

  around_destroy do |_record, block|
    puts "18. around_destroy - before yield"
    block.call
    puts "19. around_destroy - after yield"
  end

  after_destroy do
    puts "20. after_destroy"
  end

  # 7. Touch callback
  after_touch do
    puts "21. after_touch"
  end

  # 8. Transaction callbacks
  after_commit do
    puts "22. after_commit"
  end

  after_rollback do
    puts "23. after_rollback"
  end
end

rails console

Test 1: Create a record
-----------------------
prac-rails(dev)* record = CallbackDemo.create!(
prac-rails(dev)*   name: "Satish",
prac-rails(dev)*   status: "active"
prac-rails(dev)> )
01. after_initialize
03. before_validation
04. after_validation
05. before_save
06. around_save - before yield
09. before_create
10. around_create - before yield
  TRANSACTION (0.0ms)  begin transaction
  CallbackDemo Create (0.4ms)  INSERT INTO "callback_demos" ("name", "status", "created_at", "updated_at") VALUES (?, ?, ?, ?) RETURNING "id"  [["name", "Satish"], ["status", "active"], ["created_at", "2026-12-17 04:37:21.955061"], ["updated_at", "2026-12-17 04:37:21.955061"]]
11. around_create - after yield
12. after_create
07. around_save - after yield
08. after_save
  TRANSACTION (8.8ms)  commit transaction
22. after_commit

Test 2: Update record
-----------------------
prac-rails(dev)* record.update!(status: "inactive")

03. before_validation
04. after_validation
05. before_save
06. around_save - before yield
13. before_update
14. around_update - before yield
  TRANSACTION (0.1ms)  begin transaction
  CallbackDemo Update (0.6ms)  UPDATE "callback_demos" SET "status" = ?, "updated_at" = ? WHERE "callback_demos"."id" = ?  [["status", "inactive"], ["updated_at", "2026-12-17 04:41:22.291450"], ["id", 1]]
15. around_update - after yield
16. after_update
07. around_save - after yield
08. after_save
  TRANSACTION (0.1ms)  commit transaction
22. after_commit
=> true

Test 3: Find record
-----------------------
prac-rails(dev)* record = CallbackDemo.find(1)
  CallbackDemo Load (0.2ms)  SELECT "callback_demos".* FROM "callback_demos" WHERE "callback_demos"."id" = ? LIMIT ?  [["id", 1], ["LIMIT", 1]]
02. after_find
01. after_initialize

Test 4: Touch a record
-----------------------
prac-rails(dev)* record.touch

  TRANSACTION (0.1ms)  begin transaction
  CallbackDemo Update (0.4ms)  UPDATE "callback_demos" SET "updated_at" = ? WHERE "callback_demos"."id" = ?  [["updated_at", "2026-12-17 04:45:11.353682"], ["id", 1]]
21. after_touch
  TRANSACTION (0.1ms)  commit transaction
22. after_commit
=> true

Test 5: Destroy a record
-----------------------
prac-rails(dev)* record.destroy!

17. before_destroy
18. around_destroy - before yield
  TRANSACTION (0.1ms)  begin transaction
  CallbackDemo Destroy (0.5ms)  DELETE FROM "callback_demos" WHERE "callback_demos"."id" = ?  [["id", 1]]
19. around_destroy - after yield
20. after_destroy
  TRANSACTION (0.1ms)  commit transaction
22. after_commit
=> 

Test 6: Test rollback
-----------------------
record = CallbackDemo.find(2)
  CallbackDemo Load (0.1ms)  SELECT "callback_demos".* FROM "callback_demos" WHERE "callback_demos"."id" = ? LIMIT ?  [["id", 2], ["LIMIT", 1]]
02. after_find
01. after_initialize

prac-rails(dev)* CallbackDemo.transaction do
prac-rails(dev)*   record.update!(status: "pending")
prac-rails(dev)* 
prac-rails(dev)*   raise ActiveRecord::Rollback
prac-rails(dev)> end
03. before_validation
04. after_validation
05. before_save
06. around_save - before yield
13. before_update
14. around_update - before yield
  TRANSACTION (0.1ms)  begin transaction
  CallbackDemo Update (0.4ms)  UPDATE "callback_demos" SET "status" = ?, "updated_at" = ? WHERE "callback_demos"."id" = ?  [["status", "pending"], ["updated_at", "2026-12-17 04:50:38.891285"], ["id", 2]]
15. around_update - after yield
16. after_update
07. around_save - after yield
08. after_save
  TRANSACTION (0.1ms)  rollback transaction
23. after_rollback