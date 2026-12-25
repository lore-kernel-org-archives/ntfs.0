Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237211;
	b=NnVfXpA6VNREpY92X5mWiOLCZEPe1ODCC/RiXi+1gcGu3omUBETor8dncjBmBTptKsbW
	 2s9iTvAL8iooIwdiGdEQOkJazx6SyNom1XXS/aXSmOYhV+G+MopEYaGArQhHZoXsjIdfo
	 6mFWLbFV9PykGvj41OMAb/cIkFdELeBML/sK3ktHxC0efllEXTEQvUnFyU+jz82XlvzyB
	 h2NLW1o7ClitTCXAgLibbcC8hXME3gdWv1FHsiOjYLM/IZtTwPDdbSIGlZ4PRjZtQDIsN
	 FLisRLjFTQp/A05KmVf/mKgZh5sizQ9Ro2zBNwrJonU19zENdgwURRaGcTeXB7XqThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9PsnKMTYeqiXAjkNeALUYIXLWori7485sHF7cjl4Lpw=;
	b=DsnrLC8x/Z0VsWwOCf5cNLuqhHLJm+HUPqU6DLX4R89aR/bBtwsvfS9zDvWStmNDUyns
	 6idrahksT/lqkobO3xHm/ebJX+vHRo3bGZW9VvPEqy6Of34ue/bkjhVPpyQt4jpqRKGWu
	 TBSe3vzQa5FG//vkfJLfsVufXvFgODYWTaorypwjqVRL/0YaqoE7/7YPa1trJQtH6PnVL
	 jSfVHVYsuPPwmk/20u66fjjMSNDn1P3Fdu5k60MYhNLJa+dIjqLOTcokvRxOfRi7+EeYZ
	 E0oron09g15DhtaFhlMrLESSvinzoMYgBZNRTw+/bJ2gsktAHXSKuEAEZtphxeAJzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRbjuoue;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE791606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 22:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE791606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRbjuoue
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9528b562a48so435746885a.1
        for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 14:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798237209; x=1798842009; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PsnKMTYeqiXAjkNeALUYIXLWori7485sHF7cjl4Lpw=;
        b=WRbjuoueseb0ba5P73zk1upKzlkdizJKEjrqH81KEU00Cbmb7JH/ge7szZa4hbzdBj
         K9a5vghd4MIXl1429PE+C/ac3QkbIYzYyR1PbT1bC4+GauKyx8Ap/O0he/kNuZeA3uvW
         fe5McnSGG+cYPxKPjhCqoLI0BTGypLv+U//Iy3Pdvom62GdOQlMO7WNRgSzkObDBrR4C
         jlxviSnJidYr9u4uwJmVciB+sMaRcp05dJCz6nIks9NeAxDPl5Kl108kzMSrK+Nu74IX
         iLcTsxY/p3chw+EVh4Ue3RvS/GD4+42cccVtd/kB3cRI/LMU6EFDKHrPRyNLgZyDTaVB
         XMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798237209; x=1798842009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PsnKMTYeqiXAjkNeALUYIXLWori7485sHF7cjl4Lpw=;
        b=qi6kgdK3yNPR914fMzIvDep19LErmz/zunbjpjmKK6g+BrbJCtgkVV6qEPhm+zdt2m
         0d3rueBGXl6T56ZhSHYmJ/Z7YE5aWSr5t+r956ScQOUyCq9jcv4odefA1o4ZmtIRPhaL
         alz9oSHqE2e65Ai/+koO/3OSMt0wAWCinYNkrb3+bkTPVFZfHx5oIB3xmG7MVwY5I5m5
         4HW0ssvdvoNxsKe9tpWopl+lddE9USNuOHLg/3TbvdrFIk3VJHdqOs77IiauboChAppP
         0nbCrrW32JSOE7IgFCXEIsUBLe5/k1Cn1HAseBJvILqNp9qZ1zuXrZbHzGpaL1p5kkVH
         B+qg==
