Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799680;
	b=WZqubZNonfNRY2/YTd8fzNUpIw6lvaRKjLnTIUO5/IylNc3xV7luxTjHsyRx8B2M2Y0e
	 sGdqgLTHYggNN/1lhO9zyHmOoeMOMZb9Ax137+6UCRVFXU202Q85rwViZ/S2kxlZIR3jw
	 A6JaY1cBkMBjbwreEztJJiheRyuh38Z+ptZFdC+wHcuD5+EnQ8kwu+XzPq+ttuQTm3Ayz
	 6iHuxQkdCSc/ImMDzjadFhV48ttsABCvirRp9QlvWtdU0h2gSqd7iOuyPJKlF/roIfZtH
	 HFkwsw1ItSXfk/Ixq+YtpFHqFRDYz4ZXMHfD8vCI3nUQ0iS8zOlK+FkmMQIm+cPw6zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799680;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OOGRb57QnLFnTIuZ2f4ey5Q7pIEWX6GwWWRWh88ApAE=;
	b=YTAqpGWCkm78p/QETT2SDU0jP02OmaoyIK2pKjXh3B39UdRAWs/lFO/A4f1CCRAkPGM+
	 eY2mgZYSn8YJRi/MtCRrDLIRDzGdoy9NfAdNbVN/2kOdtXTo3s1SVrq6Bgyj9Jn5lPas6
	 D5jqJDsb9t/tU4t8d9cEa2/4OogDkCCepjmoBqXvmNnTZ39ECXf+U4ZltzQfZxQPwGue2
	 jDAZrG3ZEE3tsBtJMWXCeqlLp1NuO7h8PX8quwWf2q9N4yjbHVY/S3k0KQkq/cpA31fSa
	 bH1yUMmCHp/EokcXi7kVk9UJNA8hhsQQd9+ZJuTaMdV9c+DXtu+GOiswcaD4r9TZfmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LH/1RlMq";
	arc=none smtp.remote-ip=95.215.58.202
