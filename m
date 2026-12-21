Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840843;
	b=FH6u1FSWsDizNSDFRoB5l5CqkzLrslsq+dMTjtAKh92C82+XsSRn89yWlacL9hQJNjbv
	 RiitwDBOACRzp42VOyduKjTsmHkhwOcN9u8Fk9fv8bkvvYdhxhiMyR1xWIaZ2blnpMZrD
	 4ltCppJDLqqaggjKxIsz4YKI8+k8XvP6NN5dk2hZJsBPKb9oeLzJX5IfrMVGsDYE+xwEp
	 wbrvWD5Bo7K2+A2x8wVnv98m+bwOTtMqIzckN08iCTKUiBwNwwAbB32AXn658Tn8SEtEq
	 PC67huVgxlaVKnOlCcCsIYI7ztMowJnacEXCLrt8CHhcPneJCY85Cl0cmvxGgng2KIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wZS0du9XfAEezpf8JTwwGdDVMCSEMP7xOnm2ESNIhIg=;
	b=EB8tJywK4I0Im/d1janV6Wcrl+mWz6x/tNLKbvmIC8YrOLoErdNl12gt0CtfouemKZiV
	 L63Y40uFNpS9v61XTkcfG2f8YnRHqQgdss7kkfEcVS5Nyfw9L/PxfguqyDMyd/EPhfvq9
	 rl3y5SrkkcP09GmTDLl1EUlbdE9H9aH+JZZYaZMjoFTLIHWkZa5qN67E4zR5J+6dt4vqL
	 UTCyKi9fno5HHouKMR87tGBoRozhSqB3/cC7q7oKMKlOuFnrefaylOJdeD64NQvp1b8Rf
	 7HR/lVMsbuSssuE0ccgmR7gepIAxi1vF8RMAbenZBbZMD0M/9KmEenkG8aBCtAls0rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khMDVMur;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F33A606A336
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khMDVMur
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840843;
	b=lNquuiXfo5J+GIXM1Cm/2rnLZ9wtdQy20WZ35uvoSFlxV3tma/JOMTCJ6i/M+FbjQ2qN
	 y8dbT63clWelnf4OpWAqP2RHXonsYS2L5+vGdhF8S8ZYGA/zTy27FLim7XG3z1EALRX4S
	 mrwqmXLRxDFy1rDIvfO+cqGxI+33is4SOHM7k+EDeJeLpGbzCdkHZ0MO6H2ZEuVvLKSvk
	 rieovuQUcxzqvMQc8LqH/G2vcKZVYIUV7ph0H3V0hEfP/XrikGCHgKqr7kGtTP/AX1mdU
	 5hCArbKeO1HzGS92F8AUiQXKdyNRy4QobSKJ2VDyo11bBa9lqEnFXcDMX3rkWYr4HQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wZS0du9XfAEezpf8JTwwGdDVMCSEMP7xOnm2ESNIhIg=;
	b=lOGNerrUAn92twzx5vyguesQPEfmY976zKkt/CNA96K/68NNrknbbNgjspkbPe/PFPZu
	 poEx4WZHPCYbaSEipNBUYWZbcKBTi/ZRhJru6uCuud2K06mvtKywd3UiXwTs87KhfNjHs
	 IGry2/5DvY9r5X2vH4WAy4mPd/BUWFT6+b8CIJK8MukFjA1XRC3MZMHEFO31WZ4MD2fxC
	 em68R0GWwVA7PRzxR6Y0m9FwhPihp+V2eIBiqg5RLS4wRwRxj5IBbwtCizn3+z6uBw4tb
	 CulGmYaM/kU8TvxUBslycwE3g9l6Y+HyUE1dbpyTq2/4+ivQLpsAvj+KH+3H3o1kaOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4C131F000DB;
	Mon, 21 Dec 2026 08:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840843;
	bh=wZS0du9XfAEezpf8JTwwGdDVMCSEMP7xOnm2ESNIhIg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=khMDVMurSDw3igvE5jF85gAk7WqSKz3gWwYDHtuB6ZD1zjC3bt7cHErK0MjIAC4NM
	 mb+CGgGKhp/3w95hibFf/QQjwHGJN/YxVU+A3cNEGeZVN8J0Y5oFW/Gv6pV7DXcZSJ
	 qsr8nAQqBZGd54oCQMWdame8/zqRRq6e/C3knRVt9X45bmtQ/7UY/ZCPqaNIwQGqET
	 Kedd/5KhkP/cg+R0H+p7rmXjkGMDRBEPi5C5Gtw4Z3o65CYIJt17/c997YhTwtGqOR
	 rYo9VrS4jaKvxfcVYuf4FeX52O6RNVl2px/lPN5tXmugtbNOKPGyvLQTOkbz+uCyt2
	 PWUm24gU1UDSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D7FD56096;
	Mon, 21 Dec 2026 08:14:00 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:14:01 +0100
