---
name: obsidian-web-clipper
description: Create and edit Obsidian Web Clipper templates (.json) with variables, filters, triggers, and note formatting. Use when working with .json clipper templates, creating web clipping workflows, or when the user mentions Web Clipper, templates, variables, filters, or web scraping.
---

# Obsidian Web Clipper Template Skill

This skill enables Claude Code to create and edit valid Obsidian Web Clipper templates, including all variable types, filters, triggers, and formatting options.

## Overview

Obsidian Web Clipper templates are JSON files that define how web content is captured and formatted into Obsidian notes. Templates use variables to extract data from web pages and filters to transform that data.

## Template Schema

A complete Web Clipper template follows this structure:
```json
{
  "schemaVersion": "0.1.0",
  "name": "Template Name",
  "behavior": "create",
  "noteContentFormat": "{{content}}",
  "noteNameFormat": "{{title}}",
  "path": "folder/path",
  "properties": [],
  "triggers": [],
  "context": {}
}
```

### Core Template Fields

| Field | Required | Type | Description |
|-------|----------|------|-------------|
| `schemaVersion` | Yes | string | Template schema version, currently "0.1.0" |
| `name` | Yes | string | Template name displayed in Web Clipper UI |
| `behavior` | No | string | How to add content: `create`, `append`, or `prepend` (default: `create`) |
| `noteContentFormat` | No | string | Template string for note body content using variables and filters |
| `noteNameFormat` | No | string | Template string for note filename |
| `path` | No | string | Folder path where notes should be created |
| `properties` | No | array | Array of property objects for frontmatter |
| `triggers` | No | array | Array of URL patterns that auto-select this template |
| `context` | No | object | Additional context data for the template |

### Behavior Types

- `create` - Creates a new note (default)
- `append` - Appends content to existing note
- `prepend` - Prepends content to existing note

## Variables

Variables extract data from web pages. All variables use the syntax `{{variable}}` or `{{variable|filter}}`.

### Preset Variables

Preset variables are automatically generated based on page content:

| Variable | Description |
|----------|-------------|
| `{{content}}` | Article content, highlights, or selection in Markdown |
| `{{contentHtml}}` | Article content, highlights, or selection in HTML |
| `{{title}}` | Page title |
| `{{author}}` | Page author |
| `{{description}}` | Page description or excerpt |
| `{{url}}` | Current page URL |
| `{{domain}}` | Domain name |
| `{{site}}` | Site name or publisher |
| `{{published}}` | Published date (can be formatted with date filter) |
| `{{date}}` | Current date (can be formatted with date filter) |
| `{{time}}` | Current date and time |
| `{{image}}` | Social share image URL |
| `{{favicon}}` | Favicon URL |
| `{{selection}}` | Selected text in Markdown format |
| `{{selectionHtml}}` | Selected text in HTML format |
| `{{highlights}}` | Highlights with text and timestamps |
| `{{fullHtml}}` | Unprocessed HTML for full page content |
| `{{words}}` | Word count |

### Prompt Variables

Prompt variables use language models to extract or transform data using natural language. Requires Interpreter to be enabled.

Syntax: `{{"natural language prompt"}}`

**Important**: Double quotes around the prompt are required.
```json
{
  "noteContentFormat": "{{"a three sentence summary of the article"}}\n\n{{content}}"
}
```

Examples:
- `{{"the author's name"}}` - Extract author
- `{{"a bullet point summary"}}` - Generate summary
- `{{"main topics as comma-separated tags"}}` - Extract topics
- `{{"translate this to Spanish"}}` - Translate content
- `{{"return JSON with title, author, and date"}}` - Structured extraction

**Performance Note**: Prompt variables are slower than other variable types and may have cost/privacy implications. Use selectors or meta variables when data is in consistent format.

### Meta Variables

Extract data from HTML meta tags, including Open Graph data.

Syntax:
- `{{meta:name:tagname}}` - Extract from meta name attribute
- `{{meta:property:propertyname}}` - Extract from meta property attribute
```json
{
  "properties": [
    {
      "name": "description",
      "value": "{{meta:name:description}}"
    },
    {
      "name": "og-title",
      "value": "{{meta:property:og:title}}"
    }
  ]
}
```

Common meta variables:
- `{{meta:name:description}}` - Meta description
- `{{meta:name:keywords}}` - Meta keywords
- `{{meta:property:og:title}}` - Open Graph title
- `{{meta:property:og:description}}` - Open Graph description
- `{{meta:property:og:image}}` - Open Graph image
- `{{meta:property:article:author}}` - Article author

### Selector Variables

Extract content using CSS selectors. Best for site-specific templates with consistent HTML structure.

Syntax:
- `{{selector:cssSelector}}` - Extract text content
- `{{selector:cssSelector?attribute}}` - Extract specific attribute
- `{{selectorHtml:cssSelector}}` - Extract HTML content
```json
{
  "noteContentFormat": "# {{selector:h1}}\n\n{{selectorHtml:article.content|markdown}}"
}
```

