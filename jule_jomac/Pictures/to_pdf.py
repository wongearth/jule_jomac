import argparse
from pathlib import Path
import subprocess


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "input_dir", type=Path, help="Directory containing PNG files to convert to PDF"
    )
    parser.add_argument(
        "--dpi", type=int, default=600, help="DPI for the output PDF (default: 600)"
    )
    args = parser.parse_args()

    img_height = 5
    height_px = round(img_height / 2.54 * args.dpi)

    for p in Path(args.input_dir).iterdir():
        output = f"{args.input_dir}/{p.stem}.pdf"

        if p.is_file() and p.suffix.lower() in [".png"] and not Path(output).exists():
            cmd = [
                "magick",
                str(p),
                "-resize",
                f"x{height_px}",
                "-units",
                "PixelsPerInch",
                "-density",
                str(args.dpi),
                output,
            ]

            print(f"Processing {p} -> {output}")
            subprocess.run(cmd, check=True)


if __name__ == "__main__":
    main()
