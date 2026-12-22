Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944367;
	b=272/cIC9cFr6iuTZw3mdGKPT/R6BXZ+fFy+EGHxRSyoNxPJs4rxXOd8vAdcOxIYd4ORT
	 qiYt+gpJYcbjqlZpVqXSyqE8e6Wod1QrVT3qX4DeW+pXPY7oadrBMosOwAn56D7EWm0ke
	 xPQhuVf9XTIByUD39o/tE/H1NJkxh58W1CA4tdlmgmmAKiZ5anIlJC4QNDzJI01t+x59C
	 F8Z8qE05ZCGHJNMa2COma1GfDCTF+sJZihI6IdBCPtmE++kLWLI6sEzQ/3H6yx+ajFAhE
	 lmBvyyXB7VceN5M8CaHInHIpBKlAlL35Lqb8jEM50p/5ETBuKeqJghzcNlPckWchnsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944367;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3dUG4kvSoxWvHkPAGonmvfsfYg0BCxTf7aoa26lyb0=;
	b=K8fN/oKBOy+3cLcNrZiQrI/9OhhtUvWsmmEKVecsqqeRWGwSEuupO0UeCKgF0saDiI6u
	 DGfc1JZ+QJ1b53JWyLvDNGozyOOUn41CgT6DuTEL0sKwKgMH51vjNrHmNKEGifsU1F+0m
	 dazG7mXD8e0+oNdIEysWmNhhBVwWfKDTQJ7DINMKKbm/kqmwZ/yISrbHCvwwE/cRi+ZzL
	 bGtwG5i1dQCHCzVrXDSKVRRHmfuvbSFH/B5Llj5+dvJpIdq8c4d5ecMae63nHKsrY5VIh
	 KVQTWkwa4yPK6D3XIX1pY4L0a2PbxJ/sZPeygMyM/sEK8W0RQUBvn9h3CpSNIAhXFqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb28iIMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A55D606A695
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb28iIMo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944367;
	b=qVk34xUDeIaArW55B1at7iaOL0ebN9rxveWSBcmeQfsXVN08t1L4tt31R+Dcp3OxiMp4
	 cgGhxKOSz7Ad/RXJxmKXYUFeVQLLuBX5K+QnjtGQ3gJEenA3HvJmO1OsqpFWMLfOoV2B3
	 DyovyatUZM3qyH9PPvV/7Y61EAvfDw+p2PhLu57aD1S0rnINePxhQl7ra+06t/kCq+Yme
	 Q+6wgMBBjN5jzafjIU3w65RJLyFyYdzviNkFCv8+xGhTvEoF/6WTij+mWvzxrOEOBRybJ
	 F/X9qkNrY/972vjq7nhpt9b49qe8SEMOtGKY8WfkSyoPjxR7XvSGmB8sSzY0Jvj7NVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3dUG4kvSoxWvHkPAGonmvfsfYg0BCxTf7aoa26lyb0=;
	b=WJapOYOSnhebcATvj8mb0q/vWtNxc72o1TFHYsMV7T2kgH6ZGv3CKsFIlI71iE9BYa/z
	 YYuBH/RQQzYJB0u73sPeF1d3X68EMs0g2Ciu6xAa80sbiE2k5XW7lFuWfSU7LkueSrMuZ
	 oLo/93A7nqhPuzqMgpToNTGZ+NnI9n+Q21hWKyWTalB0My5Oouex8Q3uH70U/zAOu0yNe
	 2idn5q4KE3v4I853DtpzPvNvyEw5CNY0sjY8yh/l6DyN5zjLwN3te9XWyr8kwnqD5lJ5g
	 rG1yq+VK8r3OuErIAovAe1G5J/Q9KpVpJ2JZenjq5E0BirsaRp88Lrm0EXHKDqutbbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F6A71F00ACA;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944367;
	bh=R3dUG4kvSoxWvHkPAGonmvfsfYg0BCxTf7aoa26lyb0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xb28iIMoD4B7QFOGiIC6fB6mxU8nbzzGmKf4NCM3XfwF5tm8GHi5Vv9C8aBGdHB8G
	 mY4ia7zIZV3sn73IABCgx9RDEtAVSHq1Dw2EBRk1/Hy8FGm2bnDtTsfze+hjjmFBUo
	 srHOkaQrULrBJOYiP9lg/G6SAYOTjJfzgFK2IvjhCTMuPt5ogwgEAe7lyQSmtShq/S
	 m0F2mquuNpb8Pvr8G9b+o4BXbe6VeCoydAGbmWJRzrIourentksjCfjxWD5tiTZxdY
	 Dq53r1HeanVTSyonni5907QlXgy3xgz+wDMyVJbYS//bhFEhEjSuh01ia3TAqPg4Eg
	 cGwgeAyu5uQRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BA0556800;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:29 +0100