Examples:
- `{{selector:h1}}` - Text content of h1 element
- `{{selector:.author}}` - Text content of element with class "author"
- `{{selector:img.hero?src}}` - src attribute of img with class "hero"
- `{{selector:a.main-link?href}}` - href attribute of anchor tag
- `{{selectorHtml:article}}` - HTML content of article element

**Multiple Elements**: If multiple elements match, returns an array (process with array filters like `join` or `map`).

**Nested Selectors**: Supports nested CSS selectors and combinators:
- `{{selector:article > h2}}` - Direct child h2 of article
- `{{selector:.container .title}}` - Descendant selector
- `{{selector:div.post:first-child}}` - Pseudo-selectors

### Schema.org Variables

Extract structured data from Schema.org JSON-LD on the page.

Syntax:
- `{{schema:@Type:property}}` - Extract from specific schema type
- `{{schema:property}}` - Extract from any schema type (shorthand)
- `{{schema:@Type:parent.child}}` - Nested properties
- `{{schema:@Type:array[0]}}` - Array element by index
- `{{schema:@Type:array[*].property}}` - Property from all array elements
```json
{
  "properties": [
    {
      "name": "book-author",
      "value": "{{schema:Book:author.name}}"
    },
    {
      "name": "isbn",
      "value": "{{schema:Book:isbn}}"
    }
  ]
}
```

Common schema types:
- `Article` - News articles, blog posts
- `Book` - Books
- `Recipe` - Recipes
- `Product` - Products
- `VideoObject` - Videos
- `Person` - People

Examples:
- `{{schema:Article:headline}}` - Article headline
- `{{schema:Article:author[0].name}}` - First author name
- `{{schema:Article:author[*].name}}` - All author names (returns array)
- `{{schema:Recipe:recipeIngredient}}` - Recipe ingredients
- `{{schema:author}}` - Author from any schema (shorthand)

## Filters

Filters modify variable values using the syntax `{{variable|filter}}`. Filters can be chained: `{{variable|filter1|filter2|filter3}}`.

### Date Filters

#### date

Converts dates to specified format using Moment.js tokens.

Syntax: `date:"format"` or `date:("outputFormat", "inputFormat")`
```json
{
  "value": "{{date|date:\"YYYY-MM-DD\"}}"
}
```

Common formats:
- `YYYY-MM-DD` - 2024-01-15
- `MMM DD, YYYY` - Jan 15, 2024
- `dddd, MMMM Do YYYY` - Monday, January 15th 2024
- `YYYY-MM-DD HH:mm` - 2024-01-15 14:30

With input format:
```json
{
  "value": "{{published|date:(\"YYYY-MM-DD\", \"MM/DD/YYYY\")}}"
}
```

#### date_modify

Modifies dates by adding or subtracting time.
```json
{
  "value": "{{date|date_modify:\"+1 year\"}}"
}
```

Examples:
- `"+1 year"` - Add one year
- `"- 2 months"` - Subtract two months
- `"+7 days"` - Add seven days
- `"-3 hours"` - Subtract three hours

#### duration

Converts ISO 8601 duration strings or seconds into formatted time.

Syntax: `duration:"format"`

Tokens: `HH` (padded hours), `H` (hours), `mm` (padded minutes), `m` (minutes), `ss` (padded seconds), `s` (seconds)
```json
{
  "value": "{{schema:VideoObject:duration|duration:\"HH:mm:ss\"}}"
}
```

Examples:
- `"PT1H30M"|duration:"HH:mm:ss"` → "01:30:00"
- `"3665"|duration:"H:mm:ss"` → "1:01:05"
- `"PT6702S"|duration` → "01:51:42" (default format)

### Text Conversion Filters

#### camel

Converts text to camelCase.
```json
{
  "value": "{{title|camel}}"
}
```

`"Hello World"` → `"helloWorld"`

#### capitalize

Capitalizes first character, lowercases rest.
```json
{
  "value": "{{title|capitalize}}"
}
```

`"hELLO wORLD"` → `"Hello world"`

#### kebab

Converts text to kebab-case.
```json
{
  "value": "{{title|kebab}}"
}
```

`"Hello World"` → `"hello-world"`

#### lower

Converts to lowercase.
```json
{
  "value": "{{title|lower}}"
}
```

#### pascal

Converts text to PascalCase.
```json
{
  "value": "{{title|pascal}}"
}
```

`"hello world"` → `"HelloWorld"`

#### replace

Replaces text using simple strings or regex.

Simple replacement:
```json
{
  "value": "{{content|replace:\",\":\"\"}}"
}
```

Multiple replacements:
```json
{
  "value": "{{content|replace:(\"e\":\"a\",\"o\":\"0\")}}"
}
```

