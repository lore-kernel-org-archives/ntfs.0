Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957443;
	b=239DZQDKjbUs60BO0rG/Wz3CXJPop35KYOh7wrDK9+aqyBCCkkLl5ucyJYh40VhVX9MD
	 jsVMAtB2tdX82O883oDukc9FRHu5VQWLuXqoVV7zE+FuhbDns1V9Fph7LYXCGCrp5beKy
	 g4ROoTud6dLs7zBiAX2ewFuJGIoOU0iFhP+E9s8DsKWrz/sSOVPWGJAOrm9vJ/1nOKeVw
	 1RwaVRFV3XHWbOCJwabE0z6n7lkUoAmNc8v0+9NZ8MPTEumDRSi31EvpC0ZFgmXktqBlo
	 +6wkBNCrTakNCwJeihEiWKjQ7BogA/iQIzVkduckHyX9SBZ1a0rvKrIiNk5oyUJHo2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957443;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WwiKe7RtUW1C1o1TjM3Fq7BG+caJ4L6DibHjbzMx4kU=;
	b=bmYDxc27hdP8vcKKfHoctfTb0Nt6jramIRRInUAA/xUeOl2zgfRWsMQBwgcX//JWGu/X
	 4rij+3EGsR9gf1k2pOiIShG1cuLKyLXZSxRJyTPBpP6DfvK99L7nf2s0Y1O0mt5AoMo4X
	 COpW4loXFfUTPtuU5AD3dzJY77VVAoKiALSz3dP0MKkskZcZtW/R2kk0Mmp4TCkelDO59
	 et6fsb8jlHIRZ798SRNlKtOhLMAvUu+iWgVglZe7pW+ayeHa18mNR/xsDmsWSmSFmsVRy
	 K+8ANaHukRwrhnQy6zQ2jLzGtX1m9L1a+bgOGxtk8YS+iCh8tIU8T2K/RVufDQxMVLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT2uut02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A39606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT2uut02
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957442;
	b=3Ron+G8KnMQ0BsmWW/p/8ko4RzVgVqEBLqJ4ZlSeIYvYyjOA+PAOIAuYUeSYSHixCMwa
	 44iaokFM15o4oKyYKdxNvvWKNU3Xs4641f5ZwRSWrtbWcQ/7T12/14444hhh0vYBSnsyU
	 d0BJp5c6ORLUfxAmLXLBWDs94oTAgiJc3dgSU1E/6nzByZAy1acTJhOkUfCqHBgYu9CnM
	 Gc1Kh/qP7jxXRWef1u0IavUYZT9RIrpI2ZjSRZ1M5lajSnY6MHID8c8kfeLSa8ivDGDpG
	 H4UNxtvTBu8M92EwwIYjjOqlzlI0wBaHQxrdnvofbEk+fCzL3nHojYPtCRI4yMISAlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957442;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WwiKe7RtUW1C1o1TjM3Fq7BG+caJ4L6DibHjbzMx4kU=;
	b=mFbWzYrPmU6zRV4sBweJPsSuvvqg4HIY8L2h33hfonAgQS6t18HHaNb/Z03cLr1Ja4bV
	 n+N3LhKUh5K/xdClIysxALTMad4mMOypwVia1P7w2Y7UD5f+JfotOHqCE0df5iVi2q9hw
	 awQZpAq234IyMvKh3T+AzrsNaepeG5sJEg1iE5GbuNSuh0GEtzihAQNGmX3bGQ4khxdQ8
	 xeUZQtIx6b840XxlHCqfB8gDBPdQjnXlTGlhEUhjSvpdnaEREQlwMa2ukISha8GUltDcU
	 YhSL2c4go55vojIDvq7TnSigRHwuEIUJBkjJXfwqJlX+yIBGb3uabZvrJYt6NfQNe2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D004E1F000DB;
	Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957442;
	bh=WwiKe7RtUW1C1o1TjM3Fq7BG+caJ4L6DibHjbzMx4kU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XT2uut027SGR5exZMRMwIS3GaAGnrbuQ0BzU6JCRXSwS7m7L2Cpt4iq6Sx0TEMBkc
	 z2FsomK9bReoqUEOkaQrotCtWMUVkjm5h1V1zDx/Z/T883o/qY4vQ/7/4QMugHLsQr
	 XD96OTCvQV1Boxt1diooAu5M3BhD3ksXsfTtsd/wAkNYz26/zQTYG7c1hFDLunexsE
	 Ut28vBfXkKjqiVE1UiYhH5ftbpmlR3OmPB3ZzNyj3OPhpewxD++R6/n2BjYzZpJe//
	 S4I5tFI/SqLWdf6nNzNwygKaL0w1nJ/8YU6fKGK+Z+fhv9g47pfFq2iaEGcVPJGwSo
	 Jbwm/Yf4rHqYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DBA6568F4;
	Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:22 +0100
