# Design: #22

The template writes the short name "Dan Petty" as text and takes the headline from `cv.headline` of `resume.yaml`. With no headline, the heading is the short name only.

## Rejected alternatives

- **Change `cv.name` of `resume.yaml` to "Dan Petty".** Rejected: the PDF takes its name from this key, and the request is for the page only.
- **A new key for the short name in `resume.yaml`.** Rejected: RenderCV 2.8 refuses a key of `cv` that its model does not hold. A trial with the key `short_name` gave "This field is unknown for this object."
