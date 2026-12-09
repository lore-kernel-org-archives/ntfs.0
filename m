Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783794;
	b=SefPfWvHCgPNBhB9o712oTcrC/1/o/ZTajJ+0x8EDpA0mLD83D/+eFcnBpK+XhWZlP/c
	 Beuf48YpO4l1BijZK05dUrawkccNBC/ONQRJ+iFde82x+11V7UP9dWyvJI7K+ufRCTAr2
	 xvcKv001PNr/y+pkZZijwYOk/bsnGhytVrx5iW8arqS7IKBeKJ8g0ycopmL58lrlGcopY
	 oGWLyIJQvuRQyBi2PdowojRzvxG61ceMcMP6PdeIKEiO8Nb7VxZzekWS7YKSmzuMila77
	 w0QmWmvyhrhuHSS85hKiUxXXoYEM3nYyI+faP/cGgZ6Y36Whokxy9Lt1k2PJiXNympQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wjS5Ek4OWrtTrB5iTwFH0Ml9TZ3rwIfbTAjDDkuq32Q=;
	b=ncyhCPLzfb2H17ykMKdZq+L6B4xamyvwun1AgxEWUtfXXF6mbw7Ni4LCjPod5cjJ6uDf
	 mBO2g19IIEoWdPhC+W6Th0bjTKNW9es+SkSnx5zy1mvyOpeOzkWjNWSeKQtCqaYYdsuBy
	 CJ55gAFhJM/+1BhtbaQcW+m/U7jvawVyR5KGE10Ir1/MZGHAzaPrm23mxRB4u7S0CdWnj
	 YY60AMnVH2nsti7Cv6Etq9O+gK2ZCzMk+UNFiRQNulB8WlYg1zFaVfGi5rLC6K9FafjzX
	 vgbIWgm342Y26ij+9hY4vZv9nQ4vznwOfpbZ/QSZCzsgABwXu3i4apQ12GvA/G+mnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IuPWSgE9;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6773D606A320
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6773D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IuPWSgE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=wj
	S5Ek4OWrtTrB5iTwFH0Ml9TZ3rwIfbTAjDDkuq32Q=; b=IuPWSgE9Um0G5n4SlE
	vnWn33wwrwGzwlW+CNU1FUaTThw+rotnO3Ap1lJND87Rf8k7jNYrG/owmOM0Idok
	35Ul7FWeLaOl4NNKQg0isbj75dXfHKQWbJtxBUZ5GApcbrVfRBo0qHUZK193VN2Y
	obnTJI91QdHEGtILhkl0JIfDA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S2;
	Wed, 09 Dec 2026 10:36:18 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>
Subject: [PATCH v2 00/16] ntfs: add local trace events for filesystem-specific operations
Date: Wed,  9 Dec 2026 10:35:54 +0800
Message-Id: <20261209023610.1469006-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW8XFW3XryxGr4DWF1rZwb_yoWrAr1Upr
	ZrCas5Kw1ftr4xtrZavw4UJFy8C3Z3G3y7tr1jg34xZrn5WF1rtFW3t3W0vF95CrySq34v
	vF4UZr47WryUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0WlkUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6gK4UGsYvqJ2PQAA3k

From: Dandan Wu <wudandan@kylinos.cn>

This series adds 76 local NTFS trace events to connect fsync and file
changes to cluster allocation, attributes, directory indices and MFT
activity. It also covers named streams, EAs, LZNT1 compression, volume
state and LogFile handling. Definitions and instantiation stay in
fs/ntfs, following XFS's local trace layout.

Ordinary buffered/direct I/O, iomap results and writeback progress use
the existing iomap and writeback events. Retained NTFS events provide
attribute/stream identity and filesystem-specific requests and results.
Namespace request events link device, parent MFT number and name to
attribute and index activity. They also cover attempts that fail inside
NTFS, before a successful-operation notification could be emitted.

Attribute and stream names are recorded as UTF-16LE bytes; dentry and EA
names are strings. File data, EA values and index keys are not recorded.
Event names and fields may change between kernel versions, so tracing
tools should check the running kernel's formats.

The series contains 15 code patches followed by a documentation patch,
based on ntfs-next at 0d9dc4ba9089357938a32e2585a749d36a18b264. Each code
patch adds its event definitions and call sites together.

Changes since v1:

  - Drop 15 events for ordinary read/write requests, iomap mappings,
    folio reads, readahead, mmap faults, direct-write completion and
    writepages. Remove the two patches dedicated to those paths.
  - Separate entry and exit layouts throughout the series. Entries
    carry request parameters; exits carry identity and results.
    Remove constant placeholder fields and repeated request parameters.
  - Place 64-bit fields before smaller fields across all event layouts,
    including dynamic-data locators, to avoid internal padding.
  - Move output dereferences, conditional values and conversions into
    the events. Guard mapping/allocation outputs on errors, while
    preserving values that must be saved before cleanup or mutation.
  - Trace stream creation through NTFS_IOC_STREAM_WRITE as well as
    pathname creation, immediately before attempting to add an absent
    attribute. Writes to existing streams do not emit creation events.
  - Update the documentation and commit descriptions for the reduced
    event set and revised field semantics.
  - Cover the MFT free error path and omit cached MFT mapping events.
    Clarify inode identifiers, event naming and name-filter limitations.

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

 Documentation/filesystems/ntfs.rst |   60 ++
 fs/ntfs/Makefile                   |    5 +-
 fs/ntfs/attrib.c                   |   94 +-
 fs/ntfs/compress.c                 |   45 +-
 fs/ntfs/debug.c                    |    2 +
 fs/ntfs/dir.c                      |    2 +
 fs/ntfs/ea.c                       |   60 +-
 fs/ntfs/file.c                     |   60 +-
 fs/ntfs/index.c                    |   53 +-
 fs/ntfs/inode.c                    |   46 +-
 fs/ntfs/iomap.c                    |    6 +-
 fs/ntfs/lcnalloc.c                 |   45 +-
 fs/ntfs/logfile.c                  |   31 +-
 fs/ntfs/mft.c                      |   59 +-
 fs/ntfs/named_stream.c             |   35 +-
 fs/ntfs/namei.c                    |   11 +
 fs/ntfs/ntfs_trace.c               |    6 +
 fs/ntfs/ntfs_trace.h               | 1524 ++++++++++++++++++++++++++++
 fs/ntfs/super.c                    |   39 +-
 19 files changed, 2027 insertions(+), 156 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h


base-commit: 0d9dc4ba9089357938a32e2585a749d36a18b264

