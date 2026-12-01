lib: let
  inherit (builtins) mapAttrs concatMap isPath filter readFileType;
  inherit (lib) mapAttrsToList filterAttrs genAttrs hasSuffix;
  inherit (lib.path) append;

  fileType = {
    directory = "directory";
    file = "regular";
  };
  expandIfFolder = elem:
    if !isPath elem || readFileType elem != "directory"
    then [elem]
    else lib.filesystem.listFilesRecursive elem;

  readDirFilesWithType = mapper: type: dir:
    mapper
    (name: _: append dir name)
    (filterAttrs (_: v: v == type) (builtins.readDir dir));
in {
  dirFiles = readDirFilesWithType mapAttrsToList fileType.file;
  dirDirs = readDirFilesWithType mapAttrs fileType.directory;
  enableList = list: genAttrs list (_: true);
  recursivelyImport = list:
    filter
    # Filter out any path that doesn't look like `*.nix`. Don't forget to use
    # toString to prevent copying paths to the store unnecessarily
    (elem: !isPath elem || hasSuffix ".nix" (toString elem))
    # Expand any folder to all the files within it.
    (concatMap expandIfFolder list);
}
