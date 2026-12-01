Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088791;
	b=0mijs0esWDDRVLQYfY8jaj+hG4ElmYALeteCNq9a/gd0AxIsJHWEgzDAdOeAzJGw6uR/
	 YQH278JGZ3RLimdDdo8mIjwhTv5cmkrFpLBIilNsAg5DsKBhzORTrC1I1FTpa3iMQpZwq
	 Um2bKZII/vgCuXhgOkbJFhAkE+bs8Tdy04H8b5nm49gN6IyxlVqIk6NWkZKXiYBPAsP/O
	 BxrusDcX9lfMDwkz08WJnFUxRKTJHktW9/h2fJQRVIqLTy5aTR4nS+jAZQnV4cPoH4UbI
	 tPb4AdlIrw1waT3GpHoDevdpYwo6U7iq7LmBtiNZw8TuafThf/3eSyMXwn2E5xgyUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088791;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B1ov24QhStzPe/HyyC0z1Tyo7tZ01hLWJn/G3ujc8UY=;
	b=nTclIkBTHM4IhAyJyAJ58ELPUFVVs1s3/QORBplj05LgLZdqUJxruOdVaWCqr7CT6xN5
	 Z0JlGNrJ1+fV5AiF9yG8asbAsvRvINavuhkEAOFxl57BzsS+ngaGr26uNWIlClrWFvWYC
	 cczvoNfJf7Gro6KhnLQAOcyTaDdP62cPUiNEhDEbw2MSXN52tuAc+rBK/+t3ONxcbzK4P
	 U1N9Zz93uS2n0dq3yiYXXKXAIKqXERrDbLv8jc9VbNYSydnrQRl/PL/r7eUdUva0YWXVv
	 3y4abJDRio8uR1V4NbFitoP1p11waodAo51uppHoLAxjxJCOFIlmBKDkbZATsGqDJXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4315B606A325
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 01:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4315B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 223c97a2ed2711f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:9ca6cdb5-d71e-4167-8168-5e0f41615fb8,IP:0,U
	RL:0,TC:0,Content:30,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:30
X-CID-META: VersionHash:7db8b62,CLOUDID:8dc6eec4481923336d40f4b106b155c1,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 223c97a2ed2711f19a56ed5b684f684d-20261201
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 565975207; Tue, 01 Dec 2026 09:32:55 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v4 0/6] ntfs: synchronize the in-memory size handling
Date: Tue,  1 Dec 2026 09:32:44 +0800
Message-Id: <20261201013250.503820-1-zenghongling@kylinos.cn>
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
  ntfs: mark the record dirtied by a resident write at iomap begin
  ntfs: roll back the size update when the attribute lookup fails
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path

 fs/ntfs/aops.c   |   3 +
 fs/ntfs/attrib.c |  49 ++++++++++++--
 fs/ntfs/file.c   |  11 ++-
 fs/ntfs/index.c   |   5 ++
 fs/ntfs/inode.c  | 166 +++++++++++++++++++++++++++++++++++++++++++--
 fs/ntfs/iomap.c  |  63 ++++++++++++++----
 6 files changed, 267 insertions(+), 30 deletions(-)

-- 
2.25.1
