Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095712;
	b=yOAtPG5hALdDwBQE6l9kCZT7HNqZNzk9H3dOsKLousTdZ53idDnyR4PS0+y8alGr8DnE
	 tlSw226PpSIBChoBrHEGO9W6WyI1/nXxiTSdJ4ONpfozYKx6liQrtbXuaawmBLyAm8k0V
	 oq+DA3UJ6EGuhmfwZzoKY+mQBGMEZjfpk3UpdZd4XVEI5cmVtRA5mdmyp0CrthETGyRd4
	 rY4jg+ZugrFsHY46vl2biiMppGDSCBiYraK/KbbYUVRrVResnzYN5aNQlqZA6RThsAhFY
	 H6gkiRQp2E9JoGeEN3VGasmBi6uksSLaC38LOil+BtmRJ1LZMfoAwdp1J2OXJ2IcP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095712;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SzmFEQ5zR1czFvMER4A97ahNklE4eisg1RfwDpmdtvM=;
	b=ze695NSNG+6WfTLDJQV4j33EvziF026+x5s+J5auCUhiFODneHTMcaW1BYpV8sto7Pgz
	 WKeIcVFU8hgw8ecbCVcWDNYoQwG4fImpAjLDCAIO2l1qXsmuAtQoxvmcBZK1HmmXuFf7b
	 udQK/xPQ1i7NFNXITAWnwuMHGl0ABO2MJnLS1Um6AeY8yBnvktM352/dujamIyYwVYlkK
	 bBa5PyjtvUiR6SHKOMH/1TPbyX8p/gKgX+ptk5IwB48EPocgNwz++uyr6ei5J9tD8mOBa
	 gdyhFpxP77++LiukuWyD2nS0w5o1wg2wuAs/cjBd+6EYetts4wgtMsxWEXN+9i1+2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=auoawd1m;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2A7606A320
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2A7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=auoawd1m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Sz
	mFEQ5zR1czFvMER4A97ahNklE4eisg1RfwDpmdtvM=; b=auoawd1mDKI+TgakMH
	lBd/j0fD8RQCpkEPLGTf/T8gd2MUTWLzdiWXRZ7tI6XK5Fm8zD4Mu+G+hemD5zZW
	levXug9sdqBFEidG0fvkigZl7nc8DWcdI/0nQSLaWVlcGBTIWWMkcgCMFaDd8SDx
	9NTNINdZWUJIJ0HBdsw4AoWkY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3v7tNwyxrfMVwNg--.18864S9;
	Thu, 24 Dec 2026 15:01:41 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 07/16] ntfs: trace attribute lookup, resizing and residency changes
Date: Thu, 24 Dec 2026 15:01:13 +0800
Message-Id: <20261224070122.1439722-8-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224070122.1439722-1-dand_wu@163.com>
References: <20261224070122.1439722-1-dand_wu@163.com>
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
X-CM-TRANSID:QCgvCgD3v7tNwyxrfMVwNg--.18864S9
X-Coremail-Antispam: 1Uf129KBjvAXoWfGrW7try3Cr4kAw47Xr15twb_yoW8CFy7Jo
	W3AF90kw4v9r1jvw4vk3WkG34kZasxGF4rJw45ZrWYk3Z7K34UAw4rAw1rGa4F9w15Kws8
	u34xtan5uFn7Xrykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4Rb4SOUUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6Rbrg2ssw1bmwwAA3g

From: Dandan Wu <wudandan@kylinos.cn>

Add events for attribute lookup and size changes, with return values,
and for residency conversion and removal requests. Record the attribute
type and UTF-16LE name to distinguish attributes sharing an MFT record.
Include attribute truncation and data-size updates during write rollback.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     |  88 +++++++++++------
 fs/ntfs/ntfs_trace.h | 218 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 280 insertions(+), 26 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 45c01b10a7db..a0fa2942e3fa 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -25,12 +25,13 @@
 #include "attrlist.h"
 #include "lcnalloc.h"
 #include "debug.h"
 #include "mft.h"
 #include "ntfs.h"
 #include "iomap.h"
