Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370682;
	b=1rBtjnuwamXggRgg6ZPnVgZHkQdCYtC64PShtQxtx3aiF2Q4WIM5ITcHgs5xC1nC2UdG
	 iLZUTTOqALKeM7sv3wwT/Dao2LmT5UA/busyXGU/WEdnUUOpzy+r7ekuAQ6H70uh2KxtN
	 jYbnFh8I5bhipyzup2JmJhV9QYrbCl8+DA0E6C3xdVrM5XupvSl5XjNJ8r5E7x6+n+YNc
	 zUb9HfOTqBGf6HR90cfuSh7KTiXyYyVM8V+SO6XCXfobqQ3Tw7yp+mNymbJCNkS49msP3
	 EienQluIs2IlGKxF1mLTVc/tKoSJ7oTGcHsr0VaNbPyralhXI52N7HE9OfzHXAJbtFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370682;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=iZTrcRU5vLCthCP5DyQHftmtIi29fYL8KZ+ryB1qurY=;
	b=w/kr6telGvXNJxAJ8IORimMUd0xuIVu3DmYI+nOpF1oJpXdNOA2G5nRLaqkZH702Qp9p
	 C3XI+kiAZcPd2daRAObVc8sZTrk9liJLRQGRgbEcnrqpqWeAUgFxp7QYvYWhUUVuj4Z8f
	 6X73UajijYFz+fMHMPijhEoY8vHZQ4T7K+QlYbT+yLNECXvMpjlLovdspph1oCzcNrQgr
	 O+CmwQH5IkXltMmctDjT2dw+fqxeb04ZCD9Lf8MuEUAoESdntGu2dPkO58CY6pHeTB++g
	 BTNWGzJzho16dSOq2rVUkYOMuqcoTmqsk7YFjY896ItnSPX+QavlIW5s9z9wFbDm0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="m/oDX4nc";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2AA606A32F
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m/oDX4nc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iZ
	TrcRU5vLCthCP5DyQHftmtIi29fYL8KZ+ryB1qurY=; b=m/oDX4nct7I7dhKOQn
	289YESHNdTJfCmPk7f1IMP9k71cUrh8FFBqHbx6w530VhLFiihbB36dqKNxOzkSC
	XwXyVVFj5otwd8tTuo7ucM0w8NtR9cg11jPXXZgKWvWUD+CIPVBG31bIq3UsWsPk
	Cwan+6QpnrIL3SheDerKFSOzg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXndnXcBJr3gk_Iw--.60863S3;
	Fri, 04 Dec 2026 15:50:49 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 09/31] ntfs: report iomap metadata corruption
Date: Fri,  4 Dec 2026 15:49:02 +0800
Message-Id: <20261204074924.3927421-10-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PCgvCgDXndnXcBJr3gk_Iw--.60863S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtF1rAF4fWw18urWkJw17trb_yoW7Ar4rpF
	y3KrZxKr4rXr97Wrn3tFZ0vF1Fv3W8K3yUWw1xt3WxZan0yw47tF109F1Fg3WSqrZ5A3s0
	qFWUKrW7Cw4UZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zCjywUUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC8BmxmmsScNnTegAA37

From: Xuewen Wang <wangxuewen@kylinos.cn>

The iomap paths detect missing required attributes and invalid runs
without reporting them. Report these conditions as EFSCORRUPTED while
preserving allocation and underlying mapping errors.

Keep sparse holes, ordinary EOF and partial-I/O semantics distinct from
corruption. The preceding read_folio fix preserves synchronous errors.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.
Preserve the upstream hole mapping at and beyond the runlist end.

 fs/ntfs/iomap.c | 56 ++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8124c5f62700..dfdac7d5a5a4 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -102,8 +102,13 @@ static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, lo
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			CASE_SENSITIVE, 0, NULL, 0, ctx);
-	if (unlikely(err))
+	if (unlikely(err)) {
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(inode, -EFSCORRUPTED);
+		}
 		goto out;
+	}
 
 	attr_len = le32_to_cpu(ctx->attr->data.resident.value_length);
 	if (unlikely(attr_len > ni->initialized_size))
