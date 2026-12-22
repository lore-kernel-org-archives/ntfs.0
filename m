Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944357;
	b=bA1+0Vf5CGFMBqJM8exdqsmQDJ7dBhPupa/GlYDBh7a1vhkKae5ZGEB6Mo7SAYw+5cWC
	 sH3VfbnyEIUrUqppIXSXdZyK74FXpZfi3X9SpRv7nXDmEGb47ONfarrii7W9GO9fSxnwD
	 QsC+PRVa8YHQBl0MZgLWpgpB9H8fmGxfZw/JpNXVDF5P+Z2ylqpCptxl4WMVjjMCcvIsx
	 MO+bpS+dFK+aSpmnb6gGm5GKrKKlipxumyMdgU1zqLSmLS1KeGEtVcS9VBTdbdt07lWRD
	 jnBNDxRZvg0qN5RJHJspQmnDBbGG0DeDKP6unRS3AdvNXdRMDZGYi4a3eKFb+ZKCh/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	b=uO7ViZ9Ph7dE9XRaKE5mtCOxbrr7pnW81XJzZpD6HEKPtoVoqr/9QeDE1vxkVSAHo7JR
	 usVR3AHS0xZOKiWXhbjuYeu0C9rxqZ3+BQN1GLGVTM6Ddx64dS9T20ThCvr2YO6anTe0A
	 bKm3zMh7QpK/N2dPyEN/mlOxWu8fbnm9/Qv34BJJRLsjUCZi98YyyBd+UEFtGyYf5JPJo
	 +eRgTVLe4CU9n877IkxKVmQRSQVeN64ODfmmTM9432bZW5gtL7vK7flc6Tt6Gr/j7Ob/b
	 H96cHPtl29QepASQqp50zJ/+0k45cqnKZ5r89Wqu7w3+H/BwNKaPqYfwL+WxxCEPsGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdtTlqDL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D70606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdtTlqDL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944357;
	b=zXyiDej7zYqfnodCIQSANKpFgcZfUx62UBDdYrZnJvXWe8R03P/X6GQfVlY5N2ZPn/Ds
	 No2oA4nLw8jhKm7JyfhMoMxHS3gTyK7V8Pfo0A9VLbAvyxJdMdXEMx88i1yIbtwsXsBr+
	 gp/wibk/sEtqfjIZIsNl/1lCf2G4DAKZ3ZcTzR8ze1R9OH0gQfmfogYpbXdKQTjJp5iPs
	 /RyJaa+Gv3Na7QmDXLw5y1mx33LrnZAkfdMOGGBc5YGsKIvP+FMNqIaotRMdDLwjna5nx
	 lnWYITnQEqb4+1oFNYdBtMHJRNaCPk+Y/aH4EizzKJbuWUsel64/b4EeBev8+RaH6QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	b=zcjCrU612Vt/Nw2EltuF7Ieo5i7sChNfABR3zs143Xcy4dmoo0OPEGxMQRG2EFB/UCi+
	 xIJX/9L4h2MO3/HhXtfFnlk9HWDFuLT2u7Ymn04QjB96EGyxqDXs2G9AdwKiOo+7mlRht
	 h1gecNVvANDAc+QvQtFe9cMJxYyc+w4S03cRsl9Kw1Q7qkLvLtUjlqiduxpwsBFon3Z5r
	 DHm4n+nEypWEsdU/jApLfPtQkDLfLcu9yVqRXY95sDBkBy4e999n9X50xrI8W8LV2PoFx
	 QMklzmvDQuIPu2/wJHzQmeG5ZSRaQO/409PfIIRRI/TZ5T/Y7v4nyetq18o6xPyZhPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E692F1F000DC;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944357;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NdtTlqDLmr1iRq1fCoPpkmXhUyBbWLMd+Dut9g4tyxJy+7GlZgqB+zUyv2tC//Ltv
	 w7NgzAc3NzSowUbgVE1DffvKJpexSOfL7o1j7slAQ/5eq/OUIuKHATaxme3dU/p95x
	 z9AGdreWkDyxUXBUYbQ4oRlMbMVfiegFolwkEYrTVrl0ACUuXtN9kSMnwAG3FcDqs3
	 In8lKT2Y+YU5IkScuF5VT8Cc8Rfbid/gNA2qMG8eZH/ovDaqWhHbhB7XEvUcLWZ/Mx
	 usMjouKy1tYIBO/bEnBL4DgBMbj6+YuybC+lB10vjdKcJiGp/bdVt0c/dTuYYbr2Ur
	 +2wczK83Q71pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74227567C2;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:14 +0100
Subject: [PATCH v6 3/9] ntfs: keep readdir out of filesystem reclaim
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-3-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2524;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=OAS502RjXiacAKqWEUQKJ4jOVNFfVSuhit1XZKbeyfE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEoXbDTUbQjUqOJS/+C3rmazos+L3M81TzuKSP01PK
 Tbo93zpKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwEQMeRgZTh6ZVsQ7yefK87Du
 u5k7NzzNlpXuqOX/kvqzZGNB29TbUYwM3VwnN3Awcosv/rVBSbtN+lnuC2f3x9/NHcUORh8/P/E
 oHwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() holds the directory's mrec_lock while it allocates with
GFP_KERNEL, reads ahead mft records and copies names to the user buffer,
where a page fault can allocate with __GFP_FS. Reclaim from any of these
can evict an inode whose mft record is still dirty and take
its mrec_lock.

Run the locked part in a memalloc_nofs_save() scope, which also covers
the page faults.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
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


