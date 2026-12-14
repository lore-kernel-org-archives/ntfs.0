Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226660;
	b=kEQDsfH4vYfaHtBSJ6QGWRIvdId4H8vFfGKpth8yNn39TTZLh0ag+E0xgTviJVmrlA9N
	 X8cbjTsCwdKpE05Yn52ExdjxGO0Ee9Y0UCvODSbzjccM/2lf2cKOe21QBRSDpB6SJUJxC
	 g66EroYO4rPWf7xirvlRTt9Q34bpsrTDrCkFhUz0Nl7mkDMLEp706FaZtX4WlImmTI+BZ
	 VzuOb8JmjgeC4xDWAGODfwzzRdUQtuHQ5mCmsW1NsOxLaEjo/7CDPgj2QEMkyzYUYcsd9
	 AaqMIJq0KLEaJTewTxQ5/8umEse0lMzxh+mFtuaEgJbF9oR6/6LTt34NO7q8Clef0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226660;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+sjl1Zce87bPfrFjLmY1dBWMu6cb2yI5A44qZy2fwtg=;
	b=fBd7EGGNau3NucnI71/MUyrRPVTUFHv+ABY5St4lJ/vR1yt10vTyppn5V+Li7ckzbge7
	 3/vsd3zK62EsMh3xpfhKdBLJZIKboEpl0fkA2zmEcxjSv6hnrAeZVgAx23rF64zhyiWx0
	 30QpqFY42FUDyJEIMPrAGPpAtef+3e34AiWaso0l2g2d+ep+SjEHQoj2285G8dOKi5u5Y
	 VJIiIdeR3lMXicEsAdhWDFFhosdHcGi96Yceipk1+sEF7/+fmViy6owfJiw78R41Zqw+P
	 vHaS2QSm/WIm6xDdWcq/slXlZ64T6QSqmXgbV+b7BawyThkEz0q0rDRzj3YPb+DEKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yvv8NNIX;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6691606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6691606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yvv8NNIX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+s
	jl1Zce87bPfrFjLmY1dBWMu6cb2yI5A44qZy2fwtg=; b=Yvv8NNIXUKAXs3Lcct
	TIF374vTWvHXukOgQSuI24SS6M4FdAt0yw0zaNa8aEEyds+rGfRFuuslwCkCBcM5
	m75f8PJefMRX7+5wV3JvbB5ot+WV5CvXOHAaSbNsMn+GlrIHO8aIkpx6qSJ74Vxe
	2tK05eO3o4ki8Tpzfk5i6S9og=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9iNgB9ro2RNOQ--.64028S2;
	Mon, 14 Dec 2026 13:37:20 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>
Subject: [PATCH v3 00/16] ntfs: add local trace events for filesystem-specific operations
Date: Mon, 14 Dec 2026 13:36:59 +0800
Message-Id: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3v9iNgB9ro2RNOQ--.64028S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW8XFW3Xr1fXF4rKrWkXrb_yoWrZr4kpF
	ZrC3s5tws3Jr4xtrZa9ayUtFy8uas3G3y7tr4jg34xZFn3XF18tF43Kw10vF95Cryfta4q
	vr4Uuw47uryUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piasUtUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RLmfmsfgJInrQAA3P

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

Changes since v2:

  - Rebase onto the updated ntfs-next. Keep the attribute expansion
    entry event in ntfs_attr_expand_locked() after the truncate refactor.
  - Pass the runlist pointer and run count directly to the allocation
    exit event. Initialize the count and clear the pointer after rollback;
    keep error checks and runlist reads inside the event.
  - Share one class for MFT mapping, allocation, free and write results.
    Derive identity and errors inside the class, and use u64/U64_MAX
    consistently for MFT record numbers.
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

 Documentation/filesystems/ntfs.rst |   67 ++
 fs/ntfs/Makefile                   |    5 +-
 fs/ntfs/attrib.c                   |   94 +-
 fs/ntfs/compress.c                 |   45 +-
 fs/ntfs/debug.c                    |    2 +
 fs/ntfs/dir.c                      |    2 +
 fs/ntfs/ea.c                       |   60 +-
 fs/ntfs/file.c                     |   60 +-
 fs/ntfs/index.c                    |   53 +-
 fs/ntfs/inode.c                    |   45 +-
 fs/ntfs/iomap.c                    |   11 +-
 fs/ntfs/lcnalloc.c                 |   54 +-
 fs/ntfs/logfile.c                  |   31 +-
 fs/ntfs/mft.c                      |   59 +-
 fs/ntfs/named_stream.c             |   36 +-
 fs/ntfs/namei.c                    |   11 +
 fs/ntfs/ntfs_trace.c               |    6 +
 fs/ntfs/ntfs_trace.h               | 1511 ++++++++++++++++++++++++++++
 fs/ntfs/super.c                    |   45 +-
 fs/ntfs/volume.h                   |   15 +-
 20 files changed, 2043 insertions(+), 169 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h


base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534

