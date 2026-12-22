Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944356;
	b=XdVpQqQwPy3e0FqxwU7PYRMu9F6RJuSbEvoywXOCvo0yQ1ya8LoaDJtFmsUxTEj9mhvD
	 yHy2KHMDyCLSdFxS+009ayElTRw9toVnf4sTnWggYMa0Q3SZGg4Hv2R406qI1iUNNpNOL
	 BkRmLB0EN6C6avmv3dk9OeCzXCyEY+3Sm/iBiOSiTYKK8sC9P34y5uS2LdGMact8ebEME
	 ZqSmp9WMd0Fjpz/dwdnNEkx8V0KB0EVyv9jofm+ykXQ9joUAazdR2LREk9HUOSwKf387+
	 O8w5dX23VOVN5fY3AWHjcoGsRfD6YvAp3NNECT6lj4pFLzF97Lb+vX+d0WADSYPAVJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	b=Pzf1XgLznqqgAYTSm4uMVAE41FZV6xxFOEiokG5//fBodGUXH/8wmLvemH/qP8TzRqrU
	 cDJmx+H7TXn4aURo03MF0m/gKJPT2CmOMVsKIwfaJLem7XYpz5wLrX7cTiLaXPLb1BSGY
	 bHvTvTQ73lYbXxbCdvKmOFIv4nWerUrqEajrue5Rb5RCEAQFNRpNGeFvQXoT0EYsGslEn
	 kNsVO0TOeiLIWgBlcX84B6MOGYEr/pHoTarhYaSpJcSzCTy1l3XnOUOylX2cF6V1bSF5p
	 O9CumNNJx37P1KK4Sdv4gas/BaTCYCZ8p6Wbv3HDlxeOjuSuq9QH87bWKk0GXpfHomw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y1/c/Xj0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58907606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1/c/Xj0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944356;
	b=yXveSoVaxlPu97aPj7TiJD6qp2qn97f1zQSRZAOaX2XR7v3xrYQhSpA0WylsSFgM7xfU
	 IViZJ/oRQIvqEVDREDXbgOSAvJ52szFnpjWQHPtHOH1DMfDdpitOjEYxZ3GZnue0OnBnm
	 C8ksmtZErueGZ2mrNaJTaoFTyQ6LQ0z0fXbg5TYjlgJMUiqAs7Ed6x7AUGQRfPC62826v
	 AI0amytvfmqDd+OpAuNUKMAAlwHgZnwBc47QcWDrxilBVyJ1iFf5yz2qVPpv6eDWJe0Tp
	 WYOpohAm3WmXduZtwxOzwnJGiU5P0CypkMnvEy/WQPD82SFSWDAQ+Owxf311NVluWEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	b=NhFCbJD5AvgJzfpMDqnGf+DhYeYhLIK82eESzR2aMJq/cnk1TdMkYwtkBfWUgd2K0rV4
	 fbpXKUnJcHb72xsh4+4AgxE80wB1SmfSYlzurYI6asyWX0LIuA2ZpzZYpFZyROfCLNkOO
	 T1SZBDeS5wfdov8NG4umOp5BJmen55c+taodV5V3lCJxWc/Sg5oVBeJqwScJsvAYkpUvd
	 3mOZgaa4NmBdyS0aHvAAeI3nHiz5LEyjuXZ+hmNscm7nI83fYIw3SYCuZVGsaFnRWroyF
	 FWB3lv5yJHmiCD6XHfHhfqhoVQfnN+h8Bszdo6rc1tHsYatv2u1XtNAX3m2GawLxxZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C9A91F000DA;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944356;
	bh=wYUtE6SQZrVE3virDfpnioeqFrB7g47SLwL5vV2THLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y1/c/Xj01cmiBixdvnCfKnHaY8j9vYWepxzrtmrSVOPnHDR2z7S/ZSDrLr77jUpNK
	 Y2aC5xUFFyO7c/EO7g2TG/0NT+jR4i0dHK+BCYTqB5Fui4/MIEBFcQkaWIo14JCrUT
	 8zbSpHmW6856yCObTatkDntBJnEDHQXjg9laiy/f952p4tqcLSpra4e2XiqxOEq5in
	 Dr/I3pQGC9YHGSaMkmXF5LoBQaXJZ78fTaeimD3DSOC09NX+xIprqV7fp2wErlXsrE
	 E4+GdIU6f47wdZTC5jD4hIiabSoKS09NaVvhz9QP0Bmzer6sT2Wwu7id2+6Vji8Dei
	 aTnkNgvnM5cBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A2FD567BA;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:12 +0100
Subject: [PATCH v6 1/9] ntfs: keep metadata folio reads out of filesystem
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-1-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3084;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0wmeItpv+dE8fM0tVwmMnIriCCy44GmU7acjEzljJYQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEoU49sW1z89uiWfdsqTyuszk35X3eRQKfoZsMWY92
 fZ32ocnHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI+TpGhom7yrO+1vjniOwN
 lvy17eyZxHBP22X9Bw+FT5Izfud4S5Hhf3bEitOV9kWff8jl+BpuSTx9clPTdoOgDbJ3wr4KXzo
 +iwkA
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


