elf-d
------------

Reads 32-bit and 64-bit elf binary files.

Features
------------

- Read general elf file properties like file class, abi version, machine isa, ...
- Parse elf sections.
- Read elf symbol tables and string tables.
- Read DWARF line program tables and produce address info (.debug_line section).

Demo applications
------------

### Example

Run `dub run elf-d:example` in the parent directory. (Note: running the example produces a lot of 
output to stdout)

### Segments

Run `dub run --single demo/elf/segments.d -- /bin/ls` as an example:

```
File: /bin/ls
Number of segments: 13
  Type            Offset     VirtAddr           PhysAddr
                  FileSz     MemSz      Flags      Align
  ------------------------------------------------------------------------------
[ 0] phdr            0x00000040 0x0000000000000040 0x0000000000000040
                     0x000002d8 0x000002d8 R          0x8
[ 1] interp          0x00017000 0x0000000000017000 0x0000000000017000
                     0x0000001c 0x0000001c R          0x1
[ 2] load            0x00000000 0x0000000000000000 0x0000000000000000
                     0x00016b31 0x00016b31 R E        0x1000
[ 3] load            0x00017000 0x0000000000017000 0x0000000000017000
                     0x000093d4 0x000093d4 R          0x1000
[ 4] load            0x00020f70 0x0000000000021f70 0x0000000000021f70
                     0x000012f0 0x000025e0 RW         0x1000
[ 5] dynamic         0x000219e8 0x00000000000229e8 0x00000000000229e8
                     0x00000240 0x00000240 RW         0x8
[ 6] note            0x00000318 0x0000000000000318 0x0000000000000318
                     0x00000024 0x00000024 R          0x4
[ 7] note            0x000202d8 0x00000000000202d8 0x00000000000202d8
                     0x00000050 0x00000050 R          0x8
[ 8] note            0x00020328 0x0000000000020328 0x0000000000020328
                     0x000000ac 0x000000ac R          0x4
[ 9] cast(SegmentType)1685382483 0x000202d8 0x00000000000202d8 0x00000000000202d8
                     0x00000050 0x00000050 R          0x8
[10] cast(SegmentType)1685382480 0x0001e2d8 0x000000000001e2d8 0x000000000001e2d8
                     0x000005f4 0x000005f4 R          0x4
[11] cast(SegmentType)1685382481 0x00000000 0x0000000000000000 0x0000000000000000
                     0x00000000 0x00000000 RW         0x10
[12] cast(SegmentType)1685382482 0x00020f70 0x0000000000021f70 0x0000000000021f70
                     0x00001090 0x00001090 R          0x1
```

Or you can build it and run the generated executable:

```bash
dub build --single demo/elf/segments.d
./bin/elf-segments /bin/ls
```


TODOs
------------

- Fix endianness issue (currently only native endianness is supported).
- Add interpretation for more sections.

License
------------

Licensed under Boost. Check accompanying file LICENSE_1_0.txt or copy at
http://www.boost.org/LICENSE_1_0.txt

