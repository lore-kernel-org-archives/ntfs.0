Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226732;
	b=34jhtlW/B6TBdl9kAZuRWpxkoLAmt/LyZYejBoE4eBk4TMTxT/gzMK05gjttkL8OpaJT
	 z4XbZP3lpRIz9waYY0ciPaj8kINk8WstS6Cs3NftA1H3iWBdEyfAWiPBnIiqtxwtq/FJS
	 n3kI90ssRrAuXNV2YOIk2rbXX1DYA9rcUoMlgVZxa8/PcYeH6sS0E1JMKAQYR6ASwyZQ8
	 O+uDnS+CZpYt6V2slYoojt2olmsJD1eKnt0lnlNDZXo2OiOdmPCsJRVRjHOKJmKmqyJZH
	 lLbEkRWgx54aF/8lx+JDzsIOfXoPFxwKqXLqLEa/evdjWEpg9h0X4guviA3FCpqBuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226732;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l3u6PSxY5o0K3Qq2YXxjlSm18euUCiUQcvvLQkbY6bc=;
	b=zlkjsENBTHwFif839HZjeecPxprWnq3az0Ydq3Tc22TTVP8Vf5OBN2TW1mgIvBw/dVi1
	 QCZktIZ3TcWp5Q1Ou49tNukLZ6uUSSp1ZVQZTikCWnO9k8WkpA3xgawKIgrlKpJZs3E0J
	 o7Rr0mvbfO76RPf5c6h3c6yF/dva4QciRl5ag7SnoLvQx+dooyKL3XKLoKpZCVlyHTGkq
	 x+J2NJxTx6RejGaw/kItvsTezjYZrFuek07gYEpVewPOQ6B+gSQNPoGew0gOxHxXCiWzg
	 E5oBYd7ZLD7TUgMe3FRjzDxDGwDTZ3P91UJXOO8m0EoOQbEVDTaFjs3wgrZfA5pgtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m2jxlvpi;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68603606A32E
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68603606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m2jxlvpi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=l3
	u6PSxY5o0K3Qq2YXxjlSm18euUCiUQcvvLQkbY6bc=; b=m2jxlvpiYhq+A8tdO+
	30NY/2GQAvSeMSW3efmCUyqeAd5BLHBVb28H7VbLJXU/8ghQhF7fi97KbOY4HKno
	T92dwKHLTSohUxZnABnWF7Gikbh+rcQdaoyqDV5Jxg9/DElfCtcd2N9Fj1j70z0h
	eV33ttHU2oh7HjBcgSrGKH8ro=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S7;
	Mon, 14 Dec 2026 13:38:40 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 13/16] ntfs: trace LogFile checking and emptying
Date: Mon, 14 Dec 2026 13:37:12 +0800
Message-Id: <20261214053715.1367049-14-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214053715.1367049-1-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S7
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF4DGFy8uF1DJw4xWFy5CFg_yoWxJF4DpF
	nakFs5KrWDur12grn2yFWUA3Wa9a4fAFsIgry2va4Sqw1vgr4Utw1UKayj9348tr95Ka47
	XF1Yyr9FkF4UZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_fHUfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6gD6kmsfgOA6zwAA3j

From: Dandan Wu <wudandan@kylinos.cn>

Trace LogFile checking and emptying to diagnose mount and remount
failures. Record boolean results as error = 0 or -EIO.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/logfile.c    | 31 +++++++++++++++++++++++--------
 fs/ntfs/ntfs_trace.h | 26 ++++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/logfile.c b/fs/ntfs/logfile.c
index cdc951309d0c..36999b6a311f 100644
--- a/fs/ntfs/logfile.c
+++ b/fs/ntfs/logfile.c
@@ -7,12 +7,13 @@
 
 #include <linux/blkdev.h>
 
 #include "attrib.h"
 #include "logfile.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_check_restart_page_header - check the page header for consistency
  * @vi:		LogFile inode to which the restart page header belongs
  * @rp:		restart page header to check
  * @pos:	position in @vi at which the restart page header resides
@@ -460,12 +461,13 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	u8 *kaddr = NULL, *kbase = NULL;
 	struct restart_page_header *rstr1_ph = NULL;
 	struct restart_page_header *rstr2_ph = NULL;
 	int log_page_size, err;
 	bool logfile_is_empty = true;
 	u8 log_page_bits;
+	bool success;
 
 	ntfs_debug("Entering.");
 	/* An empty LogFile must have been clean before it got emptied. */
 	if (NVolLogFileEmpty(vol))
 		goto is_empty;
 	size = i_size_read(log_vi);
