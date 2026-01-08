---
name: skill-demo
description: 一个简单的技能示例,用于展示 Skills 技术的基本用法和结构。该技能演示如何使用 Claude 的代码分析工具来理解和分析 Go 项目的基本结构。
allowed-tools:
  - list_files
  - search_file
  - read_file
disable: false
---

# 技能演示示例

## 概述

这是一个简单的技能示例,用于展示 Skills 技术的基本用法和文件结构。该技能演示如何使用 Claude 的代码分析工具来理解和分析 Go 项目的基本结构,包括识别包、文件和代码组织方式。

**适用场景**:

- 学习 Skills 技术的基本用法
- 理解技能文件的结构和格式
- 演示简单的代码分析流程

**预期输出**: 项目结构分析和关键文件摘要

---

## 快速开始

执行基本的代码分析:

1. **列出项目文件** - 使用 `list_files` 探索目录结构
2. **搜索代码文件** - 使用 `search_file` 查找特定类型的文件
3. **读取文件内容** - 使用 `read_file` 分析关键文件
4. **生成分析报告** - 总结项目结构和组织方式

---

## 分析工作流

### 步骤 1: 探索项目结构

**目标**: 了解项目的目录组织和文件分布

**操作**:

```text
使用 list_files 工具:
- target_directory: 项目根目录的绝对路径
- depth: 设置递归深度(推荐 2-3)
- offset: 0
- limit: 200
```

**示例命令**:

```bash
list_files("/path/to/project", 3, 0, 200)
```

**输出**: 完整的目录树结构

---

### 步骤 2: 查找 Go 源文件

**目标**: 定位所有 Go 源代码文件

**操作**:

```text
使用 search_file 工具:
- target_directory: 项目根目录
- pattern: "*.go"
- recursive: true
- caseSensitive: false
```

**示例命令**:

```bash
search_file("/path/to/project", "*.go", true, false)
```

**输出**: 所有 Go 文件的相对路径列表

---

### 步骤 3: 分析关键文件

**目标**: 理解主要文件的功能和内容

**操作**:

```text
使用 read_file 工具:
- filePath: 文件绝对路径
- offset: 可选,起始行号
- limit: 可选,读取行数
```

**示例命令**:

```bash
read_file("/path/to/project/main.go")
```

**输出**: 文件完整内容

---

### 步骤 4: 生成结构分析

**目标**: 总结项目的组织方式和关键模块

**分析要点**:

- 项目包含哪些主要模块/包
- 入口文件在哪里
- 项目的整体架构风格(单包/多包)
- 关键配置文件
- 是否使用了特定框架或库

---

## Front Matter 字段说明

### allowed-tools - 工具白名单

**作用**: 限制技能可以使用的工具,确保技能的专注性和安全性。

**使用场景**:

- **明确工具范围**: 当技能只需要使用特定工具时,明确列出这些工具
- **权限控制**: 限制技能的访问权限,防止意外操作
- **依赖声明**: 声明技能依赖的工具,便于维护和文档化

**语法**:

```yaml
allowed-tools:
  - tool_name_1
  - tool_name_2
  - tool_name_3
```

**示例**:

```yaml
---
name: skill-demo
description: 一个简单的技能示例
allowed-tools:
  - list_files     # 列出目录结构
  - search_file    # 搜索文件
  - read_file      # 读取文件内容
disable: false
---
```

**本技能使用的工具**:

| 工具名称 | 用途 | 使用场景 |
|---------|------|---------|
| `list_files` | 列出目录结构 | 探索项目目录、统计文件数量 |
| `search_file` | 搜索文件模式 | 查找特定类型的文件 |
| `read_file` | 读取文件内容 | 分析关键文件的代码和逻辑 |

**注意事项**:

- 如果不指定 `allowed-tools`,技能可以使用所有可用工具
- 明确指定工具可以提高技能的安全性和可预测性
- 工具名称必须与系统提供的工具名称完全一致

---

## 工具使用说明

