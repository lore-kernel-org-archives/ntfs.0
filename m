Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190087;
	b=ethJrvczsKvjpoyajWLYSqxZEGz++fbH5Qx5xHBqho9k9XcJC1lzIQVwa+S304NCkG7P
	 4IrJcRRGYVRa1CFP+HBrGhlUYJayg910j83DprihFI9Lyz9OR55ldsEr3tLG8KlWbnhqT
	 jpzGpc+cuyI0sUO74lVpMPacYixmb1tM+NMq6Oa3AQ+B6umlqKnhHWx0/pQnnwa+AiQAx
	 /pBPtVy6Aso+pT79B5whuRNcgnlXLj8WNehSLJerJfSxj7Wvfb09KX0/SG2aM6whmDrSZ
	 0tAShP0K9GmLOyN/9thk5+RO5Sy2riJEjIJ8GkqTUEwygIF2puhSS+vxQ+FwRbtvDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190087;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wjTY/2evbq6zBOC5u09I5DmoAVwho5yU65zfUxWUGgo=;
	b=18cHeHnb575/Nf9/0We5yptLOtwNrrbByCD0jho2nuCotVsyJudW1q8B+We9fx5M9Olk
	 iRRscUMtKsyZA/OMHJxbwoBUqPgc4ss4Vcr39jrDv6I9puTMmYL3fcl7eZ6xHch3GhLY/
	 /w9lq9IWAwj0xlJHJkOnJCxa7rrwOGumQsCJs8Q5yp4qHblyGauu5zEV1wc3pdv0XY6pG
	 yzTwZlFuvk930RAJX5F67t1Mh1VYN3Y4/LR7F5oUcs0ukR9kniGu3ucz1M+1XeSKhvauZ
	 hab4ffyJM0BsonVdk2dmLpLXXRVjMNZE/KQ4q19Hvi97NS35medMFC0r2qcCmvGAAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA9E606A323
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 05:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA9E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: fe3f06c2ee1211f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ce687f3c-7c33-424d-b428-895c32202788,IP:0,U
	RL:0,TC:0,Content:29,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:29
X-CID-META: VersionHash:7db8b62,CLOUDID:172f0e2ef209bc73ba8356fc4c10c1ed,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fe3f06c2ee1211f19a56ed5b684f684d-20261202
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2001105080; Wed, 02 Dec 2026 13:41:16 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v6 0/6] ntfs: synchronize the in-memory size handling
Date: Wed,  2 Dec 2026 13:41:06 +0800
Message-Id: <20261202054112.1138977-1-zenghongling@kylinos.cn>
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

This series is based on ntfs-next.

Compile-tested on x86_64.

Changes in v6:

- 1/6: trim the comments (Hyunchul Lee).

- 2/6: snapshot the old allocation only for a non-resident attribute;
  a resident allocated_size counts bytes, not clusters. The whole
  series carries Hyunchul's reviewed-by.

Changes in v5:

- 0002: roll the sizes back with __ntfs_attr_truncate_vfs() and
  ntfs_attr_set_data_size(): only the clusters the failed write
  allocated are freed, the allocation that predates the write is
  preserved (Hyunchul Lee).

- 0001: carry the inode of the record the lookup found in
  iomap->private, and mark that record dirty in iomap_end, after
  the data is copied, so a write that failed before copying
  anything leaves an unchanged record alone. Point the Fixes tag
  at 5aec1efb11ab, the commit that dropped the extent record
  dirtying (Hyunchul Lee).

- Trim the comments across the series (Hyunchul Lee).

Changes in v4:

- 0002: leave the folios beyond the old EOF in place when rolling
  back an internal attribute: its callers hold the base mft record
  lock there, which the folio locks of truncate_setsize() would
  invert against. Recompute the modified flag after the rollback,
  so a failed write the rollback restored completely does not
  update the base file times of a named stream.

Changes in v3:

- Rebased onto the rewritten ntfs-next tip.

- 0004: merge the i_size_write() upstream added to
  ntfs_ir_reparent(), kept outside size_lock like the other
  i_size_write() calls.

Changes in v2:

- 0002: defer the non-resident rollback to
  ntfs_inode_attr_pwrite(), which truncates without mrec_lock held,
  avoiding a deadlock with writeback.

- 0003: reuse the first initialized_size snapshot in the length
  adjustment, and take size_lock in ntfs_iomap_read_end_io()
  (Hyunchul Lee).

- 0004: hold size_lock across the index root size updates in
  ntfs_ir_reparent().

Hongling Zeng (6):
  ntfs: mark the record dirtied by a resident write in iomap_end
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path

 fs/ntfs/aops.c   |   3 +
 fs/ntfs/attrib.c |  49 ++++++++++++++--
 fs/ntfs/file.c   |  11 +++-
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/inode.c  | 143 ++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/iomap.c  |  67 +++++++++++++++++-----
 6 files changed, 244 insertions(+), 34 deletions(-)

-- 
2.25.1

