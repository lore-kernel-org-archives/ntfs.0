Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811788;
	b=4M2FaYhzaX3ct4ldAmElmFVQiEJOOrrS3bq05jOSJeG/QnQBPgVExGCGGnPmj5jKKZQI
	 EXhgWg6UpdcTa/LzYCXnQ42xjW+BYSM+USSZbt2T1t1TsLMeHg9/szXJQcZdmKImvYShl
	 dVp6O0Lfp7StyA6L2V1nqi3OGrBWeMiJskoIDTZlHFgekrsU7AvFo8HUpWDw0KEkkbMio
	 QoTMOCno6x9fhj71csRhZ3Q8HN0wT0HB2j7lkFl4vpjB4t5/RvIwIZQTCktcniJlXgmNT
	 hNODRiA892pLDz+mqkqiFI+m2cIU1UndOJq9IP2PfIBa4iE77nZiLDvb+rbLbswF54Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E2+IpjJTktDGKki+pzwK1712Hq3VL92qwyUVg63vru0=;
	b=JOyb9Xv+5jAJ4h1WBM0ffy9geBO9cyZYp4tozOVm0HfrP9V9UTVd0i3dDSwxKcj29EE8
	 R03EIAQ8qCrKtUuSi62pzlzYQYaOxFl68THWkH1jgZAfY0Huo0OE7RjZxRpBibodXveBz
	 7FRcZRxWqYkdeWMhYDB/2gqnu9QatG0SdoQHaY5oJzLHmycKcH6rZ6FNKnn8y2xJMdtJy
	 xyOhMDrtmrfvhNdJwjplLYxOe4UoFdXUoVTU3SmTrHCqMTLYoQDk1i9DljZEJ19B3PIjx
	 y/GVfYciMJCilGceIvPyqZ6eD+3ABhVbtxORnUdDZHodZ8Co2T760wzgD4y+2HbV9Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FQ6bvoK/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A46606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ6bvoK/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797811788;
	b=KTE1pUoAD0PUoY75OPPbKpjFIqV7pS5B5co+fMs2Dtn93bGynil+DzhAWk0/de+drBhN
	 qbfA1CFWATYOFt/HMTNQc6CAH+qjYg6HIhMoSlPLvkoS9ixEdYVuBOJqs1cwQPgKumtBb
	 yqNm3mCL2ATV4wmFuT2XfYzTKG7lH+t/4T4wZl85ciQX43uZZhMN05jPX5+7uoJWafTR/
	 kLcUO8Thb0HXSY5vpd4c3En95+5GNCHenLE6BCOQ4t3naa1gctgvFb3K3n4icKXPb7guM
	 jULsSbH2uSdRIuVYx8M1w+byZEevET0wMFJB9qWQooCrEDHfHajQ65fovbb4ZuDw/cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E2+IpjJTktDGKki+pzwK1712Hq3VL92qwyUVg63vru0=;
	b=iDfMXqByObQJ1FBcZg73CKgp/THp8SHkve1dLKf4e4jEw1kMhRj1XpaYvDFjIT+uBmXt
	 JMqWdxtoKbonO/UrnjQtea2wvEfd9A/wjHCGgsu5D6LK/wRyNIYEB7J8ix1yHeTQZ5eR1
	 RmrYpP+6iRTYrXlyA7UwMD7CkNAa9Rbl9AjhMNZ4LcUelN2DsumA9Lk4wxvOssPjFGvMY
	 XP2wARPgUjw7E1luqMCZ7x+NV6n75b9Tr4pS1ploE8wtCIOsNLe7zidbH/HvZGn4R9HAm
	 MzMLmMRTpxVAdPBwQvaH9uYwHTHKcaYGrjdlKde42xHmfA9BkAyQ+GIV9Y9szqE/o0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C43B51F000DD;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811788;
	bh=E2+IpjJTktDGKki+pzwK1712Hq3VL92qwyUVg63vru0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FQ6bvoK/8nMUcKuL20/SXya5VKix7P/i9R2N90T8RVyV5ZsuvpmblYs/b5QxqBfgz
	 PuTCglTfyvklOL9g44AJxIQyIjJy+9YkVW/UOWcEE1dPu4rtNq0By7oFoL7RnR7Iz7
	 bkAOd9wqLKtQmYO5koeUJTAE4dXrHRjf8KdOQJ8W9gZgE+J/yWpaYwg5JX9owLU4Sr
	 MCq0snbkCl7gFoYvBSpZ9R5VmiHPuDUfuIpc6Wp32zPI5hbskQqQ8k21Dm3G4LZpKc
	 hSENBYXPm4VA+cwS0UasrTVkygBTKhHRG1BwNV74EMPFcwKTOMBVSqR9dwMFU3AlPp
	 KdMn/pWUMRK4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50B5F55E38;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 01:09:47 +0100
Subject: [PATCH v2 3/3] ntfs: keep readdir out of filesystem reclaim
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v2-3-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2690;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=kySbH99sUZ04Vm0kOGKvNvaaJ7yVaNgN8aMnneZQok4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNPM8ItlKv+bbFt+ZqSce/vnZ8y6aFn+6fkex6fTFm2
 b+8I7uLO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCR15MZ/jt1TYkw3+tdcigq
 fdtE3m1qX2ty55gwnrYKWHxDMujAHXmgijPsj8OtW/0915+TlXhh08f472nzntO7Kp4ox055Fi/
 NDgA=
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