@@ -493,13 +495,14 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	 * Ensure the log file is big enough to store at least the two restart
 	 * pages and the minimum number of log record pages.
 	 */
 	if (size < log_page_size * 2 || (size - log_page_size * 2) >>
 			log_page_bits < MinLogRecordPages) {
 		ntfs_error(vol->sb, "LogFile is too small.");
-		return false;
+		success = false;
+		goto trace_out;
 	}
 	/*
 	 * Read through the file looking for a restart page.  Since the restart
 	 * page header is at the beginning of a page we only need to search at
 	 * what could be the beginning of a page (for each page size) rather
 	 * than scanning the whole file byte by byte.  If all potential places
@@ -588,18 +591,20 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 		folio_put(folio);
 	}
 	if (logfile_is_empty) {
 		NVolSetLogFileEmpty(vol);
 is_empty:
 		ntfs_debug("Done.  (LogFile is empty.)");
-		return true;
+		success = true;
+		goto trace_out;
 	}
 	if (!rstr1_ph) {
 		ntfs_error(vol->sb,
 			"Did not find any restart pages in LogFile and it was not empty.");
-		return false;
+		success = false;
+		goto trace_out;
 	}
 	/* If both restart pages were found, use the more recent one. */
 	if (rstr2_ph) {
 		/*
 		 * If the second restart area is more recent, switch to it.
 		 * Otherwise just throw it away.
@@ -618,16 +623,20 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	/* All consistency checks passed. */
 	if (rp)
 		*rp = rstr1_ph;
 	else
 		kvfree(rstr1_ph);
 	ntfs_debug("Done.");
-	return true;
+	success = true;
+	goto trace_out;
 err_out:
 	kvfree(rstr1_ph);
-	return false;
+	success = false;
+trace_out:
+	trace_ntfs_check_logfile(vol, success);
+	return success;
 }
 
 /*
  * ntfs_empty_logfile - empty the contents of the LogFile journal
  * @log_vi:	struct inode of loaded journal LogFile to empty
  *
@@ -647,17 +656,19 @@ bool ntfs_empty_logfile(struct inode *log_vi)
 	struct runlist_element *rl;
 	unsigned long flags;
 	int err;
 	bool should_wait = true;
 	char *empty_buf = NULL;
 	struct file_ra_state *ra = NULL;
+	bool success;
 
 	ntfs_debug("Entering.");
 	if (NVolLogFileEmpty(vol)) {
 		ntfs_debug("Done.");
-		return true;
+		success = true;
+		goto trace_out;
 	}
 
 	/*
 	 * We cannot use ntfs_attr_set() because we may be still in the middle
 	 * of a mount operation.  Thus we do the emptying by hand by first
 	 * zapping the page cache pages for the LogFile/DATA attribute and
@@ -759,13 +770,14 @@ bool ntfs_empty_logfile(struct inode *log_vi)
 	kvfree(empty_buf);
 	kfree(ra);
 	truncate_inode_pages(log_vi->i_mapping, 0);
 	/* Set the flag so we do not have to do it again on remount. */
 	NVolSetLogFileEmpty(vol);
 	ntfs_debug("Done.");
-	return true;
+	success = true;
+	goto trace_out;
 io_err:
 	ntfs_error(sb, "Failed to write buffer.  Unmount and run chkdsk.");
 	goto dirty_err;
 rl_err:
 	ntfs_error(sb, "Runlist is corrupt.  Unmount and run chkdsk.");
 dirty_err:
@@ -774,8 +786,11 @@ bool ntfs_empty_logfile(struct inode *log_vi)
 err:
 	kvfree(empty_buf);
 	kfree(ra);
 	up_write(&log_ni->runlist.lock);
 	ntfs_error(sb, "Failed to fill LogFile with 0xff bytes (error %d).",
 			-err);
-	return false;
+	success = false;
+trace_out:
+	trace_ntfs_empty_logfile(vol, success);
+	return success;
 }
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 68b0ef4b746f..f2b43ef01171 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1357,12 +1357,38 @@ TRACE_EVENT(ntfs_volume_flags,
 	TP_printk("dev %d:%d set_bits 0x%x clear_bits 0x%x dirty_if_errors %d error %d",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  __entry->set_bits, __entry->clear_bits, __entry->dirty_if_errors,
 		 __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_check_logfile_class,
+	TP_PROTO(struct ntfs_volume *vol, bool success),
+	TP_ARGS(vol, success),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->error = success ? 0 : -EIO;
+	),
+	TP_printk("dev %d:%d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->error)
+);
+
+DEFINE_EVENT(ntfs_check_logfile_class, ntfs_check_logfile,
+	TP_PROTO(struct ntfs_volume *vol, bool success),
+	TP_ARGS(vol, success)
+);
+
+DEFINE_EVENT(ntfs_check_logfile_class, ntfs_empty_logfile,
+	TP_PROTO(struct ntfs_volume *vol, bool success),
+	TP_ARGS(vol, success)
+);
+
 TRACE_EVENT(ntfs_error,
 	TP_PROTO(const struct super_block *sb, const char *function,
 		 const char *fmt),
 	TP_ARGS(sb, function, fmt),
 	TP_STRUCT__entry(
 		__field(dev_t, dev)

