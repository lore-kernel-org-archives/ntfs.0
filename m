Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370796;
	b=0tX/5gdD7kV7vsOITZzEy8tElmDa5CxhjHZbzuRh2bL5w1N+HJvP873dJE8n7vFQvNrO
	 BgLrRL1ZqMKzkzJE6WGDiu7yjJfSvhgMGyhpat+ny/TgHGxRAuc2IFK3ZtVCVR9U0WGRc
	 Ez7ejt0e0g6YWFnFIfYh6wsq15TzP17PCy/qWbEnA9bSU9aVX88Uv83Psm/cLb1FLYGjs
	 vbon1LxCZWB7WSTvWCgRFT9p1eSbzsiR7E8iH40TwBwMdZ3R6MsdOlVPihdtvI+XLvlX6
	 V79HNJ76M6/OXYArtN+9MmAT3iWeTVDjyWuD8WOggXkP6kwPaRb9FzlVcZzTC9gWG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370796;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=A0zwrP9ONDkCZNEGUSHk14SeGvHutY6cEejye8PcIRI=;
	b=pcFRiJPN8BvdsX2gsdchrXLLN6XEl6B1hJWLyd3bFZu+vz6pcZYcgxScl5ifaUKIO9zI
	 monjZaUqu5btUeL5bT+nlUuoDXlMqUjnbUbvV5QTlkEn4ttycn/9hIrVIGHB9bXRRcor5
	 ff/b34fPyqMHm57+OGSpZOJ39PFiVguNKW0SQG39k1wKSC5GZac6ODNxunHkiEpvH4ehf
	 iBxSF8aJZNz+I6iXsOLHgBaz9yc+RxdhRiRopFU6BNit/rBOX5C88stNKrnxjuaFHq+4b
	 ckcL95yiLAj4D6MlPBkutVg312XmSigePL0az4PRPs2p8nXjkSIfDKetVfn+QoWz0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfK9q9eW;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AD0606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfK9q9eW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=A0
	zwrP9ONDkCZNEGUSHk14SeGvHutY6cEejye8PcIRI=; b=qfK9q9eWUyDM8ipRDT
	iR7BR2etTAxJdImGRo+aA+AdDKPoYf19bBgsURwWEnzsvDdZGwz5WJ536eVlfX1g
	mG4sSWIjLIFDNd3Dtoyh+vP84nQgpEoHwtpBgmjqQ+qSoKoZx+NcAE4bE85hsSiz
	hYx2xmXjULIvhBCjKskrq/uU4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXN51dcRJr+AU0Jw--.45472S4;
	Fri, 04 Dec 2026 15:53:03 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 26/31] ntfs: report MFT writeback errors to fsnotify
Date: Fri,  4 Dec 2026 15:49:19 +0800
Message-Id: <20261204074924.3927421-27-wangxuewen_ky@163.com>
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
X-CM-TRANSID:QCgvCgAXN51dcRJr+AU0Jw--.45472S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFW8tFW5XF15GFyrAryxXwb_yoW3XF4UpF
	9xG3s3GrWktrW7Kwn3tF4jva4ay34xK3yUGryxG3Wxuwn5Kr1qqF4jyana9FyFkr93J3yr
	Jw4DCrZ8uF1UZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR01v3UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC8B-Su2sScV-g9gAA3H

From: Baolin Liu <liubaolin@kylinos.cn>

MFT write failures mark the volume without notifying error listeners.
Report device failures from the existing BIO completion callback for
both synchronous and asynchronous writes. Use blk_status_to_errno(),
matching the error recorded in the address_space.

Also report mirror and write-preparation failures. Use EFSCORRUPTED for
invalid record geometry, mappings and MST preparation, preserving the
errno through the affected error exits and mapping_set_error(). Keep
ENOMEM redirty and retry behavior.

Use the generic deferred reporter for completion-context notifications.

Do not report a synchronous MFT write failure again from inode
writeback. Extend report ownership tracking to the selected write error,
including extent writes, while retaining reports for other writeback
failures. Preserve the existing lookup, mapping-pairs and MFT
block-mapping deduplication when extending the selected-error tracking.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966. Avoid repeating a reported synchronous
MFT write error in inode writeback, including extent writes. Preserve
report ownership when the selected error changes, extending the
tracking already introduced for standard-information lookup and MFT
block-mapping failures. Do not reclaim an already reported mapper error.

