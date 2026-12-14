+++
title = "{{ replace .File.ContentBaseName "-" " " | title }}"
date = {{ .Date }}
draft = true

releaseartist = "Artist Name"
year = {{ now.Format "2006" }}
releasecatnum = "CAT001"
categories = ["LP"]          # format(s), shown above the cover: LP, Cassette, Digital ...

# Cover image, from assets/ (e.g. assets/images/covers/my-cover.jpg)
cover = "images/covers/default.png"
# altcover = "images/covers/back.png"   # optional: shown when hovering the cover in the grid
# imagesartist = "Cover artist"         # optional: "Cover art by ..."

# Short text shown in the grid and under the title
description = "One or two lines about the release."

buylink = "https://yourlabel.bandcamp.com"

# Optional details – leave a list empty or remove it to hide that block
releasedate = ""
tracklist = [
  "1. Track Title (3:21)",
  "2. Track Title (4:05)",
]
credits = [
  "Mastered by: Name",
  "Design: Name",
]
metadata = []

# Optional extra buttons
# [[additionalLinks]]
# name = "Stream"
# url = "https://example.com"
+++

Longer text about the release goes here.
