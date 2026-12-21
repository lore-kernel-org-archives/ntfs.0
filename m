Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840841;
	b=BuT1u2VIgjJQ6JUsUBB2wUdkVtIzIt8sCAnkQaCOIUieNcnQbfcnhXsf7RB47OAjDhUd
	 YLfzA66dTSyWfFVOIUWJyrOto8F2SvG/jeRbL2poXsnrO3r2vSeVqTT3L+Yc//eV7ao3i
	 OLrvNYrHp5uwQN9qyUYBkF5T87+GCUJXx9IdM7uEtPubKQVK718tVn75ogocP/CatJgb2
	 doZqh2j6E/bwjd1+pb53uOsW7pqkdeneFG8dLbet2WQ9Kie3lUrMz7pbIMAQ/y62zAQlM
	 RYfoDT0QOeGy2szVfq79X0M6FcyIypSgb4MI/PQvni1Gl+2xRlfY3An+encBJkCD1yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	b=moft+fUJEpoPSvpww5GjP44h04io/mKkB3nvlImPXL4PKPqxYn1y5X7iiNTLjaDRuK6W
	 Lg21i6YcdHrsWqTBLsxfNguOEmV/4X5e1qpJq62r+TljAAxH2MR/kXIKVZZBNdrlL+gz4
	 Vglb/+y99SyqS9+ZL5mF09OLPmroU1ZpFuBnyMZRx3D+r6t5WA81bkRuVXugIoybOFwv4
	 Kx7FfSDiYS3yNjnyzsBax3ICyuQ5I+eM67YYVAwbBV2LXKa0Xs/fJbbWPA5Gvc4JCKhoP
	 iK28CZvmwOGBa+VXK26ffyer8g4VOWmFJrMnvpZnN1blg/Ebw5hLakKQpmDOXLlEoiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZSVovrF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E987606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZSVovrF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840841;
	b=NHS4nHgt5r2b5kYlNTaN7fJcmHLj4awrKnf4G2BZpgylsAP1CiYAcfZEfhpBIbAHzeJi
	 1lbypjmjVm+AIMiBabC6JFlQaMkPbAAOxC6mMpCucHp0U4nUtyhN0dyMyP5nJ/9vJhYzr
	 vjJYifcLmS0PJZdlcRBFIgllF/i9zsSjZb9IXPydNyTGUozeMVdbxMrvktpz6twrzVifs
	 dHJM68sOtAYPasL5wxsJ7P7tLH8m1zUx+aax2R6BVAE0x5y6bik3Tb1HwKiN9NmObtCBK
	 2+YaXLcx7THLDl5M+4kIZQpgREWUNdPArNLlTAW6TJ5+DzHpLa5aJ5qqRVdAOGw85QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	b=SvZGh9Glt/s4yRCPdQ7Ich4eesZ/0EfmKx5izoCz9zU6YUdtKEY6HFm9tlJYB7ebSL2L
	 C6ml3MqAXMYGbWPymQaw5cIvbUUQGJ/4Vj2IQzV7fqd5Vb0NvLXdWOdgKWimVFIj76+kr
	 DEBsJxl/BC92SgGacd4oFVNLbDQlMijAmZ7lPTSVkK01ZLD/4YU7QOVshrv4a7x0KP8qj
	 S4Vtq5G7xNMDPl/VJ6eM5c3XjgeW8zqoWMfToCR4OxbXR9EGcgJiVMZZrNxB4X0njWOhd
	 aOxRvh7tbjpTFVbaJbw25Iq/2hIF0sqcADWCT/yI+UCYdCPZdI+meugY4RMPGqf4E5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F6E41F000DE;
	Mon, 21 Dec 2026 08:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840841;
	bh=h4KQlLIzBSMugdujs+qX/sWr75W2JkZU8+qmA9WDzBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EZSVovrFGkpEvyMUFOTQBLymtcYgzxLFXJ5Yzz/m10WEmZM4NMlFD93M27n2V7g/n
	 or20FQ4/pcG8qICYDC5n+SONmpAdnpnJn6clbBrUzxYKnDZIEhdAUPtnMEYApYRWiz
	 +aVaysowFVnt9ZxtKscH6Si2I1AB7ZKyGu0BtozXTrCPZzCv7kg1UpdfHUfMncePf+
	 UczmctK20FI++6wgN89PsOJ5UleDdKBEgyLzgJYhOPZKcnsx7LLlhxjLJzi92u8Ac3
	 TEipj7ZbO/Ws9OyGFj7p7RaNWyqlHqUAXWYAq7J9IChKUaCSXQHGHK1NX3yL+fa7sY
	 316SHg9OLzMbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 956845608E;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:13:59 +0100
Subject: [PATCH v4 3/5] ntfs: keep readdir out of filesystem reclaim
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-3-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2476;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=rICp1+5vfjEBInoiwjb9A+t2PmZTjCnt41Jx22SUL9Y=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+0c53yetnP4zmtnt66lfy8u6FGvnXdksIbhp75MpX
 77tt8jY3lHKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJ3HzH8D93qu2m/SJzLFi2
 SZk1rOvn3aI30XjVV+kj9nqc9efXS/9m+J/x/8r7H46n+YtWfi4vZ4zfHrfieFri8buxu2Xj9+o
 8seQEAA==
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


