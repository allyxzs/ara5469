# Command-line demo for ARA 5469 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5469"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5469.summary(lang)
puts Ara5469.privacy_note(lang)
puts
puts "== Ideas =="
Ara5469::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5469.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5469.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5469.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5469::Task.new("venue", true), Ara5469::Task.new("cake")]
guests = [Ara5469::Guest.new("Ana", 1, true), Ara5469::Guest.new("Bob", 1)]
moments = [Ara5469::Moment.new("19:00", "arrival"), Ara5469::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5469.tasks_done(tasks)}/#{tasks.size} (#{Ara5469.progress(Ara5469.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5469.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5469.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5469.budget_share(195.5, guests.size)}"
puts Ara5469.retrospective(moments, lang)
puts Ara5469.welcome("Allyson", lang)
