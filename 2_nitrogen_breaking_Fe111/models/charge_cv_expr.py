import torch
@torch.jit.script
def function(c: torch.Tensor) -> torch.Tensor:
    return c[-2:].sum()-10
expr="c[-2:].sum()-10"

