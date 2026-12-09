class CreateTopicsLessonsRelations < ActiveRecord::Migration[8.0]
  def change
    create_table :topics_lessons_relations do |t|
      t.references :topic
      t.references :lesson
      
      t.timestamps
    end
  end
end
