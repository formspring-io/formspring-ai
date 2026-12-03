---
name: formspring-templates
description: Formspring template discovery and create-from-template flow via list-templates-tool and the create-*-tool tools. Use when the user wants a starter template, gallery pick, NPS/contact template, or funnel template key.
---

# Formspring templates

## When to use

User says: "from a template", "starter", "NPS survey", "contact form template", "funnel gallery", "use the B2B demo funnel".

## Flow

```
list-templates-tool(product=form|survey|funnel)
  → optional category or search
  → user/agent picks key
create-*-tool(template=key, name=...)
  → publish-*-tool when ready
```

## Examples

**Form:** `list-templates-tool` → `product: form`, `search: contact` → `create-form-tool` with `template: contact`.

**Survey:** `list-templates-tool` → `product: survey`, `search: nps` → `create-survey-tool` with `template: nps`.

**Funnel:** `list-templates-tool` → `product: funnel` → `create-funnel-tool` with `template: b2b-saas-demo` (hydrates screens/blocks).

## Errors

- Unknown `template` key → re-run `list-templates-tool` for that product; do not invent keys.
- Plan errors on survey/funnel → team needs Pro+ for those products.
