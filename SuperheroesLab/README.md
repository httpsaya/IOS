# HEROFLIX — Superheroes Lab

A Netflix-inspired **UIKit + Storyboard** superhero browser. Black/red theme, subtle press animation, detailed hero profiles.

## Run

1. Open `SuperheroesLab.xcodeproj` in Xcode.
2. Select the **SuperheroesLab** target and an iPhone simulator.
3. Run with **Cmd + R**. Requires internet to load the API.
4. If simulator has a cached older installation, delete the old app and choose **Product → Clean Build Folder**.

**Bundle Identifier:** `com.saya.SuperheroesLab` (change if necessary).  
**Info.plist:** explicit file at `SuperheroesLab/Info.plist`; `GENERATE_INFOPLIST_FILE = NO`. Includes `CFBundleExecutable = $(EXECUTABLE_NAME)` so the simulator can install it.

## Assignment requirements

- **Storyboard only** for screen layouts; storyboard owns navigation controller, table, custom cell, profile photo, stats and detail fields.
- `URLSession.shared.dataTask` loads **all heroes once** from `https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json`.
- `Codable` (`Decodable`) parses JSON. Hero is passed directly to detail screen; not fetched again.
- List cells show only hero name and gender SF Symbol (male/female/unknown), with scale/highlight on press.
- `UIActivityIndicatorView` loading state, retry alert on network error.
- Image downloaded with `URLSession` and shown using `UIImage(data:)`; cached to reduce repeated downloads.
- UIKit updates on `DispatchQueue.main.async`.
- Missing values (null, empty, `-`, `0 cm`) are shown as **Unknown**.

### Detail properties (at least 3 JSON groups)

`powerstats`: intelligence, strength, speed, durability, power, combat (6).  
`appearance`: gender, race/species, height, eye color, hair color (5).  
`biography`: full name, publisher, alignment, place of birth (4).  
These are presented as six progress bars, subtitle, and eight information rows.

## For submission

Add actual screenshots after running on your Mac in `screenshots/`:
- `list.png`
- `detail_hero1.png`
- `detail_hero2.png`

Then include in README:

```markdown
![Heroes list](screenshots/list.png)
![First hero](screenshots/detail_hero1.png)
![Second hero](screenshots/detail_hero2.png)
```

**Student:** fill in your own name.

## Defense notes

`URLSession` downloads JSON → `JSONDecoder` turns it into `[Hero]` → main queue updates `heroes` and reloads the table → selected `Hero` is passed to the next controller → the detail page reads its properties. Main queue is necessary because UIKit is not thread-safe.

No third-party packages. Tested structural validity of project XML and storyboard; **must still compile in Xcode on macOS**, which is unavailable in this environment.
