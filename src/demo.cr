# Command-line demo for ARA 5240 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5240"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5240.summary(lang)
puts Ara5240.privacy_note(lang)
puts
puts "== Ideas =="
Ara5240::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5240.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5240.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5240.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5240::Task.new("venue", true), Ara5240::Task.new("cake")]
guests = [Ara5240::Guest.new("Ana", 1, true), Ara5240::Guest.new("Bob", 1)]
moments = [Ara5240::Moment.new("19:00", "arrival"), Ara5240::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5240.tasks_done(tasks)}/#{tasks.size} (#{Ara5240.progress(Ara5240.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5240.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5240.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5240.budget_share(195.5, guests.size)}"
puts Ara5240.retrospective(moments, lang)
puts Ara5240.welcome("Allyson", lang)
