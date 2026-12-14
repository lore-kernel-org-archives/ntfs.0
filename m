Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233316;
	b=dK412k06dTW7MrjYqkxw6cB0lSfv5qgaxWdrkLdVMTiArDJ7sYb8XEZiXUvJL+UQrRLm
	 Mujvgx6nkWJztoVHLeZKsKrAH0KmWAPf3JeXCqpPpzRBfyjzGh7hgm7Ww4UwYEXCYqZ8f
	 kNtGHjXrhEjh85e/ytj2Yy8bQI5eIbu2OcEb2jQUDcTLq4rKMOdUOJHsKJncPxHMtNBTw
	 /H8n52XbtSJKxdkqgr25ontq6cQDScUqdLfePZ+M72vcWNRMcILxire22KcK9yBjj5/xb
	 TfxZQ/NIuaFCfTH2CsJrfXLJR8wq6d9fmDNCSPDxKyruUatPPGWBOOFOaZdmeKzzCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233316;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rK1bfDQ0Jbs+7YTQQLyQAlo6jsVvdg/mBUMLc+dMsNU=;
	b=ieNBWOojcvFgI6oZxTvI4ZMtO7zE5gW5WHgus/lRt3PFdu7P3dGmJ/5BjWpOMs8sDDvb
	 T/D7YUbqX12XJWWkipJSUFxVWj0ScDD9eUD1HnSw+aPmMsJImJVf8KJsghvPLItr8jHqg
	 9APjoyNrXbC4eYvpvVtfl0Tl1h7dRFQ2bCmBVMEM4n/xbFT2+F0s/CRr+1VBGK0TDb4Zn
	 otJJavicZru9MD392PLYCUH8blIwk/LhhqejZXhk3JYLzsKyKY4bbSkiEOVlrz7lZmNqE
	 dRfPTy67j3CWxCCRvQIQ0/041epf+qPOlko+6Be4ojEly5Zk4Exfvy1Eo8bnGHTdFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Q/1+R6io";
	arc=none smtp.remote-ip=91.218.175.136
