import torch
@torch.jit.script
def function(c: torch.Tensor) -> torch.Tensor:
    return torch.sum(0.5*(1-torch.tanh((c[-3:]-0)/0.3)))
expr="torch.sum(0.5*(1-torch.tanh((c[-3:]-0)/0.3)))"

