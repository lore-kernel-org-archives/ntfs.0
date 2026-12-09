Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783873;
	b=sb8eKYZNeTbUI34KeBNSsXIjFv3ZuyIK3mCQvLMmvmbwYgBojIP+3OLxMvdYnfj2wVay
	 j2C+Ul5YJcw2KHOyraEFEKzYP+MjNNTtcL1ZVoE4uLoVb68JeZexDp+PuwgbBI/Hb9fod
	 siLLSt+B8mx0vHGbrJH4oKlZTy/GWBrt1+f9WhHLwB0rQqhob6xI/HJac6QAE3ioLOkT8
	 E29oDn3B1wdi/IdKAons7xlyfV2+xg71MSFVLRtx8m4ExkhkzsHHueUO3d06uMfS4G2Hr
	 7i/kKCwJigdWKq2BidUFwFf4MdyO0JZl7pAEHxLVHO4+LPKUoCr+3RZSiPdNHh/ArbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zqWS1zfF+woEn1eRXXf4jQVLrgRcU4WYB4NmPizgHbA=;
	b=RXeV5jkYig9aFVXaEwCw8F9tO2/3MtYea2nfYp8LhiPVcH7Vc3jilSkDh9iV335Qwp5r
	 f5esm+8WGp0Wcud3va+4Bfs5Ksk6u4S4Qh6954/80wCgjBI8q30Pe/ot8ZMSWiiZNMoK1
	 EvqlrF7QeLDCAvqKOt2xNtxWf+xAAGHdDKmggb1Skyb2VkToQ3+hj5zQ714Yxf62esCXa
	 o0DYoCpTC7pFjXvELjCnOuFYcuPi0FQtIF5xIvYHP7R9P9fphyq4sgPLWEdRze1csOQhA
	 DPGF7OIKZLDVjRu/Ymsvooh0w2+N00BRdMwLVl1ck5fnqt88GiM8I6uPNoApz4mqq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nc3T7Yzp;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F921606A320
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F921606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nc3T7Yzp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zq
	WS1zfF+woEn1eRXXf4jQVLrgRcU4WYB4NmPizgHbA=; b=Nc3T7YzpYUyBnyNPfG
	hTrty70uhyvSA86duE28DFK1BUfR8/C3SYt5R6+SOGiQkLv5Y+k8tLxZRhCPfwWh
	yrrA2DGF/Z60S5r2e2qqWVBeZ9+oNnTM8QQoRJKpr6YJ0IJfFnUYusFMLRlJ/9jn
	syckARxMqfSM6b8vxWN9mN1vk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S7;
	Wed, 09 Dec 2026 10:37:41 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 13/16] ntfs: trace LogFile checking and emptying
Date: Wed,  9 Dec 2026 10:36:07 +0800
Message-Id: <20261209023610.1469006-14-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209023610.1469006-1-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF1DJrW7Ww48uFykGF45Jrb_yoWrCw1xp3
	ZakFs3K3y8Wr1xKrnayFWUA3Wa934SyFsFqryIva4Sqwn2vr4Utw1UKay09a48tr9Yka43
	GF1YyryIkF4UZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcKsUUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hXNZWsYvvWN3AAA3+

From: Dandan Wu <wudandan@kylinos.cn>

Record the success or failure of LogFile checking and emptying to help
diagnose mount and remount failures.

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
@@ -10,6 +10,7 @@
 #include "attrib.h"
 #include "logfile.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_check_restart_page_header - check the page header for consistency
@@ -463,6 +464,7 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	int log_page_size, err;
 	bool logfile_is_empty = true;
 	u8 log_page_bits;
+	bool success;
 
 	ntfs_debug("Entering.");
 	/* An empty LogFile must have been clean before it got emptied. */
@@ -496,7 +498,8 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	if (size < log_page_size * 2 || (size - log_page_size * 2) >>
 			log_page_bits < MinLogRecordPages) {
 		ntfs_error(vol->sb, "LogFile is too small.");
-		return false;
+		success = false;
+		goto trace_out;
 	}
 	/*
 	 * Read through the file looking for a restart page.  Since the restart
@@ -591,12 +594,14 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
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
@@ -621,10 +626,14 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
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
@@ -650,11 +659,13 @@ bool ntfs_empty_logfile(struct inode *log_vi)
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
@@ -762,7 +773,8 @@ bool ntfs_empty_logfile(struct inode *log_vi)
 	/* Set the flag so we do not have to do it again on remount. */
 	NVolSetLogFileEmpty(vol);
 	ntfs_debug("Done.");
-	return true;
+	success = true;
+	goto trace_out;
 io_err:
 	ntfs_error(sb, "Failed to write buffer.  Unmount and run chkdsk.");
 	goto dirty_err;
@@ -777,5 +789,8 @@ bool ntfs_empty_logfile(struct inode *log_vi)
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
index a9e7e466e650..7e44596eaa13 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1383,6 +1383,32 @@ TRACE_EVENT(ntfs_error_action,
 		  __entry->on_errors, __entry->readonly)
 );
 
+DECLARE_EVENT_CLASS(ntfs_check_logfile_class,
+	TP_PROTO(struct ntfs_volume *vol, bool success),
+	TP_ARGS(vol, success),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(bool, success)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->success = success;
+	),
+	TP_printk("dev %d:%d success %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->success)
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

