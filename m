Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130414;
	b=wNRVy7T6Yc+lvKMKj6ViFwduD8iU6uClm2fBBTufv8pV1bvu8mDhvpgrM37LbFwAdY7r
	 hvkbbWiGNl/GpNp66vwlD0wdQPKCTsZRF9wISVwIEVi5tnOcDdDmKOp9EuZZznYOMzl08
	 uLODQ3G9I09Zu5w53EBgKma+ETarjyzB8+V1BF+9vfJynJ36zZvOqTpZ1Y19uB4XBvMFi
	 yCMNMhF32TDIo1cnZqzCImUxj3cO0U+d6+NgzGkXqE/GtzRI3HI/V1rtUio+tJr70RvqH
	 sFQo2ModIyED+cCbnDhfa7SmXddO9b3GEq9rS5kyQFaAEXaaM2LxoFpos6dYXFlmp2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rYpMwLHe5wSDcveCgR2Leh7ANDRquf8RFdOmWP884k0=;
	b=EgTZzzsk0yLjrOYagaQsc0L6W53ZfnL+yueO/UP+Q88SUTQKKLGhq5j7YaFYLIQ1l3Em
	 nQWOt7b/u5Re4F8PDpzgzrBZpD9IIMN6RVoVNfGsJIyrKVNQFEIAXll6JexEqheSPwWCt
	 qysCn6Tqaq790Wag+5c8oxM3TsRDx0slKEo9Ncc1/T29fck5qu8aLWcKTKwlzCqniuo4S
	 ouRMyDtwlqNlGxdl1kivJjLfhm/hPeX2mXybPokv2TqBqnKF3nf8Tnc/DDuAYSVWhI03q
	 FbWNZ3QURQ4/I8Zu2fE+JdTnktLqPmtErZ9FhCETDpD4XOVsqb1KO4Yz7qBeIsEul1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oyQ5CD0G;
	arc=none smtp.remote-ip=95.215.58.29
Received: from out-29.mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B24606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oyQ5CD0G
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/15k1Fx55zxlIzm7Ly+Zyr3ytCB5cPOEvU5fbeZxzA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130411; v=1; x=1798735211;
 b=oyQ5CD0Gw8mpIliJtEq2CenSKb/omXdEL+WpzJYxLISvYtY9eeB00zlGT/WLSUPkSxmM1azR
 Za+/5mlxZ6zUJdoRMdLM8ebpmKqDjKDXIkN6K91Rxul5mGM/aq6O6b1PIohfpgdWdVoVS1VRqa7
 m+LiwI9r/LapVBqGFygJ4DEM=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 40ebe82e216ff7bd;
	Thu, 24 Dec 2026 16:40:10 +0000
X-Mizu-Trace-ID: 40ebe82e216ff7bd
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 00/10] ntfs: add large folio support for ordinary files
Date: Fri, 25 Dec 2026 00:39:46 +0800
Message-ID: <20261224163956.715504-1-baolin.liu@linux.dev>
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
ac9b790b8ed2 and needs no other patches.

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

