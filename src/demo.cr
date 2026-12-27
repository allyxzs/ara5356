# Command-line demo for ARA 5356 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5356"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5356.summary(lang)
puts Ara5356.privacy_note(lang)
puts
puts "== Ideas =="
Ara5356::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5356.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5356.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5356.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5356::Task.new("venue", true), Ara5356::Task.new("cake")]
guests = [Ara5356::Guest.new("Ana", 1, true), Ara5356::Guest.new("Bob", 1)]
moments = [Ara5356::Moment.new("19:00", "arrival"), Ara5356::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5356.tasks_done(tasks)}/#{tasks.size} (#{Ara5356.progress(Ara5356.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5356.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5356.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5356.budget_share(195.5, guests.size)}"
puts Ara5356.retrospective(moments, lang)
puts Ara5356.welcome("Allyson", lang)
