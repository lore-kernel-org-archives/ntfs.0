Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847628;
	b=5qeivlBji9qHsZpSK3EBneYHmJgYtul8T7gl5KO6AgVjug5jHCMFBCCPflT/1ckJRVTM
	 6X5o8KsiftohWeKY3E69IAq8HLeeNmCj3ZjeRpdn9u1+js8eyfFtLonK9GzF2YdJyl8VZ
	 sLjHPBKmlts/ToJJHV4rcPHMdOhtD6eVb0oiXKM9T58MfZztIlbFjbVpWVcXwHPaxJbT2
	 XwohxjOAOk0ZSVAASQarpo8kOr0XqInJ7rtuchYIyZVJr+vePfeGaKjg7LIk0GI0lX+0V
	 /n8vFf7ZXiJK2VrK6YGu7rOB+ZUKfEtjfPU8ygaYG64iuxfvS96gzd8Mm5US/W1jWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847628;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JeIb/O6K5+bA4dBvjRueqNLHD+O8qj35WUjecuw50EM=;
	b=SK97kpkoaVSiObPG9OE77fPzLmLG7Bo/CzNKy45TBC5cPrZBpnpXjt+DdRFjRRZ7sJQm
	 n+3BYgHVLIUbBC2vBajSeZoj/ip2bBxZkS1/zlnAlWSZHmKDPX5BwJTCHlPKyWLl2O3tn
	 H/qXbKsiJ/5bsifr0yXFLCr8TDmG2sSqCtOixlwqs8+pA/G/HCZOjZWUw9r/GDwv9oOHX
	 rxLd6rv0VuvDwb55ah/bptLYJV+GjErLbla8oau+SKHOvIorY/DrC9YdFT4g7XJVXOjVx
	 ocXuLQ/08b7ZwWOkh2VOvcXNeNXbHEcp/iddP2C9fBmCE1m+EdeI6NFu2ZKMklydMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AiFQ6OKj;
	arc=none smtp.remote-ip=91.218.175.123
Received: from mta0.migadu.com (out-123.mta0.migadu.com [91.218.175.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BDA606A680
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BDA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AiFQ6OKj
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=4kKVuC6zyHTCZuyxsnxBXUA5JqHvbkwczCeoHSv3rRM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847625; v=1; x=1798452425;
 b=AiFQ6OKjmnMaI6DVHAyNS0jwJ5iFTXhD1WG3doO4AMcYVjvKml3hYaAdPN0uHXd+RsZd8Dtn
 Qg3IsBVU/I1W9Y72G++mHi37620E+ang1TcungngXecqzzSPAf3Z37GCJuwJ74IETKshsK245/I
 u7zaz2Qt0CMeAz7Anfr5Q/Q8=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b0088236a83e2cda;
	Mon, 21 Dec 2026 10:07:05 +0000
X-Mizu-Trace-ID: b0088236a83e2cda
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 00/10] ntfs: add large folio support for ordinary files
Date: Mon, 21 Dec 2026 18:06:44 +0800
Message-ID: <20261221100654.1774911-1-baolin.liu@linux.dev>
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
5d353714fb45 with no other prerequisite patches.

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
4096 clusters, for MFT extent-record and attribute-list growth. New-file
MFT growth cannot consume this reserve. The reserve reduces f_bavail and
data capacity, including for root; it does not guarantee space for every
metadata update. Patches 6-8 handle compression changes, folio I/O and
compressed writes. Patch 9 makes fallocate safe with a folio that cannot
be split, and patch 10 enables large folios and documents the scope.

Changes since v2, from the sashiko review of v2 [3]:

  - Patch 1 writes the compression terminator back with
    flush_kernel_vmap_range() after the CPU store. The next compression
    unit is read into the same vmalloc buffer by DMA, and ntfs_bdev_read()
    calls invalidate_kernel_vmap_range() after it. On an architecture with
    aliasing caches, for example ARM with a VIVT cache, that invalidate
    writes the dirty cache line of the terminator back over the data just
    read.
  - Patch 9 is new. Punch hole, collapse range and insert range invalidate
    the page cache from the start offset instead of truncating it, and
    fail with -EBUSY when a dirty folio has to stay. The start offset is
    page-aligned, so an order-0 folio never straddles it; a large folio
    can. truncate_pagecache() cannot split a folio held with a GUP pin, so
    it zeroes such a folio from the offset on, keeps it dirty and reports
    nothing, and writeback would then write it over intact or shifted
    data. This is the change of a38c5aadc06a ("xfs: don't change the
    block map under a dirty folio").
  - Patch 10 also excludes the files below $Extend, which NInoExtendSys()
    marks, from large folios.
  - The two findings on patch 5 are correct. ntfs_attr_map_cluster()
    passes is_dealloc = true for a hole filled by O_DIRECT, fallocate or a
    write fault, and ntfs_write_cb() does so for a compressed write, so
    both can take clusters reserved for dirty data and the MFT reserve.
    They are fixed by patch 4 of [1] and patch 4 of [2], which is what v2
    already says; this series keeps the is_dealloc value of ntfs-next until
    those land.
  - Patches 2-8 are unchanged.

  The changes since v1 are listed in the v2 cover letter [4].

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  Patches 2-8 are identical to v2, so the testing described in the v2 cover
  letter [4] applies to them: six complete kvm-xfstests auto runs on
  512-byte, 4 KiB and 64 KiB clusters with control and feature kernels, the
  functional, concurrency, MFT-reserve, allocation-fault and private-test
  suites, and an ARM64 kernel with 64 KiB base pages.

  For v3:

  - W=1 builds of fs/ntfs at the base and at every patch boundary (x86-64),
    and an ARM64 W=1 build of fs/ntfs with 64 KiB base pages at the last
    patch: no diagnostic. checkpatch --strict --no-tree reports no error and
    no warning for the ten patches.
  - Debug kernels of the plain base and of the feature kernel with all
    ten patches ran in kvm-xfstests (x86-64 KVM, transparent huge pages and
    lockdep enabled).
    - generic/001, /075, /210 and /418 pass on the feature kernel with
      512-byte and 64 KiB clusters.
    - 41 auto-group tests that truncate, extend, fallocate or mmap files, at
      4 KiB clusters: 33 pass and 8 are skipped on both kernels, for the
      same reasons, and no test produced a kernel report.
    - The concurrency, MFT-reserve and allocation-fault suites pass on the
      feature kernel. The functional suite and the private tests give the
      same results as with v2: the functional suite stops at the check that
      a compressed write fails with ENOSPC when the free clusters are
      reserved, and the three short-write cases fail on a reservation that
      a truncate does not release and on stale data after a short copy.
      Both are the bugs of ntfs-next that [1] and [2] fix.

Performance was not measured again for this revision. The figures in the
v2 cover letter [4] were taken with the v2 code on the v2 base; the
changes since v2 listed above have not been benchmarked.

v2: https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
[2] https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/
[3] https://lore.kernel.org/all/sashiko-outbox-268191@kernel.org/
[4] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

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

 Documentation/filesystems/ntfs.rst |  37 ++++
 fs/ntfs/attrib.c                   |  14 +-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/compress.c                 | 340 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     |  55 +++--
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    |  20 +-
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 14 files changed, 372 insertions(+), 210 deletions(-)


base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.53.0

