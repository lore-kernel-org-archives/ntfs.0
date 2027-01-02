Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889465;
	b=YNdC1OHWz6KBZaSIhrfR31CCek4sKyea0JNcnAG8XAtXv7kemVuH0gp95CHXx9aMnqMP
	 mMCUgdaXxMT0R5Y+YNleYKinG+y01Vt3Znt/EQgaTc59ap9gGwUfibpE1QUdVWB0L0Be3
	 vS3GfPuLkEh4b1uZGmVWPVH7gU5xbcOhvXfBVbrvXRqNJby0PWv7VUi8xtq/wTD3j0iCL
	 wQECMQ2Uj0lT0Jys1HrXAP22/OlOtMcnYXtsTRG3QjVNloTuBnikWiSC/HtqSp691grkP
	 UnJbpcn9oz1ZSaWsDsGt/YHEYKmxQM38sxv2sylGidoMesPwTeJlidRqlZb4YtstYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5MtjA7iPbvhIT7VTR5rK7VfHcKI9BPm3Q8AdlgfM/4=;
	b=DjPi9zjwW7rCY8JdwmPhp93YABi5TG6MhxCqU6+GGS8LsQsEWpaNVWfnaFFkvl1wxByq
	 G3iauB5ir7Wbr67GlTPx9ChtwIIwFZkM5J914i7qqzxNZf4zSN+Jby1PLgDfZJ7Q6MQQ9
	 DFqomhA6SGq3hi+Jufbir3jOuihDkYnXG3eYD3qFldltylIXBcUeqzndRHOCBk2r8cyqK
	 vSvZsR49iepkmowu5p6tYSbAZTOpF/euxyKVsDUGvmwWGXbYCb9rVYrLGKGKrjw+09gCr
	 QawN3TdOx9sy9mcgxHXXJfmOEVwZchg3m+Ppdar/NnHURDhavzusHPunzE15f9tW8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmYj1o2N;
	arc=none smtp.remote-ip=95.215.58.104
Received: from out-104.mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA38606A683
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA38606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmYj1o2N
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6S8gE7x06FBeWX8mbt7Uk018afgVBRwuU2UUMNFrXSs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889462; v=1; x=1799494262;
 b=VmYj1o2N/csCqqqrU5JYrlmYTlEZRm4MDROa+HVNS9Q5mRdvmLr8eIvU2A3COVJNZHl1ir/7
 6lUbo08zGY1FP7zJacX4BPqm3vM0U3s5CN2arY5veLY67e2SPw/n5H9m6lyk3+0YxG1JeE96hs2
 LhbBNupw8xLbq3YSmJ/+u5e4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e1222ac97727ec6;
	Sat, 02 Jan 2027 11:31:01 +0000
X-Mizu-Trace-ID: 3e1222ac97727ec6
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 2/2] ntfs: enable cgroup-aware writeback
Date: Sat,  2 Jan 2027 19:30:42 +0800
Message-ID: <bf57b659557f96622880b4bae4ff250a3861a43c.1798888824.git.liubaolin@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798888824.git.liubaolin@kylinos.cn>
References: <20261224151809.665945-1-baolin.liu@linux.dev> <cover.1798888824.git.liubaolin@kylinos.cn>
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

From: Baolin Liu <liubaolin@kylinos.cn>

Set SB_I_CGROUPWB so that the writeback of file data is charged to the
cgroup that dirtied it, which fixes xfstests generic/563.  Mark the
system files and their attribute inodes with AS_NO_CGROUP_WRITEBACK, so
that the writeback of $MFT, $Bitmap and the other metadata stays on the
root bdi_writeback instead of following the first cgroup that dirties
it.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v1:
- Keep metadata writeback on the root bdi_writeback with
  AS_NO_CGROUP_WRITEBACK; v1 attached it to the first cgroup that
  dirtied it.
