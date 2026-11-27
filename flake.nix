# In the dendritic pattern the flake is a minimal entry point.
# Every Nix file under ./modules is a flake-parts module.
{
  nixConfig = {
    extra-substituters = [
      "https://cache.numtide.com"
      "https://cache.manic.systems"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
    ];
  };

  outputs = args: let
    tackInputs = import ./.tack;
    self = args.self // {inputs = tackInputs;};
    inputs = args // tackInputs // {inherit self;};
  in
    inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