+#include "ntfs_trace.h"
 
 __le16 AT_UNNAMED[] = { cpu_to_le16('\0') };
 
 /*
  * Maximum size allowed for reading attributes by ntfs_attr_readall().
  * Extended attribute, reparse point are not expected to be larger than this size.
@@ -1634,24 +1635,29 @@ static int ntfs_external_attr_find(const __le32 type,
 int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 		const u32 name_len, const u32 ic,
 		const s64 lowest_vcn, const u8 *val, const u32 val_len,
 		struct ntfs_attr_search_ctx *ctx)
 {
 	struct ntfs_inode *base_ni;
+	int err;
 
 	ntfs_debug("Entering.");
 	if (ctx->base_ntfs_ino)
 		base_ni = ctx->base_ntfs_ino;
 	else
 		base_ni = ctx->ntfs_ino;
 	/* Sanity check, just for debugging really. */
 	if (!base_ni || !NInoAttrList(base_ni) || type == AT_ATTRIBUTE_LIST)
-		return ntfs_attr_find(type, name, name_len, ic, val, val_len,
-				ctx);
-	return ntfs_external_attr_find(type, name, name_len, ic, lowest_vcn,
-			val, val_len, ctx);
+		err = ntfs_attr_find(type, name, name_len, ic, val, val_len,
+				     ctx);
+	else
+		err = ntfs_external_attr_find(type, name, name_len, ic, lowest_vcn,
+					      val, val_len, ctx);
+	trace_ntfs_attr_lookup(base_ni, type, name, name_len,
+			       lowest_vcn, err);
+	return err;
 }
 
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
  * @ni:         ntfs inode with which to initialize the search context
@@ -2038,12 +2044,13 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 	unsigned long flags;
 	int mp_size, mp_ofs, name_ofs, arec_size, err, err2;
 	u32 attr_size;
 	u8 old_res_attr_flags;
 	bool sync;
 
+	trace_ntfs_attr_make_non_resident(ni, data_size, nowait);
 	if (NInoNonResident(ni)) {
 		ntfs_warning(vol->sb,
 			"Trying to make non-resident attribute non-resident.  Aborting...\n");
 		return -EINVAL;
 	}
 
@@ -2434,29 +2441,35 @@ int ntfs_attr_set(struct ntfs_inode *ni, s64 ofs, s64 cnt, const u8 val)
 int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	int err = 0;
 
