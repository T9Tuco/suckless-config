#!/usr/bin/env python3
"""Pack void-theme/ into a .vsix: build.py <output.vsix>"""
import pathlib, sys, zipfile

root = pathlib.Path(__file__).parent / "void-theme"
manifest = """<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
  <Metadata>
    <Identity Language="en-US" Id="void-theme" Version="1.0.0" Publisher="t9tuco"/>
    <DisplayName>Void</DisplayName>
    <Description>Black with white accents</Description>
  </Metadata>
  <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
  <Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/></Assets>
</PackageManifest>
"""
types = """<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="json" ContentType="application/json"/>
  <Default Extension="vsixmanifest" ContentType="text/xml"/>
</Types>
"""
with zipfile.ZipFile(sys.argv[1], "w") as z:
    z.writestr("extension.vsixmanifest", manifest)
    z.writestr("[Content_Types].xml", types)
    for f in sorted(root.rglob("*.json")):
        z.write(f, f"extension/{f.relative_to(root)}")