Regex replacement:
```json
{
  "value": "{{content|replace:\"/[aeiou]/g\":\"*\"}}"
}
```

Regex flags: `g` (global), `i` (case-insensitive), `m` (multiline), `s` (dotAll), `u` (unicode), `y` (sticky)

Special characters must be escaped with backslash: `\:`, `\|`, `\{`, `\}`, `\(`, `\)`, `\'`, `\"`

#### safe_name

Converts text to safe filename.
```json
{
  "noteNameFormat": "{{title|safe_name}}"
}
```

OS-specific rules:
- `safe_name:windows`
- `safe_name:mac`
- `safe_name:linux`

#### snake

Converts text to snake_case.
```json
{
  "value": "{{title|snake}}"
}
```

`"Hello World"` → `"hello_world"`

#### title

Converts text to Title Case.
```json
{
  "value": "{{title|title}}"
}
```

`"hello world"` → `"Hello World"`

#### trim

Removes whitespace from both ends.
```json
{
  "value": "{{description|trim}}"
}
```

`" hello world "` → `"hello world"`

#### uncamel

Converts camelCase/PascalCase to space-separated words.
```json
{
  "value": "{{variable|uncamel|title}}"
}
```

`"camelCase"` → `"camel case"`

#### upper

Converts to uppercase.
```json
{
  "value": "{{title|upper}}"
}
```

### Text Formatting Filters

#### blockquote

Adds Markdown quote prefix to each line.
```json
{
  "noteContentFormat": "{{content|blockquote}}"
}
```

`"Hello\nWorld"` → `"> Hello\n> World"`

#### callout

Creates Obsidian callout with optional parameters.

Syntax: `callout:("type", "title", foldState)`
```json
{
  "noteContentFormat": "{{description|callout:(\"info\", \"Summary\", false)}}"
}
```

Parameters:
- `type` - Callout type (default: "info")
- `title` - Callout title (default: empty)
- `foldState` - `true` (folded), `false` (unfolded), `null` (not foldable)

#### footnote

Converts arrays or objects to Markdown footnotes.

For arrays:
```json
{
  "value": "{{references|footnote}}"
}
```

`["Source 1", "Source 2"]` → `"[^1]: Source 1\n[^2]: Source 2"`

For objects:
```json
{
  "value": "{{references|footnote}}"
}
```

`{"Note 1": "Content 1", "Note 2": "Content 2"}` → `"[^note-1]: Content 1\n[^note-2]: Content 2"`

#### fragment_link

Converts strings/arrays to text fragment links.
```json
{
  "noteContentFormat": "{{highlights|fragment_link:\"source\"}}"
}
```

Default link text is "link". Custom text: `fragment_link:"custom text"`

#### image

Converts to Markdown image syntax.

For strings:
```json
{
  "value": "{{image|image:\"Cover Image\"}}"
}
```

`"image.jpg"` → `"![Cover Image](image.jpg)"`

For arrays (same alt text for all):
```json
{
  "value": "{{images|image:\"Gallery\"}}"
}
```

For objects (different alt text per image):
```json
{
  "value": "{{imageMap|image}}"
}
```

`{"img1.jpg": "Alt 1", "img2.jpg": "Alt 2"}` → Array of Markdown images

#### link

Converts to Markdown link syntax (not wikilink).

For strings:
```json
{
  "value": "{{url|link:\"Source\"}}"
}
```

`"https://example.com"` → `"[Source](https://example.com)"`

For arrays:
```json
{
  "value": "{{urls|link:\"Reference\"}}"
}
```

For objects:
```json
{
  "value": "{{linkMap|link}}"
}
```

`{"url1": "Title 1", "url2": "Title 2"}` → Array of Markdown links

#### list

Converts arrays to Markdown lists.
```json
{
  "noteContentFormat": "{{items|list}}"
}
```

List types:
- `list` - Bullet list (default)
- `list:task` - Task list
- `list:numbered` - Numbered list
- `list:numbered-task` - Numbered task list

#### table

Converts arrays to Markdown tables.

For array of objects (uses keys as headers):
```json
{
  "value": "{{data|table}}"
}
```

For array of arrays (each nested array is a row):
```json
{
  "value": "{{rows|table}}"
}
```

For simple array (single column):
```json
{
  "value": "{{items|table}}"
}
```

Custom headers:
```json
{
  "value": "{{items|table:(\"Column 1\", \"Column 2\", \"Column 3\")}}"
}
```

#### wikilink

Converts to Obsidian wikilink syntax.

For strings:
```json
{
  "value": "{{title|wikilink}}"
}
```

`"Page Name"` → `"[[Page Name]]"`

With alias:
```json
{
  "value": "{{title|wikilink:\"Alias\"}}"
}
```

`"Page Name"` → `"[[Page Name|Alias]]"`

