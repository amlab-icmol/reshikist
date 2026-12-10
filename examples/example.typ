#import "@preview/reshikist:0.6.0": chem-image, smiles-image, rsmi-image

// Compound dictionary for label replacement in drawings.
// Keys wrapped in ##...## in the source file are replaced during rendering.
#let cmpd = (
  substrate: (main: "1", R: "a"),
  product: (main: "2", R: "a"),
  reagent: "3",
)

= ReShiki Typst Plugin Test

== Drawing styles

=== Preset: ACS / JACS (default)
#chem-image("pyrrole.rsk", width: 30%, style: "jacs")

=== Preset: Nature
#chem-image("pyrrole.rsk", width: 30%, style: "nature")

=== Preset: RSC
#chem-image("pyrrole.rsk", width: 30%, style: "rsc")

=== Preset: Angewandte
#chem-image("pyrrole.rsk", width: 30%, style: "angewandte")

=== Preset: SYNLETT / SYNTHESIS
#chem-image("pyrrole.rsk", width: 30%, style: "synthesis")

=== Preset: ACS Document 1996
#chem-image("pyrrole.rsk", width: 30%, style: "acs1996")

=== Preset: Presentation
#chem-image("pyrrole.rsk", width: 30%, style: "presentation")

=== Inline JSON style
// Partial JSON overrides. Fields that affect world/pt bonds need both values;
// font and line fields can be changed independently.
#chem-image("pyrrole.rsk", width: 30%,
  style: "{\"name\":\"Custom\",\"font_size_pt\":14.0,\"line_width_pt\":0.8,\"bold_width_pt\":2.0}")

=== JSON style file (.reshiki-style)
#chem-image("pyrrole.rsk", width: 30%, style: read("custom-bold.reshiki-style"))

=== CDS style file (ChemDraw stationery)
#chem-image("pyrrole.rsk", width: 30%, style: read("custom-bold.cds", encoding: none))

=== SMILES with preset
#smiles-image("c1ccccc1", width: 25%, style: "nature")

== Compound dictionary (label replacement)

Drawings with `##placeholder##` text are replaced at render time.
Even without placeholders the dictionary is valid and compiles fine.

=== Label replacement with compound dictionary
#chem-image("pyrrole.rsk", width: 30%, cmpd-dict: cmpd)

=== Label replacement with custom style file
#chem-image("pyrrole.rsk", width: 30%,
  style: read("custom-bold.reshiki-style"), cmpd-dict: cmpd)

== File paths, backgrounds, and formats

== Pyrrole — file path as string (auto-detected RSK)
#chem-image("pyrrole.rsk", width: 30%)

== Polycyclic structure RSK — explicit format with bytes
#chem-image(read("molecule.rsk", encoding: none), format: "rsk", width: 40%)

== Transparent background
#chem-image("pyrrole.rsk", width: 30%, background: "transparent")

== Blue background
#chem-image("pyrrole.rsk", width: 30%, background: rgb(240, 248, 255))

== ChemDraw (CDXML)
#chem-image("indole.cdxml", width: 30%)

== Pyrrole with outlined text
#chem-image("pyrrole.rsk", width: 30%, outline-text: true)

== MOL file (benzene)
#chem-image("benzene.mol", width: 25%)

== SMILES input: benzene
#smiles-image("c1ccccc1", width: 25%)

== SMILES input: branched alkane
#smiles-image("CC(C)C(C)(C)C", width: 25%)

== SMILES input: strychnine
#smiles-image("C1CN2CC3=CCO[C@H]4CC(=O)N5[C@H]6[C@H]4[C@H]3C[C@H]2[C@@]61C7=CC=CC=C75", width: 30%)

== RSMI input: reaction SMILES
#rsmi-image("CCO.O=C=O>>CCOC(=O)O", width: 40%)

== Configuration example — set defaults once with .with()
#let my-chem = chem-image.with(outline-text: true)
#my-chem("pyrrole.rsk", width: 30%)
