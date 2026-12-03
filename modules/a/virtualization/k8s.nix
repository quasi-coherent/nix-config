{ a, ... }:
{
  a.virtualization.k8s.homeManager =
    { lib, pkgs, ... }:
    {
      home.packages = with pkgs; [
        ctlptl
        kubectl
        kubectl-neat
        kubectl-validate
        kubectx
        # https://github.com/NixOS/nixpkgs/pull/555289#issuecomment-7220747522
        (lib.lowPrio minikube)
        stern
        tilt
      ];

      programs = {
        k9s.enable = true;

        zsh = {
          shellAliases = rec {
            kcfg = "${kctl} config";
            kctl = "kubectl";
            kctx = "kubectx";
            kd = "k describe";
            kdel = "k delete";
            ked = "k edit";
            kg = "k get";
            kge = "k get events --sort-by'.lastTimestamp'";
            kgew = "k get events --watch'";
            kl = "k logs";
            kl1h = "k logs --since 1h";
            kl1m = "k logs --since 1m";
            kl1s = "k logs --since 1s";
            klf = "k logs -f";
            klf1h = "k logs --since 1h -f";
            klf1m = "k logs --since 1m -f";
            klf1s = "k logs --since 1s -f";
            kns = "${kctl} get namespaces";
          };

          siteFunctions = {
            k = ''
              if [ -n "$KUBE_NAMESPACE" ]; then
                  kubectl -n "$KUBE_NAMESPACE" "$@"
              else
                  kubectl "$@"
              fi
            '';
          };
        };
      };
    };

  our.nix-config.includes = [ a.virtualization.k8s ];
}