Changes since v4, from the sashiko review of v4 [3]:

  - Patch 1: both findings are correct and are fixed here. The data of
    compressed files was read with REQ_META, which makes the block layer
    throttle and schedule it as root metadata; it is read with
    ntfs_bdev_read_data() now, while ntfs_bdev_read() keeps REQ_META for
    metadata. The terminator was also written and flushed for a sparse
    compression unit, which reads nothing and is not decompressed.
  - Patch 5: both Medium findings are correct and are fixed here. The
    exit added in v4 was taken for any error of ntfs_cluster_alloc(), so
    an -EIO or -ENOMEM was no longer logged, and it cut short the
    attribute list, which makes room in its base record without a
    cluster; both are as before. An empty attribute needs no cluster to
    be made non-resident, so it still took that exit's way around:
    moved to a new extent record, it stayed resident there, and growing
    the MFT for it came out of the reserve. With f_bavail at zero, 1000
    empty files that have an attribute list took about 1 MiB of the
    reserve on v4; on v5 none of them grows and the reserve is unchanged.
  - Patch 9: the three Medium findings are correct and are fixed here.
    Collapse range and insert range invalidate to the end of the file
    now: the old end of file lies before the offset of the operation
    when clusters are preallocated past it, and a folio beyond it was
    left in the page cache. They also fail with -EOPNOTSUPP on a
    resident attribute. It has no extents to shift, and its folio,
    which writeback never cleans once a store through a shared mapping
    has dirtied it, made both operations fail with -EBUSY for good on
    v4; on the plain base kernel they fail with -EINVAL and -EIO and
    log "Corrupt attribute" for the same file.
  - Patch 10, the Critical finding: it could not be reproduced, and the
    code says why. A short copy into a folio that is not uptodate is
    rejected by iomap and retried with the bytes that could be copied.
    ntfs_file_write_iter() has extended the initialized size to the end
    of the write before the copy, and ntfs_write_rollback() zeroes what
    the write did not reach, or drops it when the write extended the
    file. 13 short copies past the initialized size, into preallocated
    clusters and into holes on a volume whose clusters held old data, at
    512-byte, 4 KiB and 64 KiB clusters, compared through the page cache
    and again after dropping the file, leave no stale byte on the plain
    base kernel, on v3, on v4 or on v5. The stale data after a short
    copy that the functional suite does show is the same on the plain
    base kernel and is the bug of ntfs-next that [1] fixes.
  - The two High findings on patch 5, and the two that depend on them,
    the sparse hole and the unlocked check in ntfs_allocate_range(), all
    end in ntfs_cluster_alloc() with is_dealloc = true for fallocate(),
    O_DIRECT and compressed writes. The v3 cover letter [5] already
    answers them: patch 4 of [1] and patch 4 of [2] fix them, and this
    series keeps the is_dealloc value of ntfs-next until those land.
  - Patches 2-4, 6-8 and 10 are unchanged.

  The changes since v3, v2 and v1 are listed in the v4 [4], v3 [5] and
  v2 [6] cover letters.

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  Patches 2-4, 6-8 and 10 are identical to v4, so the testing described
  in the v4 [4], v3 [5] and v2 [6] cover letters applies to them. The six
  complete auto runs were not repeated for v4 or v5.

  For v5:

  - W=1 builds of fs/ntfs at every patch boundary (x86-64), and an ARM64
    W=1 build of fs/ntfs with 64 KiB base pages at the last patch: no
    diagnostic. checkpatch --strict reports no error and no warning for
    the ten patches.
  - The reproducers ran on debug kernels of the plain base, of v4 and of
    v5, and the suites and tests below on the v5 kernel, in kvm-xfstests
    (x86-64 KVM, transparent huge pages and lockdep enabled).
    - The three changes above show on v4 and are gone on v5: the 1000
      empty files with an attribute list do not grow and leave the
      reserve unchanged at 512-byte, 4 KiB and 64 KiB clusters; collapse
      and insert range on a resident file whose folio a store through a
      shared mapping dirtied fail with -EOPNOTSUPP instead of -EBUSY;
      compressed files read back correctly and without a kernel report.
    - The reproducers of the findings of the v3 review pass again: a
      punch hole on a resident file after a store through a shared
      mapping succeeds, 1000 resident files do not grow and leave the
      reserve unchanged at f_bavail zero, and a 100 byte write into a
      2 MiB folio takes 1.6 us.
  - The concurrency, MFT-reserve and allocation-fault suites pass on the
    v5 kernel. The functional suite and the private tests give the same
    results as with v4: the bugs of ntfs-next that [1] and [2] fix.
  - 41 auto-group tests that truncate, extend, fallocate or mmap files:
    the same statuses as with v4 at 4 KiB clusters, 33 pass and 8 are
    skipped, and the same on v4 and v5 at 512-byte clusters, 30 pass and
    11 are skipped. No test produced a kernel report.
    - generic/001, /075, /210 and /418 pass on the v5 kernel with
      512-byte and 64 KiB clusters.

Performance was not measured again for this revision. The figures in the
v2 cover letter [6] were taken with the v2 code on the v2 base.

v4: https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
v3: https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
v2: https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
[2] https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/
[3] https://lore.kernel.org/all/sashiko-outbox-285743@kernel.org/
[4] https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
[5] https://lore.kernel.org/all/20261221100654.1774911-1-baolin.liu@linux.dev/
[6] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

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
 fs/ntfs/attrib.c                   |  68 +++++-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/bdev-io.c                  |  66 ++++--
 fs/ntfs/compress.c                 | 342 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     | 109 +++++++--
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    |  77 ++++---
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs.h                     |   1 +
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 16 files changed, 543 insertions(+), 275 deletions(-)


base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
-- 
2.53.0

