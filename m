Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370668;
	b=LhNUUWjJv2DbMlSuSIC/T1Zr1Hh7+kaUUEr9zQeoDBXOTlzyh+Qpr6j7bmWXvEeFWzD2
	 XXvcqR4URqdRMe/wnXir4JoW1FqP+qxvi9+9mDBR+/a9tcLwzfGu3bMcN6qfWChLwksMp
	 xL1yxDbnm1+cMrRQcQSA3v3WD7KLQq28vAxUtlksVykd7WcXMejxZy7eNs6woKVys2C1c
	 ZW1mhN54KICyet9+dHLZN98R+GT9MXu4t9atcdceLstxUJIO1iCwBd/u6/FY3/+3U/ZHj
	 CqV+VccW5SDZQ7RZqjKhll5iNWgQOAqZ3MgZl68ixfQoSCZP0uSz9cHL4BvL+zMM0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370668;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=F+yR5N26UbHm8ltUoemXSO6YR2buvGlyA0N54jSYZkE=;
	b=VmI8KGBW2uzapU/usQgEViqLZW8RqgEEDGQcVlwfvH8PsZM4DPD51iKckSlyRkug65gp
	 eCD8NjCEgzcfGbwfKOiP/WCFtY6KDN/eJz8FcijLMWYdAKYjApSwHq/l31+jrB60cQRai
	 QI+OGHW6PzmJ5WY4OH7Fe6FNGej20u03AjAkaAX9GMS0ZZuB1Oi0L9v5U8R5MUKqBlnBN
	 tOZNl8vPmsfN4Ni3v4nXWMzOf76Uf2HTa6/Va7vSTheAruyWhhSeyeybMf2fk0Aa76wIS
	 jiBM24ljounyFfCjpxsdQ+xhVSraui8ZGSDiae0dVdkBJ6fh+k1pGG76vkl+gX6VceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mF5eyYSi;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0038606A33B
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0038606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mF5eyYSi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=F+
	yR5N26UbHm8ltUoemXSO6YR2buvGlyA0N54jSYZkE=; b=mF5eyYSih0QLwFWcll
	4b2u8SF8GWkFVpn8JQmernDj1CXgNwBJzjU1U4tOsF+9cjtiv0/MDN7YeryNB7Up
	q4MtVJc8ubLFX0sKQ2yOoGs5WqB1BWrvZVm3C+Qh3v5mWo3OnB/oVzmJMx/c6mKh
	IZiyVkkFSvkbszgtTqnIO9rPk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXndnXcBJr3gk_Iw--.60863S9;
	Fri, 04 Dec 2026 15:50:53 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 15/31] ntfs: report attribute resize and relocation recovery failures
Date: Fri,  4 Dec 2026 15:49:08 +0800
Message-Id: <20261204074924.3927421-16-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PCgvCgDXndnXcBJr3gk_Iw--.60863S9
X-Coremail-Antispam: 1Uf129KBjvAXoW3uF47Aw1ftrWrXr4UJFW8JFb_yoW8GryfAo
	WSvF4FywnY9ryYy3yjk3WDt3srZw4DG398JrWYyrsrAFs2q3WDC343Gw13Wayfuw1Fgrn0
	qw1xtF4kAF18JFy3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4R1rWcUUUUU
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC8B6ym2sScN7T8QAA3y

From: Dandan Wu <wudandan@kylinos.cn>

Resize can fail after changing allocation or record placement without
reporting the resulting state. Report failed recovery and missing
required attributes, preserving allocation errors and using
EFSCORRUPTED for confirmed corruption.

After a nonresident shrink, report context or lookup failures when the
old data size exceeds the shortened allocation. Track record moves in
resident resize and attribute-list mapping updates, and report
incomplete changes or failed list persistence unless the updater
already reported the error. Preserve resize and relocation errnos,
keeping early allocation failures distinct.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
Changes in v7:
Remove unreachable signal cases after metadata lookup during shrink;
retain ENOMEM reporting when the size update is incomplete.

 fs/ntfs/attrib.c | 138 +++++++++++++++++++++++++++++++++++++----------
 fs/ntfs/inode.c  |  11 ++--
 fs/ntfs/inode.h  |   2 +-
 3 files changed, 118 insertions(+), 33 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 0bea77144b6d..86c56575c546 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4246,6 +4246,9 @@ retry:
 			 * attributes and try again.
 			 */
 			if (ni->type == AT_ATTRIBUTE_LIST) {
+				bool moved;
+				bool reported;
+
 				ntfs_attr_put_search_ctx(ctx);
 				ctx = NULL;
 				if (locked_ni == ni || defer_attrlist) {
@@ -4253,12 +4256,19 @@ retry:
 					goto put_err_out;
 				}
 				err = ntfs_inode_free_space(base_ni, mp_size -
-							cur_max_mp_size);
-				if (err)
-					return err;
-				err = ntfs_attrlist_update_locked(base_ni, locked_ni, NULL);
-				if (err)
-					return err;
+							cur_max_mp_size, &moved);
+				if (err) {
+					if (moved)
+						report_err = err;
+					goto put_err_out;
+				}
+				err = ntfs_attrlist_update_locked(base_ni, locked_ni,
+								  &reported);
+				if (err) {
+					if (moved && !reported)
+						report_err = err;
+					goto put_err_out;
+				}
 				goto retry;
 			}
 