For arrays:
```json
{
  "value": "{{pages|wikilink}}"
}
```

For objects:
```json
{
  "value": "{{pageMap|wikilink}}"
}
```

`{"Page 1": "Alias 1", "Page 2": "Alias 2"}` → Array of wikilinks

### Number Filters

#### calc

Performs arithmetic operations.
```json
{
  "value": "{{price|calc:\"*1.1\"}}"
}
```

Operators: `+`, `-`, `*`, `/`, `**` or `^` (exponentiation)

Examples:
- `"5"|calc:"+10"` → `15`
- `"2"|calc:"**3"` → `8`

#### length

Returns length of strings, arrays, or number of object keys.
```json
{
  "value": "{{content|length}}"
}
```

Examples:
- `"hello"|length` → `5`
- `["a","b","c"]|length` → `3`
- `{"a":1,"b":2}|length` → `2`

#### round

Rounds numbers to nearest integer or specified decimal places.
```json
{
  "value": "{{rating|round:2}}"
}
```

Examples:
- `3.7|round` → `4`
- `3.14159|round:2` → `3.14`

### HTML Processing Filters

**Note**: Input variable must contain HTML content (e.g., `{{fullHtml}}`, `{{contentHtml}}`, `{{selectorHtml:selector}}`).

#### markdown

Converts HTML to Obsidian Flavored Markdown.
```json
{
  "noteContentFormat": "{{contentHtml|markdown}}"
}
```

Essential for converting HTML variables to clean Markdown.

#### remove_attr

Removes specified HTML attributes.
```json
{
  "value": "{{fullHtml|remove_attr:\"class\"}}"
}
```

Multiple attributes:
```json
{
  "value": "{{fullHtml|remove_attr:(\"class\",\"style\",\"id\")}}"
}
```

#### remove_html

Removes specified HTML elements and their content.
```json
{
  "value": "{{fullHtml|remove_html:(\"img\",\".class-name\",\"#element-id\")}}"
}
```

Supports tag names, classes, and IDs.

#### remove_tags

Removes specified HTML tags but keeps content.
```json
{
  "value": "{{contentHtml|remove_tags:\"b\"}}"
}
```

`"<p>Hello <b>world</b>!</p>"` → `"<p>Hello world!</p>"`

Multiple tags:
```json
{
  "value": "{{fullHtml|remove_tags:(\"a\",\"em\",\"strong\")}}"
}
```

#### replace_tags

Replaces HTML tags while maintaining content and attributes.
```json
{
  "value": "{{fullHtml|replace_tags:\"strong\":\"h2\"}}"
}
```

Replaces all `<strong>` tags with `<h2>`.

#### strip_attr

Removes all HTML attributes, or keeps specified ones.

Remove all:
```json
{
  "value": "{{contentHtml|strip_attr}}"
}
```

Keep specific:
```json
{
  "value": "{{contentHtml|strip_attr:(\"class\",\"id\")}}"
}
```

#### strip_md

Removes all Markdown formatting, returns plain text.
```json
{
  "value": "{{content|strip_md}}"
}
```

Removes: bold, italic, highlights, headers, code, blockquotes, tables, task lists, wikilinks, images, footnotes, HTML.

#### strip_tags

Removes all HTML tags, preserves content.

Remove all:
```json
{
  "value": "{{contentHtml|strip_tags}}"
}
```

Keep specific:
```json
{
  "value": "{{contentHtml|strip_tags:(\"p\",\"strong\",\"em\")}}"
}
```

### Array and Object Filters

#### first

Returns first element of array.
```json
{
  "value": "{{authors|first}}"
}
```

`["Alice", "Bob", "Charlie"]` → `"Alice"`

#### join

Combines array elements into string.
```json
{
  "value": "{{tags|join:\", \"}}"
}
```

Default separator is comma:
```json
{
  "value": "{{items|join}}"
}
```

Line break separator:
```json
{
  "value": "{{lines|join:\"\\n\"}}"
}
```

#### last

Returns last element of array.
```json
{
  "value": "{{authors|last}}"
}
```

`["Alice", "Bob", "Charlie"]` → `"Charlie"`

#### map

Transforms each array element using expressions.

Basic property access:
```json
{
  "value": "{{items|map:item => item.name}}"
}
```

Nested properties:
```json
{
  "value": "{{items|map:item => item.author.name}}"
}
```

Object literals (use parentheses):
```json
{
  "value": "{{items|map:item => ({title: item.name, id: item.id})}}"
}
```

String literals (automatically wrapped in object with `str` property):
```json
{
  "value": "{{genres|map:item => \"tags/${item}\"}}"
}
```

`["rock", "pop"]` → `[{str: "tags/rock"}, {str: "tags/pop"}]`

Combine with template filter:
```json
{
  "value": "{{items|map:item => ({name: item.title, url: item.link})|template:\"- [${name}](${url})\\n\"}}"
}
```

