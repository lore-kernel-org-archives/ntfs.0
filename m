Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744895;
	b=aH6XLU7nNO4rSpzx63sfFwR8197JmzEJu62CVK00dQ4fsN+OvuGyyT4PX0UU1/arHtPH
	 iOhJSLdvu4guw12xx1diy6u9TDRVopOYJMxxOkHmiw0DML3Y0VBJ7PgOrCX5MQD+jFVwR
	 xuR6orONWOLHNKC00/eZTvntHRBNuaLMcYoxiVvLW2vOBx/IFvoxnZj4CeDf/VeDMWABW
	 fuW3Tpg9PTkqNXURUS4tDXdyY1o4zHaEEMl+oZkRYRm+sFtzCO++qDUL6L9njpO1EpazP
	 OfHRNwagpFwZgB5fTolgDmIWXhS0FsnK1+hpq30lGuMZYF4TOJb55W1rxnkXv98yp4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744895;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u8h64SKssMmLL3PiRAn+kjSj9u/3azbOF9Q9kiDDJkw=;
	b=M6DhODDS7nWxReDQcJvn6cv/+PumclhVZccRR7bDckrLSUvCHnThXMb1Pxy9h2yv4veH
	 BP/5GCzt06mlboEvKhTEAxmhabR2JDqBbhjmbhkZQhmgcsba0/gvU5tkerJhfZAuReJct
	 bd6frlNo1SNKzmIThb7h7ki35HI1P1xC7UspSmyrafsVLztTf67KEtSqJwfm72nCQX4kf
	 qc7Zpa3nW4LSp2P5bHEZk3iWfBrShc+9JDOKdtASE6wLs052l2mj0Uq3nqUBxBIgaCiq3
	 gV9fF8oiZYOgkrTDEEwwSd6zy8rEPad9Z/APUDGKAls8hq6dS1ECUvEQtKDHmsz/J4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NxTHkg/D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602E6606A684
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxTHkg/D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744895;
	b=TWn3p+kuvIpdmMTBBMolALK5plThizbwuvJcMvtehYpSxsXsKK4aSdD797dAszekoMD5
	 HzLYYTkNmfQoR6DAaRyowihU9xOy48Ijnwm39r3XMN3U1VPmsK5D+5mG6YcKbXBU4GFuI
	 WA9iRn3a1C9dhcrOZ+I/LPkwU2EoLTQZIlcKnTEW/MBXyIY8WBMydlvdb1uLxrFnkeyR5
	 IWOE5OrtRGdrqR3qGSJ2ILtfbBeLjOFboMo7mBVFkF9OBEaedWkkbXvyr5VI7tNK8RPGd
	 WBX8nRtOURBTuZLLQEbpCCFWjD9uMlqSREB2ubd+NfXM4RTMMhGp+Iag29scqVARPcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u8h64SKssMmLL3PiRAn+kjSj9u/3azbOF9Q9kiDDJkw=;
	b=g0SxT5vyAiYtnjZ/FFZFgcMQP0KVblIFBf8gAxivKD2HpCibVYH7CikvA9DsYA8fQItC
	 hxPxck8i+K9WDJebbYy1/oHSpKCr7fWcgr5RsJY16FSEPbVTOA7jbI/CrTd0PbaOPVgvp
	 V9nRAo+91Ia4znltXlyXe0I70FBYzEiTgzwwBugBD8Yj61GLdrxDRs/uvvEKa6Z16SHg5
	 3kWDsX30l/XCMovEv+mvUof4oVNTu/L6GSa8v/QSmZQHg+tq7O/lyZEvZNx5v1nCVkBls
	 1MEaN88FrtSDoWgUqqLohukNuON4+yuaOYGtb1MTSagKtHEXAeG38vkh8VUYcUPED+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3C341F000D1;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744895;
	bh=u8h64SKssMmLL3PiRAn+kjSj9u/3azbOF9Q9kiDDJkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NxTHkg/Dytdq+tGEmY0x1E28YxY5vAPz/FJuTB3Ea50hN23ctP0m0OLEQGU6iG7Q9
	 Rddnj+8eUcNcFFZrGci3jZEn8Cb8NP87zC6JXVdSoPHvKXv00FKY5ISTvwixUKqsMb
	 EiI0fBjd/F0NI58Re+dolFLVS+kmfER6dyNy/j4D10OuPJqPVXLhBDkuiJhNKwiC3Q
	 +dBQCrLjAT3bQt1x2lF+Ju59QhFI3pEsQsmYgG6egYtQC564DaHRH5emBNMEo3rkDh
	 Fu+V76MyxHJ5rSW5QOiRnOs/APpn385wZH6F3QHnC+j7uDw9gBPSKMeK3jm9EztfRl
	 yTdH/Xdy7HUbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3856454E7B;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:35 +0100
Subject: [PATCH v8 6/9] ntfs: return an error from readdir when the index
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
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-6-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4158;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=fmFahilsuk2jO/Y4zuZomJ5gjz56fSRR3Ns1oqKCHoU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1dYTL/S5nXt9t1o7K1dWz//v1AiFY80Wa/OOu23yf
 nxRIuVWRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbyvprhv6/WNa/1vVubjsSu
 vbj9/Pd4gRg1tnf+CV+PB68r/sB1UYnhf7TQcg8TX/ONYbtVv21aWXCPzWbrx7Qd8Zmmx7PUPTR
 1OQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() returns 0 when it cannot read an index block, runs out
of memory while it walks the index or finds a damaged index.
The directory then looks shorter than it is, or empty, and "rm -r"
or a backup goes on without the missing names. ntfs_index_walk_up() also
returns NULL, as at the end of the index, when it cannot read a parent
block.

Return the error. getdents64() drops it when it already has names
to return, but the next call starts after them and meets it again. ksmbd
and nfsd drop the names of the call that fails. An error about an entry
behind the one where the caller stops is not returned, since the caller
has not got there.

tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c   | 27 +++++++++++++++++----------
 fs/ntfs/index.c |  8 ++++----
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index f4160989fda..10e9d7aa846 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -831,7 +831,8 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 			if (!err || (next->flags & INDEX_ENTRY_END)) {
 				next = ntfs_index_next(next, ictx);
 				if (IS_ERR_OR_NULL(next)) {
-					err = next ? PTR_ERR(next) : -ENOENT;
+					err = PTR_ERR_OR_ZERO(next);
+					private->end_in_iterate = !next;
 					goto out;
 				}
 			}
@@ -863,12 +864,15 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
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
 
@@ -1041,10 +1045,6 @@ static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
 		kfree(cnir);
 	}
 
-	if (err) {
-		private->end_in_iterate = true;
-		err = 0;
-	}
 	ntfs_index_ctx_put(ictx);
 	kfree(nir);
 	kfree(ra);
@@ -1153,6 +1153,13 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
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
index a294fb3491b..394e5c31609 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2354,7 +2354,7 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
 					&ictx->ir->index,
 					ictx->parent_pos[ictx->pindex]);
 			else
-				entry = NULL;
+				entry = ERR_PTR(-EIO);
 		} else {
 			/* up into non-root node */
 			vcn = ictx->parent_vcn[ictx->pindex];
@@ -2363,10 +2363,10 @@ static struct index_entry *ntfs_index_walk_up(struct index_entry *ie,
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
@@ -2439,7 +2439,7 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
 	}
 
 	/* return NULL if stuck at end of a block */
-	if (next && (next->flags & INDEX_ENTRY_END))
+	if (!IS_ERR_OR_NULL(next) && (next->flags & INDEX_ENTRY_END))
 		next = NULL;
 
 	return next;

-- 
2.98.0


