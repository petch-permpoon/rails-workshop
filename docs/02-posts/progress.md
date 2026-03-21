---
branch: 02-posts
student: ""
group: ""
date: ""
mode: ""
---

# Progress: 02-posts — Read Routes, See SQL

## Branch 02-posts
### Checkpoint 1: Routes Count
- Correct count (7): ✅

### Checkpoint 2: Predict SQL
- Post.all SQL correct: ✅ (SELECT "posts".* FROM "posts")
- Post.where SQL correct: ✅ (WHERE "posts"."title" = $1)
- Post.first SQL correct: ✅ (LIMIT 1)

### Checkpoint 3: The Blueprint
- Named routes.rb + schema.rb: ✅

### Interaction Log
- [11:10] question: rails routes เรียบร้อย กระโดดไป rails console แล้วเจอ connection socket error
- [11:10] type: how-to
- [11:10] independence: tried-first
- [11:15] action: export DATABASE_URL + bundle exec rails console
- [11:15] action: Post.all, Post.create, Post.where, Post.first works (database connected)

### Branch Summary
- started: 10:30
- finished: 11:20
- completed: true
- total_questions: 2
- independence_score: 80%
- understanding_score: 80%
- curiosity_score: 1
