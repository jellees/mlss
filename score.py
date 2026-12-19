#!/usr/bin/env python3
import sys, re, os, glob, shutil, subprocess, tempfile


def nonmatching_sizes():
    # NONMATCHING functions live in src/*.c but are built from an included asm/nonmatching/*.s,
    # so they count as asm rather than src. The compiler output is scanned instead of the .c
    # files so that only includes in the active #ifdef branch count. Each include's size is
    # taken by assembling it on its own.
    paths = set()
    for path in glob.glob("build/src/**/*.s", recursive=True):
        with open(path, "r") as f:
            paths.update(re.findall(r'asm/nonmatching/\w+\.s', f.read()))

    # Like the Makefile: use $DEVKITARM/bin when set, otherwise the binutils on PATH (as in CI).
    def tool(name):
        if os.environ.get("DEVKITARM"):
            return os.path.join(os.environ["DEVKITARM"], "bin", name)
        return name

    tmp_dir = tempfile.mkdtemp()
    sizes = {}
    try:
        source = os.path.join(tmp_dir, "nonmatching.s")
        obj = os.path.join(tmp_dir, "nonmatching.o")
        for path in sorted(paths):
            with open(source, "w") as f:
                f.write('.syntax unified\n.thumb\n.include "{}"\n'.format(path))
            subprocess.run([tool("arm-none-eabi-as"), "-mcpu=arm7tdmi", "-I", "include",
                            "-o", obj, source], check=True)
            output = subprocess.run([tool("arm-none-eabi-size"), "-A", obj],
                                    capture_output=True, text=True, check=True).stdout
            sizes[path] = int(re.search(r'^\.text\s+(\d+)', output, re.MULTILINE).group(1))
    finally:
        shutil.rmtree(tmp_dir)
    return sizes


def section_kind(section):
    # Code: functions, including weak inline functions g++ puts in .gnu.linkonce.t.*.
    if section == 'text' or section.startswith('gnu.linkonce.t.'):
        return 'code'
    # Data: everything else stored in the ROM (vtables are in .gnu.linkonce.d.*).
    if section in ('data', 'rodata') or section.startswith('gnu.linkonce.d.'):
        return 'data'
    return None


def print_line(name, src, asm):
    total = src + asm
    print("{}: src {:.2f}% (0x{:x} bytes), asm {:.2f}% (0x{:x} bytes)".format(
        name, 100 * src / total, src, 100 * asm / total, asm))


if __name__ == "__main__":
    sizes = {kind: {'src': 0, 'asm': 0} for kind in ('code', 'data')}

    with open("mlss.map", "r") as f:
        content = f.read()
        # Long section names (g++'s .gnu.linkonce.* for vtables and weak inline functions) wrap the
        # address and size onto the next line.
        matches = re.findall(r'^ \.([\w.]+)\s+0x[0-9a-f]+\s+(0x[0-9a-f]+) ((\w+)\/.+\.o)', content, re.MULTILINE)
        for section, size, path, origin in matches:
            # The embedded Mario Bros. ROM is a separate game, not part of the decompilation.
            if path == 'asm/mariobros.o':
                continue
            kind = section_kind(section)
            if kind is not None and origin in ('src', 'asm'):
                sizes[kind][origin] += int(size, 0)

    nonmatching = nonmatching_sizes()
    nonmatching_total = sum(nonmatching.values())
    sizes['code']['src'] -= nonmatching_total
    sizes['code']['asm'] += nonmatching_total

    code = sizes['code']
    data = sizes['data']

    if len(sys.argv) == 1:
        print_line("code", code['src'], code['asm'])
        print_line("data", data['src'], data['asm'])
        print("(code includes {} nonmatching functions, 0x{:x} bytes, counted as asm)".format(
            len(nonmatching), nonmatching_total))
    elif len(sys.argv) == 2 and sys.argv[1] == "-p":
        # The progress badge shows code only.
        print("{:.2f}".format(100 * code['src'] / (code['src'] + code['asm'])))
