Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113670;
	b=BEKlau+I6al7yiBaA51m7Hwg+wk9+xYfNOohVoXMzQr+3hpgjYazz73ONFpd4eOhiqya
	 fXQAnDM2ZPif86LDfXwwVZiGhP437wvzypSGh0sm7S3/IEqbxZhFm9bn8+JMuaef3X3v+
	 jHJSBG2dio9BlR6zw9w3oARw2dGfw9hmBaXAwqs57Etzl46U8WCqvJlUYEMldyFg89uNS
	 TG24EvyP0Z6poOuI+ctUIKCHi4Gc1cgngcIu0LEpNBMVmgXwTQieyS8yGjzS71wVxeEn3
	 xsGX9d99U2Gj8IAbKEq7xNXlZqzd9sJcI7B48hnJ6eovwxQmcWCxZJnVPNQ5er7nugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BYuHto4GtBXN3zEqngVj/qQSrsnZyfRXQPy+g8EIPFQ=;
	b=bTG5sMiCZAzG9RPJWumyoirlDehm/G7ff+6XAdVFF2FvD63woR0maMCGjgva0lsulF9l
	 SkmRFdFfET4VNqYyMSbagPhK+sTPsndXh/eiiYk4F4qkuvA3fdNzFra5hd7DeznLdAWvr
	 nA9llUiYBuP08g3Cxe+uMVeOIfHTWlaH1+C9nk3M8SLSVzK+ClTGRQn5vvq18CHYi02MI
	 b7F0GqZtTAtAyfyUeRNx0QKIJg/gFOl98mvWSG2+MRjk1d+liJSIPAR4SdtGcAd9IDKMF
	 daumG+zopCRNX/dgTuKu0kcy6bar5r8hYPjIxTE8Axn7JKMVnU67YkDesErRsuTwOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KsQgUCUu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873A2606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KsQgUCUu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=BY
	uHto4GtBXN3zEqngVj/qQSrsnZyfRXQPy+g8EIPFQ=; b=KsQgUCUumQcM2zF03U
	Ehnj9oFcagpG9vDytWpX88X+ENbd+HsF1bzDDL9ehPKvVfEwVDGlxaVd/7UKU0wF
	mlb2kYN1QM4fqfChWyjLI5BDvmr/6NUzp6YLxJA8/LqveXEt4xE8mTtXHMBWDvPm
	icvTYR/JXfOtxNdOOMeA998qU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S2;
	Tue, 01 Dec 2026 16:27:28 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 00/18] ntfs: add local trace events for data and metadata paths
Date: Tue,  1 Dec 2026 16:27:06 +0800
Message-Id: <20261201082724.1167008-1-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFWxur45Jry5KF4kCFW5Awb_yoW7AryfpF
	ZrCas5Kw1fJr4Ikrn2qF4Yqr10kas5J3y7tr4qg34xZFn5GF1vqFW8Kw18ZFy8AryftasF
	qr4UZw47Wry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi0D77UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RC7U2sOhPBz7wAA3c

From: Dandan Wu <wudandan@kylinos.cn>

NTFS has no subsystem-specific trace events to connect file requests to
attribute, directory-index and MFT activity. Generic iomap and writeback
events do not distinguish attributes sharing an MFT record, and
CONFIG_NTFS_DEBUG printk output is not a structured event interface.

Add 91 events covering data and metadata paths. Keep the definitions and
instantiation in fs/ntfs, following XFS's local trace layout. The event
categories are based on the XFS and ext4 trace headers in this base tree,
adapted to NTFS's attribute/MFT/index model:

  - file I/O, folios, readahead, mmap faults, direct-write completion,
    fsync, iomap results and writeback;
  - allocation/freeing, delayed-allocation reservations, fallocate,
    file size changes, cluster mapping and mapping-pair updates;
  - inode lookup/eviction/writeback, MFT allocation/freeing and I/O;
  - namespace requests, directory iteration, index lookup/update and
    index block I/O, splits and root reparenting;
  - attribute lookup/resizing/residency, named streams, EAs and LZNT1;
  - volume synchronization/flags, shutdown, errors and LogFile handling.

