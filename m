Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895648;
	b=ON6nOgwS0nrXQEI7y/UQv6FKtVMw0Xm+BYKA+Yqda33d04zzefBbxMNRw5Qjw3ikuara
	 LsXX7lzyf58XUSYGSX/2qbNtLOYDQbWKLlU5xqVESV6IpAF1Q3OC+EP6rAuUbVT8jwneO
	 Zls+5YWlttSFXMQ91G7+lkis4e3Yp0fUr9+q813gP1fmRJQXidhGU9UjkdEIPCn7/4mf8
	 fyO2Y/qoiM46K801D5AuorRtTWCqCQBPTmrHoznnCrI+gHNw13piZSHTw6xJMVQ9qEgjZ
	 CggisxLO7RhxwftziSqnQzE6mQDJ5QEXwc5KsUnsNlyAtyowWcJBeyZPLwGQ3PGqBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895648;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TsWZSRnG9rTHb3Xi8KjUW79KXztClgfzAl9hJMT2abo=;
	b=x1AnzNszgnep266EMu4bUL7HaN1X8KwCj/Wf3dlFL6VmmfOG2ST/EWab8vhToO+y8Zdk
	 N9w6GzwUbg9+Pko/8pUWl95gAsejA8MBQIkCKOMp+mN/2buJT3ZgadD2fpIw5ccdk/kk5
	 Lp0rl/MCI4mOr9huRQuP00By8Jd1f7HYXAIo+jg+keR8KUtO+K+uVv13k7+iwXlSXJ5sp
	 ub2fr/kGwpqAkpsaUKDyqTAFQU5o9cfM1m6ORabOs9wBaSPi6G2PHwwxCUYfGNUv/j3Se
	 kY8EwQFl3aK1a5yV+qEu8psEUfiN2H6wSGm38NVSHKoS/+o3iV7LegloF7MwKAcih+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fXwDsXsY;
	arc=none smtp.remote-ip=91.218.175.134
Received: from out-134.mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7237606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7237606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fXwDsXsY
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=oAo+2gIjeoOUfODpx1qpr1AaA0fg4hJ7GUbGX3KNsWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895645; v=1; x=1799500445;
 b=fXwDsXsY0fiBoyvptf36HYkxk5oQgV2jnqCuR4fYAKmki1UAyN1s7EaD2wHVgAJcIt2yTLPF
 w35eUn5Ip/dBJN0i9/yM9VvqVKd1Hro15xCeZjdEB+fQHe1leQh3CPVTs3JY6NgKOuY6cQFX6OT
 4JozF24I3y83JUw6kcvJAOF4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 067769c9a360dc94;
	Sat, 02 Jan 2027 13:14:05 +0000
X-Mizu-Trace-ID: 067769c9a360dc94
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 0/9] ntfs: add large folio support for ordinary files
Date: Sat,  2 Jan 2027 21:13:41 +0800
Message-ID: <20270102131350.4075350-1-baolin.liu@linux.dev>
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
regular-file data streams through iomap. It is based on ntfs-next at
22555a08b765 and needs no other patches.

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

Patches 1-4 fix issues found while validating the series, without large
folios: a lockdep cycle on resident direct reads, an oversized runlist
backup, the bitmap search origin after an abandoned allocation hint, and
space for MFT growth. Patch 4 keeps 2% of the volume, capped at 4096
clusters, for MFT extent-record and attribute-list growth, and a
resident attribute that outgrows its MFT record while no cluster is left
fails with ENOSPC instead of moving to a new extent record. New-file MFT
growth cannot consume this reserve. The reserve reduces f_bavail and
data capacity, including for root; it does not guarantee space for every
metadata update. Patches 5-7 handle compression changes, folio I/O and
compressed writes. Patch 8 makes fallocate safe with a folio that cannot
be split, and patch 9 leaves the zeroing of what a buffered write reads
past the initialized size to the read, enables large folios and documents
the scope.

