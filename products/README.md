# Products

Product specs, PRDs, and feature context organized by initiative.

Agents read these files before writing copy for a specific product or feature. The more context here, the more accurate the copy.

---

## Structure

```
products/
  README.md                  <- this file
  [product-name]/
    context.md               <- main context file (always read first)
    [supporting-doc].md      <- PRDs, specs, weekly updates, decisions
```

## What goes in context.md

See `example-product/context.md` for the template. At minimum:

- What the product/feature does (plain language)
- Who it's for
- Why it matters (user benefit, not business goal)
- Key features and how they work
- What brand(s) it belongs to
- Current status (launched, in development, etc.)
- Compliance considerations

## Adding a new product

1. Create a directory: `products/[product-name]/`
2. Add a `context.md` with at minimum the fields above
3. Add supporting docs (PRDs, specs) as separate files
4. Reference this product directory in briefs and campaign tracker
