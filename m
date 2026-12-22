Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957441;
	b=d4OuMoijEHr5gevBzYj42AdrsGq6lpS7SWbZOoByvCp/mLEXsVhHSSd5TrKliQ3QikaP
	 RhqAQoRo72Axatlu9lXiRclIV5ymT7Zv8jDESiG7YyPeCYnmj1xi9Pv8j9HfJMYObWHRa
	 HeQQNKc7RujPtJdZxU+mUizwhUlBxnTLagDkA5Ir7y+j4pZ5R9I/hx8dadJFdjj57SBhI
	 1bHIngX2XTVnIRpnCTCTdxJ7UvHV0PLO1jGKUneVaMcF7olT6JraHJyWH3b95slU7KCi0
	 HbNikFYdEpM692kgQnDtUEQ3ZUqIDFoWZGqFCecuA9f8DgBraqguli6Bn41k2iNGXVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	b=Sc0SHVFuIxChBzmiBYXF4dzrl1xiiV8XTjqxdlIam2TMUF/QadDoq5PeE/y4/4B4uKpg
	 HgojQJVSPnowyh1rRa8RiOiNAX76zXDu3SWyuD02Rl9p7Wh+yzM0ZIIn/VqN72VVObYng
	 zqizqhq3ZlTxRr2yQ+6FPQHtFlB5iaZCk7za57FRH8hnG0UG+geipTi+sxmIcaTRZCmIn
	 kjHPhSj/aU8RmtgH6la02y/xX1Iw2j9JA1H9JTszP3y2h5gcX39u0Q12+2rJnR1HtNCnq
	 3oG0M49Tl0zauXyX0CJe66sg1y6gmoNmDdRENgM1vJHEAU2GelQ3/DW3ar7RK2M3bTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUqV8Nh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AF606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUqV8Nh8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957441;
	b=ioMqVSxYVPpDmBxt6BR8veO3SJTz08h4/astBzOZgf2uPbk5JEuMhHvHpeMcSW+bYN40
	 OU6NCVA5syFHILp0lfzpRWVNMFn/8eMspgMmA+qqN4R5W133Ke6yObzzyoQpssUkpOKfN
	 +Cg31DSPn74RyRA8bzZvznoOP9uJCRqvkzep9ufx0sUi5qW+9b8/98irfIMyT7ZPHrbQV
	 Qtxiz5WizisGiZcoFTJJtm32kHFPZDffK1NhVO8xJJYysk8sUna0iURuutdF+SK8H04c9
	 7cVmQFwfRx7nVKoommgXlTGqcD9aTj6HYXZjcPM8wJE6pjsLinJl2Vw0KoWZG73V7bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	b=D0IJrF0yKszFCm3MW/ni57EMZkYGQawuEVaY/uq/BztiV31LOM4ZASukBum/f+o5ENUe
	 peL7RT3nvE5rip/GFDgiS98AlJzILuy/8oXtz4hhVeJp+pfnGfEx/AGX/8peFpB+x1Ure
	 75/ARuUl1jxCMyJ7Czqfa53q5vyFmnWPkCDweRm1S/X2wu+RqMviWj8SRxajqrlvs6FmH
	 RHF3IYhvpRIQJ8YN9MS9Bu7xEgipINVN2Ixqj+T5Tl3iQBoNkOAYaWdiTDZ4K2LHg3C85
	 XkfIhdIIgd5HFgq5bQBPO2P3hlyn1NR08RT7+Y8vJWlNzCE6k+NgKZKTZHjtsqnPXQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CFFB1F000DC;
	Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957441;
	bh=rj88sOn+Rtl+69vQ+LiTdvMa4xM+mOxNRPQVHKhp0GU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LUqV8Nh8u5AL8Vl0AEakcZtwG76ib8+rkt9XbWuuW1pTGtMUb5ipDOXv5jEPTG4TU
	 9bpfrJscJdV+uiTSEqaLWSHUibxYLZnOrPkLhD617T18SpWItGUegUsjFPdiln/GPp
	 ICqNIlyvgLbyfpGg6SltO0APRDV9GT+aqzgk8EWCKrY8SqwMk98GY3XZLrP4bMqGLH
	 htPzdlG6pUn8pKunnAQLhQWXks96hW6F7QLZsd6qKjcciL1f5lLzE9r/IqwkJtLnb7
	 IEbpr5YCWAPEgm6/M4zhQvslct13ebPkoDE0bAA1dyM1dRvdPSt1elvkU3P/k57Y/a
	 zExnPwwuXOspA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99901568DE;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:19 +0100
Subject: [PATCH v7 3/9] ntfs: keep readdir out of filesystem reclaim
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-3-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2524;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=OAS502RjXiacAKqWEUQKJ4jOVNFfVSuhit1XZKbeyfE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5baZvGsyHzwSlz6WaD+RReDv3t33J74tn9P75UaK5
 JHttZZTO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRG6cY/tcyNR99/9ntgHHY
 vd0bJpeISyn3CdgsbeLl/bbTn/eUSx0jQ3OYrfG1vS+UW3ewikvz5zZu+PXJT0rZYXuK6/ulUf8
 mcgIA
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


