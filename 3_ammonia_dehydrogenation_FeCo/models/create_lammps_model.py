"""Export a trusted multitask model using the accompanying charge CV."""
import argparse
from pathlib import Path
import torch
from e3nn.util import jit
from mace.calculators import LAMMPS_MACE_CHARGE


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", type=Path)
    parser.add_argument("--output", type=Path,
                        default=Path(__file__).resolve().parent / "model-lammps_charge.pt")
    args = parser.parse_args()
    # Full Python models require pickle loading; use only trusted inputs.
    model = torch.load(args.model, map_location="cpu", weights_only=False)
    if model._get_name() not in {"EnergyChargesMACE", "AtomicsChargesMACE"}:
        raise ValueError("Expected a multitask charge model")
    compiled = jit.compile(LAMMPS_MACE_CHARGE(model.double().to("cpu")))
    compiled.save(str(args.output))
    print(f"Saved {args.output}")


if __name__ == "__main__":
    main()