**Note**: Built-in filters cannot be used inside map expressions.

#### merge

Adds values to array.
```json
{
  "value": "{{tags|merge:(\"important\",\"archive\")}}"
}
```

Single value:
```json
{
  "value": "{{tags|merge:\"new-tag\"}}"
}
```

Creates array if input is not array:
```json
{
  "value": "{{single|merge:(\"b\",\"c\")}}"
}
```

`"a"` → `["a", "b", "c"]`

#### nth

Keeps nth items using CSS-style syntax.

Simple nth:
```json
{
  "value": "{{items|nth:3}}"
}
```

Keeps 3rd element only.

Every nth:
```json
{
  "value": "{{items|nth:3n}}"
}
```

Keeps every 3rd element (3, 6, 9, etc.).

From nth onward:
```json
{
  "value": "{{items|nth:n+3}}"
}
```

Keeps 3rd element and all following.

Group pattern (for repeating structures):
```json
{
  "value": "{{items|nth:1,2,3:5}}"
}
```

From each group of 5, keeps positions 1, 2, 3.

`[1,2,3,4,5,6,7,8,9,10]|nth:1,2,3:5` → `[1,2,3,6,7,8]`

#### object

Manipulates object data.

Convert to array of key-value pairs:
```json
{
  "value": "{{data|object:array}}"
}
```

Get keys:
```json
{
  "value": "{{data|object:keys}}"
}
```

Get values:
```json
{
  "value": "{{data|object:values}}"
}
```

#### slice

Extracts portion of string or array.

For strings:
```json
{
  "value": "{{title|slice:0,10}}"
}
```

For arrays:
```json
{
  "value": "{{items|slice:1,3}}"
}
```

From index to end:
```json
{
  "value": "{{content|slice:100}}"
}
```

Negative indices (from end):
```json
{
  "value": "{{content|slice:-100}}"
}
```

Exclude from end:
```json
{
  "value": "{{items|slice:0,-2}}"
}
```

#### split

Divides string into array.
```json
{
  "value": "{{tags|split:\",\"}}"
}
```

`"tag1,tag2,tag3"` → `["tag1", "tag2", "tag3"]`

Split on spaces:
```json
{
  "value": "{{sentence|split:\" \"}}"
}
```

Split every character (no separator):
```json
{
  "value": "{{word|split}}"
}
```

Regex separators:
```json
{
  "value": "{{text|split:\"/[0-9]/\"}}"
}
```

#### template

Applies template string to objects or arrays of objects.

Syntax: `template:"Template with ${variable}"`

For objects:
```json
{
  "value": "{{data|template:\"${name} - ${value}\"}}"
}
```

For arrays of objects:
```json
{
  "value": "{{items|template:\"- ${title} by ${author}\\n\"}}"
}
```

Nested properties:
```json
{
  "value": "{{items|template:\"${person.name} from ${person.location}\"}}"
}
```

With map-generated string literals (use `str` property):
```json
{
  "value": "{{tags|map:item => \"genres/${item}\"|template:\"${str}\"}}"
}
```

#### unique

Removes duplicates from arrays and objects.

For primitive arrays:
```json
{
  "value": "{{tags|unique}}"
}
```

`[1,2,2,3,3]` → `[1,2,3]`

For object arrays:
```json
{
  "value": "{{items|unique}}"
}
```

For objects (removes duplicate values, keeps last key):
```json
{
  "value": "{{data|unique}}"
}
```

## Properties

Properties define frontmatter metadata for clipped notes.
```json
{
  "properties": [
    {
      "name": "title",
      "value": "{{title}}",
      "type": "text"
    },
    {
      "name": "tags",
      "value": "article, research",
      "type": "multitext"
    },
    {
      "name": "created",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    }
  ]
}
```

### Property Object

| Field | Required | Type | Description |
|-------|----------|------|-------------|
| `name` | Yes | string | Property name |
| `value` | Yes | string | Property value (can use variables and filters) |
| `type` | No | string | Property type |

### Property Types

| Type | Description | Example |
|------|-------------|---------|
| `text` | Single line text | "Article Title" |
| `multitext` | Multiple text values or tags | "tag1, tag2, tag3" |
| `number` | Numeric value | "42" or "3.14" |
| `checkbox` | Boolean value | "true" or "false" |
| `date` | Date without time | "2024-01-15" |
| `datetime` | Date with time | "2024-01-15T14:30:00" |

## Triggers

Triggers are URL patterns that automatically select a template when visiting matching pages.
```json
{
  "triggers": [
    "https://example.com/articles",
    "https://blog.example.com"
  ]
}
```

Triggers can match:
- Exact URLs
- Domain patterns
- Path patterns

Examples:
- `"https://arxiv.org"` - Matches any arxiv.org page
- `"https://github.com/*/issues"` - Matches GitHub issue pages
- `"https://reddit.com/r/"` - Matches Reddit subreddit pages