@@ -241,11 +246,12 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 	rl_length = ntfs_cluster_to_bytes(vol, rl->length - (vcn - rl->vcn));
 
 	if (rl_length == 0 && rl->lcn > LCN_DELALLOC) {
+		ntfs_report_file_metadata_error(inode, -EFSCORRUPTED);
 		ntfs_error(inode->i_sb,
 				"runlist(vcn : %lld, length : %lld, lcn : %lld) is corrupted\n",
 				rl->vcn, rl->length, rl->lcn);
 		up_write(&ni->runlist.lock);
-		return -EIO;
+		return -EFSCORRUPTED;
 	}
 
 	/*
@@ -380,6 +386,7 @@ static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_t offset,
 						      loff_t length, struct iomap *iomap)
 {
+	int report_err = 0;
 	struct ntfs_inode *ni = NTFS_I(inode);
 	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
 			ntfs_base_inode(ni) : ni;
@@ -402,7 +409,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		err = ntfs_map_runlist(ni, vcn);
 		if (err) {
 			mutex_unlock(&mrec_ni->mrec_lock);
-			return -ENOENT;
+			goto out;
 		}
 		down_read(&ni->runlist.lock);
 		rl = ni->runlist.rl;
@@ -414,9 +421,18 @@ remap_rl:
 	/* Seek to element containing target vcn. */
 	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
 	if (IS_ERR(rl)) {
+		unsigned long irqflags;
+		s64 allocated_size;
+
+		read_lock_irqsave(&ni->size_lock, irqflags);
+		allocated_size = ni->allocated_size;
+		read_unlock_irqrestore(&ni->size_lock, irqflags);
+		if (offset < allocated_size)
+			report_err = -EFSCORRUPTED;
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
-		return -EIO;
+		err = offset < allocated_size ? -EFSCORRUPTED : -EIO;
+		goto out;
 	}
 	lcn = ntfs_rl_vcn_to_lcn(rl, vcn);
 
@@ -435,19 +451,24 @@ remap_rl:
 	 * extent over clusters that are allocated on disk but unknown to us.
 	 */
 	if (lcn == LCN_RL_NOT_MAPPED) {
+		if (!map_err || map_err == -ENOENT)
+			report_err = -EFSCORRUPTED;
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
-		return map_err == -ENOMEM ? -ENOMEM : -EIO;
+		err = !map_err || map_err == -ENOENT ? -EFSCORRUPTED : map_err;
+		goto out;
 	}
 
 	max_clu_count = min(max_clu_count, rl->length - (vcn - rl->vcn));
 	if (max_clu_count == 0) {
+		report_err = -EFSCORRUPTED;
 		ntfs_error(inode->i_sb,
 				"runlist(vcn : %lld, length : %lld) is corrupted\n",
 				rl->vcn, rl->length);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
-		return -EIO;
+		err = -EFSCORRUPTED;
+		goto out;
 	}
 
 	iomap->bdev = inode->i_sb->s_bdev;
@@ -461,7 +482,7 @@ remap_rl:
 				err = max_clu_count;
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
-				return err;
+				goto out;
 			}
 		}
 
@@ -490,11 +511,16 @@ remap_rl:
 			rl = ntfs_runlists_merge(&ni->runlist, rlc, 0,
 					&new_rl_count);
 			if (IS_ERR(rl)) {
+				err = PTR_ERR(rl);
+				if (err != -ENOMEM) {
+					err = -EFSCORRUPTED;
+					report_err = err;
+				}
 				ntfs_error(vol->sb, "Failed to merge runlists");
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				kfree(rlc);
-				return PTR_ERR(rl);
+				goto out;
 			}
 
 			ni->runlist.rl = rl;
@@ -549,7 +575,7 @@ remap_rl:
 				err = 0;
 			if (err) {
 				ntfs_release_dirty_clusters(vol, max_clu_count);
-				return err;
+				goto out;
 			}
 		}
 	} else {
@@ -566,7 +592,11 @@ remap_rl:
 			iomap->length = length;
 	}
 
-	return 0;
+	err = 0;
+out:
+	if (report_err)
+		ntfs_report_file_metadata_error(inode, report_err);
+	return err;
 }
 
 #define NTFS_IOMAP_FLAGS_BEGIN		BIT(1)
@@ -682,8 +712,10 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			CASE_SENSITIVE, 0, NULL, 0, ctx);
 	if (err) {
-		if (err == -ENOENT)
-			err = -EIO;
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(inode, -EFSCORRUPTED);
+		}
 		goto out;
 	}
 
-- 
2.51.0

