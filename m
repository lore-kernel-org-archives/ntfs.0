Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010075;
	b=HKLoU/CAiYbRE4mvGz1ck1KTr99ZqJHMUyYsnovvzTNnSUCWzygu89dsIcjhgk1VMvep
	 OQnkcjyZj7N/PyDu+H2+jWRcZMNN+/vC3q6TBQt4i30BgfTg02DKl/r3C1VPVSH+6xH+D
	 pMw8NytIx8Boo0p5zh6VUUNYkESdCJCkPO8Hfxblcn9g2tRZO65TTS3YmOEtKrkxxmR5Z
	 jEWT49oIqshv/6eY6lBdFDas07buMqGA0TvUgiqaWyfERNC8qNQEsV5IZPVXm8cHEgqGA
	 w0fU18egw6ubzKW8Xr3qCPI9Za2uQe1AkatBIQjR36bDIxd5HTi1+gIjuuCnxzK20Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010075;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LNUcj7RflOonQCFktt7l4XDUMPpsy5ER4PP3w+8iQJA=;
	b=teXZAamF+7wv53KXqnAitWwpCBOPDgX/WNlIh/OQxoM/dwoGaqWjIwPouVFhP/lr3qfl
	 65GcYFZPaNFE875qO1lktSyIaFkLpkeeJpX6NIZw6dKsOO4dkTehIzcPxEaypsZcYPdJJ
	 e0A9Ukt5A2lzjdePrkKOWyF7L7gjtEaFdqqZlLYhGlfgMMmbYQxDdtQOsHaOw69dXetMa
	 +zTHPiYIF1TL7srDCQGwP8FEP8s8nvqfvR0EwQRkrUuPoiWOXMfTCBtgZA6/Qr9hNyMPP
	 LzXoksu+UBqN4eJooexi4M8xHBCk02uXwUFPlRD7GGMfOd+Z544vMD0d8gIwoRpiQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WjAheNbN;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973E5606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WjAheNbN
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9aoxpEdfxraTI6PQDAEC8TZaTVstQIwBCnRppv8UhPw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010072; v=1; x=1798614872;
 b=WjAheNbNzkflBgZZnB2cBfE6EH2yi73w0QbZVBVxo94vArzYsxpEU42ens+0VH8nzRnBIsJm
 UaHLb518LJIJBweN4o4yM8IdOOAjXLiUK2jhgsF7tZX9zBMj1UsJpMLFHe1QM9JI06unxdJToe1
 1IngyvEjq5PUT5xJLozh4dHM=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 856b7d765118440c;
	Wed, 23 Dec 2026 07:14:32 +0000
X-Mizu-Trace-ID: 856b7d765118440c
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 00/10] ntfs: add large folio support for ordinary files
Date: Wed, 23 Dec 2026 15:14:14 +0800
Message-ID: <20261223071424.2567274-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Baolin Liu <liubaolin@kylinos.cn>

This series enables large page-cache folios for ordinary, unnamed NTFS
regular-file data streams through iomap. It applies to ntfs-next at
5d353714fb45 with no other prerequisite patches, and without conflicts to
the current tip, d2faffaa16da.

Large folios require CONFIG_TRANSPARENT_HUGEPAGE; order-0 fallback remains
available. The policy excludes metadata, the files below $Extend,
SYSTEM-marked files, directories, named/internal streams, MST-protected
data, encrypted files and files already using native or WOF compression
when initialized. It covers buffered I/O and mmap, including new files,
O_TMPFILE files and resident files that grow nonresident.

Empty files can change native compression while retaining their original
folio policy. Compressed reads and writes are prepared for this case,
including folios spanning compression units. Retained VMAs can still read;
writes through retained shared writable VMAs fault with SIGBUS. New mmap
requests for compressed files remain unsupported.

Patches 1-5 fix issues found while validating the series, without large
folios: stale data from compression units read through the block device
page cache, a lockdep cycle on resident direct reads, an oversized
runlist backup, the bitmap search origin after an abandoned allocation
hint, and space for MFT growth. Patch 5 keeps 2% of the volume, capped at
4096 clusters, for MFT extent-record and attribute-list growth, and a
resident attribute that outgrows its MFT record while no cluster is left
fails with ENOSPC instead of moving to a new extent record. New-file MFT
growth cannot consume this reserve. The reserve reduces f_bavail and
data capacity, including for root; it does not guarantee space for every
metadata update. Patches 6-8 handle compression changes, folio I/O and
compressed writes. Patch 9 makes fallocate safe with a folio that cannot
be split, and patch 10 limits the zeroing after a buffered write to the
sectors of the write, enables large folios and documents the scope.

