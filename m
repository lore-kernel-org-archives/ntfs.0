Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270775;
	b=KsCLXCeWT6HCEz7OBwwK1mcpUSZaGUItUosTqQXHz+AWvFVffKljEOBAIHkO+CaJIa5W
	 YJeHrJ79EcxE7qXY9XQ8QtV6Oylt2BbyADRLZH33vm03GNmPOM1y5HtamgpuoE1yywxBx
	 NG9FJ6CEy6Dxd9Bz3+bDW2FhbaSuN4XsWj4EVI592ZpxetOY6Gt5ziLQZ6G9eI8VCD09F
	 CTsAdXYHrO3wi8dggIbzzoOWoeNo/kI1XbyesWGQsMiM12X/JjGYZ+C3dtil45PtuKtUM
	 kwPgsLibZXbMB/0rRcQ2h8dxaCSzfjCeY5ZmbXhzL2Y5q6MFkYs1vq8f6+s+Wd5M83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270775;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=aezvGkLZ5AZtzGDiG+nbstFEcrN7B411azQMOigpWd4=;
	b=peH39m3QwspM18XBEvPxpK/U/gLJ0CeUyxi4z3jrJzgTL+w4q6cE1SXRfCHfo51jWcKZ
	 gG5+6b/HChQQjjdoDuUJJNtIg0xZew1Lcqpq+y5BxmHsUYqTqEQMpUq01QpjMqGiOOl4t
	 QXpq5Km+LxNYYbswyOdVx0WNQilRSy1Cpv4nDYvph65ovMupRS8MYqX+ibljB+qUKND3u
	 OV8svcO6L7Ov0mVyReFkQzc7ZadvNTqPYkQyXRuMF+QNJ+bZd/JPYJ8y6bz5nsbcUlrso
	 XlZSBxF6lilgk7KoVjTsKkH3bsNPk78R4EHBQHaag49J5kKkOx8TDYUQjANr4P6jVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iiYMEZ5c;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E32606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iiYMEZ5c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ae
	zvGkLZ5AZtzGDiG+nbstFEcrN7B411azQMOigpWd4=; b=iiYMEZ5cLkFvnI9O/V
	B5CtLOnQqEy+6r2y9LXgSx9HYMm8NLyAvdlilW3tfTdUNN41Rdn/fW22XwKC84qQ
	2ErQSJ9YoFJqbHeX7FbD6KDSb90fTTz9gN2JC0EYf11ux+QQpu0w+zU3ZsfHDzz0
	vSYYjNYUxoPd3OA48UAMesLQU=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S2;
	Thu, 03 Dec 2026 12:06:03 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 00/13] ntfs: add large folio support for ordinary files
Date: Thu,  3 Dec 2026 12:03:39 +0800
Message-ID: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFW5KryDur15Jr15ZF4fXwb_yoW7uF1rpF
	ZxCrn3tF18XryFy39Fkw1jgr48ZFZ3JF4UX3WYgr17tFn5J3WYqFWkK3WkZFW8CrZ3X3yD
	Zw4UW347uFyYvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnhL8UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gvDjmsQ6qsIbAAA3y

From: Baolin Liu <liubaolin@kylinos.cn>

This series enables large page-cache folios for ordinary, unnamed NTFS
regular-file data streams through iomap. It applies to ntfs-next at
f674e4b6c315 ("ntfs: serialize export parent reconstruction"), fetched on
26 November 2026, with no additional prerequisite patches.

Large folios require CONFIG_TRANSPARENT_HUGEPAGE; order-0 fallback remains
available. The policy excludes metadata, SYSTEM-marked files, directories,
named/internal streams, MST-protected data, encrypted files and files
already using native or WOF compression when initialized. It covers new
files, O_TMPFILE files and resident files that grow nonresident.

Empty files can change native compression while retaining their original
folio policy. Prepare compressed reads and writes for this case, including
folios spanning compression units. Retained VMAs can still read; writes
through retained shared writable VMAs fault with SIGBUS. New mmap requests
for compressed files remain unsupported.

Patches 1-8 fix writeback, cache-coherency, locking and space-accounting
issues found during validation without large folios. Patch 8 keeps 2% of
the volume, capped at 4096 clusters, for MFT, MFT bitmap and attribute-list
growth. This reduces f_bavail and data capacity, including for root, and
is separate from MFT zone placement. Patches 9-12 handle compression
switching, folio I/O and EOF within a base page. Patch 13 enables large
folios and documents the scope.

