Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957443;
	b=2sJluIRrq+UMfZrhG3+naLkn046Q9Oma94fbozR+R+Gzr/vTXYf0iYHObw9qecwW9a5r
	 akFQG8TDhjrMGJKMEevgIp9i0KftOoAwF0diD2s0yEVRhWmsG2RnQ0UCg/gZ7nJSQI4aA
	 YnTilD9JQUeQhvYoezebvXS20Jqd2W6mgiMYe3UqBd6H2pZd/UkoXPYpeAzLboKLSCfWY
	 uhmqWh+0341QJeDkkBh5aCeP/vdVfmvtv+hYxdXN1q5BIjEFuHL3AVUONGsFgB3P+g2EC
	 DhWQ3mH7oLAUsVCC0TIrwykPJ4Iyon987Y7qHWWiV60hQsINE/2dUyQnrbTQOp2WmQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957443;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CuIpCQvRdMUKBX8k5k4MdUgkEvtG3E5CvRJT/yYHGLc=;
	b=QXuvDMD4d4JwNRB3rd+vxRkQcBKStKdcndd66wsvyC4UOBvowVOhmqVLPV3jFrg22PVo
	 kWfbEBiKlrD25zWOZjax9z8voi0tKJkzPRsGxe9WSdcBHy+T3QO7dalQQXmGXQAjrFimg
	 YP6kH7ugFDyUUFKP+gnuMcEJgzPht7mSyyJe24hd+n5i1WWRd10/OnNHcrniMmlUflRRr
	 bZBFRwcTKXGAvHJfCJK0MYXIEFeNByn+xM8rAPjnv4SYHCw+rL7ENWHtSiq/NQxgdvXub
	 eRLTVOJTRgpxv5b5NQd0KvIIkyBHhTgDM5YE6u8FqPp93TdgMhjKhuEw0MIR3lvHyQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MVlCX/KC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDD4606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVlCX/KC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957443;
	b=s1eLBPWlOjhRNz6NHz+jrpU/wQeV+PcVOR9JryaMveRc0BJrHmgJ32uhsZ+rxu1jUy4I
	 SWxY+0fs+WzaTLEluWZ4FlKb2/+cFJH4bolYn5g+WYbw6/trIHd16x/U9TPCN/v16zKDO
	 AD80ZdnELO2oyJSCwjWL7V1qf+YV2NHF5okUTQf6xPy8ETdXTRsMYeW+gRPsKyq7dOPHz
	 q/t67A81BhS2IBKuFxsTarKz9NFExo4snN1v04GTEVo9uqv66hCo+EhaXvcBhWB87DsCq
	 TsqECfM4grzGr65ffzPwdDdqTqFr52gCc4om6ZqoEXWy32o291uqBEeBXP6pX2sJBJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957443;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CuIpCQvRdMUKBX8k5k4MdUgkEvtG3E5CvRJT/yYHGLc=;
	b=ANt/5JEyqExKr5ronsGJC9jSFnW93Y1ptnRcaIbdSog+Xbtj+41KQMD3qWdtiuxCEzWR
	 LWYYyeomko1eAskDGj9/W58yda0AIg+HG3rhSVOQEopA/5/p7XFIq3c9m4oHJl1fWq3Wm
	 H6iX4jMyD5hErxMQVYEtfNR1PdxtC14tWUvBxQbvQ0P0odSRJIMs67fhr+GJEareHH6NA
	 hX4WJsaN3HsUalG7+DjX7z4qYGqprtQOKikD5QE0fydfyZGD2/XaHh03r0fFqnUGG/V8N
	 56JMx2IoJSzQ5XxyIsT2nF4nPqA2x86rwjVvedQ0yaJnoXhAXoheKPWxOgj44tqnwGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92BC61F000E4;
	Tue, 22 Dec 2026 16:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957443;
	bh=CuIpCQvRdMUKBX8k5k4MdUgkEvtG3E5CvRJT/yYHGLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MVlCX/KCYdQgFxPDXxkVQGQyjc4oqdyD0J2ULbJs0kagVwUV7VVehEXl3NgucBoX3
	 V5Hvhm9QQ4qf9rOosmhQrLMWsSCrgV3RNBtl5xEFpAO1ownG7k7CDRuHyH8TVse+mS
	 cI/a6l6cdfZiR18SZ15Dc4rD7tkjH7f30vfY0VqujxWSzlhmTqPDvunY9Ff0Vq2MYH
	 vBb/Pbw8LEtfqQig0Ju22gzgs593HqknbldFwyIzHsoXNrmAudg/t1Jm+IGECvjlvS
	 9m1GEZY7r/1zzOC1z+EQIbQ9DjVeZwLO+SQuewWURU4Iy7pivV1eLY6j5Xx6YFG1Z7
	 CuPpih8g1C5Mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2070B568FD;
	Tue, 22 Dec 2026 16:37:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:25 +0100