Received: from mta0.migadu.com (out-136.mta0.migadu.com [91.218.175.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB2B606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q/1+R6io
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=5qTwzz5r5Fs5ryNrjElF6iNJWL4uC6DimrI5iDgdNLg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233312; v=1; x=1797838112;
 b=Q/1+R6iozjhJWpDAFli7VPvmxs28hIq07GsfG1M2uX3wt3qbYPCunRajZlK/D6/cta0rCm29
 4zWSS3mRTCJXuEcPMoeu6PMIHy56g6MzBJ9EbzuVon/8qVSJHbB4PGrE8hVvrDII/ofItnx682m
 mNW+uFLTyjwjAY9ZPegmt7po=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c1d524b24d32381b;
	Mon, 14 Dec 2026 07:28:32 +0000
X-Mizu-Trace-ID: c1d524b24d32381b
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 0/9] ntfs: add large folio support for ordinary files
Date: Mon, 14 Dec 2026 15:28:09 +0800
Message-ID: <20261214072818.1026045-1-baolin.liu@linux.dev>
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
d885b1f17f38 with no other prerequisite patches.

Large folios require CONFIG_TRANSPARENT_HUGEPAGE; order-0 fallback remains
available. The policy excludes metadata, SYSTEM-marked files, directories,
named/internal streams, MST-protected data, encrypted files and files
already using native or WOF compression when initialized. It covers
buffered I/O and mmap, including new files, O_TMPFILE files and resident
files that grow nonresident.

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
compressed writes; patch 9 enables large folios and documents the scope.

Changes since v1:
  - The series is based on ntfs-next alone. v1 patches 1 ("limit
    writeback allocation to the dirty range"), 5 ("preserve delalloc
    reservations when allocating holes") and 6 ("serialize delalloc
    reservations with cluster allocation") are dropped: they fix the same
    bugs as patches 14 and 8-10, patch 4, and patch 18 of Ernest
    Borowski's "delayed allocation accounting and stale data fixes" [1].
    That series is still under review, so until it lands these fixes exist
    only in [1].
  - Dropped v1 patch 7 ("respect space reservations when writing
    compressed data"): it is the same change as patch 4 of Ernest's
    "compressed write fixes" [2].
  - Dropped v1 patch 11 ("stop compressed reads at EOF within a base
    page"): 94ebffe9b5d7 ("ntfs: treat compression blocks beyond EOF as
    sparse") fixed the same failure in ntfs-next.
  - Add a patch to reset the bitmap search origin when allocation falls
    back from a hint to the zone cursor. This fixes a pre-existing issue
    identified while reviewing the series.
  - Protect the MFT reserve from new-file creation, including O_TMPFILE,
    and distinguish metadata allocations in debug output.
  - Invalidate cached data only on an actual compression-state change;
    reject compressed write faults before updating timestamps and retain
    the locked recheck for concurrent transitions.
  - Bound compressed-read page counts before narrowing, initialize the
    page array and clamp the destination at EOF. Pad early-terminated
    compression units before advancing; complete partial pages only after
    reaching EOF.

Partial-cluster allocation still requires synchronous zeroing; this
revision does not remove that cost.

Validation:

  The series was tested on 2026-12-11 in an earlier 10-patch form (which
  also included the now-dropped delalloc reservation serialization patch),
  applied on ntfs-next 94ebffe9b5d7 together with version 7 of [1],
  Ernest's "ntfs: keep metadata folio reads out of filesystem reclaim" [3]
  and version 1 of [2]. Patches 2, 3, 4, 6, 8 and 9 are identical to this
  revision.   Patches 1 and 7 differ only in the code around them, the
  delalloc changes of [1]. In patch 5, that form passed the was_delalloc
  value of [1] to ntfs_cluster_alloc() in ntfs_attr_map_cluster(); this
  revision keeps the true of ntfs-next there.

  - W=1 builds of fs/ntfs at every patch boundary and full bzImage
    builds of the control and feature kernels from one configuration.
  - The functional, concurrency, MFT-reserve, allocation-fault and
    private-test suites pass on the feature kernel: ordinary files,
    compression switching, remount and readback on 512 B, 4 KiB and 64 KiB
    clusters; four writers with fsync and 64 compression transitions per
    cluster size; 2048 accepted buffered writes under MFT reserve
    pressure; the existing allocation fault injection points; and the
    offline-built short-write, compressed, large-size and early-end
    images. ntfsck -n found no errors after unmount. On the control kernel
    the concurrency, MFT-reserve and allocation-fault suites pass as well;
    the functional and private-test suites fail only where they require a
    large folio. An ARM64 kernel with 64 KiB base pages (TCG, lockdep
    enabled) passes the ordinary-file, compression-switch and
    compressed-EOF checks on all three cluster sizes with ntfsck clean;
    that is correctness evidence, not a performance measurement.
  - Six complete kvm-xfstests auto runs with the debug kernels (test
    appliance v2025.11.04): control and feature on 512-byte, 4 KiB and
    64 KiB clusters, 563 tests each, all complete:

      Cluster size   control pass/fail/notrun   feature pass/fail/notrun
      512 B               306/45/212                308/43/212
      4 KiB               311/43/209                309/45/209
      64 KiB              309/43/211                308/44/211

    No test errors, no new notrun and no changed notrun reason on any
    cluster size, and neither kernel produced a kernel report (lockdep,
    WARNING) in these runs. generic/044, /045 and /046, which shut the
    filesystem down under I/O and then run fsck.ntfs, fail from run to run
    on both kernels, with the same fsck findings: in this group
    generic/044 fails in four of the six runs (control and feature at
    64 KiB, control at 512 B, feature at 4 KiB), generic/046 in three
    (control at 512 B, feature at 4 KiB and 64 KiB) and generic/045 in one
    (control at 512 B). Run standalone, generic/044 and /046 pass three
    times on each kernel at 4 KiB and 64 KiB clusters. generic/051, of the
    same kind, fails on both kernels in all six runs.

  After rebasing onto d885b1f17f38 I repeated the W=1 builds and
  checkpatch, and ran a short check of the plain ntfs-next variant with
  debug control and feature kernels:

  - generic/001, /075, /210, /299 and /418 pass on both kernels with
    512-byte, 4 KiB and 64 KiB clusters, and neither kernel produced a
    kernel report.
  - 41 auto-group tests that truncate, extend, fallocate or mmap files, at
    4 KiB clusters: 33 pass and 8 are skipped on both kernels, for the
    same reasons.
  - The concurrency, MFT-reserve and allocation-fault suites pass on the
    feature kernel. Its functional suite fails the check that a compressed
    write fails with ENOSPC when the free clusters are reserved, and its
    short-write cases fail on a reservation that a truncate does not
    release and on stale data after a short copy. These are bugs of
    ntfs-next itself: a kernel of d885b1f17f38 alone fails the short-write
    cases in the same way, and the compressed write allocates as if it
    consumed a reservation. They are fixed by [1] and [2].

Performance was measured on the form described above, with an order-0
control kernel and the large-folio feature kernel, both built from the
same non-debug configuration. The setup was x86-64 KVM (2 vCPUs, 3 GiB
RAM), NVMe-backed raw images on host ext4, 512-byte NTFS clusters and
1 GiB files; fio 3.41 with one buffered psync worker, 1 MiB sequential I/O
and 4 KiB random reads, transparent huge pages set to madvise. Four VM
boots in control/folio/folio/control order, five rounds per boot; medians
within each boot, then medians across boots:

  Metric                            Order-0   Large folios    Change
  Warm sequential read (MiB/s)         15985          18861    +18.0%
  Warm random read (MiB/s)              5139           6087    +18.4%
  Write + fsync (MiB/s)                 2175           2368     +8.9%
  mmap page-touch, 50 passes (s)       1.955          1.433    -26.7%
  Cold sequential read (MiB/s)          3650           3448     -5.5%
  Cold-read task CPU (s/GiB)         0.1992         0.1363    -31.6%
  Write task CPU (s/GiB)             0.2408         0.1434    -40.5%

CPU figures are fio task user+system time per GiB, excluding host QEMU
CPU. All rounds are included; write + fsync throughput falls in the later
rounds of a boot on both kernels. The cold-read rounds of the two kernels
overlap (2612 to 3954 MiB/s order-0, 3122 to 3924 MiB/s with large
folios), so this is not a clear change in cold-read throughput. ntfsck
reported no errors after every boot.

v1: https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.com/
[1] https://lore.kernel.org/all/20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me/
[2] https://lore.kernel.org/all/20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me/
[3] https://lore.kernel.org/all/20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me/

Baolin Liu (9):
  ntfs: read compression units without the block device page cache
  ntfs: snapshot resident data for direct reads
  ntfs: allow vmalloc for large runlist backups
  ntfs: reset the bitmap search origin when abandoning an allocation
    hint
  ntfs: keep space for MFT growth during delayed allocation
  ntfs: serialize compression changes with file access
  ntfs: complete compressed reads at folio granularity
  ntfs: preserve large folios during compressed writes
  ntfs: enable large folios for ordinary files

 Documentation/filesystems/ntfs.rst |  37 ++++
 fs/ntfs/attrib.c                   |  14 +-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/compress.c                 | 329 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     |  28 ++-
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    |  20 +-
 fs/ntfs/lcnalloc.c                 |  27 ++-
 fs/ntfs/lcnalloc.h                 |  16 +-
 fs/ntfs/mft.c                      |  32 ++-
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 14 files changed, 339 insertions(+), 205 deletions(-)


base-commit: d885b1f17f3892fc1a065ddb7399d70e71b3c85e
-- 
2.53.0