Changes since v3, from the sashiko review of v3 [3]:

  - Patch 5: the third finding is correct and is fixed here.
    ntfs_resident_attr_resize() took the -ENOSPC of a failed cluster
    allocation for the one of an MFT record without room for the mapping
    pairs. It moved the still resident attribute to a new extent record
    and let the MFT grow out of the reserve. With f_bavail at zero, 1000
    resident files of 100 bytes could be overwritten with 900 bytes each
    and took about 1 MiB of the reserve, half of it on a volume with
    512-byte clusters. The resize now fails with -ENOSPC when no cluster
    can be allocated. This also removes the case in which the base kernel
    lets such a file grow into an MFT record that is still free.
  - Patch 9: both findings are correct and are fixed here.
    ntfs_punch_hole() only changes the extents below the end of the hole,
    so it now writes back and invalidates up to that offset instead of to
    the end of the file; a folio beyond the hole that a GUP pin holder
    dirties again no longer fails the operation with -EBUSY. A resident
    attribute has no extents to change and is zeroed through the page
    cache and the MFT record, while writeback never cleans its folio. A
    store through a shared mapping therefore made every later punch hole
    on the file fail with -EBUSY; resident attributes keep
    truncate_pagecache().
  - Patch 10: the finding is correct and is fixed here. A buffered write
    zeroed from the initialized size to the end of the folio what it may
    have read from the device. Only the sectors of the write are read that
    way, so the zeroing now ends with them. A 100 byte write into a 2 MiB
    folio that holds the initialized size took 20 to 25 us on v3 and
    takes 1.6 us now.
  - The two High findings on patch 5 are the ones the v3 cover letter
    already answers. ntfs_attr_map_cluster() passes is_dealloc = true for
    a hole filled by O_DIRECT, fallocate or a write fault, and
    ntfs_write_cb() does so for a compressed write. They are fixed by
    patch 4 of [1] and patch 4 of [2]; this series keeps the is_dealloc
    value of ntfs-next until those land.
  - Patches 1-4 and 6-8 are unchanged.

  The changes since v2 and v1 are listed in the v3 [4] and v2 [5] cover
  letters.

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  Patches 1-4 and 6-8 are identical to v3 and v2, so the testing described
  in the v3 [4] and v2 [5] cover letters applies to them. The six complete
  auto runs were not repeated for v4.

  For v4:

  - W=1 builds of fs/ntfs at every patch boundary (x86-64), and an ARM64
    W=1 build of fs/ntfs with 64 KiB base pages at the last patch: no
    diagnostic. checkpatch --strict reports no error and no warning for
    the ten patches.
  - The reproducers of the three findings ran on debug kernels of the
    plain base, of v3 and of v4, and the suites and tests below on the v4
    kernel, in kvm-xfstests (x86-64 KVM, transparent huge pages and
    lockdep enabled).
    - The three fixed findings were reproduced on v3 and are gone on v4:
      a punch hole on a resident file after a store through a shared
      mapping failed with -EBUSY on v3 and succeeds; the 1000 resident
      files above do not grow and leave the reserve unchanged; the
      writes into the 2 MiB folio leave the data around the initialized
      size as expected, in the page cache and on the device.
    - The concurrency, MFT-reserve and allocation-fault suites pass on the
      v4 kernel. The functional suite and the private tests give the same
      results as with v3: the bugs of ntfs-next that [1] and [2] fix.
      The ordinary part of the functional suite, which the v3 runs could
      not reach because the suite stops before it, gives the same results
      on v3 and v4 at 512-byte, 4 KiB and 64 KiB clusters once the short
      copy case is set aside.
    - 41 auto-group tests that truncate, extend, fallocate or mmap files, at
      4 KiB clusters: the same statuses as with v3, 33 pass and 8 are
      skipped, and no test produced a kernel report.
    - generic/001, /075, /210 and /418 pass on the v4 kernel with
      512-byte and 64 KiB clusters.

Performance was not measured again for this revision. The figures in the
v2 cover letter [5] were taken with the v2 code on the v2 base.

v3: https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
v2: https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
[2] https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/
[3] https://lore.kernel.org/all/sashiko-outbox-281498@kernel.org/
[4] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
[5] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

Baolin Liu (10):
  ntfs: read compression units without the block device page cache
  ntfs: snapshot resident data for direct reads
  ntfs: allow vmalloc for large runlist backups
  ntfs: reset the bitmap search origin when abandoning an allocation
    hint
  ntfs: keep space for MFT growth during delayed allocation
  ntfs: serialize compression changes with file access
  ntfs: complete compressed reads at folio granularity
  ntfs: preserve large folios during compressed writes
  ntfs: invalidate the page cache before fallocate changes the extents
  ntfs: enable large folios for ordinary files

 Documentation/filesystems/ntfs.rst |  39 ++++
 fs/ntfs/attrib.c                   |  44 +++-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/compress.c                 | 340 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     |  84 +++++--
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    |  77 ++++---
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 14 files changed, 449 insertions(+), 251 deletions(-)


base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.53.0

