# Command-line demo for ARA 5403 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5403"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5403.summary(lang)
puts Ara5403.privacy_note(lang)
puts
puts "== Ideas =="
Ara5403::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5403.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5403.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5403.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5403::Task.new("venue", true), Ara5403::Task.new("cake")]
guests = [Ara5403::Guest.new("Ana", 1, true), Ara5403::Guest.new("Bob", 1)]
moments = [Ara5403::Moment.new("19:00", "arrival"), Ara5403::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5403.tasks_done(tasks)}/#{tasks.size} (#{Ara5403.progress(Ara5403.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5403.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5403.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5403.budget_share(195.5, guests.size)}"
puts Ara5403.retrospective(moments, lang)
puts Ara5403.welcome("Allyson", lang)
