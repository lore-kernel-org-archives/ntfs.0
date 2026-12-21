Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846769;
	b=mWXu+AHzfptdEZQUow22VY5k7Felqeg8F6vlXxynTY2IznYH5ezPOPvQz44SCxmVhlIv
	 HxD9TIAKIdVUFbXSeof+ljbTuoPdo2YAaNtExj/m8bLBfbzDgUPu8gTrz4s6tg4BBr2EH
	 TWfrgX3JSniSfBw/IJMKxJqG5RwUmqRh5jUqc88dgLPDaf9d4V842Nkb+5kas1viNTTlD
	 Pxckp2G0K0LZIR4KRLD8xkswTkfCTUafsra8tTocRx9s0/+HIRR9MqhmojKhBqG67O8Bv
	 a+z/80LNv8YfRHF324NuScj7nt8c+pFQSfzGVz0Z4cWU7ao+0dMAy0eP57OH2SsRSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=H9rjjRmXDZ16ayDm/CwQveCenD1gt2GjJDdPDhEbhAA=;
	b=Z69eF3ljOJb7xKerHxlVJSSszoPysyiSn8PRGeCa6YtuGXE8KoO3d5F7LBMpm8x9M8YJ
	 93Uyq1gSIJLzLwDFSevlyV5I0z26NFxVp4WJhpnp2x/r9SoPDL/kQcLnC0L6ITeeMgoNK
	 OnIgZI1xfXMbO+QpCSyEZEFgd5HMRNxYAWJvuUOgO5KR58jKMvZjiTzBNh1MRGKEMPy/8
	 AWE4M5iv0Gwo2/h6PvmRvtyubnbEcvGbNsEpRu4qdpubd99C5utUzpbLsyuTxU2DVAWaU
	 ACYD7RHKTgUzm8fEPBzzf+47/N/Tae6zkVFFgUsaBYD3WKuCS3ltMr08twF2oDh3rIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iu4TLIKd;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C482606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C482606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iu4TLIKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=H9
	rjjRmXDZ16ayDm/CwQveCenD1gt2GjJDdPDhEbhAA=; b=iu4TLIKdQ8LE5kHI4f
	pjuTlN+tlLp7rZWqKOyY7RqcyPAm/FRXOjDCd13RoUxaxvF+qph61cydPy03Bpvr
	ACS5Gll09FbR8ppE0Xw9EeuaoYVlEWeXgAiC1aGEXw/5gxAj4Hx4KB5+6ICUKzVn
	5eBk82aDqUOZfQhll9MdSLiqY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXmgrO9ihrF4NPMQ--.53469S2;
	Mon, 21 Dec 2026 17:52:15 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>
Subject: [PATCH v4 00/16] ntfs: add local trace events for filesystem-specific operations
Date: Mon, 21 Dec 2026 17:51:51 +0800
Message-Id: <20261221095207.2997647-1-dand_wu@163.com>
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
X-CM-TRANSID:PSgvCgDXmgrO9ihrF4NPMQ--.53469S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFykKrWUZFWkZw13JryDtrb_yoW7GF4Dpr
	Z7C3s5Kws3Jr4xtrsavw4jqFy09a93G3y7tr4UK34xZrn7WF18tF4xKw109F95Cryfta4q
	vr4j9w47WFyUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piaZXbUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6Q-VbWso9s-MXwAA33

From: Dandan Wu <wudandan@kylinos.cn>

This series adds 75 local NTFS trace events to connect fsync and file
changes to cluster allocation, attributes, directory indices and MFT
activity. It also covers named streams, EAs, LZNT1 compression, volume
state and LogFile handling. Definitions and instantiation stay in
fs/ntfs, following XFS's local trace layout.

Ordinary buffered/direct I/O, iomap results and writeback progress use
the existing iomap and writeback events. NTFS events provide attribute
and stream identity, filesystem-specific requests and results, and
namespace attempts that fail before a successful-operation notification.