## Complete Template Examples

### Basic Article Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "Article",
  "behavior": "create",
  "noteContentFormat": "{{content}}",
  "noteNameFormat": "{{title|safe_name}}",
  "path": "Clippings/Articles",
  "properties": [
    {
      "name": "title",
      "value": "{{title}}",
      "type": "text"
    },
    {
      "name": "source",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "author",
      "value": "{{author}}",
      "type": "text"
    },
    {
      "name": "published",
      "value": "{{published|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "clipped",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "tags",
      "value": "article",
      "type": "multitext"
    }
  ]
}
```

### ChatGPT Conversation Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "ChatGPT",
  "behavior": "create",
  "noteContentFormat": "{{selectorHtml:article[data-testid*=\"conversation-turn\"]|replace:\"/<svg.*?svg>/g\":\"### ChatGPT:\"|join:\"\\n\\n\"|markdown|replace:(\"\\\\###\":\"###\", \"##### You said\":\"### You:\")}}",
  "noteNameFormat": "{{title|safe_name}}",
  "path": "Clippings/ChatGPT",
  "properties": [
    {
      "name": "title",
      "value": "{{title}}",
      "type": "text"
    },
    {
      "name": "source",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "created",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "tags",
      "value": "chatgpt/conversation",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://chatgpt.com/share",
    "https://chatgpt.com/c"
  ]
}
```