File and attribute events identify streams by device, MFT record number,
attribute type and raw UTF-16LE name. Reservation events include stream
identity where available and mark allocator releases without inode
context. MFT record events support extent inodes without VFS inode access.
Error paths avoid reading uninitialized mapping outputs or released
runlists, bios and folios. The documentation distinguishes requests,
results and asynchronous completion. No file data, EA values or index
keys are recorded. Event fields and output formats are not guaranteed
to remain compatible across kernel versions. Tools and scripts that
depend on them may need updating.

Apply the patches in order on ntfs-next at base commit
0d9dc4ba9089357938a32e2585a749d36a18b264. Patch 1 introduces the local
infrastructure with its first users; subsequent patches add event
families and call sites together. Patch 7 reuses the writepages class
introduced by patch 2. The final patch documents field interpretation
and collection. The 18 small patches retain separate functional areas
for review.

Validation on x86_64 with GCC 13:

  - All 17 code-patch trees passed W=1 builds, both as a tracing-enabled
    module object and built-in NTFS with tracing disabled (34 builds).
  - A freshly built kernel with built-in NTFS, tracing, WOF support and
    lockdep boots under QEMU TCG. Also built with WOF disabled and POSIX
    ACL support enabled.
  - The workload covers resident/buffered/direct/mmap I/O, writeback/fsync,
    sparse files, allocation/hole punch/collapse/insert/truncate, namespace
    operations and index growth/shrink, streams, EAs, LZNT1 compressed,
    zero and incompressible blocks, cache eviction, syncfs, ENOSPC,
    shutdown/fsync-EIO and invalid-volume error reporting.
  - All 91 retained events appear with no trace overruns/drops, unmatched
    observed enter/exit counts, kernel warnings or lockdep reports.
    Data comparisons and expected error checks pass. A field-value check
    verifies compression stored sizes of 4096, 0 and 65536 bytes for the
    workload's compressible, all-zero and incompressible 64 KiB blocks.
  - checkpatch code checks and clean-base sequential patch application
    pass. The existing F: fs/ntfs/ MAINTAINERS entry covers the new files.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>

Baolin Liu (1):
  ntfs: add local trace events for file I/O and fsync

Dandan Wu (17):
  ntfs: trace iomap mappings and writeback
  ntfs: trace cluster allocation and freeing
  ntfs: trace folio reads, readahead and direct I/O completion
  ntfs: trace file size changes and fallocate operations
  ntfs: trace inode lookup, eviction and metadata writeback
  ntfs: trace MFT record allocation and I/O
  ntfs: trace directory and namespace operations
  ntfs: trace attribute lookup, resizing and residency changes
  ntfs: trace cluster mapping and mapping-pair updates
  ntfs: trace delayed allocation reservation accounting
  ntfs: trace index lookup, updates and block splits
  ntfs: trace LZNT1 compressed reads and writes
  ntfs: trace volume synchronization, shutdown and errors
  ntfs: trace LogFile checking and emptying
  ntfs: trace named stream operations and validation
  ntfs: trace extended attribute get and set results
  ntfs: document trace event coverage and interpretation

 Documentation/filesystems/ntfs.rst |   50 +
 fs/ntfs/Makefile                   |    5 +-
 fs/ntfs/aops.c                     |   21 +-
 fs/ntfs/attrib.c                   |   97 +-
 fs/ntfs/compress.c                 |   50 +-
 fs/ntfs/debug.c                    |    2 +
 fs/ntfs/dir.c                      |    2 +
 fs/ntfs/ea.c                       |   60 +-
 fs/ntfs/file.c                     |   70 +-
 fs/ntfs/index.c                    |   53 +-
 fs/ntfs/inode.c                    |   42 +-
 fs/ntfs/iomap.c                    |   55 +-
 fs/ntfs/lcnalloc.c                 |   45 +-
 fs/ntfs/logfile.c                  |   31 +-
 fs/ntfs/mft.c                      |   74 +-
 fs/ntfs/named_stream.c             |   34 +-
 fs/ntfs/namei.c                    |   11 +
 fs/ntfs/ntfs_trace.c               |    9 +
 fs/ntfs/ntfs_trace.h               | 1644 ++++++++++++++++++++++++++++
 fs/ntfs/super.c                    |   40 +-
 20 files changed, 2220 insertions(+), 175 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h


base-commit: 0d9dc4ba9089357938a32e2585a749d36a18b264