Attribute and stream names are recorded as UTF-16LE bytes; dentry and EA
names are strings. File data, EA values and index keys are not recorded.
Event names and fields may change between kernel versions, so tracing
tools should check the running kernel's formats.

The series contains 15 code patches followed by a documentation patch,
based on ntfs-next at b327e561ac1e6a63d6a718ea05534089d68a1534. Each code
patch adds its event definitions and call sites together.

Changes since v3:

  - Mark cluster-free exits as rollback operations when they restore
    allocated bits, so exit-only tracing can distinguish restored space.
  - Share the inode error class with fsync exits and the volume error
    class with LogFile events, removing duplicate event classes.
  - Simplify MFT result events to take a volume, MFT number and errno.
  - Skip empty reservation releases and omit zero-count release events.
  - Move release-count, stream-validation and optional-context checks
    into event definitions with TP_CONDITION.
  - Document rollback counts and the omission of empty releases.

Changes since v2:

  - Rebase onto the updated ntfs-next. Keep the attribute expansion
    entry event in ntfs_attr_expand_locked() after the truncate refactor.
  - Pass the runlist pointer and run count directly to the allocation
    exit event. Initialize the count and clear the pointer after rollback;
    keep error checks and runlist reads inside the event.
  - Share one class for MFT mapping, allocation, free and write results.
    Use u64/U64_MAX consistently for MFT record numbers.
  - Trace the actual reservation counter decrease for releases and
    allocator resets, including releases clamped to zero.
  - Use int error consistently for status, with separate fields for
    successful byte and cluster counts.
  - Fold error policy and read-only state into ntfs_error, removing
    the duplicate ntfs_error_action event.
  - Trace MFT mapping and stream validation only on failure. Skip volume
    flag events when the requested state is unchanged.
  - Document reservation resets and the revised event semantics.

Changes since v1:

  - Drop 15 events covered by generic I/O and writeback tracing, reducing
    the series from 18 to 16 patches.
  - Separate entry and exit fields, order fields to avoid padding, and
    move output dereferences and conversions into the events.
  - Cover stream creation through NTFS_IOC_STREAM_WRITE, the MFT free
    error path, and omit cached MFT mapping events.
  - Clarify inode identifiers, event naming and name-filter limitations.

v3: https://lore.kernel.org/ntfs/20261214053715.1367049-1-dand_wu@163.com/

v2: https://lore.kernel.org/ntfs/20261209023610.1469006-1-dand_wu@163.com/

Baolin Liu (1):
  ntfs: add local trace events for fsync

Dandan Wu (15):
  ntfs: trace cluster allocation and freeing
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

 Documentation/filesystems/ntfs.rst |   70 ++
 fs/ntfs/Makefile                   |    5 +-
 fs/ntfs/attrib.c                   |   91 +-
 fs/ntfs/compress.c                 |   45 +-
 fs/ntfs/debug.c                    |    2 +
 fs/ntfs/dir.c                      |    2 +
 fs/ntfs/ea.c                       |   60 +-
 fs/ntfs/file.c                     |   60 +-
 fs/ntfs/index.c                    |   52 +-
 fs/ntfs/inode.c                    |   47 +-
 fs/ntfs/iomap.c                    |   11 +-
 fs/ntfs/lcnalloc.c                 |   53 +-
 fs/ntfs/logfile.c                  |   31 +-
 fs/ntfs/mft.c                      |   59 +-
 fs/ntfs/named_stream.c             |   35 +-
 fs/ntfs/namei.c                    |   11 +
 fs/ntfs/ntfs_trace.c               |    6 +
 fs/ntfs/ntfs_trace.h               | 1469 ++++++++++++++++++++++++++++
 fs/ntfs/super.c                    |   45 +-
 fs/ntfs/volume.h                   |   21 +-
 20 files changed, 2006 insertions(+), 169 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h


base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534

