# Command-line demo for ARA 4318 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4318"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4318.summary(lang)
puts Ara4318.privacy_note(lang)
puts
puts "== Ideas =="
Ara4318::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4318.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4318.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4318.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4318::Task.new("venue", true), Ara4318::Task.new("cake")]
guests = [Ara4318::Guest.new("Ana", 1, true), Ara4318::Guest.new("Bob", 1)]
moments = [Ara4318::Moment.new("19:00", "arrival"), Ara4318::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4318.tasks_done(tasks)}/#{tasks.size} (#{Ara4318.progress(Ara4318.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4318.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4318.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4318.budget_share(195.5, guests.size)}"
puts Ara4318.retrospective(moments, lang)
puts Ara4318.welcome("Allyson", lang)
