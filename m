Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074954;
	b=MMUnymPQcQzeGDz4E/++H51dhQkneUq7POJUY0J21JWPcwEgNdDrAVTrXaILHie19Sjl
	 sbp2i7/USnNgqwMb/7SnfKriu4mdgzEVgqSrwsvDeZ/SCRoxmx/6nQYxrP/uHK6jt0gt7
	 frg4K1Hd9UqYrM3l05Ev9QMzUadMuKHRUxkjO4CcMxMLzA8DxRtWj74UBJysDBUUcEKjI
	 Xmdj0vJG0+6vdAMW0echxHzPa0h8eX9zWW1Wwf6moDnTpe3WhVqTI1PZyjdaRrUkWqOx6
	 H+Ih1vH9xXBzLccbsn+kFZWWFa8YMkZNmQycaTwe3fB1OT+FNzwY+pq/+x88ba66Www==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
	b=1ixnphchElpx0h/NKoqfyX3gnYJyZSyNizX5f1qSQUmdQucLQ+smsBavs9MnRZLSQYpc
	 xmNL+DycF++fHEkC9xeJVlqejF11sB9grzWi/7vgmq2a3gCv8xEVho81QmzNkQXfk/ahN
	 h8GgoPN7hEWRdcnrUplpWr4Kdar4xMLvN4JFGpJKk9lnpy5zUDKwRB159iFMzB36SiKgX
	 ekcYK0slfwofFx/s6juv/tsJCogY3aMVN0xC7WWtqVYAxooZhSf+mtt+n22NvjhoE4PTB
	 axZyApYrOv7zzMKY9QhcK6FYvEZIYPBbppF+PCLwtoUfvFWsqli3Ww/NvAaPZNNBf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agZjyMgX;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE39606A33E
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 01:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE39606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agZjyMgX
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1313474eec.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074953; x=1798679753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
        b=agZjyMgXCxWDuUHeYsNcPeIskqapKpaLqXWf4SY394smNxZOII2fco98kd8fizVBCc
         7EEr0FCMnjzhuDX4ee24Yx2lnsuOBiiLe0YkH8A2TbBVYHx0QMn6oLaPK/niDP3zprFz
         Hwoxyxnk4N9HqZlokG3213sJGFlRXRKi30hV7wfOCh8MrB4vFTMNPeZjOWpErFJ2VMOP
         lGArPMi5cSs5mlG+wk2G6KZkh2haawpzATzumV3ECs7ikDsq/cCEPJFHQP8OX+aTgIDj
         zJQZkGwgvknfTOxXtUkWtdydDDVeYTfgjpeu2jXm9yDh/c0gre9E/Dpw84Tr7AO0z3P7
         9OWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074953; x=1798679753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqPFfzS8vUKl1g/tjYyVx3DlbyaaNtTZPtVdFg5CCI8=;
        b=ZRVcUFBSNIBUam0tOVRY7fTvzHeO2YL4Kz1giT7IL1og+xlpw4U1VDVMlUjtTyXqhz
         ImZyoWEpb0r9TSU5dTZShduyyES5feAlu1HTte1y3b71ZyiNCW8j+pC2q9NVHud2irfW
         mtUgnRN/mywtduulkO5wZ26yXEvc13QfC7J+5R5zP5erndjHghzu5oTwPXCESsknUj7f
         WzbfZG45TkjoHH2MzihcoqmPpmu5J/EoZN3jF8B4o0KBXTDshFN7YHmttr3JPsVkuqcT
         lGUkYb0NKuAq0oljD5q06WjX3OXqTiqcFDeHm8gRhf67L0FCUYfJmF3r/s1P8ysKVtP2
         yhKg==
X-Forwarded-Encrypted: i=1; AL+hErHvzeNPMUQVaCSlTajRt1v7Z0xe/mEgQSei0TinobY5f3kmXtVh3p4zJvgmsOck+jKlfj6E@lists.linux.dev
X-Gm-Message-State: AB4q+uG41QgzQDMIE/OlJV8UNC/e3zJXKjsG17SJdEqlATMSu5D3xaGV
	lcJ4fypAmjUDE1mL62LE3y2I2i+b/xOmOM2pXFWf/sD386mHB2QP1Yzz
