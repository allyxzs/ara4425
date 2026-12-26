# Command-line demo for ARA 4425 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4425"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4425.summary(lang)
puts Ara4425.privacy_note(lang)
puts
puts "== Ideas =="
Ara4425::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4425.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4425.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4425.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4425::Task.new("venue", true), Ara4425::Task.new("cake")]
guests = [Ara4425::Guest.new("Ana", 1, true), Ara4425::Guest.new("Bob", 1)]
moments = [Ara4425::Moment.new("19:00", "arrival"), Ara4425::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4425.tasks_done(tasks)}/#{tasks.size} (#{Ara4425.progress(Ara4425.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4425.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4425.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4425.budget_share(195.5, guests.size)}"
puts Ara4425.retrospective(moments, lang)
puts Ara4425.welcome("Allyson", lang)
