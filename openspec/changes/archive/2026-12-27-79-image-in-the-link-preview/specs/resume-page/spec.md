## MODIFIED Requirements

### Requirement: The page has a description and a link preview

The file `zensical.toml` SHALL hold the description, the address and the preview image of the site, and the page SHALL show them in its tags for search engines and link previews.

#### Scenario: The tags of the page

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** `<dir>/index.html` holds the tags `description`, `og:title`, `og:description` and `og:url`, and `og:url` is `https://dan-petty.github.io/resume/`

#### Scenario: A link preview shows an image

- **WHEN** `devops docs site build --renderer vue` builds the site
- **THEN** `index.html` holds `og:image` with `https://danielpetty.com/og-image.png` and `twitter:card` with `summary_large_image`
