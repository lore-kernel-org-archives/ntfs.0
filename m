Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006884;
	b=UGKhtKKzO4aiNQDjzXiW5jVXJP1+tHNXblrjrH2RgR5WHsDBFdfpLYq1EEU1TXrCJ3r9
	 ewGL1FZz0W+MnpLeeVfUIybFWPGJTiZDXbSCwi0VF+XQ8s6A7D2Yhb3w68V0Stcl8nAt0
	 YwSntA3iuQ2J2X44pScmL4aMXygjW8jsrQJZe+UWztAkZ9RoQxRxw2TpDcfJJ4zTWmqyI
	 J7CyiS7FCzklAMlXwIgC4fwG+6EiMnq1YxwH8dxBS7FABSM8n2spgQ/GgPDecMnqb0rJp
	 n19khZwH0tscik9ABrI4CBZ/MDloZiaJb1LFvl6/EZKncbzCeGaZQ5eNxr3+4QKMRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006884;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BM/wELZ/M1nkdSVCYfp1Vrax9fmNTp5nIONNd1xTwro=;
	b=L/rJoAEoaK8PDjwTKC8AfSCYvmZGoeQQfski1PY2DaQY8+pUEZuPIgNnwRUE81AyvGD+
	 u9sLoLG71bXECEQSRhdmmjp7xf/ueX5PRQMCvEiZyjaOgeMvM+D3CW5Hj9OhtzYy+VJcX
	 8LLGuwQLAmjG5tzl8v56qG6eojsWGLwlAJIMrqtjyhQRCoIvpy5SvMc7rc2BAMmTopkMR
	 NTyUFE1ggrhPmoF8YSsQ/r5AoiAXmQMgorjt0QqTr3xFU7r6w3Cait2xV5H/NJ170HY80
	 KKZEWG7kqdrBKtiKMeT63HG2CQeEW3QmLZ1NIcotR97ss0q6AwCHj/euaACrg15IZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED72606A333
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED72606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0de8dee0fe9911f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:dfd4a921-7200-42cd-b246-fbdbd4b2b53a,IP:0,U
	RL:0,TC:0,Content:38,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:38
X-CID-META: VersionHash:7db8b62,CLOUDID:44e96fa5ad1afa6fd37b06b208be2034,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:4|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0de8dee0fe9911f19a56ed5b684f684d-20261223
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 384938283; Wed, 23 Dec 2026 14:21:14 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH 0/5] ntfs: publish the in-memory sizes under size_lock
Date: Wed, 23 Dec 2026 14:21:06 +0800
Message-Id: <20261223062110.1942113-1-zenghongling@kylinos.cn>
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

The in-memory size fields of an ntfs inode - data_size, initialized_size,
allocated_size and the compressed size - are meant to be protected by
size_lock, but the iomap readers and the runtime writers reach them without
the lock in several paths, and the mmap write fault path extends
initialized_size without the MFT record lock every other caller of
ntfs_attr_set_initialized_size() holds.

This is that protocol work, split out of the previous series, "ntfs:
synchronize the in-memory size handling".  The patch that rolled back an
attribute left extended by a failed write, which was 1/6 there, is not
included: it needs work on the attribute page cache and on the extent a
writeback pass caches across folios, and keeping four reviewed patches
waiting on it gained nothing.  It will be posted as a series of its own on
top of this one.

Patches 1, 3 and 4 are byte for byte what was reviewed before, so their
Reviewed-by tags carry over.  Patch 2 drops the hunks inside
ntfs_enlarge_attribute(), which belonged to that rollback; removing them
only shrinks what that patch does, but say the word if you would rather
look at it again.  Patch 5 extracts the size trim ntfs_write_rollback()
performs and states what its caller must hold and have already dropped,
without changing behaviour.

Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: no
lockdep or BUG reports, and no data lost on re-read after dropping the page
cache.  Compile-tested on x86_64 and um with W=1.

Hongling Zeng (5):
  ntfs: read initialized_size under size_lock in the iomap paths
  ntfs: update the in-memory sizes under the size lock
  ntfs: serialize the mmap write fault initialized size update
  ntfs: read initialized_size under size_lock in the mmap prepare path
  ntfs: factor the size trim out of ntfs_write_rollback()

 fs/ntfs/aops.c   |  13 ++++--
 fs/ntfs/attrib.c | 108 +++++++++++++++++++++++++++++++++++--------
 fs/ntfs/attrib.h |   3 +-
 fs/ntfs/ea.c     |   3 ++
 fs/ntfs/file.c   |  32 ++++++-------
 fs/ntfs/index.c  |   5 ++
 fs/ntfs/iomap.c  | 118 ++++++++++++++++++++++++++++++++++++-----------
 7 files changed, 214 insertions(+), 68 deletions(-)


base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244
-- 
2.25.1