@@ -4310,10 +4320,16 @@ retry:
 		mark_mft_record_dirty(ctx->ntfs_ino);
 		if ((ctx->ntfs_ino->nr_extents == -1 || NInoAttrList(ctx->ntfs_ino)) &&
 		    ctx->attr->type != AT_ATTRIBUTE_LIST) {
+			bool reported;
+
 			ctx->al_entry->lowest_vcn = cpu_to_le64(stop_vcn);
-			err = ntfs_attrlist_update_locked(base_ni, locked_ni, NULL);
-			if (err)
+			err = ntfs_attrlist_update_locked(base_ni, locked_ni,
+							  &reported);
+			if (err) {
+				if (!reported)
+					report_err = err;
 				goto put_err_out;
+			}
 		}
 
 		/*
@@ -4665,6 +4681,7 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 					struct ntfs_inode *locked_ni,
 					bool pagecache_truncated)
 {
+	int report_err = 0;
 	struct ntfs_volume *vol;
 	struct ntfs_attr_search_ctx *ctx;
 	s64 first_free_vcn;
@@ -4672,6 +4689,7 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 	int err;
 	struct ntfs_inode *base_ni;
 	bool runlist_locked = locked_ni == ni;
+	bool sizes_inconsistent = false;
 
 	ntfs_debug("Inode 0x%llx attr 0x%x new size %lld\n",
 		(unsigned long long)ni->mft_no, ni->type, (long long)newsize);
@@ -4749,7 +4767,9 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		ntfs_attr_put_search_ctx(ctx);
 
 		/* Truncate the runlist itself. */
-		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
+		err = ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn);
+		if (err) {
+			report_err = err;
 			/*
 			 * Failed to truncate the runlist, so just throw it
 			 * away, it will be mapped afresh on next use.
@@ -4777,24 +4797,35 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 		if (err) {
 			ntfs_debug("Eeek! Mapping pairs update failed. Leaving inconstant metadata. Run chkdsk.\n");
+			report_err = err;
 			goto unlock_runlist;
 		}
 		if (!runlist_locked)
 			up_write(&ni->runlist.lock);
+		sizes_inconsistent = ni->allocated_size < ni->data_size;
 	}
 
 	/* Get the first attribute record. */
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
+		/* The old sizes no longer describe the shortened allocation. */
+		if (sizes_inconsistent)
+			report_err = PTR_ERR(ctx);
 		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
+		err = PTR_ERR(ctx);
+		goto out;
 	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 				CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err) {
-		if (err == -ENOENT)
-			err = -EIO;
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			report_err = -EFSCORRUPTED;
+		} else if (sizes_inconsistent && err == -ENOMEM) {
+			/* Allocation failure leaves the size update incomplete. */
+			report_err = err;
+		}
 		ntfs_debug("Eeek! Lookup of first attribute extent failed. Leaving inconstant metadata.\n");
 		goto put_err_out;
 	}
@@ -4843,11 +4874,14 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 	return 0;
 put_err_out:
 	ntfs_attr_put_search_ctx(ctx);
-	return err;
+	goto out;
 
 unlock_runlist:
 	if (!runlist_locked)
 		up_write(&ni->runlist.lock);
+out:
+	if (report_err)
+		ntfs_report_file_metadata_error(VFS_I(base_ni), report_err);
 	return err;
 }
 
