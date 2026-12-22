Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957455;
	b=oiSX5He0zXXkNhTzh6tYnlVN56Yas24HgvOY8wg2rmxAtMUb0PxL0HY+Pb6c+Cq3PEd9
	 uOPbPbfEYkA2HFyFMLyDyoRj97T/R11UTPXrLK8pW524vSizPJSO122jh0IEOxetBujdx
	 9iZsPnRqMu/0dlBlV8Ur8nV/5N7//nMoIVcGG6qzwj7PbSpTzR7+p1IyJGN0RsLYjccSq
	 H/EszBG35a3LHewVKQr/jRRTrl5Oi1Zxp4+sQEA98j3GPNE+pUIJYU5xjCp6I9HTE3vlj
	 XMPDiDEXQzqS6xNQxuocVP94NBuZVWu0ExtC0VlWSxZw3VZ0TJD45K0J9VtaizFaEMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957455;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hZ4ghKlBSNLo3hH7IIzFSSZShG4anhhleCIUuyZxWXc=;
	b=jFkg+C9BjO0XOTWPRq7hL3cK9WEB2Zo4OPyQDquXJ5sfdcP9UyJFx9hLMHxLMmTfqC6U
	 gg1XJoO7KqqGkQFxt/KJa9dln6AsiSrrdlIVql26ahUVsfZOdSCEO7FxdX3/WlTTMi8/r
	 OlV/0UngO0s1B/jWZnuWSiwFetP+ZFaPNUAVRniPBO4Ym/ZYiTlW7HS0utzdjWLbjHfq1
	 RjoUjP0aXaJ+FbR7iIx7yovMrOuEFULBZhalbUaJyInmKfMQEvk/9KLQMPBefoj1tjIg8
	 +8hkNkJp8ESHNznlvU4/LEM1B1SL55Q0GGlP0SFSZSpU4B3RC3PG3s6G0LTEXkusaZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGylVPU5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9B6606A683
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGylVPU5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957455;
	b=2K239kTX5pJbfbHEaeJxroJOr5OAMfdwq0XMXkStO0VWZlydziBaDaJZRG2zTIOqxMC5
	 eQqzoxe6IB20dVoUaaVMocyxNgPeQzDh25TmJH1idL/L9OT6RjPfKrkSjOFB4Ov7ePxJx
	 Rcv0F7UKf5ZbGG7qWm2zBKS1GWvaZX6t49lgsOcirXlSljOcrJIddlvFfjGv1sFi/c/yf
	 onOYSwJfNiA8IyUVm1W/Sb60BR5fHoGc30ITXqIdXt9kfA8blajLlqzA1O3FYLscAGafu
	 ER+qajheHwkC1oZsU2ffmbo4Lmf3VVE2t6P2dUem2hceboRX/lSSzhnp8xH/j8GfifA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hZ4ghKlBSNLo3hH7IIzFSSZShG4anhhleCIUuyZxWXc=;
	b=ThTEAh8w7SWTEKcd8lzOHeZizTTfVJe7Vq84VKAzz7M2o//GTdRe5Hqs5YeWYM8ljlfC
	 PCWlw+OiQGuiVZx48099JG1ztNeOJSWY7y1OqWARbuKahrjC7MblwOWBPkDC8CILbhcgb
	 nxbY0BhhK+6kN+Hb1DwusMICOrDNo+fjaqfXl0ujCZKynKOHNKEWGnsWoWYvIAQ/rrV3B
	 Q00J2SI5SXcD8+fi3fC2G/+RTuOEDhZ2s0eZ9q5uluw/bPcClou66FYO+hh4jMX+DAbqW
	 6fRR5otWbiKZis/gRG7CKweLb01y2gDUyZbOLQy2D7TGwKDvDusNYZqpWbZKKDKkmzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A11FD1F000E4;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957455;
	bh=hZ4ghKlBSNLo3hH7IIzFSSZShG4anhhleCIUuyZxWXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iGylVPU50qjmP/NQ54UnC40X8LoOr9AhVbIjJjKNNzVBuQdrPT86WOM/hI7hste86
	 07rOFIv9CYYzWLB5HGeElgzngqng++Nfubaz0YVuIbk8fm8wrkqL+M/5ZhlQKTwaoi
	 xbDTVg6HrXeaB8KrY1kTZKbuLiF6k+6TwoFZ2G9KHyerL6e9h3mtIgrMhh8xh9mByx
	 dbuiDvszsInHioDyMIUHzoik90TkJBdvjIfLhkrSKcbdj7H6DOpORaeFbH3HgQ351J
	 jWdIkZV1DZklKHC0Rrip/RP36ejox6cpBxvqqpoRyjfrfmd0jo54TshFi26smTdLP5
	 cSyThif/0vTcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F07556929;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:39 +0100
Subject: [PATCH v8 13/16] ntfs: return a short count when a compressed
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-13-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2977;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VeltUdZ8uhbc0W/aFj/eHLnwORIz+/N7aw/d6vvr808=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5Z7emxj3rTt/ry3M+NGJlG4x7brP0ySXl1bv+rvCt
 7d0b9WdjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEykIoDhv/PeKuaTi6XDPn7u
 i/rj0eB4+cmFAk+tsNeicSHtPs4O2Qz/Y+LvaKlvPnydLc3JVavp0RTdsEyztJ+PWZ6siz5Z7TK
 DEQA=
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
index 129a1377764..0f12beffcef 100644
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
 			err = -EINTR;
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


