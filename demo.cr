# Command-line demo for ARA 4085 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4085"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4085.summary(lang)
puts Ara4085.privacy_note(lang)
puts
puts "== Ideas =="
Ara4085::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4085.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4085.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4085.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4085::Task.new("venue", true), Ara4085::Task.new("cake")]
guests = [Ara4085::Guest.new("Ana", 1, true), Ara4085::Guest.new("Bob", 1)]
moments = [Ara4085::Moment.new("19:00", "arrival"), Ara4085::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4085.tasks_done(tasks)}/#{tasks.size} (#{Ara4085.progress(Ara4085.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4085.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4085.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4085.budget_share(195.5, guests.size)}"
puts Ara4085.retrospective(moments, lang)
puts Ara4085.welcome("Allyson", lang)
