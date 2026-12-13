Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130747;
	b=IUxKtlciongsXl9KFm66eMHMjB9ZgtxnAMbfHEuIPO9JR9a0uideGKA4q4FkytIh7Q/Q
	 UQuLj9iDvrTEgwGK7dsbfKdXHklf0nXYS/5UXCpy/QFF173Yvu0kEe9Vk1HooCWmkgg/J
	 W1GEW9+1Ai6AldeejhcpmuH6w90LatSF6JW1Q0eN3hCoSjuEqLW/v/R+ytv/gc8J7jG6g
	 8wsZ00d1diF+JHZbO9AD3z01NPuNIPQ1WPa2SppeXgABBihng+/cCSaOwcIKiuDsX3E/f
	 LILhYrE6SZJsr+P5sdnVNJC8FhFXQ+vMj3KuVGgOcJQtKaKuWubaGQOe/u8MjNi67bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IgWgpDXb5iD734ttg1+XCvfHNHmDv8vWHqFFXuADtPw=;
	b=0Zt+2WySo355bYT6X32u54RB2QPobqMNUE65NPT0QT6nysD0uBMOw1mXDCf5rUr5jaLB
	 tAhF7PIQ6/8heudNeOgtK9rYvHm6ltXCRQ8D3DLZc+/UhxtZhTucxiG5gm7mF6TQjBvms
	 UNUwjNgJ2+79ikSpgP/PA59odNMavJ0GvLrAteNCqdAnUeJXRigniQsgCkuC22664QV9h
	 9VkAl+RRjiqsjiRj23AwQVBXw6Di1zsncsMCIDGY7utHiW0fXEveXs85jvtWi1ftETrTf
	 jcyGu+fF7JHanJF8s8libMwviNwxTcN0r81bFqvcx0/Qd+K1WLdb071LKhYmdQIfv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHt6elXx;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658B9606A334
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 02:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHt6elXx
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923e570583cso17112666d6.2
        for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 18:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130746; x=1797735546; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IgWgpDXb5iD734ttg1+XCvfHNHmDv8vWHqFFXuADtPw=;
        b=UHt6elXxEffmf2KHJVzAB8QbItW+tmQQCfv4OqqP5uuNWxNeuDj7KnpsZdLhct4Qsi
         dhbw/IlVV1Vc+0hCY0R0mhlNgKLbYj9WTRcTJB71M62MqqctYO9pfLpvI5+9epFuoygZ
         CFz0pwPC/FykvHe4eUIvcwfrN2xCDUvZ76pLX4Y0xmXoCQ1tSFAkdv88AF1eCbvoPa3G
         BnC0jiwTkDXb4s7IYpEFdwvfG0Olit3st4IsdyJAXN9Fo3IODUf6pA8fS51GZeLjZS5T
         TRmo98Az3dnUUQ2VKVTRNMbo4Tg9F18T4AuDOZ1aXbtZTOPHUyi28O1WbWpw7WNJycB4
         /h4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130746; x=1797735546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IgWgpDXb5iD734ttg1+XCvfHNHmDv8vWHqFFXuADtPw=;
        b=zyxdxyHErx5h4H0MjlLqOWX9Z86uhZ5kHQwC9YPgkQZ/7QV0KIVtGFq6tDwaPblzqu
         LOJpONY96nE27aGWqm9y2gr1+6XbirxpRoo8QED5gBJPmmG2QVwRCb90vkSE6hPnzGTi
         FRIcspZhEgDBsFD000rrSYoH7DUSLWcvDPe81Md5HNS8RM129ENuwAa7Tb/5hZkKdyLL
         4gW5777QKacAeftxCozVrbE1dXMPMj4jFh2p7bAmU242CiGe3pYe1pvmlYXqcPNe/0U1
         ZIqbkQkkZ1AuQiAo2qyxqihENQYm+XJuJcLoWbElMtuBUZ9LzBM8PUcbF1RjeW04ojcg
         CzMg==
X-Forwarded-Encrypted: i=1; AL+hErHUAJDSmbCuY4n5WerhUaVFsUB54bcdW7qP/XxZJySYldvgU2V70NLok6B5M4Q4MNzxVF8U@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ07eIPPQLxVQ2mVoqJYKye3NGw2t04Ff8+4ncyQJ/h+B0uYjT
	d93XKrH2Bprd4XwIg1oCOpas1R1/7GiWB0NXomZ7/a/Rw3DbcOfKvcpBIlmewlsO
X-Gm-Gg: AZFdTZcUpHv3bX64Wbk1D3a0Sp6/f1hiWPFQcRAr9V6NB0uCjFTaRCUmL8pTTfqw0A5
	ZCiFmx5yInoB+lG00omeDwd17kid1oQKGd/dMFmvM8yp+XwvqtbTF1gfeOpnEeBHDZoo3oO03+6
	aewsYoeoygbbu7e9osmYdKLQ1PcPBqyIq3HSxgYQb4lmnp63BpEhBEegovmWRj3zpsecQnERs3C
	jbs+Bo3r1heRb+qKEEbKUuJ6TA5+CJ7uiVLGEFs8EloeMwcp/T/4WCeowaMMcb8A9H7gTxHwGth
	Q4ZtncPhjqxdFrgAZCOv2sO2ZXxOozhweAEmJY0WYUnjHy9bbDlOK61dQ86E6iWmN7sNSYcYweQ
	S59QeZBJYpCsN4nt5BvumEMi5xK5i28wRxYm+xT1s41imXXQXFxJPfpRH5PZK7WXdo5X+YePOcb
	oui4InduhWCDTAVwNUAk5aTnPPNg1ZVkqj4ufgFGCB9FvBAJKoETpKcBbMUAGluBHjh2TQPS/2t
	DKwMDOFfeCYnlKR8S6YzLjDjaFrxRCYhRR9NPVjfliiHc8ZdhLUrs54034WSnuAMZXxyRewOrF3
	ZFT3v6/OOI5dAHvMzOGv898vJ0GPs3DkoL+QBATFTrj15P6ZsZ94M8zlrrdbwAjk7NCkSyV+MUh
	+RVTLOLO+x9qExeE=
