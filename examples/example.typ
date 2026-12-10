#import "@preview/reshikist:0.6.0": chem-image, smiles-image, rsmi-image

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
#chem-image("pyrrole.rsk", width: 30%,
  style: "{\"name\":\"Custom\",\"bond_length_pt\":20.0,\"font_size_pt\":14.0}")

=== SMILES with preset
#smiles-image("c1ccccc1", width: 25%, style: "nature")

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