@@ -4866,6 +4900,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		const s64 prealloc_size, unsigned int holes,
 		struct ntfs_inode *locked_ni)
 {
+	int report_err = 0;
 	s64 lcn_seek_from;
 	s64 first_free_vcn;
 	struct ntfs_volume *vol;
@@ -5044,7 +5079,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 				 rl->length != first_free_vcn -
 					ntfs_bytes_to_cluster(vol, ni->allocated_size) ||
 				 rl[1].length)) {
-				ntfs_cluster_free_from_rl(vol, rl);
+				err2 = ntfs_cluster_free_from_rl(vol, rl);
+				if (err2)
+					ntfs_report_file_metadata_error(VFS_I(base_ni), err2);
 				kvfree(rl);
 				rl = ntfs_cluster_alloc(vol,
 						ntfs_bytes_to_cluster(vol,
@@ -5065,11 +5102,19 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 			/* Append new clusters to attribute runlist. */
 			rln = ntfs_runlists_merge(&ni->runlist, rl, 0, &new_rl_count);
 			if (IS_ERR(rln)) {
+				int free_err;
+
+				err = PTR_ERR(rln);
+				if (err != -ENOMEM) {
+					err = -EFSCORRUPTED;
+					report_err = -EFSCORRUPTED;
+				}
 				/* Failed, free just allocated clusters. */
 				ntfs_error(sb, "Run list merge failed");
-				ntfs_cluster_free_from_rl(vol, rl);
+				free_err = ntfs_cluster_free_from_rl(vol, rl);
+				if (free_err)
+					ntfs_report_file_metadata_error(VFS_I(base_ni), free_err);
 				kvfree(rl);
-				err = -EIO;
 				goto unlock_runlist;
 			}
 			ni->runlist.rl = rln;
@@ -5115,8 +5160,10 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			       CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err) {
-		if (err == -ENOENT)
-			err = -EIO;
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			report_err = -EFSCORRUPTED;
+		}
 		if (ni->allocated_size != org_alloc_size)
 			goto rollback;
 		goto put_err_out;
@@ -5140,8 +5187,10 @@ rollback_locked:
 	/* Free allocated clusters. */
 	freed = ntfs_cluster_free(ni, ntfs_bytes_to_cluster(vol, org_alloc_size),
 				  -1, ctx);
-	if (freed < 0)
+	if (freed < 0) {
 		ntfs_debug("Leaking clusters");
+		ntfs_report_file_metadata_error(VFS_I(base_ni), freed);
+	}
 
 	/*
 	 * Now, truncate the runlist itself.  Restore allocated_size before
@@ -5163,10 +5212,14 @@ rollback_locked:
 		kvfree(ni->runlist.rl);
 		ni->runlist.rl = NULL;
 		ntfs_error(sb, "Couldn't truncate runlist. Rollback failed");
+		ntfs_report_file_metadata_error(VFS_I(base_ni), err2);
 	} else {
 		/* Restore mapping pairs. */
-		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
+		err2 = __ntfs_attr_update_mapping_pairs(ni, 0, ni, true);
+		if (err2) {
 			ntfs_error(sb, "Failed to restore old mapping pairs");
+			ntfs_report_file_metadata_error(VFS_I(base_ni), err2);
+		}
 
 		if (NInoSparse(ni) || NInoCompressed(ni)) {
 			ni->itype.compressed.size =  org_compressed_size;
@@ -5178,14 +5231,17 @@ rollback_locked:
 		up_write(&ni->runlist.lock);
 	if (ctx)
 		ntfs_attr_put_search_ctx(ctx);
-	return err;
+	goto out;
 put_err_out:
 	if (ctx)
 		ntfs_attr_put_search_ctx(ctx);
-	return err;
+	goto out;
 unlock_runlist:
 	if (!runlist_locked)
 		up_write(&ni->runlist.lock);
+out:
+	if (report_err)
+		ntfs_report_file_metadata_error(VFS_I(base_ni), report_err);
 	return err;
 }
 
@@ -5206,6 +5262,7 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 	struct super_block *sb = vol->sb;
 	int err = -EIO;
 	struct ntfs_inode *base_ni, *ext_ni = NULL;
+	bool moved, reported;
 
 attr_resize_again:
 	ntfs_debug("Inode 0x%llx attr 0x%x new size %lld\n",
@@ -5227,6 +5284,11 @@ attr_resize_again:
 	err = ntfs_attr_lookup(attr_ni->type, attr_ni->name, attr_ni->name_len,
 			CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err) {
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(VFS_I(base_ni),
+							-EFSCORRUPTED);
+		}
 		ntfs_error(sb, "ntfs_attr_lookup failed");
 		goto put_err_out;
 	}
@@ -5379,6 +5441,10 @@ attr_resize_again:
 			continue;
 		}
 		if (IS_ERR(tvi)) {
+			if (PTR_ERR(tvi) == -ENOENT) {
+				ntfs_report_file_metadata_error(VFS_I(base_ni),
+								-EFSCORRUPTED);
+			}
 			ntfs_error(sb, "Couldn't open attribute");
 			continue;
 		}
@@ -5417,16 +5483,22 @@ attr_resize_again:
 				return err;
 		}
 
-		err = ntfs_inode_free_space(base_ni, sizeof(struct attr_record));
+		err = ntfs_inode_free_space(base_ni, sizeof(struct attr_record),
+					    &moved);
 		if (err) {
-			err = -ENOSPC;
+			/* Previously moved records are not restored on this exit. */
+			if (moved)
+				ntfs_report_file_metadata_error(VFS_I(base_ni), err);
 			ntfs_error(sb,
 				"Couldn't free space in the MFT record to make attribute list non resident");
 			return err;
 		}
