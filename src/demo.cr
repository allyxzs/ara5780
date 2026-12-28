# Command-line demo for ARA 5780 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5780"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5780.summary(lang)
puts Ara5780.privacy_note(lang)
puts
puts "== Ideas =="
Ara5780::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5780.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5780.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5780.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5780::Task.new("venue", true), Ara5780::Task.new("cake")]
guests = [Ara5780::Guest.new("Ana", 1, true), Ara5780::Guest.new("Bob", 1)]
moments = [Ara5780::Moment.new("19:00", "arrival"), Ara5780::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5780.tasks_done(tasks)}/#{tasks.size} (#{Ara5780.progress(Ara5780.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5780.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5780.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5780.budget_share(195.5, guests.size)}"
puts Ara5780.retrospective(moments, lang)
puts Ara5780.welcome("Allyson", lang)
