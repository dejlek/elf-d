#!/usr/bin/env dub
/+ dub.sdl:
    name "elf-segments"
    targetPath "../../bin"
    dependency "elf-d" path="../../"
+/
module demo.elf.segments;

import std.stdio;
import elf;

string formatFlags(uint flags) {
    import std.conv : to;
    char[3] res = [' ', ' ', ' '];
    if (flags & 4) res[0] = 'R';
    if (flags & 2) res[1] = 'W';
    if (flags & 1) res[2] = 'E';
    return res.idup;
}

void main(string[] args) {
    if (args.length < 2) {
        writeln("Usage: dub run --single demo/elf/segments.d -- <elf-file>");
        return;
    }

    string filePath = args[1];
    auto elf = ELF.fromFile(filePath);

    writefln("File: %s", filePath);
    writefln("Number of segments: %d", elf.header.numberOfProgramHeaderEntries);
    writeln();

    writefln("  %-15s %-10s %-18s %-18s", "Type", "Offset", "VirtAddr", "PhysAddr");
    writefln("  %-15s %-10s %-10s %-10s %-10s", " ", "FileSz", "MemSz", "Flags", "Align");
    import std.range : repeat, enumerate;
    writeln("  ", '-'.repeat(78));

    foreach (i, segment; enumerate(elf.segments)) {
        writefln("[%2d] %-15s 0x%08x 0x%016x 0x%016x",
            i,
            segment.type,
            segment.offset,
            segment.vaddress,
            segment.paddress
        );
        writefln("     %-15s 0x%08x 0x%08x %-10s 0x%x",
            " ",
            segment.filesz,
            segment.memsz,
            formatFlags(cast(uint) segment.flags),
            segment.align_
        );
        writeln();
    }
}