- New patch 1 adds the flag.
---
 fs/ntfs/inode.c | 37 ++++++++++++++++++++++++++++++++++---
 fs/ntfs/super.c |  1 +
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 41f4027a9e74..b2461e698652 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -765,6 +765,24 @@ static bool ntfs_sparse_compression_unit_invalid(struct inode *vi,
 	return true;
 }
 
+/*
+ * ntfs_is_system_file - check whether an inode is maintained by the driver
+ * @ni:		ntfs inode; for an attribute inode its base inode is used
+ *
+ * System files such as $MFT and $Bitmap hold filesystem metadata rather than
+ * file data.  They are the files that ntfs_read_locked_inode() makes
+ * immutable: $Extend with its contents, and the regular files below the
+ * first user file, which leaves out the root directory.
+ */
+static bool ntfs_is_system_file(struct ntfs_inode *ni)
+{
+	if (NInoAttr(ni))
+		ni = ni->ext.base_ntfs_ino;
+
+	return NInoExtendSys(ni) || ni->mft_no == FILE_Extend ||
+	       (ni->mft_no < FILE_first_user && S_ISREG(VFS_I(ni)->i_mode));
+}
+
 /*
  * ntfs_read_locked_inode - read an inode from its device
  * @vi:		inode to read
@@ -1353,10 +1371,14 @@ static int ntfs_read_locked_inode(struct inode *vi)
 	 * option. Protect $Extend and its system files too; modifying them
 	 * through the VFS can corrupt NTFS metadata.
 	 */
-	if (NInoExtendSys(ni) ||
-	    ni->mft_no == FILE_Extend ||
-	    (ni->mft_no < FILE_first_user && S_ISREG(vi->i_mode)))
+	if (ntfs_is_system_file(ni)) {
 		vi->i_flags |= S_IMMUTABLE;
+		/*
+		 * Their writeback is metadata I/O, which must not be
+		 * charged to the cgroup that dirtied the folios.
+		 */
+		mapping_set_no_cgroup_writeback(vi->i_mapping);
+	}
 
 	/*
 	 * The number of 512-byte blocks used on disk (for stat). This is in so
@@ -1637,6 +1659,8 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
 	}
 	ni->ext.base_ntfs_ino = base_ni;
 	ni->nr_extents = -1;
+	if (ntfs_is_system_file(ni))
+		mapping_set_no_cgroup_writeback(vi->i_mapping);
 
 	ntfs_attr_put_search_ctx(ctx);
 	unmap_mft_record(base_ni);
@@ -1917,6 +1941,8 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi, struct inode *vi)
 		goto unm_err_out;
 	ni->ext.base_ntfs_ino = base_ni;
 	ni->nr_extents = -1;
+	if (ntfs_is_system_file(ni))
+		mapping_set_no_cgroup_writeback(vi->i_mapping);
 
 	ntfs_debug("Done.");
 	return 0;
@@ -2137,6 +2163,11 @@ int ntfs_read_inode_mount(struct inode *vi)
 
 	/* Provides read_folio() for map_mft_record(). */
 	vi->i_mapping->a_ops = &ntfs_mft_aops;
+	/*
+	 * $MFT is not read through ntfs_read_locked_inode(), so mark it
+	 * here: its writeback is metadata I/O, not file data.
+	 */
+	mapping_set_no_cgroup_writeback(vi->i_mapping);
 
 	ctx = ntfs_attr_get_search_ctx(ni, m);
 	if (IS_ERR(ctx)) {
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 6d861d171552..3a718c22031c 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -2854,6 +2854,7 @@ static int ntfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_maxbytes = MAX_LFS_FILESIZE;
 	/* Ntfs measures time in 100ns intervals. */
 	sb->s_time_gran = 100;
+	sb->s_iflags |= SB_I_CGROUPWB;
 
 	sb->s_xattr = ntfs_xattr_handlers;
 	/*
-- 
2.53.0