Preserve mapping-pairs corruption ownership introduced in patch 17.

Validation:
- A single injected MFT BIO failure returns EIO from fsync with one
  error count; the healthy control emits no event.

 fs/ntfs/inode.c | 13 +++++++++---
 fs/ntfs/mft.c   | 56 ++++++++++++++++++++++++++++++++-----------------
 2 files changed, 47 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 4abf90206ed6..9f4c88c83610 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3104,8 +3104,11 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 		}
 
 		err = write_mft_record(ni, m, sync);
-		if (err)
+		if (err) {
+			/* MFT writeback reports its own failures. */
+			report_error = false;
 			ntfs_error(vi->i_sb, "write_mft_record failed, err : %d\n", err);
+		}
 	}
 	unmap_mft_record(ni);
 
@@ -3148,8 +3151,10 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 				tm = map_mft_record(tni);
 				if (IS_ERR(tm)) {
 					mutex_unlock(&tni->mrec_lock);
-					if (!err || err == -ENOMEM)
+					if (!err || err == -ENOMEM) {
 						err = PTR_ERR(tm);
+						report_error = true;
+					}
 					continue;
 				}
 
@@ -3158,8 +3163,10 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 				mutex_unlock(&tni->mrec_lock);
 
 				if (unlikely(ret)) {
-					if (!err || err == -ENOMEM)
+					if (!err || err == -ENOMEM) {
 						err = ret;
+						report_error = false;
+					}
 				}
 			}
 		}
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 545b73314c70..00cc0e2cbec0 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -478,9 +478,11 @@ static void ntfs_mft_end_io(struct bio *bio)
 		err = blk_status_to_errno(bio->bi_status);
 	else
 		err = ctx->error;
+	/* Report device errors from both synchronous and asynchronous writes. */
+	if (bio->bi_status)
+		ntfs_report_file_metadata_error(ctx->mapping->host, err);
 	if (err) {
 		mapping_set_error(ctx->mapping, err);
-		NVolSetErrors(ctx->vol);
 		ntfs_error(ctx->vol->sb, "I/O error while writing MFT: %d",
 			   err);
 	}
@@ -541,29 +543,31 @@ static int ntfs_sync_mft_mirror_unit(struct ntfs_volume *vol,
 	u64 mirror_size;
 	unsigned int mirror_ofs;
 	u8 *src, *dst;
-	int err;
+	int err = -EFSCORRUPTED;
 
 	if (unlikely(!vol->mftmirr_ino))
-		return -EIO;
+		goto out_report;
 
 	mirror_size = (u64)vol->mftmirr_size * vol->mft_record_size;
 	if (mirror_file_ofs >= mirror_size ||
 	    unit->len > mirror_size - mirror_file_ofs)
-		return -EIO;
+		goto out_report;
 	if (unit->folio_ofs + unit->len > folio_size(source))
-		return -EIO;
+		goto out_report;
 
 	mirror = ntfs_read_metadata_folio(vol->mftmirr_ino->i_mapping,
-					  mirror_file_ofs >> PAGE_SHIFT);
-	if (IS_ERR(mirror))
-		return PTR_ERR(mirror);
+				    mirror_file_ofs >> PAGE_SHIFT);
+	if (IS_ERR(mirror)) {
+		err = PTR_ERR(mirror);
+		goto out_report;
+	}
 
 	folio_lock(mirror);
 	if (folio_test_writeback(mirror))
 		folio_wait_writeback(mirror);
 	mirror_ofs = mirror_file_ofs - folio_pos(mirror);
 	if (mirror_ofs + unit->len > folio_size(mirror)) {
-		err = -EIO;
+		err = -EFSCORRUPTED;
 		goto out_unlock;
 	}
 
@@ -595,6 +599,9 @@ static int ntfs_sync_mft_mirror_unit(struct ntfs_volume *vol,
 out_unlock:
 	folio_unlock(mirror);
 	folio_put(mirror);
+out_report:
+	if (err)
+		ntfs_report_metadata_error(vol, err);
 	return err;
 }
 