Subject: [PATCH v7 9/9] ntfs: stop readdir in an index that is not a tree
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-9-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4168;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zg3IAghCKeUbjOkLFSIUqK/2L430TQWGEdqgMdT/Ky8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5XarYjn3zSgwNvjBFcSgViNkV7hZRMrZ+6qzitvSj
 cr5y/50lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCLL0xn+yk/m53378snDP0sU
 r7VMDH23cZFW1q/6xducUn5m3viwqJPhfwYH390a/WVesY0TZ0XVpbHeOuS2rljz5y6XnKezJKS
 9GQE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

In a damaged index, the entries of a block can all point to the same
child block. ntfs_readdir() then walks through that block once for each
of them. With 30 blocks that each point to the next one twice, that
is a billion times, with the mrec_lock of the directory held. The check
for unsorted names does not end this when none of the names is shown,
for example because all are DOS names.

Count the entries, and return -EIO when there are more than the index
has room for. If names were returned before that, go on after them, and
return the error at the end. The size of the index comes from the volume
too, so do not take it for larger than the volume, and let a fatal
signal end the walk.

tests/ntfs_readdir_error.sh in linux-ntfs [1] takes seconds instead
of milliseconds without this change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index fb2a7762f22..edcde693bfb 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -9,6 +9,7 @@
 
 #include <linux/blkdev.h>
 #include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/string.h>
 
 #include "collate.h"
@@ -689,6 +690,7 @@ static inline int ntfs_filldir(struct ntfs_volume *vol,
 
 struct ntfs_file_private {
 	bool end_in_iterate;
+	bool not_a_tree;
 	loff_t curr_pos;
 	u32 key_length;
 	struct file_name_attr key;
@@ -756,6 +758,29 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inode *ia_ni, loff_t pos)
 	return 0;
 }
 
+/*
+ * Are there bytes for @nr entries in the index?  In a damaged one, several
+ * entries can point to the same block, and those in it as well.  The walk down
+ * all these ways takes hours, although the index is small.
+ */
+static bool ntfs_readdir_fits(struct ntfs_index_context *ictx, u64 nr)
+{
+	struct ntfs_inode *ndir = ictx->idx_ni;
+	struct ntfs_volume *vol = ndir->vol;
+	u64 size = vol->mft_record_size;
+
+	/* The size of the index can be wrong, too. */
+	if (ictx->ia_ni)
+		size += min_t(u64, i_size_read(VFS_I(ictx->ia_ni)),
+			      ntfs_cluster_to_bytes(vol, vol->nr_clusters));
+	if (nr <= size / offsetof(struct index_entry, key.file_name.file_name))
+		return true;
+
+	ntfs_error(vol->sb, "Index of directory inode %llu is not a tree.",
+		   ndir->mft_no);
+	return false;
+}
+
 /*
  * ntfs_readdir_fill - copy index entries of a directory to a buffer
  * @file:	open directory
@@ -790,6 +815,7 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 	unsigned int nofs_flags;
+	u64 nr = 0;
 
 	*used = 0;
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
@@ -935,6 +961,16 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 		if (!next)
 			break;
 nextdir:
+		if (!ntfs_readdir_fits(ictx, ++nr)) {
+			private->not_a_tree = true;
+			err = -EIO;
+			goto out;
+		}
+		cond_resched();
+		if (fatal_signal_pending(current)) {
+			err = -EINTR;
+			goto out;
+		}
 		if (ie_pos < actor->pos) {
 			ie_pos += le16_to_cpu(next->length);
 			continue;
@@ -1074,7 +1110,10 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			 */
 			private->key_length = 0;
 			private->end_in_iterate = false;
+			private->not_a_tree = false;
 		} else if (private->end_in_iterate) {
+			if (private->not_a_tree)
+				return -EIO;
 			kfree(file->private_data);
 			file->private_data = NULL;
 			return 0;
@@ -1153,6 +1192,8 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		/* The error is about an entry that was not reached yet. */
 		if (stop)
 			err = 0;
+		else if (private->end_in_iterate && private->not_a_tree)
+			err = -EIO;
 		/*
 		 * getdents() drops an error if it returned names. The next call
 		 * then starts after them and meets it again.

-- 
2.56.1