X-Gm-Gg: AZFdTZcuwMLqtsmleV5voDxI0F/m/B3X515lAQHzSRTmy1+6SWhlktIBGapBuBZ/0Bv
	9SEfzmkItOnN3+OL0u8gYIqXQ1TM2BXel+S6TeEnbGDm2fJGJqrS76Q2kDf2KCfOYifUceWLb0/
	SYf1cqgqDJ9YI2HK+lz0tZhs4eUKNWQk/W+u9M0n+O1Ko0g36DvWV+zMILQQajsm5FF6RxE3Ncf
	05kt5R9h+LM41MkjbRZ1oPhBEBF8zxTpen00p/lGeGZq2FE4gl16kvYPWjGjb+ViwNy1rS12GCB
	v7TaO13twyL1TluqYOICUs1pf7jS5kEpj9EvfetSuA33Y04VFg+x55w6cGAzGAHk4VfrR13QHd6
	G/aHXOJVFen3m/eFEP50dk/yAG/R4edYH4JiQrUM0InmLfxPQMbW6WAvZDA8dY1kz+czdUlVb7q
	LFoql6d35xb18R3ogs5vsCVCtvz010+NuskaNDQ4BUooDHVQ20ArUWHO5szmZwPbJZ3l8WKgcyx
	nx9iNlBeQn9F7aJq1RHROSqWF1Vf1wSFQKy3GpKcDoeO0Sdo0OpSirM4haQufHQ1w9Hz259TOxq
	BxoceP5ZAyWCxsN9QWuQTW/hCyBGGrWk7OFSYrTPmTQpmOC2gfSxr22C22RjCGyK8jQOHVkiwWk
	IWp4s8mI3S/8HTTI=
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr10304713eec.26.1798074953328;
        Wed, 23 Dec 2026 17:15:53 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm49355868eec.9.2026.12.23.17.15.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:15:53 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 09:15:49 +0800
Message-ID: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
$Reparse and $ObjId system files, and reject keys that do not cover the
file_name_length of the file name attribute in ntfs_collate_file_name().
Pass the real attribute value length when updating file names in
ntfs_inode_sync_filename().

It is still possible for a crafted $Reparse or $ObjId inode with an
unnamed $DATA attribute to skip the view index validation when it is
loaded.  Reject such inodes when opening the view index, validate the
index root and entries and their collation rule in ntfs_index_lookup()
and ntfs_read_locked_index_inode(), and reject unsupported index block
sizes before using them.