-	if (!NInoNonResident(ni))
-		return -EINVAL;
+	if (!NInoNonResident(ni)) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
-	if (IS_ERR(ctx))
-		return PTR_ERR(ctx);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto trace_out;
+	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			       CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err)
 		goto out_ctx;
 
 	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(new_size);
 	ni->initialized_size = new_size;
 	mark_mft_record_dirty(ctx->ntfs_ino);
 out_ctx:
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_set_initialized_size(ni, new_size, err);
 	return err;
 }
 
 /*
  * ntfs_attr_set_data_size - set the data size of a non-resident attribute
  * without changing its allocation
@@ -2468,18 +2481,22 @@ int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	int err = 0;
 
 	if (!NInoNonResident(ni) || new_size < ni->initialized_size ||
-	    new_size > ni->allocated_size)
-		return -EINVAL;
+	    new_size > ni->allocated_size) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
-	if (IS_ERR(ctx))
-		return PTR_ERR(ctx);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto trace_out;
+	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			       CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err)
 		goto out_ctx;
 
@@ -2488,12 +2505,14 @@ int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
 	/* Update data size in the index. */
 	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
 		NInoSetFileNameDirty(ni);
 	mark_mft_record_dirty(ctx->ntfs_ino);
 out_ctx:
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_set_data_size(ni, new_size, err);
 	return err;
 }
 
 /*
  * ntfs_make_room_for_attr - make room for an attribute inside an mft record
  * @m:		mft record
@@ -4339,12 +4358,13 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
 	struct ntfs_volume *vol = ni->vol;
 	struct super_block *sb = vol->sb;
 	struct attr_record *a = ctx->attr;
 	int name_ofs, val_ofs, err;
 	s64 arec_size, freed;
 
+	trace_ntfs_attr_make_resident(ni);
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
 			(unsigned long long)ni->mft_no, ni->type);
 
 	/* Should be called for the first extent of the attribute. */
 	if (le64_to_cpu(a->data.non_resident.lowest_vcn)) {
 		ntfs_debug("Eeek!  Should be called for the first extent of the attribute.  Aborting...\n");
@@ -5336,70 +5356,76 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 	return err;
 }
 
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size)
 {
+	unsigned int holes = NVolDisableSparse(ni->vol) ?
+			     HOLES_NO : HOLES_OK;
 	int err = 0;
 
+	trace_ntfs_attr_truncate_enter(ni, newsize, holes);
 	if (newsize < 0 ||
 	    (ni->mft_no == FILE_MFT && ni->type == AT_DATA)) {
 		ntfs_debug("Invalid arguments passed.\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x, size %lld\n",
 			(unsigned long long)ni->mft_no, ni->type, newsize);
 
 	if (NInoNonResident(ni)) {
 		if (newsize > i_size) {
 			down_write(&ni->runlist.lock);
 			err = ntfs_non_resident_attr_expand(
-					ni, newsize, 0,
-					NVolDisableSparse(ni->vol) ?
-					HOLES_NO : HOLES_OK, ni);
+					ni, newsize, 0, holes, ni);
 			up_write(&ni->runlist.lock);
 		} else
 			err = ntfs_non_resident_attr_shrink(
 					ni, newsize, NULL, true);
 	} else
-		err = ntfs_resident_attr_resize(ni, newsize, 0,
-						NVolDisableSparse(ni->vol) ?
-						HOLES_NO : HOLES_OK);
+		err = ntfs_resident_attr_resize(ni, newsize, 0, holes);
 	ntfs_debug("Return status %d\n", err);
+trace_out:
+	trace_ntfs_attr_truncate_exit(ni, err);
 	return err;
 }
 
 int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 			    const s64 prealloc_size,
 			   struct ntfs_inode *locked_ni)
 {
 	int err = 0;
 
+	trace_ntfs_attr_expand_enter(ni, newsize, prealloc_size);
 	if (newsize < 0 ||
 	    (ni->mft_no == FILE_MFT && ni->type == AT_DATA)) {
 		ntfs_debug("Invalid arguments passed.\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x, size %lld\n",
 			(unsigned long long)ni->mft_no, ni->type, newsize);
 
 	if (ni->data_size == newsize &&
 		(!prealloc_size || prealloc_size <= ni->allocated_size)) {
 		ntfs_debug("Size is already ok\n");
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 
 	/*
 	 * Encrypted attributes are not supported. We return access denied,
 	 * which is what Windows NT4 does, too.
 	 */
 	if (NInoEncrypted(ni)) {
 		pr_err("Failed to truncate encrypted attribute\n");
-		return -EACCES;
+		err = -EACCES;
+		goto trace_out;
 	}
 
 	if (NInoNonResident(ni)) {
 		if (newsize > ni->data_size || prealloc_size > ni->allocated_size)
 			err = ntfs_non_resident_attr_expand(
 					ni, newsize, prealloc_size,
@@ -5409,12 +5435,14 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 		err = ntfs_resident_attr_resize(ni, newsize, prealloc_size,
 						NVolDisableSparse(ni->vol) ?
 						HOLES_NO : HOLES_OK);
 	if (!err)
 		i_size_write(VFS_I(ni), newsize);
 	ntfs_debug("Return status %d\n", err);
+trace_out:
+	trace_ntfs_attr_expand_exit(ni, err);
 	return err;
 }
 
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize,
 		     const s64 prealloc_size)
 {
@@ -5436,38 +5464,43 @@ int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize,
 int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 				unsigned int holes,
 			       struct ntfs_inode *locked_ni)
 {
 	int err;
 
+	trace_ntfs_attr_truncate_enter(ni, newsize, holes);
 	if (newsize < 0 ||
 	    (ni->mft_no == FILE_MFT && ni->type == AT_DATA)) {
 		ntfs_debug("Invalid arguments passed.\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x, size %lld\n",
 			(unsigned long long)ni->mft_no, ni->type, newsize);
 
 	if (ni->data_size == newsize) {
 		ntfs_debug("Size is already ok\n");
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 
 	/*
 	 * Encrypted attributes are not supported. We return access denied,
 	 * which is what Windows NT4 does, too.
 	 */
 	if (NInoEncrypted(ni)) {
 		pr_err("Failed to truncate encrypted attribute\n");
-		return -EACCES;
+		err = -EACCES;
+		goto trace_out;
 	}
 
 	if (NInoCompressed(ni)) {
 		pr_err("Failed to truncate compressed attribute\n");
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto trace_out;
 	}
 
 	if (NInoNonResident(ni)) {
 		if (newsize > ni->data_size)
 			err = ntfs_non_resident_attr_expand(
 					ni, newsize, 0, holes, locked_ni);
@@ -5480,12 +5513,14 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 	 * A failed shrink can come after the new size was written, so stay
 	 * on the size in the record.
 	 */
 	if (NInoAttr(ni))
 		i_size_write(VFS_I(ni), err ? ni->data_size : newsize);
 	ntfs_debug("Return status %d\n", err);
+trace_out:
+	trace_ntfs_attr_truncate_exit(ni, err);
 	return err;
 }
 
 int ntfs_attr_truncate_i(struct ntfs_inode *ni, const s64 newsize,
 			 unsigned int holes)
 {
@@ -5693,12 +5728,13 @@ int ntfs_attr_rm(struct ntfs_inode *ni)
 {
 	struct ntfs_attr_search_ctx *ctx;
 	int err = 0, ret = 0;
 	struct ntfs_inode *base_ni;
 	struct super_block *sb = ni->vol->sb;
 
+	trace_ntfs_attr_remove(ni);
 	base_ni = ntfs_base_inode(ni);
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
 			(long long) ni->mft_no, ni->type);
 
 	/* Free cluster allocation. */
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 4cc91e749a8c..87b2e8f30455 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -294,12 +294,22 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_setattr_size_exit,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_write_inode_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_expand_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
 DECLARE_EVENT_CLASS(ntfs_iget_class,
 	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
 		 bool new_inode, int error),
 	TP_ARGS(sb, attr, new_inode, error),
 	TP_STRUCT__entry(
 		__field(u64, ino)
@@ -656,12 +666,220 @@ TRACE_EVENT(ntfs_tmpfile,
 	),
 	TP_printk("dev %d:%d parent 0x%llx mode 0%o",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  __entry->parent, __entry->mode)
 );
 
+TRACE_EVENT(ntfs_attr_expand_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, s64 prealloc_size),
+	TP_ARGS(ni, new_size, prealloc_size),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, new_size)
+		__field(s64, prealloc_size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->prealloc_size = prealloc_size;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld prealloc_size %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->prealloc_size)
+);
+
+TRACE_EVENT(ntfs_attr_truncate_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, unsigned int holes),
+	TP_ARGS(ni, new_size, holes),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, new_size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(unsigned int, holes)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->holes = holes;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld holes %u",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->holes)
+);
+
+TRACE_EVENT(ntfs_attr_make_non_resident,
+	TP_PROTO(struct ntfs_inode *ni, s64 size, bool nowait),
+	TP_ARGS(ni, size, nowait),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(bool, nowait)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->size = size;
+		__entry->nowait = nowait;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s size %lld nowait %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->size, __entry->nowait)
+);
+
+TRACE_EVENT(ntfs_attr_make_resident,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->size = ni->data_size;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s size %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->size)
+);
+
+DECLARE_EVENT_CLASS(ntfs_attr_size_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error),
+	TP_ARGS(ni, new_size, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, new_size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->error)
+);
+
+DEFINE_EVENT(ntfs_attr_size_class, ntfs_attr_set_initialized_size,
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error),
+	TP_ARGS(ni, new_size, error)
+);
+
+DEFINE_EVENT(ntfs_attr_size_class, ntfs_attr_set_data_size,
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error),
+	TP_ARGS(ni, new_size, error)
+);
+
+TRACE_EVENT(ntfs_attr_remove,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)))
+);
+
+TRACE_EVENT_CONDITION(ntfs_attr_lookup,
+	TP_PROTO(struct ntfs_inode *ni, __le32 type, const __le16 *name,
+		 u32 name_len, s64 vcn, int error),
+	TP_ARGS(ni, type, name, name_len, vcn, error),
+	TP_CONDITION(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(type);
+		if (name_len)
+			memcpy(__get_dynamic_array(name), name,
+			       name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