Subject: [PATCH v7 6/9] ntfs: return an error from readdir when the index
 cannot be read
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-6-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4077;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Yg0riHxICbHg9KZPN3CYRIYo5Ygbrw5pFC3b96O/YkI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5XY3/e2aq+vyL3R1pp6+rlO//dqFs6zVKWbd2+NSH
 23n1SnqKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwEQ0/jH8jy+6qDU/Pf+muKz9
 uWrX+er/Iou0BbvPuMhoJ4mc/SnawsjwxbIqY2F0ja3QOvaP0zi7pYKmvjzpE1ffXbFYutg+7RI
 HAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() returns 0 when it cannot read an index block, runs out
of memory or finds a damaged index. The directory then looks shorter
than it is, or empty, and "rm -r" or a backup goes on without
the missing names. ntfs_index_walk_up() also returns NULL, as at the end
of the index, when it cannot read a parent block.

Return the error. getdents64() drops it when it already has names
to return, but the next call starts after them and meets it again.
An error about an entry behind the one where the caller stops
is not returned, since the caller has not got there.

tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c   | 27 +++++++++++++++++----------
 fs/ntfs/index.c |  8 ++++----
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index de734a3d003..801368e9be6 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -832,7 +832,8 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 			if (!err || (next->flags & INDEX_ENTRY_END)) {
 				next = ntfs_index_next(next, ictx);
 				if (IS_ERR_OR_NULL(next)) {
-					err = next ? PTR_ERR(next) : -ENOENT;
+					err = PTR_ERR_OR_ZERO(next);
+					private->end_in_iterate = !next;
 					goto out;
 				}
 			}
@@ -864,12 +865,15 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 	}
 
 	/* Find the index root attribute in the mft record. */
-	if (ntfs_attr_lookup(AT_INDEX_ROOT, I30, 4, CASE_SENSITIVE, 0, NULL, 0,
-				ctx)) {
-		ntfs_error(sb, "Index root attribute missing in directory inode %llu",
-				ndir->mft_no);
+	err = ntfs_attr_lookup(AT_INDEX_ROOT, I30, 4, CASE_SENSITIVE, 0, NULL,
+			0, ctx);
+	if (err) {
+		if (err == -ENOENT) {
+			ntfs_error(sb, "Index root attribute missing in directory inode %llu",
+				   ndir->mft_no);
+			err = -EIO;
+		}
 		ntfs_attr_put_search_ctx(ctx);
-		err = -ENOMEM;
 		goto out;
 	}
 
@@ -1042,10 +1046,6 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 		kfree(cnir);
 	}
 
-	if (err) {
-		private->end_in_iterate = true;
-		err = 0;
-	}
 	ntfs_index_ctx_put(ictx);
 	kfree(nir);
 	kfree(ra);
@@ -1152,6 +1152,13 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			       fn->file_name_length * sizeof(__le16));
 		}
 		private->curr_pos = actor->pos;
+		/* The error is about an entry that was not reached yet. */
+		if (stop)
+			err = 0;
+		/*
+		 * getdents() drops an error if it returned names. The next call
+		 * then starts after them and meets it again.
+		 */
 		if (err || stop || private->end_in_iterate)
 			break;
 
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index b951d8db6d6..179097966de 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2296,7 +2296,7 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
 					&ictx->ir->index,
 					ictx->parent_pos[ictx->pindex]);
 			else
-				entry = NULL;
+				entry = ERR_PTR(-EIO);
 		} else {
 			/* up into non-root node */
 			vcn = ictx->parent_vcn[ictx->pindex];
@@ -2305,10 +2305,10 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
 					&ictx->ib->index,
 					ictx->parent_pos[ictx->pindex]);
 			} else
-				entry = NULL;
+				entry = ERR_PTR(-EIO);
 		}
 		ictx->entry = entry;
-	} while (entry && (ictx->pindex > 0) &&
+	} while (!IS_ERR_OR_NULL(entry) && (ictx->pindex > 0) &&
 		 (entry->flags & INDEX_ENTRY_END));
 	return entry;
 }
@@ -2381,7 +2381,7 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
 	}
 
 	/* return NULL if stuck at end of a block */
-	if (next && (next->flags & INDEX_ENTRY_END))
+	if (!IS_ERR_OR_NULL(next) && (next->flags & INDEX_ENTRY_END))
 		next = NULL;
 
 	return next;

-- 
2.56.1


