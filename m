Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001416;
	b=0INkVnhHDwSaz2zQVNn5NwmPRQuRfCCDGYKF+apq5XcLo6BnjnOru7gJoMtrkFpx73hX
	 VE3i2F4NLNFqcGpe/GHnAa1IAfv+uUQ0Vvf4xYNll3c3Ry9g0q+u/7EN0NshBKcYthMRi
	 ZOGJlC1eSyKh6qlIdfTyFivpq85ImWIeUFHzwmkgkcu3nGYVwz8pz4V8sfgrDD5Se6R3O
	 FWkeAxO+S/OcbA+Lw5y5rvM7GifyFGKm49IWvQ+1c/P78gxR8YyVboUdSp3WL3SlJ7DQV
	 ycZXGhHxUHNJMIl3rxTsWuvGY24d2Rny1z3SMscjha0PYhQ9lxVam1usi7jmIlGdbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001416;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUOzdGDd151CMJZFj9PQFaYQh/rvFNCz5XccwVpbb1w=;
	b=tXMMeTcmlg1Vgy3aQCYqvZJurx1U6fsRjd9RX+kozhO/JmFswpowtuqjGrg9ve8RchvV
	 O/yhAfcyX6+APeV7qdBtQUv1gmvmP9ji0B4o7svgvD1rYN4VZdmk6NyXav6c1squnsd9t
	 otkatffJdvR5ahOZvqFIIibbnWDVCPweaewsSeG2YQ6cS5WBR0cj+zRtAbptURppOiFIt
	 7kdFcGhn4QaxVgUwXXNB0hMZEXSlcUIwGQzNwgQFzLqbLg/x9jKm2qetBhIgbAI2cQDGn
	 xK+lIzFTXGT4PsBGgQ+zZ522S5aIKAS6s/aZPtzopxyBXz0Fos2JhwCRiUEfptaw3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39562606A327
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 01:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39562606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b1fce6b6ec5b11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:50ad3626-34f8-4df7-93bb-e216872fd725,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:6a9110b9ce1b4b8f21be81b680d229eb,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b1fce6b6ec5b11f19a56ed5b684f684d-20261130
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1652435890; Mon, 30 Nov 2026 09:16:39 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v2 0/6] ntfs: synchronize the in-memory size handling
Date: Mon, 30 Nov 2026 09:16:29 +0800
Message-Id: <20261130011635.18589-1-zenghongling@kylinos.cn>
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

The in-memory size fields of an ntfs inode - data_size,
initialized_size, allocated_size and the compressed size - are
meant to be protected by size_lock, but the iomap readers and the
runtime writers reach them without the lock in several paths, and
the mmap write fault path extends initialized_size without the MFT
record lock every other caller of ntfs_attr_set_initialized_size()
holds.

The first two patches fix bugs found while auditing those paths: a
resident write whose data can land in an extent record that is
never marked dirty, and a failed write that leaves the attribute
extended. The remaining four close the races: the iomap paths
take a coherent snapshot of initialized_size, the writers publish
the sizes under size_lock, the fault path is serialized with the
MFT record lock, and the mmap prepare path reads initialized_size
under the size lock.

Compile-tested on x86_64.

Changes in v2:

- 0002: a non-resident attribute rollback would have to truncate the
  page cache beyond the old EOF under mrec_lock, which can deadlock
  with writeback. Defer the rollback to ntfs_inode_attr_pwrite(),
  which releases mrec_lock first and then follows ntfs_setattr_size():
  truncate_setsize() outside the lock, __ntfs_attr_truncate_vfs()
  under it.

- 0003: reuse the initialized_size snapshot taken for the unwritten
  mapping decision in the length adjustment of
  ntfs_read_iomap_begin_non_resident() instead of taking a second
  snapshot, so the type and the length of a mapped extent cannot be
  decided against different boundaries.  Also take the
  size_lock in ntfs_iomap_read_end_io(), whose unlocked
  initialized_size read in the bio completion path can tear on 32-bit
  builds (Hyunchul Lee).

- 0004: hold size_lock across the index root size updates in
  ntfs_ir_reparent() so the reparent path publishes the sizes under
  the lock like the other resident resize paths.

Hongling Zeng (6):
  ntfs: mark the record dirtied by a resident write at iomap begin
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path

 fs/ntfs/aops.c   |   3 +
 fs/ntfs/attrib.c |  49 ++++++++++++--
 fs/ntfs/file.c   |  11 +++-
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  | 163 +++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/iomap.c  |  63 ++++++++++++++----
 6 files changed, 264 insertions(+), 30 deletions(-)

-- 
2.25.1

