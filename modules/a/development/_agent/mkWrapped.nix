{
  lib,
  llm-agents,
  writeShellApplication,
}:
{
  defaultProfile,
  package,
  runCommand,
  profiles ? [ ],
}:
writeShellApplication {
  name = runCommand;
  runtimeInputs = [ llm-agents.nono ];
  text = ''
    profile=${lib.escapeShellArg defaultProfile}
    ${lib.optionalString (profiles != [ ]) ''
      case "''${1:-}" in
        ${lib.concatMapStringsSep "|" lib.escapeShellArg profiles})
          profile="$1"
          shift
          ;;
      esac
    ''}
    exec nono run --profile "$profile" -- ${lib.getExe package} "$@"
  '';
}
