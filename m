Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095712;
	b=3eGIQp3TLIGx4hSLYSHwsFHEjYNrIxNZ6Yb1f+P58hlNrdtFhyz1vSOE1vYju73xsaub
	 uJJAO+qAApnzCTOZlLE//iwXYbEzAe/02akQbWL8/gLfwnw/RSEZf3+nTx1VFdhLURzvs
	 31HQfVSifzWSlnXeuz72jVh75SrJ9wuO0FFBf+vGdUyklu4XxXtcU7TMwtSyqXIpzJqi3
	 blUdR4PZzDen2cFpzqZYa8wTU0xZ1cIP6tiNaiK4gKKEt467es2OCyHVcKi+S+H6eJQL/
	 6EnIFnHqQ9bzMgD0m+X/Dwgi55NY5sdi9oyuzRAzGbS95YkXe3NTiQREEmYHrFUr0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095712;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3PhhCmCRssIHaGF8NnMfnlQU/6zG6y7bRUbfz1HbczE=;
	b=dxE4GchZPm7bv1yN6EQzHNHv2a3JAafuwxXlaHjBphkaWLHDfGRfztHOmIgK9R4uSB99
	 g5BQsZcY76tw++FjTfss5ymFdiYTxvlfa6LIGKgUzTGBzQAqWGw6/u6d2HRfS52rKCPty
	 N8kUBqWELPg3sjc6QtfZqeE4FG0a8+XJpeebyR4CATKsQb8wthbOwzByM2D+1rhcqSstr
	 NcJa5y2kO+SutfXzfKWIsyk+YsIr+VmQbRNM4APM4dJyWxJYyPhxPu70E060WvQtdcR2F
	 LSKw9wdGiKDLVFpsHMJuxaxoT0h0KIuh42e0HGvAwYyJXmnPGpMwpsuVm+EMTddnicw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKmQ+3XF;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5B5606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKmQ+3XF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3P
	hhCmCRssIHaGF8NnMfnlQU/6zG6y7bRUbfz1HbczE=; b=NKmQ+3XFYRn/lWnTGQ
	Lh0ylobypfPxBcg3wtXN+pyf1gAvPYVW57+dOd90SNUWq1gJZU9EmHsnpVeJO0wy
	Q1W7znsaU3hjp5G0XWSheruuBBLWZjmfxRA0E2/U233k1p62WbF53c2kJA6T46JW
	3gGUrefb0q62LJTS/PkT4D5zU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3v7tNwyxrfMVwNg--.18864S2;
	Thu, 24 Dec 2026 15:01:35 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>
Subject: [PATCH v5 00/16] ntfs: add local trace events for filesystem-specific operations
Date: Thu, 24 Dec 2026 15:01:06 +0800
Message-Id: <20261224070122.1439722-1-dand_wu@163.com>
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
X-CM-TRANSID:QCgvCgD3v7tNwyxrfMVwNg--.18864S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW8XFW3Xr1fXr18Zw1kZrb_yoW5KFy5pF
	ZrCF95tw13tr4xtrZ2v3yUJFy0kas3G3y2qr4jg34xXrn7WF18JFWxK3W0vFykAry3K34v
	vF4UZw47Wry5ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piOeOPUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hDqgmssw1C-xAAA39

From: Dandan Wu <wudandan@kylinos.cn>

This series adds 76 local NTFS trace events to connect fsync and file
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
based on ntfs-next at ac9b790b8ed2d225382caa0d815b68bcdf4bac1e. Each code
patch adds its event definitions and call sites together.

Validated with W=1 x86-64 built-in/module, tracing-disabled and x86-32
builds. QEMU tests exercised all 76 events, including write rollback,
MFT errors and volume dirty-bit transitions.

Changes since v4:

  - Trace attribute truncation and data-size updates during failed or
    short extending writes. Reuse the truncate events and share a class
    for initialized-size and data-size results.
  - Share the LZNT1 read/write entry event class.
  - Strip trailing newlines from the format recorded by ntfs_error.
  - Capture old and new volume flags under mrec_lock so dirty-bit changes
    driven by the volume error state are visible.
  - Rebase onto the current ntfs-next and update the event documentation.

v4: https://lore.kernel.org/ntfs/20261221095207.2997647-1-dand_wu@163.com/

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

 Documentation/filesystems/ntfs.rst |   77 ++
 fs/ntfs/Makefile                   |    5 +-
 fs/ntfs/attrib.c                   |  121 ++-
 fs/ntfs/compress.c                 |   46 +-
 fs/ntfs/debug.c                    |    2 +
 fs/ntfs/dir.c                      |    2 +
 fs/ntfs/ea.c                       |   60 +-
 fs/ntfs/file.c                     |   58 +-
 fs/ntfs/index.c                    |   52 +-
 fs/ntfs/inode.c                    |   47 +-
 fs/ntfs/iomap.c                    |   11 +-
 fs/ntfs/lcnalloc.c                 |   53 +-
 fs/ntfs/logfile.c                  |   31 +-
 fs/ntfs/mft.c                      |   64 +-
 fs/ntfs/named_stream.c             |   35 +-
 fs/ntfs/namei.c                    |   11 +
 fs/ntfs/ntfs_trace.c               |    6 +
 fs/ntfs/ntfs_trace.h               | 1471 ++++++++++++++++++++++++++++
 fs/ntfs/super.c                    |   53 +-
 fs/ntfs/volume.h                   |   21 +-
 20 files changed, 2043 insertions(+), 183 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h


base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e

