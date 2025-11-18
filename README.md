# Rails 标准模板

一个功能齐全的 Rails 7 应用模板，内置了常用功能和最佳实践。

## 功能特性

### ✨ 核心功能

1. **UUID 主键** - 所有模型默认使用 UUID 作为主键
2. **软删除** - 使用 Discard gem 实现软删除功能
3. **国际化 (I18n)** - 支持中文(zh-CN)和英文(en)
4. **Tailwind CSS** - 现代化的 CSS 框架
5. **热重载** - 开发环境自动刷新
6. **分页** - 使用 Pagy 高性能分页
7. **Preline UI** - 基于 Tailwind 的 UI 组件库

### 🛠 技术栈

- Ruby 3.2.2
- Rails 7.1.3+
- PostgreSQL
- Bun (JavaScript 运行时和包管理器)
- Stimulus & Turbo (Hotwire)

## 快速开始

### 环境要求

- Ruby 3.2.2
- PostgreSQL
- Bun

### 安装步骤

```bash
# 1. 克隆项目
git clone <repository-url>
cd rails-template

# 2. 安装依赖
bundle install
bun install

# 3. 配置数据库
cp config/database.yml.example config/database.yml  # 如果存在
rails db:create
rails db:migrate

# 4. 启动开发服务器
bin/dev
```

应用将在 http://localhost:3000 启动。

## 使用指南

### UUID 主键

模板已配置 UUID 作为默认主键类型。创建新模型时无需额外配置：

```bash
rails generate model Article title:string content:text
```

迁移文件会自动使用 UUID：

```ruby
create_table :articles, id: :uuid do |t|
  t.string :title
  t.text :content
  t.timestamps
end
```

### 软删除

在模型中引入 `SoftDeletable` concern：

```ruby
class Article < ApplicationRecord
  include SoftDeletable
end
```

使用方法：

```ruby
# 软删除
article.discard

# 恢复
article.undiscard

# 检查是否已删除
article.discarded?

# 查询
Article.kept          # 未删除的记录
Article.discarded     # 已删除的记录
Article.with_discarded # 所有记录
```

迁移文件需要添加 `discarded_at` 字段：

```ruby
add_column :articles, :discarded_at, :datetime
add_index :articles, :discarded_at
```

### 国际化

模板支持中英文切换，配置文件在 `config/locales/` 目录：

- `zh-CN.yml` - 中文翻译
- `en.yml` - 英文翻译

在视图中使用：

```erb
<%= t('common.edit') %>
<%= t('messages.created') %>
```

在控制器中：

```ruby
redirect_to @article, notice: t('messages.created')
```

### 分页

使用 Pagy 进行分页，已在 ApplicationController 和 ApplicationHelper 中配置。

在控制器中：

```ruby
def index
  @pagy, @articles = pagy(Article.all)
end
```

在视图中：

```erb
<%== pagy_nav(@pagy) %>
```

配置文件：`config/initializers/pagy.rb`

### Preline UI 组件

Preline 已集成并配置为与 Turbo 协同工作。查看 [Preline 文档](https://preline.co/) 了解可用组件。

示例使用：

```erb
<!-- 下拉菜单 -->
<div class="hs-dropdown relative inline-flex">
  <button type="button" class="hs-dropdown-toggle ...">
    Actions
  </button>
  <div class="hs-dropdown-menu ...">
    <!-- 菜单项 -->
  </div>
</div>
```

### ApplicationRecord 通用 Scopes

所有模型继承以下有用的 scopes：

```ruby
Article.recent              # 按创建时间降序
Article.oldest              # 按创建时间升序
Article.updated_recently    # 按更新时间降序
Article.created_today       # 今天创建的
Article.created_this_week   # 本周创建的
Article.created_this_month  # 本月创建的
Article.created_between(start_time, end_time)  # 时间范围内创建的
```

### ApplicationHelper 辅助方法

```ruby
format_datetime(datetime)          # 格式化日期时间
format_date(date)                  # 格式化日期
flash_class(type)                  # 获取 flash 消息的 Tailwind CSS 类
```

## 示例代码

查看以下示例文件了解如何使用模板功能：

- `app/models/post.rb.example` - 示例模型
- `app/controllers/posts_controller.rb.example` - 示例控制器

## 开发工具

### 热重载

开发环境已配置热重载，修改文件后浏览器会自动刷新。

配置文件：`config/initializers/rails_live_reload.rb`

### 生成器配置

模板已优化生成器配置：

- 使用 UUID 主键
- 跳过不必要的文件生成
- 配置文件：`config/initializers/generators.rb`

### Docker 支持

包含 Dockerfile 用于生产部署：

```bash
docker build -t rails-app .
docker run -p 3000:3000 rails-app
```

## 项目结构

```
.
├── app/
│   ├── controllers/
│   │   └── application_controller.rb  # 包含错误处理和 Pagy
│   ├── helpers/
│   │   └── application_helper.rb      # 包含 Pagy 前端和辅助方法
│   ├── models/
│   │   ├── application_record.rb      # 通用 scopes
│   │   └── concerns/
│   │       └── soft_deletable.rb      # 软删除 concern
│   └── javascript/
│       └── application.js              # Preline 集成
├── config/
│   ├── initializers/
│   │   ├── generators.rb               # 生成器配置
│   │   └── pagy.rb                     # Pagy 配置
│   └── locales/
│       ├── en.yml                      # 英文翻译
│       └── zh-CN.yml                   # 中文翻译
└── README.md
```

## 贡献

欢迎提交 Issue 和 Pull Request！

## 许可证

MIT