X-Received: by 2002:a05:6214:aca:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-923f5cf1daemr55550676d6.8.1797130746250;
        Sat, 12 Dec 2026 18:59:06 -0800 (PST)
Received: from battlestation ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda612sm4262966d6.17.2026.12.12.18.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:59:05 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: accept inodes whose link count is above their number of names
Date: Sat, 12 Dec 2026 21:58:56 -0500
Message-ID: <20261213025856.1980788-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Commit 43d83fe1c083 ("ntfs: prevent modification of $Extend system
metadata") calls ntfs_is_extended_system_file() for every user inode.
Before, it only ran for a file without an unnamed $DATA attribute. The
function returns -EIO when the link count in the MFT record differs from
the number of $FILE_NAME attributes.

Windows volumes can hold files that fail this check. On one Windows 11
system volume, 179 of 5,000 sampled files can no longer be opened. With
errors=remount-ro the first one also turns the volume read-only:

  ntfs_is_extended_system_file(): Inode hard link count doesn't match number of name attributes. You should run chkdsk.
  ntfs_read_locked_inode(): Failed with error code -5.  Marking corrupt inode 0x25 as bad.  Run chkdsk.

In the six failing records that were decoded, the count is too high: 3,
3, 4, 4, 7 and 9, with 2, 2, 2, 3, 4 and 4 names. The cause is not known,
and it was not checked whether chkdsk corrects the count.

Accepting such a count as it is would not be safe. The count then never
reaches zero, so deleting the last name does not free the clusters, and
ntfs_check_unlinkable_dir() takes a non-empty directory for one that has
another hard link and lets rmdir remove it. The driver had both problems
before that change too.

When the count is too high and at least one name was found, use the number
of names as the link count, in the in-memory MFT record and in i_nlink.
ntfs3 corrects the count in a similar way. The record is the inode's
private copy and is not marked dirty, so reading a file writes nothing,
and the disk gets the new count when the record is next written for
another reason. Still refuse a count that is too low, because unlink would
free the record while a name points to it, and a record without a name.

One limit: if a directory entry exists whose name is missing from the MFT
record, deleting the last name in the record now frees the data, and the
leftover entry gives an error.

Tested in a virtual machine on small images made with mkfs.ntfs and edited
to have wrong counts, with the driver built as a module for a 7.3.0
kernel: open, unlink, rmdir, rename and link, names in extent records, DOS
and WIN32 name pairs, a read-only mount, and free space after a delete.
On the Windows volume above, used as a read-only backing file, all 5,000
files open, and the 4,999 that Ubuntu's 7.3.0 driver can read have the same
checksums. Not tested: sparse, xfstests, lockdep or KASAN kernels, memory
failures, concurrent access and other architectures.

An AI assistant (Claude, in Claude Code) found the cause, wrote the
patch, the tests and this text, and ran the tests.

Fixes: 43d83fe1c083 ("ntfs: prevent modification of $Extend system metadata")
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs/inode.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028e..1d7de550e 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -592,6 +592,11 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
  * search context @ctx and check if any of the names are in the $Extend system
  * directory.
  *
+ * Windows volumes can hold files with a link count above their number of
+ * names. Use the number of names found as the link count of such an inode, so
+ * that unlink and rmdir see when the last name goes. The record on disk keeps
+ * the old count until it is written for another reason.
+ *
  * Return values:
  *	   3: file is $ObjId in $Extend directory
  *	   2: file is $Reparse in $Extend directory
@@ -601,13 +606,19 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
  */
 static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
 {
-	int nr_links, err;
+	struct ntfs_inode *ni;
+	struct mft_record *m;
+	int nr_links, nr_names = 0, err;
 
 	/* Restart search. */
 	ntfs_attr_reinit_search_ctx(ctx);
 
+	/* The search can leave @ctx at an extent record, keep the base one. */
+	ni = ctx->ntfs_ino;
+	m = ctx->mrec;
+
 	/* Get number of hard links. */
-	nr_links = le16_to_cpu(ctx->mrec->link_count);
+	nr_links = le16_to_cpu(m->link_count);
 
 	/* Loop through all hard links. */
 	while (!(err = ntfs_attr_lookup(AT_FILE_NAME, NULL, 0, 0, 0, NULL, 0,
@@ -616,7 +627,7 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
 		struct attr_record *attr = ctx->attr;
 		u8 *p, *p2;
 
-		nr_links--;
+		nr_names++;
 		/*
 		 * Maximum sanity checking as we are called on an inode that
 		 * we suspect might be corrupt.
@@ -672,11 +683,17 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
 	}
 	if (unlikely(err != -ENOENT))
 		return err;
-	if (unlikely(nr_links)) {
+	if (unlikely(!nr_names || nr_links < nr_names)) {
 		ntfs_error(ctx->ntfs_ino->vol->sb,
 			"Inode hard link count doesn't match number of name attributes. You should run chkdsk.");
 		return -EIO;
 	}
+	if (unlikely(nr_links > nr_names)) {
+		ntfs_debug("Inode 0x%llx: correct link count from %d to %d.",
+			   ni->mft_no, nr_links, nr_names);
+		m->link_count = cpu_to_le16(nr_names);
+		set_nlink(VFS_I(ni), nr_names);
+	}
 	return 0;	/* NO, it is not an extended system file. */
 }
 

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.55.0

