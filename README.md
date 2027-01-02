# Project-Alpha

An operating system built from scratch by six B.Tech CSE students, to learn how operating systems really work. The kernel is written in C for 32-bit RISC-V and runs in the QEMU emulator.

## Progress

- **Stage 0, Workflow: complete.** The repository, branch rules, pull request template, contributing guide and `.gitignore` are in place, and everyone on the team has had a pull request reviewed and merged.
- **Stage 1, Boot: complete.** The kernel boots in QEMU and prints 'Project-Alpha booting...' Run it with './run.sh'.

## Run it

You need Ubuntu (on Windows 11, use Ubuntu under WSL2) with these tools:

'''
sudo apt update
sudo apt install -y clang llvm lld qemu-system-riscv curl
'''

On older Ubuntu releases, the QEMU package is called 'qemu-system-misc' instead of 'qemu-system-riscv'. Either way, the command you get is 'qemu-system-riscv32'.

Then download the OpenSBI firmware file, which QEMU loads before the kernel:

'''
mkdir -p ~/alpha-tools
cd ~/alpha-tools
curl -LO https://github.com/qemu/qemu/raw/v8.0.4/pc-bios/opensbi-riscv32-generic-fw_dynamic.bin
'''

From the top folder of this repository, build and boot the kernel:

'''
./run.sh
'''

You will see the OpenSBI banner, then 'Project-Alpha booting...'. To quit QEMU, press 'Ctrl+A', then 'X'.

## Notes

Short write-ups from Stage 1, each in its author's own words:

- [Boot flow and firmware](docs/stage1/boot-flow.md)
- [Memory map and the linker script](docs/stage1/memory-map-and-linker-script.md)
- [The stack](docs/stage1/the-stack.md)
- [QEMU and RISC-V](docs/stage1/qemu-and-riscv.md)

## How we work

All changes go through branches and pull requests, and every pull request is
reviewed by a teammate before it is merged. The rules are in
[CONTRIBUTING.md](CONTRIBUTING.md).

## Team

Each person has a short profile in `docs/team/`.

| Name | Profile | Stage 0 contribution |
|---|---|---|
| Akshath | [docs/team/akshath.md](docs/team/akshath.md) | Created the repository and branch rules |
| Akash | [docs/team/akash.md](docs/team/akash.md) | Profile and pull request reviews |
| Sampath | [docs/team/sampath.md](docs/team/sampath.md) | `.gitignore` |
| Aravind | [docs/team/aravind.md](docs/team/aravind.md) | `CONTRIBUTING.md` |
| Kedhar | [docs/team/kedhar.md](docs/team/kedhar.md) | README team section |
| Abhinav | [docs/team/abhinav.md](docs/team/abhinav.md) | Pull request template |