Subject: [PATCH v4 5/5] ntfs: do not hold mrec_lock while readdir copies
 names to user space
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-5-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=17186;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=4sGWPhnOMDexOZ/mmLYibC7RI/NtgS4/HwCVTRlNakE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+8emLlv9fa9LXmzWvSUXp+eX88aUi2v/16mVnNb7a
 7vgdzbRjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwkZzUjw91OmxeamYlLK84L
 d6T/V4z7e4pFJWsb14ysE3edXzmaf2dkOL110Qn9cCu7q9JCxlNLzFJnyG9ty+Dc43Bwp4O5+/a
 j/AA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() calls dir_emit() with the directory's mrec_lock held.
When the user buffer is a mapping of a file in the same directory,
a fault on it can deadlock with fsync() of that file:

  getdents64()                       fsync()
  mutex_lock(directory mrec_lock)
                                     mutex_lock(file mrec_lock)
  dir_emit() -> page fault
    mutex_lock(file mrec_lock)
                                     mutex_lock(directory mrec_lock)

Copy the names to a buffer of up to 32 KiB under the lock, and emit them
after dropping it. Repeat until dir_emit() stops or the directory ends,
because callers such as ksmbd's caseless lookup call iterate_dir() only
once.

Look up the d_type of a reparse point without the lock too. This needs
the inode, whose eviction can take the directory's mrec_lock.
The directory's i_rwsem keeps the file from being deleted in between.

Reading 20000 cached names takes 1.4 ms instead of 1.2 ms with a 32 KiB
user buffer, and 3.0 ms instead of 2.6 ms with 4 KiB.
tests/ntfs_readdir_user_buffer.sh in linux-ntfs [1] hangs without this
change and passes with it.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 353 +++++++++++++++++++++++++++++++++++-----------------------
 1 file changed, 214 insertions(+), 139 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 76a3d40bb8f..7327728eba4 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/dirent.h>
 #include <linux/sched/mm.h>
 #include <linux/string.h>
 
@@ -596,89 +597,96 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 }
 
 /*
- * ntfs_filldir - ntfs specific filldir method
+ * struct ntfs_readdir_name - a name that ntfs_readdir_copy() copied
+ * @pos:	position of the index entry in the directory
+ * @ino:	inode number
+ * @size:	size of this struct with the key and the name
+ * @key_length:	length of @key in bytes
+ * @name_len:	length of the name in bytes
+ * @dt_type:	d_type of the inode, DT_UNKNOWN for a reparse point
+ * @key:	key of the index entry, followed by the converted name
+ */
+struct ntfs_readdir_name {
+	loff_t pos;
+	unsigned long ino;
+	u16 size;
+	u16 key_length;
+	u16 name_len;
+	u8 dt_type;
+	struct file_name_attr key;
+};
+
+/* The size of the largest struct ntfs_readdir_name. */
+#define NTFS_READDIR_NAME_MAX						\
+	ALIGN(sizeof(struct ntfs_readdir_name) +			\
+	      NTFS_MAX_NAME_LEN * sizeof(__le16) +			\
+	      NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1,		\
+	      __alignof__(struct ntfs_readdir_name))
+
+/*
+ * ntfs_readdir_copy - copy what readdir needs of an index entry
  * @vol:	current ntfs volume
- * @ndir:	ntfs inode of current directory
- * @ia_page:	page in which the index allocation buffer @ie is in resides
- * @ie:		current index entry
- * @name:	buffer to use for the converted name
- * @actor:	what to feed the entries to
- *
- * Convert the Unicode @name to the loaded NLS and pass it to the @filldir
- * callback.
+ * @ie:		index entry
+ * @pos:	position of @ie in the directory
+ * @rn:		where to copy to, NTFS_READDIR_NAME_MAX bytes
  *
- * If @ia_page is not NULL it is the locked page containing the index
- * allocation block containing the index entry @ie.
+ * Convert the Unicode name of @ie to the loaded NLS.
  *
- * Note, we drop (and then reacquire) the page lock on @ia_page across the
- * @filldir() call otherwise we would deadlock with NFSd when it calls ->lookup
- * since ntfs_lookup() will lock the same page.  As an optimization, we do not
- * retake the lock if we are returning a non-zero value as ntfs_readdir()
- * would need to drop the lock immediately anyway.
+ * Return: true, or false if readdir does not show @ie.
  */
