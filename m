Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882710;
	b=tLexWrCGx+DUZ0FhEb9xz4TJRdi+2GsdfzdW90+9EdVBvaXHhZOp98bPgVyn8xbv7g86
	 zlbGOtmVKobc/UPauMe3I3JTlboU4H5seiMmrFga16cHdR1pzRgdt6GUuU1Fop6LcBw3b
	 +MUXFqZCm+fqkwz7otIYJZdzDY886DTEMa9JNRxE5jjeuClqPKos5MNZSAI9r4iVZ/SJV
	 jUBkNUVSgc12IoourWR/WU19v+SF6f3vBQgOmfkhNCf4bxohGlKnwMCEiCWVBn4zYTBZQ
	 Ca/kjqX5uQVhWhubSnKkuIp/D3cBppQZ5x8QHGSpnPPIKcGOEkcJ13G/jF/woZbofxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	b=yFdSqfZlkEtLb3I5/ofLn55LIUo+dRWTOflH+ieXXEaS8rwNB1OAJDRZ75U1/PwUEEDk
	 xuue0c+t94PVBk73C6yQNTEhVA6XxN4b+9BT5SwbyUiOX4iuX9nTqbfV7ERaIWURL1G3v
	 IKsPf9PO2yj7m2kxky6Ft8uSRIhmrRHoBV+LLbwxYG7GD3rTm6MDxTfOuVtWK+IeQdvzM
	 LQ+4E4XOBSR+0CgiieLC+Cfhj5+mRSyEAg/0RrkOwOPJF/ISPo/Ef/zITTOs/r+u1Yn50
	 IZteufhxaBCQrGcZdmqP6vUww0Qy23BJhYAeLTv7vviKFg3BuX2VmXZxGRWU4USgdoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qti7Z9ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BAF606A330
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qti7Z9ti
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797882710;
	b=jzygLBXY9eZsjknlhP3h4S4EiwQgBN0EYXCP1e4hYkEg+UVt5d4ZuSyVJqOa7LzW9yPB
	 jF25QEo3Bhj3EfjmMT/pJ74XsRlWCwnvq3FaGJamON6d9v4V/VbSGR2+AwoMQZDGqpSye
	 9WOhapuNWaBN5dEKG46hBKg5oWe/ZscsqxS546TtQk6niJmhUid7BRAo5UfpBlVYKD+v6
	 tk/2dZRPS/dguAe5mGs4AEaghruz+reuPYRdjJ4fA5thZ59/HBu7dHESmZXYGP4fbJoFc
	 CKwLa0UZFhkgEbB7LTK/r3b11OliaIoSPHJVVmPdHpoxlN3TnCg5J1cXWRvjHPtfWzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	b=kF0NCpRFzWLUXkw7F8QeOxdKC5ApWWjOcaOxRSvLVAgyrnuoD9Eic2gKQ3j7UZwg94ty
	 ZlMeS+Xa7Xo58jCLXIBOaeN+/xYJzbAsbYiZn2m/cyxFFeHMFr4aUg9ob+wVDpSDaoIhE
	 DBDp/lTSFHIctTOdSs1vT514/dnwaRAZ3S0FaCoFPn4jVffVkXynJF7X1AVm0gsZQXFPB
	 xatrj+byr4EWqilB00o3Rl3Rzq3jwwCgQVbXoGRWiKV+qCZs4/Z4yyzxeEsvNBnsWsm0d
	 DUBBtTiz3yk9L3VoNvAMlPdZfsGnf4q+9ebtBeEKTNC2BYzXvu5a8eQ88EpQRHH9d8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE7231F000DC;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882710;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qti7Z9tiDNujfPZk5yOV4+Jbfpc5C9uG93+fnJDp6BghQnqJ8fU2dmZ5ZHnrbAWpT
	 xomeqM9S7YppvvSaUxkq/95SQChUF+miHUn9egFHkTsBATVD645GBLiWitOSPNCEY+
	 9YTI+H1DVwKjJAExXUN6MVR37KUgu8ibr/c+UZ0NOnof67zdGtRuEWiILQNV7+X9bK
	 9d1lzT34JUjyV2oMQmOPsMyX+ygI/LXdYKroRSS2yx5ZbH8po5oZ5kNKS6rP9Zd0Mx
	 qoz1r2ZzTMuxtNLnD90YAXQDiPyzojvQ+8gPTuiqns5MLOjtir79IA02oQxarj2MQE
	 8JEl8w2jEjZpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BE7756430;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 20:51:49 +0100
Subject: [PATCH v5 3/5] ntfs: keep readdir out of filesystem reclaim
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v5-3-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2476;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=rICp1+5vfjEBInoiwjb9A+t2PmZTjCnt41Jx22SUL9Y=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzN5uCPNnfWc3LVnfXd0/lYvTrw7Yd/8yOSpkwNtD7Vf
 /CdpLBHRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACby7zfD/5qSvsS5H5OazbY/
 t30qIJzlt87iekT+wTJpc9EtJZwu/Az/bA5YRl96mOI0PzxHo6Ri5Z9lh5+vz6rVvaX04+C3ycE
 X+QA=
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