Performance measurements compare an order-0 kernel based on 8a27d1f43f1b
with a large-folio-enabled build of the same base. The setup was x86-64
KVM (2 vCPUs, 3 GiB RAM), NVMe-backed raw images on host ext4, 512-byte
NTFS clusters and 1 GiB files. fio 3.41 used one buffered psync worker,
1 MiB sequential I/O and 4 KiB random reads. Tracing was disabled during
timing.

The mixed workload used four VM boots in control/folio/folio/control
order, with five rounds per boot. Values are medians within each boot,
then medians across boots:

  Metric                            Order-0   Large folios    Change
  Warm sequential read (MiB/s)         16012          18616    +16.3%
  Warm random read (MiB/s)              5098           6265    +22.9%
  Write + fsync (MiB/s)                 2449           2691     +9.9%
  mmap page-touch, 50 passes (s)       1.689          1.460    -13.6%
  Cold sequential read (MiB/s)          3489           3382     -3.1%
  Cold-read task CPU (s/GiB)         0.1295         0.0655    -49.4%
  Write task CPU (s/GiB)             0.1550         0.0655    -57.7%

CPU figures are fio task user+system time per GiB, excluding host QEMU
CPU. A follow-up cold-read-only comparison reused the same read-only
image across eight boots (ABBA + BAAB, five rounds per boot). Throughput
was 3568 versus 3619 MiB/s (+1.4%, broadly unchanged), while task CPU
fell from 0.1260 to 0.0655 s/GiB (-48.0%). All boots, including one slow
control boot, are included. These measurements show lower task CPU cost
and gains in cached reads and writes under this VM-backed storage setup;
they do not establish a general cold-read throughput improvement.

Offline consistency checks used ntfsck from ntfsprogs-plus. The x86
guests invoked it as fsck.ntfs -n after unmounting the test volumes.

Functional and regression tests used the same source trees as this
series and its control:

  - W=1 fs/ntfs builds at every patch boundary with debug and minimal
    configurations; full x86-64 and ARM64 64 KiB-page kernel builds.
  - x86-64 KVM: 111 data comparisons and ten offline consistency checks
    passed.
  - ARM64 TCG with 64 KiB base pages: 136 checks, ten compressed EOF
    cases and three offline consistency checks passed; observed folio
    orders 1-6.
  - Six complete x86-64 KVM xfstests auto runs with identical kernel
    configurations and xfstests v2025.11.04-10-gdf376ed02:

    Cluster   Control pass/fail/notrun   Series pass/fail/notrun
    512 B     306 / 45 / 212             308 / 43 / 212
    4 KiB     309 / 45 / 209             309 / 45 / 209
    64 KiB    307 / 45 / 211             307 / 45 / 211

The control includes patches 1-8, so the auto comparison isolates patches
9-13. All 563 selected tests completed per run, retaining the appliance's
210 default exclusions and adding none. There were no new failures or
notruns, and notrun reasons matched.

Existing failures include consistency errors reported by ntfsck on the
scratch filesystem. ARM64 testing did not cover 512 MiB PMD collapse and
still reported the existing MFT extent-record diagnostic on 512-byte
clusters. Some x86 guests reported root ext4/vda I/O errors after
power-down.

Baolin Liu (13):
  ntfs: limit writeback allocation to the dirty range
  ntfs: read compression units without the block device page cache
  ntfs: snapshot resident data for direct reads
  ntfs: allow vmalloc for large runlist backups
  ntfs: preserve delalloc reservations when allocating holes
  ntfs: serialize delalloc reservations with cluster allocation
  ntfs: respect space reservations when writing compressed data
  ntfs: keep space for MFT growth during delayed allocation
  ntfs: serialize compression changes with file access
  ntfs: complete compressed reads at folio granularity
  ntfs: stop compressed reads at EOF within a base page
  ntfs: preserve large folios during compressed writes
  ntfs: enable large folios for ordinary files

 Documentation/filesystems/ntfs.rst |  34 ++++
 fs/ntfs/attrib.c                   |  15 +-
 fs/ntfs/attrlist.c                 |   2 +-
 fs/ntfs/compress.c                 | 317 +++++++++++++++--------------
 fs/ntfs/ea.c                       |   7 +
 fs/ntfs/file.c                     |  26 ++-
 fs/ntfs/inode.c                    |  10 +
 fs/ntfs/iomap.c                    |  43 +++-
 fs/ntfs/lcnalloc.c                 |  18 +-
 fs/ntfs/lcnalloc.h                 |  13 +-
 fs/ntfs/mft.c                      |   7 +-
 fs/ntfs/ntfs_codec.h               |   2 +-
 fs/ntfs/super.c                    |  18 +-
 fs/ntfs/volume.h                   |   2 +
 14 files changed, 317 insertions(+), 197 deletions(-)


base-commit: f674e4b6c315ebe742d08af80659386992d58ce9

