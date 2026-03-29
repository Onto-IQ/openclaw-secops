---
name: youtube-search
description: Search YouTube videos using yt-dlp and return structured results. Use when user wants to search for YouTube videos, get video metadata, or find recent videos on a topic.
---

# YouTube Search Skill

This skill enables searching YouTube videos using yt-dlp and returning well-formatted, structured results with full metadata.

## Overview

Use this skill when:
- User wants to search for YouTube videos
- User needs video metadata (title, channel, views, duration, etc.)
- User wants to find recent videos on a topic
- User wants engagement metrics (views-to-subscribers ratio)

## Requirements

- **yt-dlp** must be installed: `pip install yt-dlp`
- **Optional:** `yt-dlp[default]` for additional extractors

## Usage - Python Script (Recommended)

Use this Python script for reliable results with full metadata:

```python
import subprocess
import json

def search_youtube(query, limit=20, months=6):
    """Search YouTube using JSON for reliable metadata extraction"""
    
    # Get video IDs
    search_cmd = f'yt-dlp "ytsearch{limit}:{query}" --flat-playlist --print "%(id)s" --no-warnings 2>/dev/null'
    result = subprocess.run(search_cmd, shell=True, capture_output=True, text=True)
    video_ids = result.stdout.strip().split('\n')
    
    if not video_ids:
        print(f"No results found for: {query}")
        return
    
    print(f"🔍 Search: {query}")
    print(f"📅 Last {months} months | Results: {len(video_ids)}")
    print("=" * 80)
    
    for i, video_id in enumerate(video_ids[:limit], 1):
        if not video_id.strip():
            continue
        
        # Get JSON metadata (more reliable)
        info_cmd = f'yt-dlp "https://youtube.com/watch?v={video_id}" --dump-json --no-warnings 2>/dev/null'
        result = subprocess.run(info_cmd, shell=True, capture_output=True, text=True)
        
        try:
            data = json.loads(result.stdout)
        except:
            continue
        
        # Extract fields
        title = data.get('title', 'N/A')
        channel = data.get('channel', 'N/A')
        subs = data.get('channel_follower_count', 0)
        views = data.get('view_count', 0)
        duration = data.get('duration', 0)
        upload_date = data.get('upload_date', 'N/A')
        description = data.get('description', '')[:200]
        tags = data.get('tags', [])[:5]
        video_url = f"https://youtube.com/watch?v={video_id}"
        
        # Format output
        print(f"📺 Result #{i}")
        print("=" * 80)
        print(f"Title:       {title}")
        print(f"Channel:      {channel}")
        print(f"Subscribers: {format_number(subs)}")
        print(f"Views:       {format_number(views)}")
        print(f"Duration:    {format_duration(duration)}")
        print(f"Upload Date: {upload_date}")
        print(f"URL:         {video_url}")
        print(f"Engagement:  {calc_engagement(views, subs)}")
        
        if description:
            print(f"\nDescription: {description}...")
        
        if tags:
            print(f"Tags:        {', '.join(tags)}")
        
        print()

# Usage
search_youtube("SQL Server Performance Tuning", limit=10, months=6)
```

### Command Line Usage

```bash
# Basic search (limited metadata)
yt-dlp "ytsearch10:SQL Server Performance Tuning" --print "%(title)s|%(channel)s|%(view_count)s|%(duration)s|%(upload_date)s|%(id)s"

# With date filter
yt-dlp "ytsearch10:SQL Server Performance Tuning" --dateafter "20251001" --print "%(title)s|%(channel)s|%(view_count)s|%(duration)s|%(upload_date)s|%(id)s"
```

## Output Format

### Example Output

```
================================================================================
🔍 Search: SQL Server Performance Tuning
📅 Last 6 months | Results: 10
================================================================================
================================================================================
📺 Result #1
================================================================================
Title:       Complete SQL Server Performance Tuning Course 2025
Channel:      Tech Tutorials
Subscribers: 125.5K
Views:       1.2M
Duration:    8:30:15
Upload Date: 2025-01-15
URL:         https://youtube.com/watch?v=abc123
Engagement:   956.00%

Description: Learn everything about SQL Server performance tuning in this comprehensive course...

Tags:        sql-server, performance-tuning, database, tutorial
================================================================================

📺 Result #2
================================================================================
Title:       SQL Server DMV Deep Dive
Channel:      Database Masters
Subscribers: 45.2K
Views:       234.5K
Duration:    1:15:30
Upload Date: 2025-02-20
URL:         https://youtube.com/watch?v=def456
Engagement:   518.58%
...
```

## Metadata Fields

| Field | Description |
|-------|-------------|
| Title | Video title |
| Channel | Channel name |
| Subscribers | Subscriber count (formatted) |
| Views | View count (formatted) |
| Duration | Video length (HH:MM:SS) |
| Upload Date | Upload date (YYYY-MM-DD) |
| URL | YouTube URL |
| Engagement | Views/Subscribers ratio (%) |
| Description | Video description (preview) |
| Tags | Video tags (first 5) |

## Engagement Metric

**Engagement = (Views / Subscribers) × 100%**

This shows how many views the channel got relative to its subscriber count:
- >100%: Very engaged audience
- 50-100%: Good engagement
- <50%: Low engagement
- N/A: Unknown subscribers

## Notes

- Default: 20 results, 6 months
- Use `--limit N` or `-n N` to change results
- Use `--months N` or `-m N` to change date range
- Full metadata requires extra API calls (slower but more complete)
- Use command line for quick results, Python script for full metadata

## Creating Obsidian Notes from Video Metadata

After finding a video, you can create an Obsidian note using the metadata. Videos go in `04 Vault/YouTube/` folder.

### Note Template

```yaml
---
type: research_note
topic: "{title}"
status: to-process
author: 
source:
  - YouTube: {video_id}
created: {YYYY-MM-DD}
Date-Added: "{YYYY-MM-DD}"
tags:
  - {topic-tag1}
  - {topic-tag2}
channel: {channel_name}
video_id: {video_id}
duration: "{duration}"
upload_date: "{YYYY-MM-DD}"
views: {view_count}
subscribers: {subscriber_count}
engagement: {engagement_percentage}
thumbnail: {thumbnail_url}
Summary: 
---

# {title}

## Video Details

| Field | Value |
|-------|-------|
| Channel | {channel} |
| Duration | {duration} |
| Upload Date | {formatted_date} |
| Views | {formatted_views} |
| Subscribers | {formatted_subscribers} |
| Engagement | {engagement}% |

## Key Topics

<!-- Add key topics from the video -->

## Notes

<!-- Add your notes here -->

## Timestamps

<!-- Add timestamps and key moments -->

## Related

- [[01 MOCs/Vault MOC]]

---

*Video added via YouTube Search Skill*
```

### Example Note Created

See: `04 Vault/YouTube/📽️9-Query-Tuning-Techniques-SQL-Server-Performance-Tuning.md`
