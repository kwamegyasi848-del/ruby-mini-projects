todos = []

loop do
  puts "\nTODO CLI"
  puts "1) Add task"
  puts "2) View tasks"
  puts "3) Delete task"
  puts "4) Exit"
  print "Choose an option: "

  choice = gets.to_i

  case choice
  when 1
    print "Enter task: "
    task = gets.strip
    if task.empty?
      puts "Task cannot be empty."
    else
      todos << task
      puts "Added!"
    end

  when 2
    if todos.empty?
      puts "No tasks yet."
    else
      puts "\nYour tasks:"
      todos.each_with_index do |task, index|
        puts "#{index + 1}. #{task}"
      end
    end

  when 3
    if todos.empty?
      puts "No tasks to delete."
      next
    end

    puts "\nWhich task number to delete?"
    todos.each_with_index { |task, i| puts "#{i + 1}. #{task}" }
    print "Enter number: "
    num = gets.to_i

    if num < 1 || num > todos.length
      puts "Invalid number."
    else
      removed = todos.delete_at(num - 1)
      puts "Deleted: #{removed}"
    end

  when 4
    puts "Goodbye!"
    break

  else
    puts "Invalid option."
  end
end
