# 1) We will need to add two tables: one for the topics, and one to join the topics table to the lessons table. 
# "topics" in the database, and Topic in the models
# id, name (for topic), created_at/updated_at fields
# "topics_lessons_relations" in the database, and TopicsLessonsRelation in the models
# id, topic_id, lesson_id, created_at and updated_at columns
# topic_id and lesson_id should both be pointing towards the topics and lessons tables

# 2) Necessary columns were described above

# 3) Also above

# 4) 
# Topic - model name
# id - integer
# name - string
# created_at - datetime
# updated_at - datetime

# TopicsLessonsRelation - model name
# id - integer
# topic_id - integer (relation/ belongs_to)
# lesson_id - integer (relation/ belongs_to)
# created_at - datetime
# updated_at - datetime

# 5) Generator command for topics file: bin/rails generate migration create_topics

# 9) bin/rails generate migration create_topics_lessons_relations