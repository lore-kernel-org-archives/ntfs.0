Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944357;
	b=wXjMObEKwS9FX1hhoqnAbf+q7z7JWe0l+awd53/Q41fxAhYixxKjiL/qwj8/AwVQfmHf
	 SPLHNviwVslpNtiQw5h1LjC6aX0UfsRzzwAhTlQER4yi0BCzxxC6z1GCj0iZdkozuAd1o
	 ljfcvEw1SbWdm4iWcyeDAMrj5LsgdX98OTYbjbwoVxFwA+D5IyucEQHE6Rgc08Npo6iIx
	 WF6w3TRQKi3RjTOVlLL90bJonh23DIcvXj4BrxklllSvxff7urhPkrzm47Vxyj9nWChgr
	 4dcGLEdOXC/f/zq7M6el2hORIH4RcDMCJh5n/TM6YZrKtCXkK4voff5blo8CqkeNB5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IGjzUTPJExurEoAXKHNStLvwHpVKLB+DehHQk5vCDvg=;
	b=AaepO9MRiyEyRYqF/1QQ+M/DZvAdwvNIHhCwGbnu1bXDJIzAjNVtLylU0Jo4i05gbAoM
	 GpdyQQabBPHAsOZo1WleG/hLL7+PUxPJGOKggf4fb4xR/D0FQApZ8wc6WEjui8K8W5pOV
	 omuHeb3dhDeK6+mFC86ZVUnMRCnx5KVR+dkv2PHq9WqQCsyYxEGy0v2zGFhBiwkGCeUFq
	 d3B9XCVBWU2XRgogcy29gnjQDP6fwjRSSKhCQQO4iszc4GJDuw/6KMjc1TFTCIstwUV+w
	 FZ4tWUEp5ordRxGLCuvLzxsRSpYfgGXP9plx0/ws1Wz3N5PPSz53qd15Zu1ns+xNdyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNb5vD9Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E841606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNb5vD9Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944357;
	b=N5kv85xXd3cFfApQZ8mu7NAjAZFvoS0OahLBuIN/BNH2h209EqErbCQXJgScZLqnCZZv
	 CJlvABqkkUEV2Ig+PcuZMyIlqIqycqn+p5muExDEMSU94omr+skeyYQjscOd4TEL+kwk8
	 LRmL2sPzhTbzS/8DDn862QST/WF1m6SfcMsAmCtX1fiJoRfjZVPnGPu0TkRlASaUW83GC
	 ZziTnCLvdFxiaDKPMzhVbtcas8AxCOX+KY1ik34ikLZP0eSDR7EavOkMgriryzWJ3gNFb
	 FRvQwpIm+w8v8P0f4A4ip7DMEqC78AibnjfzvNOT325QwlD4rvTgOXQVZlTo38Ih/TA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IGjzUTPJExurEoAXKHNStLvwHpVKLB+DehHQk5vCDvg=;
	b=yCO7n7xXdu3PK0kny3Q6VAYEict6jfAAQ8GhO2Wh7F5UwoEi9r8ogTNdxpww21MyDayD
	 cefsGSNhSy7fPj0ONy0F0pZPeUt7LUU6InaB9U6BHOY8oCxSVwQXO9AXmshgcjY0OMynz
	 jWNv+yN7cYC9TpEf4h3OCo7Et07drDbfmVMOL7loKuCPNWthYreYOinrMmSERMlJNDIU9
	 kSR3mJQ21KUuWBvRSQRHWOqZZx8Ev74JNcjLngckEmjZgL79ssY8VUvnRlUMSKRyfjMIh
	 gRv9kVTM5t7lJ6H57ItYC5ZJHzt11nKz37usTs7v0G8h/rhvPY4Y7QCZ34z9I93fb2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92FA81F000DE;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944357;
	bh=IGjzUTPJExurEoAXKHNStLvwHpVKLB+DehHQk5vCDvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mNb5vD9Y7R3Js+qh3lGc1gC/Rnzhf5UjU25hztOxOP7BWfdfcA/YLh4JMqIsOVgF5
	 0Yt8N28kWRRq6AeQZ1TznkMynarohFTfo2vUBZQ9dYS3YODyfVFii1fwscTwvfeBIS
	 leRmmxBLr2i9wBZ2EMdwXHE4F2MDa5OiigP9aSkIyhpOaRj18IZb+RsuDUxZzWE9+I
	 N+6mVh8UEDrdVx8UyMC8cV49wTrhtagIn2IS/+5THbu+dk3BKdw41ZM2Wo4QPiFDQK
	 3F+seaNOYa5EmN2VeGP4I2yDTMNtQ3n9XOzQ7CcD0Yge1nze8Qv55+6izi9e5APq8h
	 KBrAXn7dHOkMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20FFF567CE;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:17 +0100
Subject: [PATCH v6 6/9] ntfs: return an error from readdir when the index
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-6-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3847;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=CG1UM1/i/+fy/OnhvKSVfNs8hLmwkdUbPbnc+mIu+gc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEkWBufMTo43t4njc5LX2iCQfiH1fe05W4lTIs70rn
 /rMe7+/o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMxN2f4Hyjj+3vh4XWzinad
 Zgx86rzz3+5nZk/nVfQnM5+/OuXc078M/7Rt/zze4Dvz2oQPJwwtrjKY7vv/zuJJdfThHxc2s3C
 E3+UAAA==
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

tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c   | 24 ++++++++++++++----------
 fs/ntfs/index.c |  8 ++++----
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index f0305af9564..e8d87707e1a 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -820,7 +820,8 @@ static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
 			if (!err || (next->flags & INDEX_ENTRY_END)) {
 				next = ntfs_index_next(next, ictx);
 				if (IS_ERR_OR_NULL(next)) {
-					err = next ? PTR_ERR(next) : -ENOENT;
+					err = PTR_ERR_OR_ZERO(next);
+					private->end_in_iterate = !next;
 					goto out;
 				}
 			}
@@ -852,12 +853,15 @@ static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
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
 
@@ -1024,10 +1028,6 @@ static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
 		kfree(cnir);
 	}
 
-	if (err) {
-		private->end_in_iterate = true;
-		err = 0;
-	}
 	ntfs_index_ctx_put(ictx);
 	kfree(nir);
 	kfree(ra);
@@ -1124,6 +1124,10 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			       fn->file_name_length * sizeof(__le16));
 		}
 		private->curr_pos = actor->pos;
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


