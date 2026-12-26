# Command-line demo for ARA 4415 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4415"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4415.summary(lang)
puts Ara4415.privacy_note(lang)
puts
puts "== Ideas =="
Ara4415::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4415.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4415.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4415.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4415::Task.new("venue", true), Ara4415::Task.new("cake")]
guests = [Ara4415::Guest.new("Ana", 1, true), Ara4415::Guest.new("Bob", 1)]
moments = [Ara4415::Moment.new("19:00", "arrival"), Ara4415::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4415.tasks_done(tasks)}/#{tasks.size} (#{Ara4415.progress(Ara4415.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4415.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4415.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4415.budget_share(195.5, guests.size)}"
puts Ara4415.retrospective(moments, lang)
puts Ara4415.welcome("Allyson", lang)