-static inline int ntfs_filldir(struct ntfs_volume *vol,
-		struct ntfs_inode *ndir, struct page *ia_page, struct index_entry *ie,
-		u8 *name, struct dir_context *actor)
+static bool ntfs_readdir_copy(struct ntfs_volume *vol,
+			      const struct index_entry *ie, loff_t pos,
+			      struct ntfs_readdir_name *rn)
 {
-	unsigned long mref;
-	int name_len;
-	unsigned int dt_type;
-	u8 name_type;
+	const struct file_name_attr *fn = &ie->key.file_name;
+	u64 mft_no = MREF_LE(ie->data.dir.indexed_file);
+	u8 *name;
+	int len;
 
-	name_type = ie->key.file_name.file_name_type;
-	if (name_type == FILE_NAME_DOS) {
+	if (fn->file_name_type == FILE_NAME_DOS) {
 		ntfs_debug("Skipping DOS name space entry.");
-		return 0;
+		return false;
 	}
-	if (MREF_LE(ie->data.dir.indexed_file) == FILE_root) {
+	if (mft_no == FILE_root) {
 		ntfs_debug("Skipping root directory self reference entry.");
-		return 0;
+		return false;
 	}
-	if (MREF_LE(ie->data.dir.indexed_file) < FILE_first_user &&
-			!NVolShowSystemFiles(vol)) {
+	if (mft_no < FILE_first_user && !NVolShowSystemFiles(vol)) {
 		ntfs_debug("Skipping system file.");
-		return 0;
+		return false;
 	}
 	if (!NVolShowHiddenFiles(vol) &&
-	    (ie->key.file_name.file_attributes & FILE_ATTR_HIDDEN)) {
+	    (fn->file_attributes & FILE_ATTR_HIDDEN)) {
 		ntfs_debug("Skipping hidden file.");
-		return 0;
+		return false;
 	}
-	name_len = ntfs_ucstonls(vol, (__le16 *)&ie->key.file_name.file_name,
-			ie->key.file_name.file_name_length, &name,
-			NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1);
-	if (name_len <= 0) {
+
+	rn->key_length = struct_size(fn, file_name, fn->file_name_length);
+	name = (u8 *)&rn->key + rn->key_length;
+	len = ntfs_ucstonls(vol, fn->file_name, fn->file_name_length, &name,
+			    NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1);
+	if (len <= 0) {
 		ntfs_warning(vol->sb, "Skipping unrepresentable inode 0x%llx.",
-				(long long)MREF_LE(ie->data.dir.indexed_file));
-		return 0;
+			     mft_no);
+		return false;
 	}
 	if (NVolStreamsWindows(vol) && strchr((char *)name, ':')) {
 		ntfs_debug("Skipping file name containing a stream separator.");
-		return 0;
+		return false;
 	}
-	mref = MREF_LE(ie->data.dir.indexed_file);
-	if (ie->key.file_name.file_attributes & FILE_ATTR_REPARSE_POINT)
-		dt_type = ntfs_reparse_tag_dt_types(vol, mref);
-	else if (ie->key.file_name.file_attributes &
-			FILE_ATTR_DUP_FILE_NAME_INDEX_PRESENT)
-		dt_type = DT_DIR;
-	else
-		dt_type = DT_REG;
 
-	/*
-	 * Drop the page lock otherwise we deadlock with NFS when it calls
-	 * ->lookup since ntfs_lookup() will lock the same page.
-	 */
-	if (ia_page)
-		unlock_page(ia_page);
-	ntfs_debug("Calling filldir for %s with len %i, fpos 0x%llx, inode 0x%lx, DT_%s.",
-		name, name_len, actor->pos, mref, dt_type == DT_DIR ? "DIR" : "REG");
-	if (!dir_emit(actor, name, name_len, mref, dt_type))
-		return 1;
-	/* Relock the page but not if we are aborting ->readdir. */
-	if (ia_page)
-		lock_page(ia_page);
-	return 0;
+	memcpy(&rn->key, fn, rn->key_length);
+	rn->pos = pos;
+	rn->ino = mft_no;
+	rn->name_len = len;
+	rn->size = ALIGN(name + len - (u8 *)rn, __alignof__(*rn));
+	if (fn->file_attributes & FILE_ATTR_REPARSE_POINT)
+		rn->dt_type = DT_UNKNOWN;
+	else if (fn->file_attributes & FILE_ATTR_DUP_FILE_NAME_INDEX_PRESENT)
+		rn->dt_type = DT_DIR;
+	else
+		rn->dt_type = DT_REG;
+	return true;
 }
 
 struct ntfs_file_private {
@@ -717,6 +725,17 @@ static void ntfs_insert_rb(struct ntfs_index_ra *nir, struct rb_root *root)
 	rb_insert_color(&nir->rb_node, root);
 }
 
+/* Remember @key as that of the entry that the next readdir starts from. */
+static void ntfs_readdir_save_key(struct ntfs_file_private *private,
+				  const struct file_name_attr *key,
+				  u16 key_length)
+{
+	kfree(private->key);
+	/* Without the key, the next readdir searches linearly. */
+	private->key = kmemdup(key, key_length, GFP_KERNEL);
+	private->key_length = cpu_to_le16(key_length);
+}
+
 static int ntfs_ia_blocks_readahead(struct ntfs_inode *ia_ni, loff_t pos)
 {
 	unsigned long dir_start_index, dir_end_index;
@@ -744,7 +763,29 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inode *ia_ni, loff_t pos)
 	return 0;
 }
 
-static int ntfs_readdir(struct file *file, struct dir_context *actor)
+#define NTFS_READDIR_MIN_BUF	SZ_8K
+#define NTFS_READDIR_MAX_BUF	SZ_32K
+
+/*
+ * ntfs_readdir_fill - copy names of a directory to a buffer
+ * @file:	open directory
+ * @actor:	where to start, and the size of the user buffer if there is one
+ * @buf:	buffer to copy to
+ * @size:	size of @buf in bytes
+ * @readahead:	read ahead the rest of the index
+ *
+ * dir_emit() can fault on the user buffer. A fault takes the mmap_lock and,
+ * when the buffer maps a file, the mrec_lock of that file, and both are taken
+ * before the mrec_lock of a directory elsewhere. So only copy the names under
+ * the mrec_lock, and let ntfs_readdir() emit them without it.
+ *
+ * Stop after the first name that does not fit in the user buffer.
+ *
+ * Return: the number of bytes copied, or -ENOMEM. The private data of @file says
+ * where to continue after them, and whether that is the end of the directory.
+ */
+static int ntfs_readdir_fill(struct file *file, const struct dir_context *actor,
+			     u8 *buf, u32 size, bool readahead)
 {
 	struct inode *vdir = file_inode(file);
 	struct super_block *sb = vdir->i_sb;
@@ -752,64 +793,30 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	struct ntfs_attr_search_ctx *ctx = NULL;
 	struct ntfs_index_context *ictx = NULL;
-	u8 *name;
 	struct index_root *ir;
 	struct index_entry *next = NULL;
-	struct ntfs_file_private *private = NULL;
-	int err = 0;
+	struct ntfs_file_private *private = file->private_data;
+	int err = 0, used = 0;
 	loff_t ie_pos = 2; /* initialize it with dot and dotdot size */
 	struct ntfs_index_ra *nir = NULL;
 	unsigned long index;
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 	unsigned int nofs_flags;
-
-	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
-			ndir->mft_no, actor->pos);
-
-	if (file->private_data) {
-		private = file->private_data;
-
-		if (actor->pos != private->curr_pos) {
-			/*
-			 * If actor->pos is different from the previous passed
-			 * one, Discard the private->key and fill dirent buffer
-			 * with linear lookup.
-			 */
-			kfree(private->key);
-			private->key = NULL;
-			private->end_in_iterate = false;
-		} else if (private->end_in_iterate) {
-			kfree(private->key);
-			kfree(file->private_data);
-			file->private_data = NULL;
-			return 0;
-		}
-	}
-
-	/* Emulate . and .. for all directories. */
-	if (!dir_emit_dots(file, actor))
-		return 0;
-
-	/*
-	 * Allocate a buffer to store the current name being processed
-	 * converted to format determined by current NLS.
-	 */
-	name = kmalloc(NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1, GFP_NOFS);
-	if (unlikely(!name))
-		return -ENOMEM;
+	/* The room left in the user buffer. */
+	int room = actor->count > 0 ? actor->count : INT_MAX;
+	struct ntfs_readdir_name *rn;
+	bool full = false;
 
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
 	/*
 	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
 	 * is still dirty. Keep every allocation made under the lock out of the
-	 * filesystem, including those of the readahead below and of the page
-	 * faults when ntfs_filldir() copies names to the user buffer.
+	 * filesystem, including those of the readahead below.
 	 */
 	nofs_flags = memalloc_nofs_save();
 	ictx = ntfs_index_ctx_get(ndir, I30, 4);
 	if (!ictx) {
-		kfree(name);
 		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
@@ -817,7 +824,6 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 
 	ra = kzalloc_obj(struct file_ra_state, GFP_NOFS);
 	if (!ra) {
-		kfree(name);
 		ntfs_index_ctx_put(ictx);
 		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
@@ -854,7 +860,8 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			 */
 			ie_pos = private->curr_pos;
 
-			if (actor->pos > vol->mft_record_size && ictx->ia_ni) {
+			if (readahead && actor->pos > vol->mft_record_size &&
+			    ictx->ia_ni) {
 				err = ntfs_ia_blocks_readahead(ictx->ia_ni, actor->pos);
 				if (err)
 					goto out;
@@ -955,7 +962,12 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			continue;
 		}
 
-		actor->pos = ie_pos;
+		if (room < 0 || size - used < NTFS_READDIR_NAME_MAX) {
+			ntfs_readdir_save_key(private, &next->key.file_name,
+					      le16_to_cpu(next->key_length));
+			full = true;
+			break;
+		}
 
 		index = ntfs_mft_no_to_pidx(vol,
 				MREF_LE(next->data.dir.indexed_file));
@@ -1010,35 +1022,17 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		}
 
 filldir:
-		/* Submit the name to the filldir callback. */
-		err = ntfs_filldir(vol, ndir, NULL, next, name, actor);
-		if (err) {
-			/*
-			 * Store index key value to file private_data to start
-			 * from current index offset on next round.
-			 */
-			private = file->private_data;
-			kfree(private->key);
-			private->key = kmemdup(&next->key.file_name,
-					le16_to_cpu(next->key_length),
-					GFP_KERNEL);
-			if (!private->key) {
-				err = -ENOMEM;
-				goto out;
-			}
-
-			private->key_length = next->key_length;
-			break;
+		rn = (struct ntfs_readdir_name *)(buf + used);
+		if (ntfs_readdir_copy(vol, next, ie_pos, rn)) {
+			used += rn->size;
+			room -= ALIGN(offsetof(struct linux_dirent64, d_name) +
+				      rn->name_len + 1, sizeof(u64));
 		}
 		ie_pos += le16_to_cpu(next->length);
 	}
 
-	if (!err)
-		private->end_in_iterate = true;
-	else
-		err = 0;
-
-	private->curr_pos = actor->pos = ie_pos;
+	private->end_in_iterate = !full;
+	private->curr_pos = ie_pos;
 out:
 	while (!RB_EMPTY_ROOT(&ra_root)) {
 		struct ntfs_index_ra *cnir;
@@ -1053,19 +1047,100 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		kfree(cnir);
 	}
 
-	if (err) {
-		if (private) {
-			private->curr_pos = actor->pos;
-			private->end_in_iterate = true;
-		}
-		err = 0;
+	if (err && private) {
+		private->curr_pos = used ? ie_pos : actor->pos;
+		private->end_in_iterate = true;
 	}
 	ntfs_index_ctx_put(ictx);
-	kfree(name);
 	kfree(nir);
 	kfree(ra);
 	memalloc_nofs_restore(nofs_flags);
 	mutex_unlock(&ndir->mrec_lock);
+	return private ? used : -ENOMEM;
+}
+
+static int ntfs_readdir(struct file *file, struct dir_context *actor)
+{
+	struct ntfs_inode *ndir = NTFS_I(file_inode(file));
+	struct ntfs_file_private *private;
+	u32 size = NTFS_READDIR_MAX_BUF;
+	int err = 0, used, i;
+	bool first = true;
+	u8 *buf;
+
+	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
+			ndir->mft_no, actor->pos);
+
+	if (file->private_data) {
+		private = file->private_data;
+
+		if (actor->pos != private->curr_pos) {
+			/*
+			 * If actor->pos is different from the previous passed
+			 * one, Discard the private->key and fill dirent buffer
+			 * with linear lookup.
+			 */
+			kfree(private->key);
+			private->key = NULL;
+			private->end_in_iterate = false;
+		} else if (private->end_in_iterate) {
+			kfree(private->key);
+			kfree(file->private_data);
+			file->private_data = NULL;
+			return 0;
+		}
+	}
+
+	/* Emulate . and .. for all directories. */
+	if (!dir_emit_dots(file, actor))
+		return 0;
+
+	/* A copied name is about four times as large as its struct dirent. */
+	if (actor->count > 0)
+		size = clamp(4ULL * actor->count, NTFS_READDIR_MIN_BUF,
+			     NTFS_READDIR_MAX_BUF);
+	buf = kvmalloc(size, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	/* Some callers call only once, so go on until @actor stops or the end. */
+	do {
+		used = ntfs_readdir_fill(file, actor, buf, size, first);
+		if (used < 0) {
+			err = used;
+			break;
+		}
+		first = false;
+		private = file->private_data;
+
+		for (i = 0; i < used; ) {
+			struct ntfs_readdir_name *rn = (void *)(buf + i);
+
+			/*
+			 * This needs the inode, whose eviction can take the
+			 * mrec_lock of the directory.  i_rwsem keeps the file
+			 * from being deleted.
+			 */
+			if (rn->dt_type == DT_UNKNOWN)
+				rn->dt_type = ntfs_reparse_tag_dt_types(ndir->vol,
+									rn->ino);
+
+			actor->pos = rn->pos;
+			if (!dir_emit(actor, (u8 *)&rn->key + rn->key_length,
+				      rn->name_len, rn->ino, rn->dt_type)) {
+				/* The next call starts from this entry. */
+				ntfs_readdir_save_key(private, &rn->key,
+						      rn->key_length);
+				private->curr_pos = rn->pos;
+				private->end_in_iterate = false;
+				goto out;
+			}
+			i += rn->size;
+		}
+		actor->pos = private->curr_pos;
+	} while (!private->end_in_iterate);
+out:
+	kvfree(buf);
 	return err;
 }
 

-- 
2.56.1