Changes since v6, from the sashiko review of v6 [3]:

  - Patch 1 of v6 is in ntfs-next now (ae3bc244d419), so this series
    has nine patches. A patch number below is the v7 one.
  - Patch 4, the High finding on ntfs_attr_map_cluster() and the two
    Medium ones that depend on it, the sparse hole and the unlocked
    check of ntfs_check_allocate_range(): the v3 cover letter [7]
    already answers them. Patch 4 and patch 18 of [2] fix them, and this
    series keeps the code of ntfs-next until those land. The High
    finding on ntfs_write_cb() is gone: ntfs-next reserves the clusters
    of a compression block before it allocates them since [1].
  - Patch 4, the three Medium findings on the check of an empty
    attribute: all three are correct and are fixed here. The check sits
    where the attribute is about to be made non-resident, so
    ftruncate() and writes to named streams and extended attributes get
    it as well, whatever the size; and it runs only when the attribute
    has to leave its record, so a small write that stays resident is
    neither refused nor made to wait for the free cluster count. On v6,
    ftruncate() of 400 empty attributes with an attribute list to 2000
    bytes took 400 to 450 KiB of the reserve on a full volume, and a
    100 byte write into each of 100 empty files failed with ENOSPC; on
    v7 the first fails with ENOSPC and leaves the reserve alone, and the
    second succeeds and stays resident.
  - Patch 8: the Medium finding is correct and is fixed here. The check
    for a resident attribute moved into ntfs_check_fallocate(), where
    the range checks are, so collapse and insert range fail with
    -EOPNOTSUPP before fallocate() does anything else.
  - Patch 9: the Medium finding is correct and is fixed here. The read
    of a buffered write or of a zeroing reads only what lies below the
    initialized size, up to the end of the block that holds it; the rest
    of the range is zeroed without being read.
  - ntfs-next has the compressed write fixes [1] since v6. Patch 5 keeps
    everything but the check of a write fault on a compressed file,
    which ntfs-next has since [1]. Patch 6 reads the pages past the
    initialized size of a compressed file as zeroes, as ntfs-next does
    since [1], at folio granularity. Patch 7 is the same change on the
    new compressed write path. Patches 1-3 are unchanged.

  The changes since v5, v4, v3, v2 and v1 are listed in the v6 [4], v5
  [5], v4 [6], v3 [7] and v2 [8] cover letters.

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  Patches 1-3 are identical to v6, so the testing described in the v6
  [4], v5 [5], v4 [6], v3 [7] and v2 [8] cover letters applies to them.
  The six complete auto runs were not repeated for v4 to v7.

  For v7:

  - W=1 builds of fs/ntfs at every patch boundary (x86-64), and an ARM64
    W=1 build of fs/ntfs with 64 KiB base pages at the last patch: no
    diagnostic. checkpatch --strict reports no error and no warning for
    the nine patches.
  - The reproducers ran on debug kernels of the plain base, of v6 and of
    v7, and the suites and tests below on the v7 kernel, in kvm-xfstests
    (x86-64 KVM, transparent huge pages and lockdep enabled).
    - The changes above show on v6 and are gone on v7: the ftruncate()s
      and the small writes described above, at 512-byte, 4 KiB and
      64 KiB clusters.
    - The reproducers of the findings of the v3, v4 and v5 reviews pass
      again: a punch hole on a resident file after a store through a
      shared mapping succeeds, 1000 resident files do not grow and leave
      the reserve unchanged at f_bavail zero, the first write into an
      empty file on a full volume fails with ENOSPC and leaves the
      reserve alone, collapse and insert range on a resident file fail
      with EINVAL and -EOPNOTSUPP, writes and zeroing into clusters that
      fallocate() allocated without zeroing them leave no stale byte, 13
      short copies past the initialized size leave no stale byte, and a
      100 byte write into a 2 MiB folio takes 1.5 to 1.8 us.
  - The concurrency, MFT-reserve and allocation-fault suites pass on the
    v7 kernel. The functional suite and the private tests give the same
    results as with v6, apart from the compressed write that no longer
    fails with ENOSPC, which passes with the compressed write fixes that
    are in ntfs-next.
  - 41 auto-group tests that truncate, extend, fallocate or mmap files:
    the same statuses as on the plain base kernel at 4 KiB clusters,
    33 pass and 8 are skipped, and at 512-byte clusters, 30 pass and 11
    are skipped. No test produced a kernel report.
    - generic/001, /075, /210 and /418 pass on the v7 kernel with
      512-byte and 64 KiB clusters.

Performance was not measured again for this revision. The figures in the
v2 cover letter [8] were taken with the v2 code on the v2 base.

v6: https://lore.kernel.org/all/20270101103427.3388463-1-baolin.liu@linux.dev/
v5: https://lore.kernel.org/all/20261224163956.715504-1-baolin.liu@linux.dev/
v4: https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
v3: https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
v2: https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me/
[2] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
[3] https://lore.kernel.org/all/sashiko-outbox-294701@kernel.org/
[4] https://lore.kernel.org/all/20270101103427.3388463-1-baolin.liu@linux.dev/
[5] https://lore.kernel.org/all/20261224163956.715504-1-baolin.liu@linux.dev/
[6] https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
[7] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
[8] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

Baolin Liu (9):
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
 fs/ntfs/attrib.c                   |  69 +++++--
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/compress.c                 | 299 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     |  96 +++++++--
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    | 112 +++++------
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 14 files changed, 474 insertions(+), 257 deletions(-)


base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.53.0