Subject: [PATCH v7 12/14] ntfs: return a short count when a compressed
 write fails midway
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-ntfs-compress-fix-v7-12-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2978;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=J0muBbtipIjEZ3mGBQuUUPf+OPKOPaqTFk5l8DoOgQM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEo3Ab1kTL522XfypedokFsk1LlPOpX3a3Lfc/ntki
 NUjSbbKjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzEJY+RYSXLD3X3kFLLx1OO
 nOh1e3XifLaV9b0130KS1lZbSd6vKmFkmH3qBsO5yErjftN8m5YzJ55MZY44qh3+wdZ2ZTXX2x4
 tdgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When ntfs_compress_write() runs out of space or fails in another way
after it wrote some compression blocks, it returns only the error.
For a write that extends the file, the rollback then takes the written
blocks away again. On a nearly full volume, a 1 MiB write fails with
-ENOSPC although most of it would fit.

Return the number of bytes written before the error, as buffered writes
do, and move the iterator back to there. A caller that writes the rest
then gets the error, if it lasts.

tests/compressed_short_copy.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 581d4536a5b..ccec106a5de 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1650,7 +1650,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 
 	while (count) {
 		pgoff_t index;
-		size_t copied, bytes;
+		size_t copied, bytes, done = 0;
 		unsigned int page_offset;
 		bool full_cb;
 		int off;
@@ -1724,19 +1724,25 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		 */
 		short_copy = !copied || (full_cb && bytes);
 		if (short_copy) {
-			iov_iter_revert(from, copied);
 			err = -EFAULT;
 			goto release_pages;
 		}
 
 		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
+		if (!err)
+			done = copied;
 		if (!err && pos + copied > ni->initialized_size) {
 			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
 			err = ntfs_attr_set_initialized_size(ni, pos + copied);
 			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
+			/* The block is in place, but shows only up to there. */
+			if (err)
+				done = clamp_t(loff_t, ni->initialized_size - pos,
+					       0, copied);
 		}
 
 release_pages:
+		iov_iter_revert(from, copied - done);
 		for (i = 0; i < pages_per_cb; i++) {
 			folio = page_folio(pages[i]);
 			if (!err) {
@@ -1753,11 +1759,11 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		/* Start over, and read the pages of a whole block this time. */
 		if (short_copy && !fatal_signal_pending(current))
 			continue;
+		written += done;
 		if (err)
 			goto out;
 
-		pos += copied;
-		written += copied;
+		pos += done;
 		count = iov_iter_count(from);
 	}
 
@@ -1765,10 +1771,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	ntfs_compress_workspace_free(&ws);
 	kvfree(ctx);
 	kfree(pages);
-	if (err < 0)
-		written = err;
-
-	return written;
+	/* The caller gets the error when it retries the rest, if it lasts. */
+	return written ? written : err;
 }
 
 const struct ntfs_codec_ops ntfs_lznt1_codec_ops = {

-- 
2.56.1


