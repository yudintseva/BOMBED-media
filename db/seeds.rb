puts "🧹 Очищаем старые данные..."
Attachment.destroy_all
Post.destroy_all
Category.destroy_all
User.destroy_all

puts "👤 Создаём администратора..."
admin = User.find_or_create_by!(email: "admin@example.com") do |u|
  u.password = "admin123"
end

puts "📂 Создаём категории..."
categories = {
  "Истории" => "stories",
  "Творчество" => "creativity",
  "Технологии" => "tech"
}.map do |name, slug|
  Category.find_or_create_by!(name: name) { |c| c.slug = slug }
end

puts "📝 Создаём посты..."
posts_data = [
  {
    title: "Как я провалил стартап на 2 миллиона",
    body: "История о том, как неверная стратегия роста обернулась большим опытом и изменила подход к работе.",
    category: categories[0]
  },
  {
    title: "Провальная художественная выставка",
    body: "Никто не пришёл, но я понял, зачем создаю искусство. Иногда тишина — лучший фидбек.",
    category: categories[1]
  },
  {
    title: "Ошибка в коде, которая всё перевернула",
    body: "Один баг уничтожил базу данных, но научил меня тестировать каждый шаг и не бояться признавать ошибки.",
    category: categories[2]
  },
  {
    title: "Когда вдохновение ушло",
    body: "Несколько месяцев без идей — и это было лучшее время для переосмысления.",
    category: categories[1]
  }
]

posts_data.each do |data|
  post = Post.find_or_create_by!(title: data[:title], user: admin, category: data[:category]) do |p|
    p.body = data[:body]
    p.slug = data[:title].parameterize
    p.status = :published
    p.published_at = Time.current
  end

  Attachment.find_or_create_by!(post: post, file_url: "/uploads/example.jpg") { |a| a.kind = :image }
end

puts "✅ Seeds загружены успешно!"
puts "Admin: #{admin.email} / admin123"
puts "Категорий: #{Category.count}, Постов: #{Post.count}"