### YouTube Video Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "YouTube",
  "behavior": "create",
  "noteContentFormat": "![Thumbnail]({{meta:property:og:image}})\n\n**Channel**: {{schema:VideoObject:author.name}}\n**Duration**: {{schema:VideoObject:duration|duration}}\n**Published**: {{schema:VideoObject:uploadDate|date:\"YYYY-MM-DD\"}}\n\n## Description\n\n{{schema:VideoObject:description}}\n\n## Link\n\n[Watch on YouTube]({{url}})",
  "noteNameFormat": "{{title|safe_name}}",
  "path": "Clippings/Videos",
  "properties": [
    {
      "name": "title",
      "value": "{{title}}",
      "type": "text"
    },
    {
      "name": "channel",
      "value": "{{schema:VideoObject:author.name}}",
      "type": "text"
    },
    {
      "name": "url",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "duration",
      "value": "{{schema:VideoObject:duration}}",
      "type": "text"
    },
    {
      "name": "published",
      "value": "{{schema:VideoObject:uploadDate|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "clipped",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "tags",
      "value": "video, youtube",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://youtube.com/watch",
    "https://www.youtube.com/watch",
    "https://youtu.be"
  ]
}
```

### Recipe Template with Schema.org
```json
{
  "schemaVersion": "0.1.0",
  "name": "Recipe",
  "behavior": "create",
  "noteContentFormat": "![]({{schema:Recipe:image}})\n\n**Prep Time**: {{schema:Recipe:prepTime|duration}}\n**Cook Time**: {{schema:Recipe:cookTime|duration}}\n**Total Time**: {{schema:Recipe:totalTime|duration}}\n**Servings**: {{schema:Recipe:recipeYield}}\n\n## Ingredients\n\n{{schema:Recipe:recipeIngredient|list:task}}\n\n## Instructions\n\n{{schema:Recipe:recipeInstructions|list:numbered}}\n\n## Notes\n\n{{content}}",
  "noteNameFormat": "{{schema:Recipe:name|safe_name}}",
  "path": "Clippings/Recipes",
  "properties": [
    {
      "name": "title",
      "value": "{{schema:Recipe:name}}",
      "type": "text"
    },
    {
      "name": "author",
      "value": "{{schema:Recipe:author.name}}",
      "type": "text"
    },
    {
      "name": "source",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "prep-time",
      "value": "{{schema:Recipe:prepTime}}",
      "type": "text"
    },
    {
      "name": "cook-time",
      "value": "{{schema:Recipe:cookTime}}",
      "type": "text"
    },
    {
      "name": "servings",
      "value": "{{schema:Recipe:recipeYield}}",
      "type": "text"
    },
    {
      "name": "tags",
      "value": "recipe, {{schema:Recipe:recipeCategory}}",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://allrecipes.com",
    "https://foodnetwork.com",
    "https://tasty.co"
  ]
}
```

### Reddit Post Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "Reddit",
  "behavior": "create",
  "noteContentFormat": "**Posted by**: u/{{selector:[data-testid=\"post-author\"]|slice:2}}\n**Subreddit**: {{selector:[data-click-id=\"subreddit\"]|wikilink}}\n**Upvotes**: {{selector:[data-click-id=\"upvote\"]|first}}\n\n---\n\n{{selectorHtml:[data-click-id=\"text\"]|markdown}}\n\n## Top Comments\n\n{{selectorHtml:.Comment:nth-of-type(-n+5)|map:comment => comment|join:\"\\n\\n---\\n\\n\"|markdown}}",
  "noteNameFormat": "{{title|safe_name}}",
  "path": "Clippings/Reddit",
  "properties": [
    {
      "name": "title",
      "value": "{{title}}",
      "type": "text"
    },
    {
      "name": "author",
      "value": "{{selector:[data-testid=\"post-author\"]}}",
      "type": "text"
    },
    {
      "name": "subreddit",
      "value": "{{selector:[data-click-id=\"subreddit\"]}}",
      "type": "text"
    },
    {
      "name": "url",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "clipped",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "tags",
      "value": "reddit, {{selector:[data-click-id=\"subreddit\"]}}",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://reddit.com/r/",
    "https://www.reddit.com/r/"
  ]
}
```

### Academic Paper Template (arXiv)
```json
{
  "schemaVersion": "0.1.0",
  "name": "arXiv Paper",
  "behavior": "create",
  "noteContentFormat": "## Abstract\n\n{{schema:ScholarlyArticle:description}}\n\n## Authors\n\n{{schema:ScholarlyArticle:author[*].name|map:author => author|wikilink|list}}\n\n## Links\n\n- [PDF]({{selector:a.download-pdf?href}})\n- [arXiv Page]({{url}})\n\n## Notes\n\n",
  "noteNameFormat": "{{schema:ScholarlyArticle:name|safe_name}}",
  "path": "Research/Papers",
  "properties": [
    {
      "name": "title",
      "value": "{{schema:ScholarlyArticle:name}}",
      "type": "text"
    },
    {
      "name": "authors",
      "value": "{{schema:ScholarlyArticle:author[*].name|join:\", \"}}",
      "type": "multitext"
    },
    {
      "name": "published",
      "value": "{{schema:ScholarlyArticle:datePublished|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "arxiv-id",
      "value": "{{selector:.arxiv-id|slice:6}}",
      "type": "text"
    },
    {
      "name": "pdf",
      "value": "{{selector:a.download-pdf?href}}",
      "type": "text"
    },
    {
      "name": "tags",
      "value": "paper, arxiv",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://arxiv.org/abs"
  ]
}
```

### Book Template with AI Prompts
```json
{
  "schemaVersion": "0.1.0",
  "name": "Book",
  "behavior": "create",
  "noteContentFormat": "![Cover]({{image}})\n\n## Summary\n\n{{"a 3 paragraph summary of this book\"}}\n\n## Key Themes\n\n{{"list the main themes as bullet points\"}}\n\n## Description\n\n{{description}}",
  "noteNameFormat": "{{title|safe_name}}",
  "path": "Reading/Books",
  "properties": [
    {
      "name": "title",
      "value": "{{schema:Book:name}}",
      "type": "text"
    },
    {
      "name": "author",
      "value": "{{schema:Book:author[*].name|join:\", \"|split:\", \"|wikilink|join:\", \"}}",
      "type": "multitext"
    },
    {
      "name": "isbn",
      "value": "{{schema:Book:isbn}}",
      "type": "text"
    },
    {
      "name": "published",
      "value": "{{schema:Book:datePublished|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "pages",
      "value": "{{schema:Book:numberOfPages}}",
      "type": "number"
    },
    {
      "name": "rating",
      "value": "{{schema:Book:aggregateRating.ratingValue}}",
      "type": "number"
    },
    {
      "name": "status",
      "value": "to-read",
      "type": "text"
    },
    {
      "name": "tags",
      "value": "book, {{"extract 2-3 genre tags\"}}",
      "type": "multitext"
    }
  ]
}
```

### Twitter/X Thread Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "Twitter Thread",
  "behavior": "create",
  "noteContentFormat": "{{selectorHtml:article[data-testid=\"tweet\"]|map:tweet => ({author: tweet.querySelector('[data-testid=\"User-Name\"]')?.textContent, text: tweet.querySelector('[data-testid=\"tweetText\"]')?.textContent, images: Array.from(tweet.querySelectorAll('img[alt=\"Image\"]')).map(img => img.src)})|template:\"${text}\\n\\n— [[@${author}]]\\n\\n${images|image|join:'\\n'}\\n\\n---\\n\\n\"}}",
  "noteNameFormat": "{{selector:[data-testid=\"tweetText\"]|first|slice:0,50|safe_name}}",
  "path": "Clippings/Twitter",
  "properties": [
    {
      "name": "author",
      "value": "{{selector:[data-testid=\"User-Name\"]|first}}",
      "type": "text"
    },
    {
      "name": "url",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "clipped",
      "value": "{{date|date:\"YYYY-MM-DD\"}}",
      "type": "date"
    },
    {
      "name": "tags",
      "value": "twitter, thread",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://twitter.com",
    "https://x.com"
  ]
}
```

### GitHub Issue Template
```json
{
  "schemaVersion": "0.1.0",
  "name": "GitHub Issue",
  "behavior": "create",
  "noteContentFormat": "**Repository**: {{selector:.js-issue-repository|wikilink}}\n**Status**: {{selector:.State|first}}\n**Labels**: {{selector:.IssueLabel|join:\", \"}}\n**Author**: {{selector:.author|first|wikilink}}\n\n---\n\n{{selectorHtml:.comment-body|first|markdown}}\n\n## Comments\n\n{{selectorHtml:.timeline-comment-group .comment-body|slice:1|map:comment => comment|join:\"\\n\\n---\\n\\n\"|markdown}}",
  "noteNameFormat": "{{selector:.js-issue-title|safe_name}}",
  "path": "Dev/GitHub Issues",
  "properties": [
    {
      "name": "title",
      "value": "{{selector:.js-issue-title}}",
      "type": "text"
    },
    {
      "name": "repository",
      "value": "{{selector:.js-issue-repository}}",
      "type": "text"
    },
    {
      "name": "issue-number",
      "value": "{{selector:.gh-header-number|slice:1}}",
      "type": "number"
    },
    {
      "name": "author",
      "value": "{{selector:.author|first}}",
      "type": "text"
    },
    {
      "name": "status",
      "value": "{{selector:.State|first}}",
      "type": "text"
    },
    {
      "name": "labels",
      "value": "{{selector:.IssueLabel|join:\", \"}}",
      "type": "multitext"
    },
    {
      "name": "url",
      "value": "{{url}}",
      "type": "text"
    },
    {
      "name": "tags",
      "value": "github, issue",
      "type": "multitext"
    }
  ],
  "triggers": [
    "https://github.com/*/*/issues"
  ]
}
```

## Best Practices

### Template Design

1. **Start Simple**: Begin with preset variables, add complexity as needed
2. **Test Incrementally**: Build complex filter chains step by step
3. **Use Comments**: JSON doesn't support comments, but document templates separately
4. **Handle Missing Data**: Variables that don't find data return empty strings
5. **Escape Special Characters**: Use backslash for `:`, `|`, `{`, `}`, `(`, `)`, `'`, `"`

### Variable Selection Priority

1. **Selector variables** - Best for consistent site structure, fastest
2. **Schema variables** - Best for sites with structured data
3. **Meta variables** - Good for standard metadata
4. **Preset variables** - Good general fallback
5. **Prompt variables** - Use only when other methods fail, slowest

### Filter Chain Optimization

1. **Order Matters**: Apply filters in logical sequence
2. **Early Reduction**: Filter/slice early to reduce data processed
3. **Combine Operations**: Use single regex replace instead of multiple simple replaces
4. **Avoid Redundancy**: Don't apply same transformation twice

### Common Patterns

#### Clean HTML to Markdown
```json
{
  "noteContentFormat": "{{selectorHtml:article|remove_html:(\"script\",\"style\",\".ad\")|strip_attr|markdown}}"
}
```

#### Extract and Format Links
```json
{
  "value": "{{selector:a?href|slice:0,10|map:url => url|link:\"Source\"|list}}"
}
```

#### Multiple Author Handling
```json
{
  "value": "{{author|split:\", \"|wikilink|join:\", \"}}"
}
```

#### Date Standardization
```json
{
  "value": "{{published|date:(\"YYYY-MM-DD\", \"MMM DD, YYYY\")}}"
}
```

#### Tag Generation from Domain
```json
{
  "value": "article, {{domain|replace:\"www.\":\"\"|split:\".\"|first}}"
}
```

## Validation and Testing

### Common Errors

1. **Missing Quotes**: Prompts must have double quotes: `{{"prompt"}}`
2. **Unescaped Special Characters**: Use `\:` for colons in filter parameters
3. **Invalid Filter Parameters**: Check filter syntax and parameter types
4. **Malformed JSON**: Validate JSON structure
5. **Incorrect Array Access**: Schema arrays use `[0]` or `[*]` notation

### Testing Workflow

1. **Test Variables**: Use Web Clipper's variable inspector (... icon)
2. **Test Filters**: Build filter chains incrementally
3. **Test Triggers**: Verify URL patterns match intended pages
4. **Test Edge Cases**: Try pages with missing data, unusual formatting
5. **Test Performance**: Check if prompt variables can be replaced with selectors

## References

- [Obsidian Web Clipper Documentation](https://help.obsidian.md/web-clipper)
- [Variables Reference](https://help.obsidian.md/web-clipper/variables)
- [Filters Reference](https://help.obsidian.md/web-clipper/filters)
- [Templates Reference](https://help.obsidian.md/web-clipper/templates)
- [Moment.js Format Reference](https://momentjs.com/docs/#/displaying/format/)
- [CSS Selectors Reference](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_Selectors)
- [Schema.org Documentation](https://schema.org)