Fixes: af0db57d4293 ("ntfs: update inode operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/collate.c   | 15 ++++++++++++--
 fs/ntfs/index.c     | 48 +++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/inode.c     | 41 +++++++++++++++++++++++++++++++++-----
 fs/ntfs/object_id.c |  9 +++++++++
 fs/ntfs/reparse.c   |  9 +++++++++
 5 files changed, 115 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 5417288..02d1b9a 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -90,16 +90,27 @@ static int ntfs_collate_ntofs_ulongs(struct ntfs_volume *vol,
  * ntfs_collate_file_name - Which of two filenames should be listed first
  * @vol: ntfs volume
  * @data1: first filename to collate
- * @data1_len: length in bytes of @data1(unused)
+ * @data1_len: length in bytes of @data1
  * @data2: second filename to collate
- * @data2_len: length in bytes of @data2(unused)
+ * @data2_len: length in bytes of @data2
  */
 static int ntfs_collate_file_name(struct ntfs_volume *vol,
 		const void *data1, const u32 data1_len,
 		const void *data2, const u32 data2_len)
 {
+	const struct file_name_attr *fn1 = data1;
+	const struct file_name_attr *fn2 = data2;
 	int rc;
 
+	if (data1_len < offsetof(struct file_name_attr, file_name) ||
+	    data2_len < offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+	if (fn1->file_name_length * sizeof(__le16) >
+	    data1_len - offsetof(struct file_name_attr, file_name) ||
+	    fn2->file_name_length * sizeof(__le16) >
+	    data2_len - offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+
 	rc = ntfs_file_compare_values(data1, data2,
 				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..af792d0 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -20,6 +20,8 @@
 #include "index.h"
 #include "ntfs.h"
 #include "attrlist.h"
+#include "object_id.h"
+#include "reparse.h"
 
 /*
  * ntfs_index_entry_inconsistent - Check the consistency of an index entry
@@ -910,6 +912,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	struct index_root *ir;
 	struct index_entry *ie;
 	struct index_block *ib = NULL;
+	struct attr_record *a;
 	int err = 0;
 
 	ntfs_debug("Entering\n");
@@ -923,7 +926,23 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	if (!ir)
 		return -EIO;
 
+	a = icx->actx->attr;
+	if (ntfs_index_root_inconsistent(ni->vol, a, ir, ni->mft_no)) {
+		err = -EIO;
+		ntfs_error(sb, "Index root in inode %llu is corrupt.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
 	icx->block_size = le32_to_cpu(ir->index_block_size);
+	if (!is_power_of_2(icx->block_size) ||
+	    icx->block_size > PAGE_SIZE) {
+		err = -EOPNOTSUPP;
+		ntfs_error(sb, "Invalid index block size (%u) in inode %llu.",
+			   icx->block_size,
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
 	if (icx->block_size < NTFS_BLOCK_SIZE) {
 		err = -EINVAL;
 		ntfs_error(sb,
@@ -932,6 +951,35 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 		goto err_out;
 	}
 
+	if (icx->name_len == 4 &&
+	    !memcmp(icx->name, I30, 4 * sizeof(__le16)) &&
+	    (ir->type != AT_FILE_NAME ||
+	     ir->collation_rule != COLLATION_FILE_NAME)) {
+		err = -EIO;
+		ntfs_error(sb, "Invalid $I30 index root in inode %llu.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+	if (icx->name_len == 2 &&
+	    (!memcmp(icx->name, reparse_index_name, 2 * sizeof(__le16)) ||
+	     !memcmp(icx->name, objid_index_name, 2 * sizeof(__le16))) &&
+	    (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS)) {
+		err = -EIO;
+		ntfs_error(sb, "Invalid view index root in inode %llu.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
+	if (ntfs_index_entries_inconsistent(ni->vol, &ir->index,
+					    icx->block_size,
+					    ir->collation_rule,
+					    ni->mft_no)) {
+		err = -EIO;
+		ntfs_error(sb, "Index entries in inode %llu are corrupt.",
+			   (unsigned long long)ni->mft_no);
+		goto err_out;
+	}
+
 	if (ni->vol->cluster_size <= icx->block_size)
 		icx->vcn_size_bits = ni->vol->cluster_size_bits;
 	else
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..09d8d75 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,12 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				err = -EIO;
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
@@ -1196,16 +1202,21 @@ view_index_meta:
 			 */
 			extend_sys = ntfs_is_extended_system_file(ctx);
 			if (extend_sys > 0) {
-				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
+				if (extend_sys == 2 || extend_sys == 3) {
+					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
+						ntfs_error(vi->i_sb,
+							"View index inode is not marked as a view index.");
+						err = -EIO;
+						goto unm_err_out;
+					}
 					if (extend_sys == 2) {
 						name = reparse_index_name;
 						name_len = 2;
-						goto view_index_meta;
-					} else if (extend_sys == 3) {
+					} else {
 						name = objid_index_name;
 						name_len = 2;
-						goto view_index_meta;
 					}
+					goto view_index_meta;
 				}
 				goto no_data_attr_special_case;
 			}
@@ -1739,6 +1750,24 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi, struct inode *vi)
 		goto unm_err_out;
 	}
 
+	if (ni->name_len == 4 &&
+	    !memcmp(ni->name, I30, 4 * sizeof(__le16))) {
+		if (ir->type != AT_FILE_NAME ||
+		    ir->collation_rule != COLLATION_FILE_NAME) {
+			ntfs_error(vi->i_sb,
+				   "$I30 index root has invalid type or collation rule.");
+			goto unm_err_out;
+		}
+	} else if (ni->name_len == 2 &&
+		   (!memcmp(ni->name, reparse_index_name, 2 * sizeof(__le16)) ||
+		    !memcmp(ni->name, objid_index_name, 2 * sizeof(__le16)))) {
+		if (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+			ntfs_error(vi->i_sb,
+				   "View index root has invalid type or collation rule.");
+			goto unm_err_out;
+		}
+	}
+
 	ni->itype.index.collation_rule = ir->collation_rule;
 	ntfs_debug("Index collation rule is 0x%x.",
 			le32_to_cpu(ir->collation_rule));
@@ -2858,7 +2887,9 @@ int ntfs_inode_sync_filename(struct ntfs_inode *ni)
 			continue;
 		}
 
-		err = ntfs_index_lookup(fn, sizeof(struct file_name_attr), ictx);
+		err = ntfs_index_lookup(fn,
+				le32_to_cpu(ctx->attr->data.resident.value_length),
+				ictx);
 		if (err) {
 			ntfs_debug("Index lookup failed, inode %llu",
 					index_ni->mft_no);
diff --git a/fs/ntfs/object_id.c b/fs/ntfs/object_id.c
index 89002c3..bc2e44f 100644
--- a/fs/ntfs/object_id.c
+++ b/fs/ntfs/object_id.c
@@ -79,6 +79,15 @@ static struct ntfs_index_context *open_object_id_index(struct ntfs_volume *vol)
 	if (IS_ERR(vi))
 		goto put_dir_vi;
 
+	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
+	    NTFS_I(vi)->name != objid_index_name ||
+	    NTFS_I(vi)->name_len != 2 ||
+	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
+		ntfs_error(vol->sb, "$ObjId inode is not a valid view index.");
+		iput(vi);
+		goto put_dir_vi;
+	}
+
 	xo = ntfs_index_ctx_get(NTFS_I(vi), objid_index_name, 2);
 	if (!xo)
 		iput(vi);
diff --git a/fs/ntfs/reparse.c b/fs/ntfs/reparse.c
index 2a64802..e64b801 100644
--- a/fs/ntfs/reparse.c
+++ b/fs/ntfs/reparse.c
@@ -648,6 +648,15 @@ static struct ntfs_index_context *open_reparse_index(struct ntfs_volume *vol)
 	if (IS_ERR(vi))
 		goto put_dir_vi;
 
+	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
+	    NTFS_I(vi)->name != reparse_index_name ||
+	    NTFS_I(vi)->name_len != 2 ||
+	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
+		ntfs_error(vol->sb, "$Reparse inode is not a valid view index.");
+		iput(vi);
+		goto put_dir_vi;
+	}
+
 	xr = ntfs_index_ctx_get(NTFS_I(vi), reparse_index_name, 2);
 	if (!xr)
 		iput(vi);
-- 
2.50.1 (Apple Git-155)

