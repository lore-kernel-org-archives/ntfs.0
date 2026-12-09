Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796790;
	b=uZRtVyFUCBBdap8ZLkgoeAhgmyA0rkNUOA11sWopR1ekVJ3DGCJJwpNGtj0mx7x3SniM
	 UamLnhubIwoE4RwBK4Nh8xyRwCESqZqdpb+0J9aHKIA8OEWC29LBa6fN7daMvohmt2tk5
	 QCTC+KgRMtyc9rOHUws67GP8lnYUBvhhY0vMaaz1WiF3qe4CII8KTgbiMMy6Vv3DefeN0
	 PI9zxKp16K0YiTQqfBOncGheaU/i3LM56ozUKCU5fCGUsjLNjB9GMchyQaCE/xAqg3Kdt
	 pdJct6RmU6GisBWqvWk6KPsXT6W8CE3MKJyO1gXs6F4/mcKc+5Nwal4RIsS4W2SnUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796790;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rChckv4Lcbie/Vmt4hH/6dtqXXNVPFq+om73H+edgeU=;
	b=nJqY7fbqVvnKeXyp77Iikzv2pKNzouOI0IiAMP6VgfAXvPdWaOqFPO+LZAg3MJKzWEWP
	 hxCdR9DZCFQ0/Z4OeOX+6iHs3/IMfUWDyeN4zzi6zpIurxpSHB6Qkh5SVB6eqkAQLJC1F
	 xDiGSAPsPMVxtfGgqSybblOGdi6AvJfFs1BdtCr5NOnD9J6zA3OBt5dx5hTA/BgKFH9LR
	 4ozH1KEQfqdsT9riXmLQg2FpH0V4rV9Av8+34ul4+hx2wy03uro8IyaEQpUYtf2R1AL6G
	 qY+EVSgGj/dmJU5L4JNUB5yht34Jfq3wMNBIkTGctboqJjFFt2eMShm1yLo1EG5qYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=brhbM2ey;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4BD606A33C
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 06:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4BD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=brhbM2ey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=rC
	hckv4Lcbie/Vmt4hH/6dtqXXNVPFq+om73H+edgeU=; b=brhbM2eyVULBU85rs0
	bhWUHuKiZk5V311MzC6kY15D8i5zYunDC9q8TwSQ8r1Ytaw9DvKeH6sZ0kTLDFgU
	Y8Xff/9r/gKLmvO54/L9L8EPa/+Lx0ss7aURoEB+FfPhiaI8GyWZo9aEHR5x7kuw
	rmlNwKzp2QsYzXThEtCnG1D2w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDn5A1o8Rhr50eWKA--.44184S2;
	Wed, 09 Dec 2026 14:12:56 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev
Subject: [PATCH] ntfs: hold WOF stream references while reading
Date: Wed,  9 Dec 2026 06:12:56 +0000
Message-Id: <20261209061256.3590483-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgDn5A1o8Rhr50eWKA--.44184S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrWkArW7tw45Gr1ruw17KFg_yoWruw4fpF
	ZrC395Kw4xXFnrKws7tw4YvFyF9FyxK3y7KryxGw17Aa1Fqwn5tF1UKw1kuFWftr95Xan8
	XF4UWw45Wry5XrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UGAp5UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Al3hWsY8WlhEgAA3z

The WOF reader looks up the hidden compressed stream with ntfs_attr_iget()
but does not take a stream reference. Named-stream removal uses
stream_open_count to determine whether it can free the stream, so it can
remove the backing stream while a WOF read still uses its runlist. A
concurrent removal can free the stream's clusters while the read uses them,
so the read can access data through stale cluster mappings.

Hold a stream reference while the WOF reader uses the backing stream and
release it when the read completes. This makes the existing named-stream
removal protocol cover WOF reads.

Fixes: 2bef615ebf28 ("ntfs: add non-resident WOF decompression")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested on b83b037f934e: full x86_64 bzImage build with NTFS/WOF and
DM_DELAY enabled. Two fresh fixed-kernel QEMU runs refused the unprivileged
stream removal with EBUSY; the privileged reads returned the original data.
No KASAN report, Oops, or panic occurred.
Reproducer: available privately to maintainers.
Patch Gist: https://gist.github.com/shaos26/70a62fbc5d59f66eb35a884a3fb9263f