-		err = ntfs_attrlist_update(base_ni);
-		if (err)
+		err = ntfs_attrlist_update_locked(base_ni, NULL, &reported);
+		if (err) {
+			if (moved && !reported)
+				ntfs_report_file_metadata_error(VFS_I(base_ni), err);
 			return err;
+		}
 		goto attr_resize_again;
 	}
 
@@ -5440,6 +5512,11 @@ attr_resize_again:
 	err = ntfs_attr_lookup(attr_ni->type, attr_ni->name, attr_ni->name_len,
 			CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err) {
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(VFS_I(base_ni),
+							-EFSCORRUPTED);
+		}
 		ntfs_error(sb, "%s: Attribute lookup failed 2", __func__);
 		goto put_err_out;
 	}
@@ -5476,13 +5553,16 @@ attr_resize_again:
 	err = ntfs_attr_record_move_to(ctx, ext_ni);
 	if (err) {
 		ntfs_error(sb, "Couldn't move attribute to new MFT record");
-		err = -ENOMEM;
 		goto put_err_out;
 	}
 
-	err = ntfs_attrlist_update(base_ni);
-	if (err < 0)
+	err = ntfs_attrlist_update_locked(base_ni, NULL, &reported);
+	if (err < 0) {
+		/* The record moved, but its on-disk list entry is still stale. */
+		if (!reported)
+			ntfs_report_file_metadata_error(VFS_I(base_ni), err);
 		goto put_err_out;
+	}
 
 	ntfs_attr_put_search_ctx(ctx);
 	/* Try to perform resize once again. */
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 338487675031..ab18aeea5654 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3365,7 +3365,7 @@ int ntfs_inode_add_attrlist(struct ntfs_inode *ni)
 	/* Free space if there is not enough it for $ATTRIBUTE_LIST. */
 	if (le32_to_cpu(ni_mrec->bytes_allocated) -
 			le32_to_cpu(ni_mrec->bytes_in_use) < attr_al_len) {
-		if (ntfs_inode_free_space(ni, (int)attr_al_len)) {
+		if (ntfs_inode_free_space(ni, (int)attr_al_len, NULL)) {
 			/* Failed to free space. */
 			err = -ENOSPC;
 			ntfs_error(ni->vol->sb, "Failed to free space for attrlist");
@@ -3648,16 +3648,19 @@ static int ntfs_attr_position(__le32 type, struct ntfs_attr_search_ctx *ctx)
  * ntfs_inode_free_space - free space in the MFT record of inode
  * @ni:		ntfs inode in which MFT record free space
  * @size:	amount of space needed to free
+ * @moved:	optional output, set if any attribute record was moved
  *
  * Return 0 on success or error.
  */
-int ntfs_inode_free_space(struct ntfs_inode *ni, int size)
+int ntfs_inode_free_space(struct ntfs_inode *ni, int size, bool *moved)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	int freed, err;
 	struct mft_record *ni_mrec;
 	struct super_block *sb;
 
+	if (moved)
+		*moved = false;
 	if (!ni || size < 0)
 		return -EINVAL;
 	ntfs_debug("Entering for inode %llu, size %d\n", ni->mft_no, size);
@@ -3665,7 +3668,7 @@ int ntfs_inode_free_space(struct ntfs_inode *ni, int size)
 	sb = ni->vol->sb;
 	ni_mrec = map_mft_record(ni);
 	if (IS_ERR(ni_mrec))
-		return -EIO;
+		return PTR_ERR(ni_mrec);
 
 	freed = (le32_to_cpu(ni_mrec->bytes_allocated) -
 			le32_to_cpu(ni_mrec->bytes_in_use));
@@ -3738,6 +3741,8 @@ retry:
 			break;
 		}
 		freed += record_size;
+		if (moved)
+			*moved = true;
 
 		/* Check whether we done. */
 		if (size <= freed) {
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index aebccb8a1413..ae3a31981808 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -376,7 +376,7 @@ int ntfs_inode_attach_all_extents(struct ntfs_inode *ni);
 int ntfs_inode_add_attrlist(struct ntfs_inode *ni);
 int ntfs_inode_free_empty_extents(struct ntfs_inode *ni);
 void ntfs_destroy_ext_inode(struct ntfs_inode *ni);
-int ntfs_inode_free_space(struct ntfs_inode *ni, int size);
+int ntfs_inode_free_space(struct ntfs_inode *ni, int size, bool *moved);
 s64 ntfs_inode_attr_pread(struct inode *vi, s64 pos, s64 count, u8 *buf);
 s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf,
 		bool sync);
-- 
2.51.0