### list_files - 列出目录结构

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| target_directory | string | 是 | 要列出的目录绝对路径 |
| depth | number | 是 | 递归深度(1 表示仅当前目录) |
| offset | number | 是 | 分页偏移量(从 0 开始) |
| limit | number | 是 | 最大返回文件数 |

**使用示例**:

```text
// 列出当前目录,不递归
list_files("/path/to/project", 1, 0, 100)

// 列出 3 层深度的目录结构
list_files("/path/to/project", 3, 0, 200)
```

---

### search_file - 搜索文件模式

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| target_directory | string | 是 | 搜索目录的绝对路径 |
| pattern | string | 是 | 文件名模式(支持通配符如 *.go) |
| recursive | boolean | 是 | 是否递归搜索子目录 |
| caseSensitive | boolean | 是 | 是否区分大小写 |

**使用示例**:

```text
// 查找所有 Go 文件
search_file("/path/to/project", "*.go", true, false)

// 查找测试文件
search_file("/path/to/project", "*_test.go", true, false)

// 查找 Markdown 文档
search_file("/path/to/project", "*.md", true, false)
```

---

### read_file - 读取文件内容

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| filePath | string | 是 | 要读取的文件绝对路径 |
| offset | number | 否 | 起始行号(默认 0) |
| limit | number | 否 | 读取的行数(默认全部) |

**使用示例**:

```text
// 读取整个文件
read_file("/path/to/project/main.go")

// 读取文件的前 50 行
read_file("/path/to/project/main.go", 0, 50)

// 从第 100 行开始读取 20 行
read_file("/path/to/project/main.go", 100, 20)
```

---

## 分析报告模板

```markdown
# [项目名称] 代码分析报告

**项目路径**: /path/to/project
**分析日期**: YYYY-MM-DD
**分析工具**: skill-demo

---

## 1. 项目概览

[简要描述项目的基本信息]

---

## 2. 目录结构

```

[展示项目目录树]

---

## 3. 文件统计

| 文件类型 | 数量 | 说明 |
|---------|------|------|
| Go 文件 | XX | 源代码文件 |
| 测试文件 | XX | 单元测试文件 |
| 文档文件 | XX | README、文档等 |

---

## 4. 主要模块

- **模块 1**: [模块功能描述]
- **模块 2**: [模块功能描述]
- **模块 3**: [模块功能描述]

---

## 5. 入口文件分析

**文件**: main.go

**主要功能**:

- [描述入口文件的核心逻辑]
- [初始化步骤]
- [启动流程]

---

## 6. 关键发现

- [发现 1]
- [发现 2]
- [发现 3]

---

## 7. 建议

- [建议 1]
- [建议 2]

---

## 常见问题

### Q1: 如何确定递归深度?

A: 一般建议:

- 小型项目(< 100 文件): depth = 3-4
- 中型项目(100-500 文件): depth = 2-3
- 大型项目(> 500 文件): depth = 1-2, 分模块分析

### Q2: 文件太多怎么办?

A: 使用分页:

```text
// 第一次获取前 200 个文件
list_files("/path", 3, 0, 200)

// 获取下一批文件
list_files("/path", 3, 200, 200)
```

### Q3: 如何查找特定代码?

A: 使用 search_content 工具搜索文件内容(如果可用):

```text
search_content(
  directory: "/path/to/project",
  pattern: "func main",
  fileTypes: ".go"
)
```

---

## 注意事项

1. **路径必须是绝对路径**: 所有工具都需要完整的绝对路径
2. **工具并行调用**: 可以同时发起多个工具调用以提高效率
3. **合理设置限制**: 避免一次性读取过多内容
4. **分阶段分析**: 对于大型项目,建议分模块、分阶段分析

---

## 扩展建议

本技能可以扩展为更专业的代码分析工具:

- **代码质量分析**: 检测代码复杂度、重复代码等
- **依赖分析**: 生成包依赖图
- **架构分析**: 评估项目架构模式
- **安全扫描**: 检测常见安全问题

---

**版本**: 1.0
**最后更新**: 2026-01-08
