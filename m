Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846818;
	b=lr3ZYyVj72osOy/X7gfq+dTWdcrUss+ky9Mq0dtvjwzK63JV2IYZkRdgVJhWg0qpsIjX
	 lt0UYZs6/dOf3o4vJZam9umLinQm9pWc6pRJwpIZFhIDGlCPzWdez/CM2EUMoSkhjREaV
	 KffKK7zF4J7X1ZGAIX0dlZJktl23gzQY0n/WFuCcQZLye9TRAVZNg7CATfpd8mX/I6stG
	 +x2uEx4Btpp3Vyq7hCeZ9v9IpM/F9bufg1ZJqOgvDmj0FhOkdMDe+Nsufk+/Pvznl4ZRD
	 KEXgz+2csKH0llADJDjEQ5aybQ8aWLlJ55uOCHOGFWLSN4bJdA/hKFDKN+m0ye+nl7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=I2JLXAU6MOVwILm3e2LEgn/aQ7RytR9ZWovMKWHYmxI=;
	b=rmXIHb3QZokGxork0gFI3o5mOLwpUUdGe0+s6eykhjRgQM3II8anqwp9eqvMLeKM5u0u
	 4OPt8BGuLAHBqHAcjwJpTCEyfrXrJ0VBuRZ33O6sA8dzuY61OUNRa1AiJXzGHltD4iRXa
	 LagJmPaYeC+PHYndX33p2SAwtW5HwpoSxRliad98VwsGRKUEU6K7zlhDPfanrE17Yuk/6
	 NYtsjUkeJwEx5WmRlYmuNmb5q3kpDnniKmqsF0GVE/J/+teRRhI7mOAEAZM7AbEklG5uL
	 MVhb44ygE5aHmeXztYTAuvTiF8CIayVkOB4Xut+S/cRa6L0oihtMxgvBIBaEJ74mIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GXzdsdUB;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2714F606A682
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2714F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GXzdsdUB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=I2
	JLXAU6MOVwILm3e2LEgn/aQ7RytR9ZWovMKWHYmxI=; b=GXzdsdUBk4jYfYrsSl
	nkAwpwyW/Me/aKbhNSen9feubezPvk31MduqUFm9q9c5BjXH6K8DxOqKzhdezuk7
	V8mR/VaEFGN4FMVqqHTJcw1avmK6YT1DAaUC20djO5ANBJPC+9BNxU7jm4bGFW20
	xoNyT4zJ+r5qfq8IIHqCwSiXM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBRER9yhrHMUHQQ--.38103S7;
	Mon, 21 Dec 2026 17:53:27 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 13/16] ntfs: trace LogFile checking and emptying
Date: Mon, 21 Dec 2026 17:52:04 +0800
Message-Id: <20261221095207.2997647-14-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221095207.2997647-1-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnBRER9yhrHMUHQQ--.38103S7
X-Coremail-Antispam: 1Uf129KBjvJXoW3Wr45WFy8Wr48Xw4UuF18uFg_yoW7urWDpF
	nakFs5Kr45Ww1Igrn2yFWUA3Wa934fAanIgryIva4fXw1v9r4Utw18Ka4j9a48trZ5Ga47
	XF4Yyr9IkF47Z3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zKNtsnUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hfnf2so9xfX9QAA3k

From: Dandan Wu <wudandan@kylinos.cn>

Trace LogFile checking and emptying to diagnose mount and remount
failures. Record boolean results as error = 0 or -EIO using the shared
volume error event class.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/logfile.c    | 31 +++++++++++++++++++++++--------
 fs/ntfs/ntfs_trace.h | 10 ++++++++++
 2 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/logfile.c b/fs/ntfs/logfile.c
index cdc951309d0c..d0325f43d2c3 100644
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
+	trace_ntfs_check_logfile(vol, success ? 0 : -EIO);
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
+	trace_ntfs_empty_logfile(vol, success ? 0 : -EIO);
+	return success;
 }
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index fbe973e41980..a13ca4143358 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1330,12 +1330,22 @@ TRACE_EVENT(ntfs_volume_flags,
 	TP_printk("dev %d:%d set_bits 0x%x clear_bits 0x%x dirty_if_errors %d error %d",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  __entry->set_bits, __entry->clear_bits, __entry->dirty_if_errors,
 		 __entry->error)
 );
 
+DEFINE_EVENT(ntfs_volume_error_class, ntfs_check_logfile,
+	TP_PROTO(struct ntfs_volume *vol, int error),
+	TP_ARGS(vol, error)
+);
+
+DEFINE_EVENT(ntfs_volume_error_class, ntfs_empty_logfile,
+	TP_PROTO(struct ntfs_volume *vol, int error),
+	TP_ARGS(vol, error)
+);
+
 TRACE_EVENT(ntfs_error,
 	TP_PROTO(const struct super_block *sb, const char *function,
 		 const char *fmt),
 	TP_ARGS(sb, function, fmt),
 	TP_STRUCT__entry(
 		__field(dev_t, dev)