Received: from out-202.mta1.migadu.com (out-202.mta1.migadu.com [95.215.58.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C486C606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C486C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LH/1RlMq
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=VFYJLaKvOR69v6wZ0lqbQagjUHHHVBeaIxPNF2yynMw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799676; v=1; x=1799404476;
 b=LH/1RlMqlSE1kARQmVXo7NVJGQTard7VMEFnJwnrDz+N4MWo5v55ZOhSmrVXq1/UJKLtBvtl
 QWObXmxALWaONm65St9duBns6PrrYehYufqPP5bMG0wvEJmeQoBJkElnYknomLx0SDW33/lON9v
 QrQiNEBptbuxdH8USsef6t/g=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id eb6a2b4f92724ff6;
	Fri, 01 Jan 2027 10:34:36 +0000
X-Mizu-Trace-ID: eb6a2b4f92724ff6
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 00/10] ntfs: add large folio support for ordinary files
Date: Fri,  1 Jan 2027 18:34:17 +0800
Message-ID: <20270101103427.3388463-1-baolin.liu@linux.dev>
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
8f2594c03330 and needs no other patches.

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
be split, and patch 10 leaves the zeroing of what a buffered write reads
past the initialized size to the read, enables large folios and documents
the scope.

Changes since v5, from the sashiko review of v5 [3]:

  - Patch 5: the Medium finding is correct and is fixed here. The guard
    added in v5 asked for the clusters of the new size only while that
    size stayed below the MFT record size, and counted it truncated to
    whole clusters. It counts rounded up now and has no lower bound: a
    write into an empty file that makes its attribute non-resident fails
    with ENOSPC before anything grows when not one cluster is free. On
    v5, 400 empty files with an attribute list that were written with
    2000 bytes each took 393 to 410 KiB of the reserve on a full volume,
    at 512-byte, 4 KiB and 64 KiB clusters, and with one cluster free a
    900 or 1000 byte write took that cluster and went on into the
    reserve; on v6 every one of them fails with ENOSPC and f_bfree does
    not change.
  - Patch 7: the Medium finding is correct and is fixed here. The pages
    of the target folio were zeroed past the initialized size and their
    dcaches flushed one by one, and the whole folio again at the end.
    Only the base pages around the target folio are handled that way
    now.
  - Patch 9: both Medium findings are correct. The end of the range that
    a punch hole writes back and invalidates stays at LLONG_MAX where
    the round-up to a page would pass it. ftruncate() to a size that ends
    in the last page fails with EFBIG on these volumes, so this is a
    hardening. The other finding is gone with the new base: the range
    checks of collapse and insert range are in ntfs_check_fallocate()
    now, ahead of the check for a resident attribute, so an invalid
    range fails with EINVAL again, as on the base kernel. A valid range
    on a resident attribute fails with -EOPNOTSUPP, where the base
    kernel fails with -EIO and logs "Corrupt attribute".
  - Patch 10, the Critical finding: fixed here. The zeroing of
    ntfs_iomap_put_folio_non_resident() ended at the last sector the copy
    reached, while the write had read the sectors of the bytes it meant
    to write. A buffered write and a zeroing read through
    ->read_folio_range() now, which zeroes from the initialized size on
    before iomap marks the range uptodate, so that the zeroing does not
    depend on how much of the write was copied. The ->put_folio()
    callbacks are gone.
  - The two High findings on patch 5 and the three that depend on them,
    the sparse hole, the unlocked check of ntfs_allocate_range() and the
    free_clusters count taken before lcnbmp_lock, end in
    ntfs_cluster_alloc() with is_dealloc = true or count the clusters
    without the lock. The v3 cover letter [6] already answers them:
    patch 4 and patch 18 of [1] and patch 4 of [2] fix them, and this
    series keeps the code of ntfs-next until those land.
  - Patches 2-4 and 8 are unchanged. Patches 1, 5, 6, 9 and 10 were
    adapted to the new base, where the range checks of fallocate are in
    ntfs_check_fallocate() and ntfs_check_allocate_range(), the
    compressed write check of patch 6 sits past a retry label, and
    ntfs_bdev_write() is gone.

  The changes since v4, v3, v2 and v1 are listed in the v5 [4], v4 [5],
  v3 [6] and v2 [7] cover letters.

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  Patches 2-4 and 8 are identical to v5, so the testing described in
  the v5 [4], v4 [5], v3 [6] and v2 [7] cover letters applies to them.
  The six complete auto runs were not repeated for v4, v5 or v6.

  For v6:

  - W=1 builds of fs/ntfs at every patch boundary (x86-64), and an ARM64
    W=1 build of fs/ntfs with 64 KiB base pages at the last patch: no
    diagnostic. checkpatch --strict reports no error and no warning for
    the ten patches.
  - The reproducers ran on debug kernels of the plain base, of v5 and of
    v6, and the suites and tests below on the v6 kernel, in kvm-xfstests
    (x86-64 KVM, transparent huge pages and lockdep enabled).
    - The changes above show on v5 and are gone on v6: the 400 empty
      files with an attribute list do not grow and leave the reserve
      unchanged, for 900, 2000 and 4096 byte writes, with and without a
      free cluster, at 512-byte, 4 KiB and 64 KiB clusters; collapse and
      insert range on a resident file fail with EINVAL for an invalid
      range and with -EOPNOTSUPP for a valid one, as on the base kernel
      apart from the -EIO, at the three cluster sizes.
    - Writes at unaligned offsets, a punch hole and a write past the end
      of the data, into clusters that fallocate() allocated without
      zeroing them, on a volume whose clusters held old data, at
      512-byte, 4 KiB and 64 KiB clusters, compared through the page
      cache and again after dropping the caches: no stale byte on the
      plain base kernel, on v5 or on v6.
    - The reproducers of the findings of the v3 and v4 reviews pass
      again: a punch hole on a resident file after a store through a
      shared mapping succeeds, 1000 resident files do not grow and leave
      the reserve unchanged at f_bavail zero, 13 short copies past the
      initialized size leave no stale byte, and a 100 byte write into a
      2 MiB folio takes 1.5 to 1.9 us.
  - The concurrency, MFT-reserve and allocation-fault suites pass on the
    v6 kernel. The functional suite and the private tests give the same
    results as with v5: the bugs of ntfs-next that [1] and [2] fix.
  - 41 auto-group tests that truncate, extend, fallocate or mmap files:
    the same statuses as on the plain base kernel at 4 KiB clusters,
    33 pass and 8 are skipped, and at 512-byte clusters, 30 pass and 11
    are skipped. No test produced a kernel report.
    - generic/001, /075, /210 and /418 pass on the v6 kernel with
      512-byte and 64 KiB clusters.

Performance was not measured again for this revision. The figures in the
v2 cover letter [7] were taken with the v2 code on the v2 base.

v5: https://lore.kernel.org/all/20261224163956.715504-1-baolin.liu@linux.dev/
v4: https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
v3: https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
v2: https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
[2] https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/
[3] https://lore.kernel.org/all/sashiko-outbox-287536@kernel.org/
[4] https://lore.kernel.org/all/20261224163956.715504-1-baolin.liu@linux.dev/
[5] https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
[6] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
[7] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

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
 fs/ntfs/attrib.c                   |  70 +++++-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/bdev-io.c                  |  66 ++++--
 fs/ntfs/compress.c                 | 347 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     | 123 ++++++++--
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    | 107 ++++-----
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs.h                     |   1 +
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 16 files changed, 566 insertions(+), 303 deletions(-)


base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