X-Forwarded-Encrypted: i=1; AL+hErGn+3kVUyseATD3NGz37F4pi1iTk68vVhDiqDJ6FoUpErrZM19SHAehvVV20obT64ocje1z@lists.linux.dev
X-Gm-Message-State: AB4q+uFJsKI9UKuPTed9JIKLPjVf5qkTdGekfJ/WEr9/kCX96Pgi702a
	BMlZpwbiGjTopFVYGjC6KGWa4wBghqHMTpL7o1r1Y0qamoEaYKPZbLtl
X-Gm-Gg: AZFdTZeLn67hwKgjL7GkKbeJ0GUdA1KRlmbnXmfezq87VaIU2JRUYRxkuwwUP9RK7LR
	st3+j3AWv9KfKUBH/JfbTAalDnTGBGph5KEpP6wCnQ+kP6TZkeMKtKE4eq2kO55o2ua0rS1q00C
	ENENTzKuJpDnmsKFk/ihsd8j2kblK5M+62Ao1fAZ7PIsLj7fS2vWtuY53wB68WzyE59FmaF1czi
	1BEYB85CxbwuQNcD7R+Y5Y3FhuyZthbrv22IzW26gNNoOhfa7Z2tv0qRKP2SVrxrl7Mlu2thjKJ
	fpiyZcWJBIlSbIVa7UFuSl6o4CNr/loUM6pLgsRpvvnbh8nLyLbvkYhqRcUVUbLJcR0C/wxPLdM
	Mvjq/loGJ9bY3znkDrJOAH21gsHqqsQfBvOaLuf/pWVgG0+xxHVVvqkVJM1p434NF64YepKXdxh
	kHZRKWrpNM8OwSQX5KY6BuVOYTKQklRTyyNFFC19EKi2Hbkk/A/2TRHjQ7HmYGcnHjF6xRVk2hc
	9/uCyneSpRy8+0x8qzlhvdo2YzKqX9GP8DIsa8Z9h3kXEMxpAWxPqf0c3VxO2Hd77eDqxOy509M
	cva5PKootQSx00r5dTLvLJ7Z0O9H3FkmO0ON72xP78gn3MWYUHGGDw73TUKStkxLqmqRbjhH5Mr
	itNNZjurvpAhFYWA7VKoD5Wk29Nsao6kdLLTMyEU0t+mJ+wVSSsbi8SxSuTvRQzq4rtrNonTecZ
	Hfk8yA0bpMEA==
X-Received: by 2002:a05:620a:4453:b0:94e:31fc:28d9 with SMTP id af79cd13be357-9562c002a3cmr2280607485a.53.1798237209480;
        Fri, 25 Dec 2026 14:20:09 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd18asm1628286685a.41.2026.12.25.14.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:20:09 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: correct a wrong link count when reading an inode
Date: Fri, 25 Dec 2026 17:20:05 -0500
Message-ID: <20261225222005.493135-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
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
metadata") calls ntfs_is_extended_system_file() for every user inode. That
function returns -EIO when the link count in the MFT record differs from
the number of $FILE_NAME attributes, so such a file can no longer be
opened. For a directory, everything below it is out of reach too. With
errors=remount-ro, the first such inode also turns the volume read-only.
With this check, 173 of 2,500 sampled files in Windows\System32 and 6 of
2,500 in Program Files could not be opened on one Windows 11 volume.

Windows accepts these files. On Windows 11, files with a link count that is
too high or too low can be read and deleted like files with a right one,
and chkdsk without /f reports no problem for them.

Dropping the check alone would not be safe, because the driver uses the
count when it deletes a name. If the count is too high, rmdir can remove a
non-empty directory, and deleting the last name does not free the clusters.
If it is too low, deleting a name can free a file that still has another.
The driver had these problems before that commit too.

