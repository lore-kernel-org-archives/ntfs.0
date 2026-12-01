Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113741;
	b=zzjmfGy7a6C38tXrxO48eJ5t7To+yp/a4dTr4CB6f8+3bbeSkj/V/v4/4ts6NsOfMcb6
	 nUowBigfssACnM+651N1jJUZqKVYRRQoDjE4Eua+etDOfZajXWpftCR6zwNxAq1Ff63vn
	 iX0vzwOeZRqEaxPZF4v5Ftd8FvcqvpcnD42hSyjvunTnF0BK3b7MaCUjcOkcjLQCrIbGR
	 IheY+oqkpzVuB9lMuc4xSUPHJjAi0rkaCHs9FIyy8xlGt7zxHi1XiCHzh4RzCdnq0qMrY
	 J4tnPtxaOEvTO4xdJ62wh6fXVbZ+yabqaGNYB6idrTr2qkForMVi9M6ruSiSId6xfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113741;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XOVUeQYlBxzlInFXKhFRjRd+zzSlIWzGsdfISlfd/kg=;
	b=PP3P+0Ls5o/R2su/J5hhkO27FfY+fIR1Bd/nI3Y40SviOUUlVd+wYEw4Tfhf/rqJZPEG
	 J26gF+DVxAUltQugwgmVghJRnlLhyo1YZMOkmo6Gy+dFyyCJrjjmvcsxBjgca4GfX1WU4
	 OoLFOXVkJx6hHB+DubnTA0KxOkfNEnmHtDmmhOZxhvyT6jfzzKo2YaZex547Kl4D4q1S5
	 QtUALYK88FUR0Be1aZiOw3m8CXjPXFwz3uIfxRIxmt78VbEQ4SxjpIigWHUfnTBzKo9gb
	 K1vZKHoJhnEnKb/FjlVnMvjOYM8+opb7F2vrDcOphK8nACMMc2337VE6AjLqTwdK0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZWCYIWIC;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AB6606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZWCYIWIC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=XO
	VUeQYlBxzlInFXKhFRjRd+zzSlIWzGsdfISlfd/kg=; b=ZWCYIWICj8Pv4fYBNc
	2oLMNF3QW6fX+Y4MOidYRyu7Y2xN45X/xpjESXVUiUwJK2zX533fevb7vw12FXtL
	e0r35t/FAO6AyldcX4ouBKzKiQnB02bVCL3GmaWUzPY/qfASyz4JbLsEWihHH1DZ
	73B30OQlIrcH5AIyqa5XymYJE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S9;
	Tue, 01 Dec 2026 16:28:38 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 15/18] ntfs: trace LogFile checking and emptying
Date: Tue,  1 Dec 2026 16:27:21 +0800
Message-Id: <20261201082724.1167008-16-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
References: <20261201082724.1167008-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxurWUJrW7ZFW3uw1UJry3twb_yoWrZw15pF
	nakFs3K3y8ur17KrnayFWUA3Wa934SyanFqryIv34Sqws2vr4Utw1UKay09a48trZ5Ca47
	GF1Yyry2kF4UZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_rWr_UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RbMZGsOhTaCGwAA3Y

From: Dandan Wu <wudandan@kylinos.cn>

Trace the boolean results of LogFile validation and emptying to help
diagnose mount and remount failures. Enable these events before mounting
to capture initial checks. The events describe existing LogFile handling.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/logfile.c    | 31 +++++++++++++++++++++++--------
 fs/ntfs/ntfs_trace.h | 24 ++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 8 deletions(-)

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
index 42ea545c5e45..1cf3169e7c8d 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1492,6 +1492,30 @@ DEFINE_EVENT(ntfs_error_action_class, name, \
 
 DEFINE_NTFS_ERROR_ACTION_EVENT(ntfs_error_action);
 
+DECLARE_EVENT_CLASS(ntfs_logfile_class,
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
+#define DEFINE_NTFS_LOGFILE_EVENT(name) \
+DEFINE_EVENT(ntfs_logfile_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, bool success), \
+	TP_ARGS(vol, success))
+
+DEFINE_NTFS_LOGFILE_EVENT(ntfs_check_logfile);
+DEFINE_NTFS_LOGFILE_EVENT(ntfs_empty_logfile);
+
 TRACE_EVENT(ntfs_error,
 	TP_PROTO(const struct super_block *sb, const char *function,
 		 const char *fmt),

