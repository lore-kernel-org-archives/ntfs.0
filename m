Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797957441;
	b=txPTwqulMxeE3DHPWrXS/EZVPLSgFpDit5ETXCt5glr4+eP6BkeYjuvPLQ2U7QyzY47c
	 HNVFmS8azX+RLttRYbXH5IzeUrnYP5biYhqUPZcZ83XWJXq1WGYq24vBac/hoebwNVnKy
	 QkUTFCRYsARyPOrMxXWzqCukOWd0MMICng/b3YYUE6pQDk1Nm70V2t/z+qE+4hOW0+vFN
	 Rt07H0lRycqew9rzeXWLnqMphUJgneqcZvLUkPTCEXWBTc//qgPU1LKFFBbLL2ikPwoxs
	 e0FqoRGxD8vHSl7JlHBI7yRR/FppfmGu6gEV2gY5Fx9q7R4oExudggqssntoUSuhIqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	b=LQ21bw3iBI2xRoNOFh2+1m7gLtUg9EOmJ4S7aNZcjEY0WgoINl0HW1qQ8WtBHgVD/Gg8
	 vurB1up6QZINCR/O+TbgHBC/Y4eOD9Tl9cfdVhVD7L4Ud8jFHv4Z/IqKkPqeyKWTKLrC6
	 dfv1RKH6BDY3tgBHT09epQonbf+O73WrzdXsguxrI7no/jngyEXD6G7516Dpd74yw+vke
	 FQ8v5XOXVuQyAbq+NuORUz8MPE45aSBh+eR/XcoLgPgXNvE45CUgoDSHenUk9Zzxyeu0B
	 TtBJENbNEQFz4cYxaejLnWwMYGOYiqy2YZmW19t9uIJSoS3+fftCALyIMAlmMBOfjKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/X/iiEN";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFD3606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/X/iiEN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957441;
	b=m3B+eO78vNsPM79SI/6cx28PbaL2ClFulBNsajeX/+v7YauoturKqa3WIESJL8zkOOFR
	 7WLfLkI0Qvfy6lfqL0KXELFsBrrSJPoi/JaBE8zNwPUj/hoKhZ3qB67pUfRwXL3KvOfZN
	 OgdPnu4F1mMZet7MNQEYbFuhM9TwLCu20PVx5KQCqMw/mZzD1B99K8ESDcs4J6AUk808G
	 ASD5+ho8hhcrZNDyhx/z29PvmmVOPSCWAOi1LG0t3znXOLye14gmV/OioXgDacg/nHv3M
	 e7OFOTCGIACsWt5ePRLTlsSKBTWcqovED9MlSldBHu1gu8+I6Xtf+pce2ENKhuANjpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	b=tLSwqRIHjljB+GPUUx3du/f6+aOBnOlM6NMzee/8G2k6IjHozqToM7ea4HZzfeRZ1P7i
	 82MDtWd+wQfPmvrV01B4KAkmec5fVGmUQuecg97MfS1fdGa1mrkf+ZggWavpmSVbB7+Ic
	 pok9qkPlkKH1kduj/5uBo9YKZaBuWmJii4uZ+PVsvSzqjIaJPVc58LXBI2oYPIdRKG0eX
	 RdpUBuIPwPlsIIYbNjV8JKucLIo48/s+p/yuQqEw8HS4DcYknX5Kw9Kz27xOmE6INURrp
	 yaLGXPtaiL69ctubi1eFLDKintdCQ1km0kqBABAZHieyuoQm526fDkzkYWIXwH7FeNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 949AC1F000DA;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957441;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O/X/iiENkCBDbGmDcer3+c6UFgLCenWf+hMve9oihBg9y2+VHNloDCMOhc+Y2GWb2
	 fp9Pi0VruXrMkp9PAzdE1m7UyJ08VdI58LG0m2IFZfiau15qc4057cbVoigCmVdowp
	 6XK0gL1AWB9/MkHiPJvioZCkhguuyTpPTc6zC9ji+0VW6KwdiHXYTwEIw54eUc4g7B
	 AK/EFw0RJ3yd/jygduZ0cIkzVsLR7Sx4LkuiMNYtac2gAz8oyBCPkCDmZMEHgA8TV0
	 n3Eg5N6kI0n7b8DO9eUzuUc6MnEL/6pjTuIefwTvwPA1SCZxuplx6zm2lKVv/na5TE
	 EpmMbqjaE9+kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E874568D0;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:17 +0100
Subject: [PATCH v7 1/9] ntfs: keep metadata folio reads out of filesystem
 reclaim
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-1-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3084;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0wmeItpv+dE8fM0tVwmMnIriCCy44GmU7acjEzljJYQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5batKtkbso57i2+S4/8Rlb6nULw4yF7at8Ln44SEW
 20XfQ92lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCI/djP8s58vbxpioFakdX57
 1/3Mz3NFtt7+McX0ZAmT9fIbfsdZ2Bj+ys1IEdvRZupRzPrrcYvwqw3H1+ton3Y+FNy+2Tc2cu0
 GDgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_read_metadata_folio() runs with an mrec_lock held, for example
under map_mft_record(), but allocates the folio and the bio with
__GFP_FS. Reclaim from such an allocation can evict an inode whose mft
record is still dirty after a failed write, and ntfs_evict_big_inode()
then takes the mrec_lock of that inode. lockdep reports this lock order
as a possible deadlock.

Run the read in a memalloc_nofs_save() scope.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/aops.c | 44 +++++++++++++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc..6050d8ef7e3 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2025 LG Electronics Co., Ltd.
  */
 
+#include <linux/sched/mm.h>
 #include <linux/swap.h>
 #include <linux/writeback.h>
 
@@ -305,19 +306,8 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
 			ntfs_read_iomap_next);
 }
 
-/**
- * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
- * @mapping:	address space of the metadata inode or block device
- * @index:	page cache index to read
- *
- * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
- * so a fatal signal cannot fail a metadata read in the middle of an update.
- * The caller must not hold the lock of the folio at @index.
- *
- * Return: the uptodate folio with a reference held, or an ERR_PTR().
- */
-struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
-				       pgoff_t index)
+static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
+						pgoff_t index)
 {
 	struct folio *folio;
 	int err;
@@ -364,6 +354,34 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 	return folio;
 }
 
+/**
+ * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
+ * @mapping:	address space of the metadata inode or block device
+ * @index:	page cache index to read
+ *
+ * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
+ * so a fatal signal cannot fail a metadata read in the middle of an update.
+ * The caller must not hold the lock of the folio at @index.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index)
+{
+	unsigned int nofs_flags;
+	struct folio *folio;
+
+	/*
+	 * Callers can hold an mrec_lock. Reclaim takes one when it evicts an
+	 * inode whose mft record is still dirty, so keep the allocations of
+	 * the read out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	folio = __ntfs_read_metadata_folio(mapping, index);
+	memalloc_nofs_restore(nofs_flags);
+	return folio;
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio		= ntfs_read_folio,
 	.readahead		= ntfs_readahead,

-- 
2.56.1