Accept such inodes. ntfs_is_extended_system_file() no longer checks the
count. It passes the number of names it has seen to its caller,
ntfs_read_locked_inode(), which uses it to correct the link count in the
in-memory MFT record, before i_nlink is set from it. The record is not
marked dirty for this, so the disk gets the new count when the record is
next written, for example for a new access time.

A user inode without any $FILE_NAME attribute is still refused, now with a
message of its own. Files in $Extend and the system files keep their stored
count, and a stored count of 0 is still refused for them.

If a directory entry is left whose name is missing from the MFT record,
deleting the last name in the record frees the file, and that entry then
fails to open. Windows does the same.

A name whose entry is missing from a damaged attribute list is not counted
either, so deleting the other names frees the file. The old check refused
such a file if its stored count included that name. The damaged list case
was not tested on Windows.

Tested in QEMU on x86_64 with KASAN and lockdep, with 4 KiB and 64 KiB
clusters, on images with counts that are too high, too low and 0. Files
with one name, two names, 60 names in extent records and a DOS name: read,
write, rename, link, unlink, replace by rename, a named stream and unlink
of an open file. Directories: list, rename and rmdir. Without this patch
all of these fail when the count is wrong. With it, they give the same
result as with the right count, for files including the clusters and MFT
records in use afterwards, and ntfsck finds no error after an operation
that changes the file or directory. Reading alone, with noatime or on a
read-only mount, leaves the stored count as it was, so ntfsck still
reports it.

An AI assistant (Claude, in Claude Code) found the cause, wrote the patch,
the tests and this text, and ran the tests on Linux. I ran the tests on
Windows.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Fixes: 43d83fe1c083 ("ntfs: prevent modification of $Extend system metadata")
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- Correct the count in ntfs_read_locked_inode(), in memory and without
  marking the MFT record dirty, as Hyunchul Lee asked.
- Accept a count that is too low or 0 as well, not only one that is too
  high.
- Refuse a user inode without a $FILE_NAME attribute with its own message.
- Dropped Baolin Liu's Reviewed-by and Tested-by, because the code changed
  a lot and a count that is too low is now accepted.
- Rebased on ntfs-next 2e776dbff0f6. The QEMU tests above were run on it.

The reproducer I sent privately for v1 expects a count that is too low to
be refused, so its last check fails with v2. I can send the new one.

v1: https://lore.kernel.org/ntfs/20261213025856.1980788-1-rich.varone271@gmail.com/

 fs/ntfs/inode.c | 57 +++++++++++++++++++++++++++++++------------------
 1 file changed, 36 insertions(+), 21 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index d90203024810..9bd277ef701f 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -588,11 +588,15 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
 /*
  * ntfs_is_extended_system_file - check if a file is in the $Extend directory
  * @ctx:	initialized attribute search context
+ * @nr_names:	where to return the number of file name attributes
  *
  * Search all file name attributes in the inode described by the attribute
  * search context @ctx and check if any of the names are in the $Extend system
  * directory.
  *
+ * The search stops at the first name in $Extend, so *@nr_names is the complete
+ * number of file name attributes only when 0 is returned.
+ *
  * Return values:
  *	   3: file is $ObjId in $Extend directory
  *	   2: file is $Reparse in $Extend directory
@@ -600,16 +604,16 @@ inline struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb,
  *	   0: file is not in $Extend directory
  *    -errno: failed to determine if the file is in the $Extend directory
  */