@@ -626,10 +633,10 @@ static int ntfs_prepare_mft_record_io_units(struct ntfs_inode *ni,
 	unsigned int i;
 
 	if (!nr_units || nr_units > ARRAY_SIZE(ni->mft_lcn))
-		return -EIO;
+		return -EFSCORRUPTED;
 	for (i = 0; i < nr_units; i++)
 		if (ni->mft_lcn[i] < 0)
-			return -EIO;
+			return -EFSCORRUPTED;
 
 	cluster_ofs = ntfs_bytes_to_cluster_off(vol, record_byte);
 	if (vol->mft_io_unit_size > vol->mft_record_size) {
@@ -714,8 +721,10 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 		goto done;
 
 	err = ntfs_prepare_mft_record_io_units(ni, units);
-	if (err < 0)
+	if (err < 0) {
+		err = -EFSCORRUPTED;
 		goto err_out;
+	}
 	nr_units = err;
 
 	kaddr = kmap_local_folio(folio, 0);
@@ -726,6 +735,7 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 	err = pre_write_mst_fixup((struct ntfs_record *)fixup_m, vol->mft_record_size);
 	if (err) {
 		ntfs_error(vol->sb, "Failed to apply mst fixups!");
+		err = -EFSCORRUPTED;
 		goto unmap_err_out;
 	}
 
@@ -812,8 +822,13 @@ err_out:
 		mark_mft_record_dirty(ni);
 		if (!sync)
 			err = 0;
-	} else
-		NVolSetErrors(vol);
+	} else {
+		struct ntfs_inode *base_ni = ntfs_inode_base(ni);
+
+		mapping_set_error(folio->mapping, err);
+		ntfs_report_file_metadata_error(VFS_I(base_ni),
+						err);
+	}
 	return err;
 }
 
@@ -3179,7 +3194,7 @@ static int ntfs_map_mft_io_locked(struct ntfs_inode *ni, u64 folio_byte,
 
 	lockdep_assert_held(&ni->runlist.lock);
 	if (!ni->runlist.rl)
-		return -EIO;
+		return -EFSCORRUPTED;
 
 	vcn = ntfs_bytes_to_cluster(vol, file_ofs);
 	/*
@@ -3191,10 +3206,10 @@ static int ntfs_map_mft_io_locked(struct ntfs_inode *ni, u64 folio_byte,
 	if (lcn == LCN_RL_NOT_MAPPED)
 		return -EAGAIN;
 	if (lcn < 0)
-		return -EIO;
+		return -EFSCORRUPTED;
 	if (ntfs_bytes_to_cluster_off(vol, file_ofs) + unit->len >
 	    vol->cluster_size)
-		return -EIO;
+		return -EFSCORRUPTED;
 
 	unit->sector = ntfs_bytes_to_bio_sector(
 		NTFS_CLU_TO_B(vol, lcn) +
@@ -3285,7 +3300,7 @@ static void ntfs_mft_write_error(struct ntfs_volume *vol,
 				 struct address_space *mapping, int err)
 {
 	mapping_set_error(mapping, err);
-	NVolSetErrors(vol);
+	ntfs_report_file_metadata_error(mapping->host, err);
 	ntfs_error(vol->sb, "Error while writing MFT folio: %d", err);
 }
 
@@ -3389,8 +3404,10 @@ static int ntfs_write_mft_block(struct folio *folio, struct writeback_control *w
 	err = ntfs_prepare_mft_folio_units(ni, folio_byte, file_limit,
 					   record_selected, units, &nr_units,
 					   max_units, &defer);
-	if (err)
+	if (err) {
+		err = -EFSCORRUPTED;
 		goto out_noio;
+	}
 	if (!nr_units) {
 		if (defer)
 			goto out_noio;
@@ -3443,6 +3460,7 @@ static int ntfs_write_mft_block(struct folio *folio, struct writeback_control *w
 						ctx->error = -EIO;
 					redirty = true;
 					err = -EIO;
+					ntfs_mft_write_error(vol, mapping, err);
 					break;
 				}
 			}
-- 
2.51.0