Thanks,
Shawn

 fs/ntfs/named_stream.c |    8 +++++---
 fs/ntfs/stream.h       |    1 +
 fs/ntfs/wof.c          |   15 ++++++++++++---
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 70c589207..968e49982 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -770,10 +770,12 @@ int ntfs_stream_validate_for_mutation(struct inode *inode, bool nowait)
 }
 
 /*
- * Hold a temporary stream reference so unlink cannot remove its attribute
- * while an operation is using it.
+ * ntfs_stream_claim() - Hold a temporary reference to a named stream
+ * @inode: Stream inode to protect from removal
+ *
+ * Return: 0 on success, or a negative errno.
  */
-static int ntfs_stream_claim(struct inode *inode)
+int ntfs_stream_claim(struct inode *inode)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
 	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 76b6c9cca..bec41ea72 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -44,6 +44,7 @@ int ntfs_stream_inode_validate(struct inode *inode);
 void ntfs_stream_update_base_time(struct ntfs_inode *base_ni);
 bool ntfs_stream_unlinked(struct ntfs_inode *base_ni,
 		const __le16 *name, u32 name_len);
+int ntfs_stream_claim(struct inode *inode);
 int ntfs_stream_put(struct inode *inode);
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *name,
 		u32 name_len, struct inode *expected_inode);
diff --git a/fs/ntfs/wof.c b/fs/ntfs/wof.c
index 294dbe5d7..72cf064db 100644
--- a/fs/ntfs/wof.c
+++ b/fs/ntfs/wof.c
@@ -19,6 +19,7 @@
 #include "debug.h"
 #include "ntfs_codec.h"
 #include "attrib.h"
+#include "stream.h"
 
 static const __le16 WOF_NAME[] = {
 	cpu_to_le16('W'), cpu_to_le16('o'), cpu_to_le16('f'),
@@ -667,6 +668,7 @@ int ntfs_read_wof_compressed_block(struct folio *folio)
 	u32 decomp_size;
 	u64 chunk_count, chunk_idx, last_chunk, chunk_offset;
 	int err = 0;
+	int put_err;
 
 	ws = ntfs_wof_workspace(ni->itype.compressed.block_size_bits);
 	if (!ws) {
@@ -685,6 +687,9 @@ int ntfs_read_wof_compressed_block(struct folio *folio)
 		err = PTR_ERR(wof_inode);
 		goto out;
 	}
+	err = ntfs_stream_claim(wof_inode);
+	if (err)
+		goto out_iput;
 
 	wof_ni = NTFS_I(wof_inode);
 	if (wof_ni->initialized_size != wof_ni->data_size) {
@@ -692,7 +697,7 @@ int ntfs_read_wof_compressed_block(struct folio *folio)
 			   "WOF compressed stream is not fully initialized (init %lld, data %lld).",
 			   wof_ni->initialized_size, wof_ni->data_size);
 		err = -EIO;
-		goto out_iput;
+		goto out_put;
 	}
 	if (NInoNonResident(wof_ni) && !NInoFullyMapped(wof_ni)) {
 		down_write(&wof_ni->runlist.lock);
@@ -700,14 +705,14 @@ int ntfs_read_wof_compressed_block(struct folio *folio)
 			err = ntfs_attr_map_whole_runlist(wof_ni);
 		up_write(&wof_ni->runlist.lock);
 		if (err)
-			goto out_iput;
+			goto out_put;
 	}
 
 	input_size = ntfs_wof_input_size(ws);
 	input = kvmalloc(input_size, GFP_NOFS);
 	if (!input) {
 		err = -ENOMEM;
-		goto out_iput;
+		goto out_put;
 	}
 
 	chunk_idx = div_u64(folio_start, ws->comp_unit);
@@ -745,6 +750,10 @@ int ntfs_read_wof_compressed_block(struct folio *folio)
 				   folio_size(folio));
 out_free_input:
 	kvfree(input);
+out_put:
+	put_err = ntfs_stream_put(wof_inode);
+	if (!err)
+		err = put_err;
 out_iput:
 	iput(wof_inode);
 out:

-- 
2.34.1

