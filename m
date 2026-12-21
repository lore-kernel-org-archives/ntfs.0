Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836705;
	b=MmDKVrX4f0GHjZTm61vDDVAn8qOGBj71fOFonUHX7/O99kat9bBxCkGEHr9nACdDNINm
	 P/t+7hkvwZTBuEHnv9ci3ffL1LbLHPeCRSg//noLkoOgpHn4VjjMrAixNJlZQ4fp/YQZU
	 1wfifB9cwDDrGyW9cf9TLYKN8kQHCZKigGA9pKOek1nCG2+9DKapNCzIDNuS95E4m4+rf
	 O0iZQPsO/ub0AE6IRE++I9VSlAyltT8Ef8dqd9/h5DBaSO49aa9SlLI+DFtNJHX8FcMNU
	 KASG9VgejfPgk4vnrRw9vWLk54CWK8OqUdwFtZnlNedKp0q4yQGCLY9VNQHjFNLs/Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bz47NZ2f40m971w9lKP1+mjhDzq5QGo7mruf7e8Q6Z0=;
	b=q9OAVW9zHMgIpOrZSfihusIksuoakbkkCZtiVzF3P8/0I4FaOQkS9HwhtjByW2mXQ+2K
	 ARDj+QT0qZqDICCRt+15xG9LR1EhMEf0bBZshWbtxmUlGGuJlzwcHEsK7t0JskJhG8Pua
	 vbjitWb9FFy4bTBfanf0d49qyKR5Ss7RsOM7nm7P7dPcFW1JZ4/nIubIhBhY+6wqP7suS
	 IzTEenxoh7GUun0V9DJLYpjdCltEv82RpPeZRdpRalleaaqiX73eCOpAIT1Y+QtfGBTx8
	 iPYklu8XGwtcH/A2c7HJNrj15pvOiyiPv92I/+UGqRfNq6CkJoxUBd73N0lN8VfotsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIcvx4y+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E595606A337
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIcvx4y+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836705;
	b=LMuqaZFGsqw2iF3/IobX07gBLZz7GNbR2+AvyLljUZfKX9yqEYCIaT9Duc8ngx2JB0D+
	 CBgrMbVbthsMhCaB5N8IvrILDKYMsZfOJ4xDNNAJy1Z+Db8Q9nmj3xemmgiZHh6WM+ozd
	 NJ1Xc6EIe/8NnciiH926lQU0OZjrDB0k40lvPO3NLoUObCaof2thSGcW1PohKNlI5hmqB
	 5pnshPkb9re4UAadsZRqZEoU4KY6JOGS5NNMVo14nTYNAXusJlI7dPm+sqd3LZBWBrdKn
	 S8IPaFWqTSmhnVpeYLFmKR3YwwXAwbnnFS+e489KLcVUVMbw3FOzUoQceNhnm77Ohaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bz47NZ2f40m971w9lKP1+mjhDzq5QGo7mruf7e8Q6Z0=;
	b=SF7MEqa4NWuTI7ZllUI1TFGx8bDCj4MByFkjfZ8VdfTbQVewHjpxfPSmAzt3Zw+GR8wY
	 lSUilkFM4bYKtc8m+GRvAyOlX/KazKME+dR5TP4OFai4dYLibcwC2L8bKGJYhcuLuBi8D
	 GNetjmfiEFjEcQnqW0M84o6lgq9qu5rXqK2VljEazBSXjDKw6fLCB7uMebPWyHxlPTFpV
	 EawIHlnb/xJfD0YnygdIk00PM9luDEopri7oj7Q4dSWgeCId2ZKY526WNsoCQW4AXEKax
	 b5oy2VzQLvZd+u5JfRi1UuohxLTKYCF7/4PwiVpBxyfZ11iVWQDC4A4UsPApGp5LEZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71A6C1F000DD;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836705;
	bh=bz47NZ2f40m971w9lKP1+mjhDzq5QGo7mruf7e8Q6Z0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GIcvx4y+q6xY9lOAQSNq1Ztf2MKgjK7SRmAIlDYsXXHUA6DNrVY+R/iV2Vn1LBez2
	 JtMmAAQFBUOmpcSe5N1GKirRFh3u1UH7X1S6YltfO6DJbydLEw+fzlAZvnAHcqu1Tb
	 aKI2JGkbuhfX0uWUpL39Rfvr+zsdflAg8SxMvZusnx0lf6IDMJunzmuRkl1rMowr9L
	 dnrq2gqa4imKcrgWwKCQFP+QbJqzdB2wTI+R/xZ8Yvu0BqylxIsOYHe2JnUtD0bjVn
	 uk0mM4Mh7EWvydUkIdhBoeadYg7YS7AmVvbiMWiRxuq9U6TdC2YJDUpXdXlI1WKYt4
	 cLcX5ZEN12mjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 034FC55FB9;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:05:04 +0100
Subject: [PATCH v3 3/5] ntfs: keep readdir out of filesystem reclaim
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-ntfs-metadata-folio-nofs-v3-3-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2749;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=IPsfLUZEUn/MK/NVndA/dfuz0C+iInhRbTIfD4pnyUo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/N2mficb963WKfd33XNtJ4pFs/ELnHmqveuEvmzP
 8x616cLHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI/HFGhr+L/ioenPr6R/wN
 I7Hf96R1PwU3yyVs1y2f+uFUFYey9zZGhsX2t3csm/crJXuvQ5jZPPPU41OmxzdmTU+Jj9r4bT/
 jLxYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() holds the directory's mrec_lock while it allocates
the file's private data, the readahead records and the saved key with
GFP_KERNEL, while page_cache_sync_readahead() reads ahead mft records
with the gfp mask of the mapping, and while ntfs_filldir() copies names
to the user buffer, where a page fault can allocate with __GFP_FS.
Reclaim from any of these can evict an inode whose mft record is still
dirty and take its mrec_lock inside reclaim.

Run the locked part of ntfs_readdir() in a memalloc_nofs_save() scope
instead of changing each gfp mask, so that the allocations of user page
faults stay out of filesystem reclaim as well.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 2ff90852bcc..50e0c670039 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/sched/mm.h>
 #include <linux/string.h>
 
 #include "dir.h"
@@ -761,6 +762,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	unsigned long index;
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
+	unsigned int nofs_flags;
 
 	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
 			ndir->mft_no, actor->pos);
@@ -798,9 +800,17 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		return -ENOMEM;
 
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
+	/*
+	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
+	 * is still dirty. Keep every allocation made under the lock out of the
+	 * filesystem, including those of the readahead below and of the page
+	 * faults when ntfs_filldir() copies names to the user buffer.
+	 */
+	nofs_flags = memalloc_nofs_save();
 	ictx = ntfs_index_ctx_get(ndir, I30, 4);
 	if (!ictx) {
 		kfree(name);
+		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
 	}
@@ -809,6 +819,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	if (!ra) {
 		kfree(name);
 		ntfs_index_ctx_put(ictx);
+		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
 	}
@@ -1040,6 +1051,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	kfree(name);
 	kfree(nir);
 	kfree(ra);
+	memalloc_nofs_restore(nofs_flags);
 	mutex_unlock(&ndir->mrec_lock);
 	return err;
 }

-- 
2.56.1


