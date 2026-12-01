lib: let
  inherit (builtins) mapAttrs concatMap isPath readFileType readDir attrNames;
  inherit (lib) mapAttrsToList filterAttrs genAttrs;
  inherit (lib.path) append;

  fileType = {
    directory = "directory";
    file = "regular";
  };
  readDirFilesWithType = mapper: type: dir:
    mapper
    (name: _: append dir name)
    (filterAttrs (_: v: v == type) (builtins.readDir dir));

  # Partially applied for performance, otherwise suffix is validated every time
  hasNixSuffix = lib.hasSuffix ".nix";

  # See https://github.com/NixOS/nixpkgs/pull/481379
  listNixFilesRecursive = folder: let
    contents = readDir folder;
  in
    concatMap (
      name:
        if contents.${name} == fileType.directory
        then listNixFilesRecursive (folder + "/${name}")
        else if hasNixSuffix name
        then [(folder + "/${name}")]
        else []
    ) (attrNames contents);
in {
  dirFiles = readDirFilesWithType mapAttrsToList fileType.file;
  dirDirs = readDirFilesWithType mapAttrs fileType.directory;

  enableList = list: genAttrs list (_: true);

  recursivelyImport = concatMap (
    elem:
      if isPath elem
      then
        if readFileType elem == "directory"
        then listNixFilesRecursive elem
        # use toString to prevent a string copy on the path
        else if hasNixSuffix (toString elem)
        then [elem]
        else []
      else
        # Include inline attrsets
        [elem]
  );
}
