# Command-line demo for ARA 5589 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5589"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5589.summary(lang)
puts Ara5589.privacy_note(lang)
puts
puts "== Ideas =="
Ara5589::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5589.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5589.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5589.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5589::Task.new("venue", true), Ara5589::Task.new("cake")]
guests = [Ara5589::Guest.new("Ana", 1, true), Ara5589::Guest.new("Bob", 1)]
moments = [Ara5589::Moment.new("19:00", "arrival"), Ara5589::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5589.tasks_done(tasks)}/#{tasks.size} (#{Ara5589.progress(Ara5589.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5589.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5589.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5589.budget_share(195.5, guests.size)}"
puts Ara5589.retrospective(moments, lang)
puts Ara5589.welcome("Allyson", lang)