-static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
+static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx,
+					unsigned int *nr_names)
 {
-	int nr_links, err;
+	int err;
+
+	*nr_names = 0;
 
 	/* Restart search. */
 	ntfs_attr_reinit_search_ctx(ctx);
 
-	/* Get number of hard links. */
-	nr_links = le16_to_cpu(ctx->mrec->link_count);
-
 	/* Loop through all hard links. */
 	while (!(err = ntfs_attr_lookup(AT_FILE_NAME, NULL, 0, 0, 0, NULL, 0,
 			ctx))) {
@@ -617,7 +621,7 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
 		struct attr_record *attr = ctx->attr;
 		u8 *p, *p2;
 
-		nr_links--;
+		(*nr_names)++;
 		/*
 		 * Maximum sanity checking as we are called on an inode that
 		 * we suspect might be corrupt.
@@ -673,11 +677,6 @@ static int ntfs_is_extended_system_file(struct ntfs_attr_search_ctx *ctx)
 	}
 	if (unlikely(err != -ENOENT))
 		return err;
-	if (unlikely(nr_links)) {
-		ntfs_error(ctx->ntfs_ino->vol->sb,
-			"Inode hard link count doesn't match number of name attributes. You should run chkdsk.");
-		return -EIO;
-	}
 	return 0;	/* NO, it is not an extended system file. */
 }
 
@@ -785,7 +784,7 @@ static int ntfs_read_locked_inode(struct inode *vi)
 	struct ntfs_attr_search_ctx *ctx;
 	int err = 0;
 	__le16 *name = I30;
-	unsigned int name_len = 4, flags = 0;
+	unsigned int name_len = 4, flags = 0, nr_names;
 	int extend_sys = 0;
 	dev_t dev = 0;
 	bool has_lxmod = false;
@@ -841,12 +840,6 @@ static int ntfs_read_locked_inode(struct inode *vi)
 	/* Transfer information from mft record into vfs and ntfs inodes. */
 	vi->i_generation = ni->seq_no = le16_to_cpu(m->sequence_number);
 
-	if (le16_to_cpu(m->link_count) < 1) {
-		ntfs_error(vi->i_sb, "Inode link count is 0!");
-		goto unm_err_out;
-	}
-	set_nlink(vi, le16_to_cpu(m->link_count));
-
 	/* If read-only, no one gets write permissions. */
 	if (IS_RDONLY(vi))
 		vi->i_mode &= ~0222;
@@ -985,12 +978,34 @@ static int ntfs_read_locked_inode(struct inode *vi)
 
 	/* Classify $Extend children regardless of their data or index layout. */
 	if (ni->mft_no >= FILE_first_user) {
-		err = ntfs_is_extended_system_file(ctx);
+		err = ntfs_is_extended_system_file(ctx, &nr_names);
 		if (err < 0)
 			goto unm_err_out;
-		if (err > 0)
+		if (err > 0) {
 			NInoSetExtendSys(ni);
+		} else if (!nr_names) {
+			ntfs_error(vi->i_sb, "Inode has no $FILE_NAME attribute.");
+			err = -EIO;
+			goto unm_err_out;
+		} else if (le16_to_cpu(m->link_count) != nr_names) {
+			/*
+			 * Correct the link count in memory only. The mft record
+			 * is not marked dirty for this, so the disk gets the
+			 * new count when the record is next written.
+			 */
+			ntfs_debug("Correcting link count of inode 0x%llx from %u to %u.",
+				   ni->mft_no, le16_to_cpu(m->link_count),
+				   nr_names);
+			m->link_count = cpu_to_le16(nr_names);
+		}
 	}
+	err = 0;
+
+	if (!m->link_count) {
+		ntfs_error(vi->i_sb, "Inode link count is 0!");
+		goto unm_err_out;
+	}
+	set_nlink(vi, le16_to_cpu(m->link_count));
 
 	if (ni->flags & FILE_ATTR_REPARSE_POINT) {
 		unsigned int mode;
@@ -1200,7 +1215,7 @@ static int ntfs_read_locked_inode(struct inode *vi)
 			 * name of this inode from the mft record as the name
 			 * contains the back reference to the parent directory.
 			 */
-			extend_sys = ntfs_is_extended_system_file(ctx);
+			extend_sys = ntfs_is_extended_system_file(ctx, &nr_names);
 			if (extend_sys > 0) {
 				if (extend_sys == 2 || extend_sys == 3) {
 					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {

base-commit: 2e776dbff0f60554ee49924e7b1937578d0b31a9
-- 
2.56.1

