{ pkgs, ... }:

let
  # Writer stores automatic hyphenation in paragraph styles, not app preferences.
  writerTemplate = pkgs.writeText "writer-default.fodt" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <office:document xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0"
        xmlns:style="urn:oasis:names:tc:opendocument:xmlns:style:1.0"
        xmlns:fo="urn:oasis:names:tc:opendocument:xmlns:xsl-fo-compatible:1.0"
        office:mimetype="application/vnd.oasis.opendocument.text" office:version="1.3">
      <office:styles>
        <style:default-style style:family="paragraph">
          <style:text-properties fo:hyphenate="true"/>
        </style:default-style>
      </office:styles>
      <office:body><office:text/></office:body>
    </office:document>
  '';

  defaults = pkgs.writeText "libreoffice-defaults.xcu" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <oor:items xmlns:oor="http://openoffice.org/2001/registry">
      <item oor:path="/org.openoffice.Setup/L10N">
        <prop oor:name="ooSetupSystemLocale" oor:op="fuse"><value>de-DE</value></prop>
      </item>
      <item oor:path="/org.openoffice.Office.Linguistic/General">
        <prop oor:name="DefaultLocale" oor:op="fuse"><value>de-DE</value></prop>
      </item>
      <item oor:path="/org.openoffice.Office.Writer/Layout/Other">
        <!-- LibreOffice's FieldUnit::CM is 2. -->
        <prop oor:name="MeasureUnit" oor:op="fuse"><value>2</value></prop>
      </item>
      <item oor:path="/org.openoffice.Setup/Office/Factories/org.openoffice.Setup:Factory['com.sun.star.text.TextDocument']">
        <prop oor:name="ooSetupFactoryTemplateFile" oor:op="fuse"><value>file://${writerTemplate}</value></prop>
      </item>
    </oor:items>
  '';

  libreoffice =
    (pkgs.libreoffice.override {
      extraMakeWrapperArgs = [
        "--set"
        "CONFIGURATION_LAYERS"
        ''"$configurationLayers"''
      ];
    }).overrideAttrs
      (previous: {
        # Preserve upstream layers and insert our defaults before the writable profile.
        buildCommand = ''
          layers=$(grep -E '^CONFIGURATION_LAYERS=.+ user:![^[:space:]]+$' \
            ${pkgs.libreoffice.unwrapped}/lib/libreoffice/program/fundamentalrc) || {
            echo 'LibreOffice: expected a final writable configuration layer in fundamentalrc' >&2
            exit 1
          }
          layers="''${layers#CONFIGURATION_LAYERS=}"
          configurationLayers="''${layers/ user:!/ user:*file://${defaults} user:!}"
        ''
        + previous.buildCommand;
      });
in
{
  home.packages = [
    libreoffice
    pkgs.hunspellDicts.de_DE
    pkgs.hyphenDicts.de_DE
  ];
}
