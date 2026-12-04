Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370796;
	b=LgFmOY5m0RdZnzLPmjc2nY/i8lZHjii3CMVHh666MsZwaY7Ad2rgs+KN0PvsfHdfe5BM
	 4EwsOloRlc+jFZkjjWexSQN5vSZ2uLmhrROqM95rBCjwtzTI7auOIA2jxFLX+iiqHW/XB
	 jYPIF9x8xlWGtnjwJkY5L6yRcxwPqrggboQPnaRGPSPvuGFbrOHbcgWlblqCHQ1EXcCKi
	 j3L4El/kGxa/7DjlVHQxTiOUYQtBhW5EARxkg14Sxn40dr3nEaikDv8Bt/P4q3neSIXaA
	 qvlajP/sP3umM2bqbIp2UzzAUjs7HZuiTc1mnFBMFAcgaBc3mC1fmTUkSTxP6iJ8d8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370796;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=omn00NYA6DBfTexNHRcX5u+Er6cRvbzv50So1fEyZCQ=;
	b=UnJh05ciRSWLwh7/96vMR/ggly1D5YgrUtjOpLe0nMlmofXWLc2m8iFu/CPNmd12u9gL
	 iul/RDIq+7BESnT5tRmdwyp9I/0rIybpEKE5ayNQHM+81PPP2WVQel7Uq8UHmQ4aveH0V
	 3wuN8Hth25Ox9djqJyHQJjoZWj3al1GFladXVzuyzNH9vHhJ3P0IrBy2G1Ea3xPHY2/yl
	 Q8Ba4U1JDn+NuCavFRhYPtjvXhA+6cqIrMsttDAF1AoxmiFBweeDvz9NYZJeOyeR7Oc3q
	 4K8aGGVIUQJZZ+ns/I63eriMD0ATv0Nq7gNs50dudFetPA0xE590WkS++r2xHfRxJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XptRfkTG;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ADD606A32D
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3ADD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XptRfkTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=om
	n00NYA6DBfTexNHRcX5u+Er6cRvbzv50So1fEyZCQ=; b=XptRfkTG+5emlfH2EN
	ww4W1yhm1KlvjkigHkScD+bjiwuKmChyYZoye3FEmzp5+ZP7f3ctGOTwwdGdSuL4
	t4AB9EXNksDbtf+7Bs2WV3gq/QqpgjJ49bXDXpwH9ENlm6EXDgWSOkT1TlhXSmVN
	eNrJlffMHZJbg2RUUpHrn6DC4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXN51dcRJr+AU0Jw--.45472S6;
	Fri, 04 Dec 2026 15:53:05 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 28/31] ntfs: report named stream metadata and recovery errors
Date: Fri,  4 Dec 2026 15:49:21 +0800
Message-Id: <20261204074924.3927421-29-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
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
X-CM-TRANSID:QCgvCgAXN51dcRJr+AU0Jw--.45472S6
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xw13JF1ruw47CF18ArW5Wrg_yoWxKrW5pF
	WxC393K3s3JF1xKwn3tws0934S9Fn7Kw42kr4UJ3W7ArsYqr15tF4jkF1I9FWFyryrWan0
	qF4jqwsxur17Z37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_eHq9UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzQHTvGsScWHtFAAA3z

From: Xuewen Wang <wangxuewen@kylinos.cn>

Report missing or stale MFT references after a successful base-name
lookup as EFSCORRUPTED only when the caller holds the directory i_rwsem.
Pass that locking state through the helper and its callers. Unlocked
revalidation can race with unlink or record reuse and must not report
those races as corruption.

Also report missing required stream attributes and cleanup failures.
For rollback failures that trigger shutdown, report the cleanup errno
and retain the EIO operation result. Preserve the existing ENOMEM
exception, and keep ordinary missing streams silent.

Report non-root directory self-references from locked stream lookups as
corruption. Keep the root self-entry absent and unlocked revalidation
silent.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Remove unreachable signal exceptions from metadata-only rollback.
Preserve ENOMEM handling and interruptible named-stream payload I/O.
Preserve the upstream self-reference guard. Report confirmed non-root
self-references from locked lookups, while keeping the root exception and
unlocked revalidation silent.

Validation:
- QEMU: a non-root directory self-reference returns EUCLEAN and reports
  once; the root self-entry returns ENOENT without an event.

 fs/ntfs/named_stream.c | 56 +++++++++++++++++++++++++++++++-----------
 fs/ntfs/stream.h       |  2 +-
 2 files changed, 42 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a32741d..bf6a3e235899 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -280,6 +280,7 @@ int ntfs_stream_path_check(struct ntfs_volume *vol,
  * @dir_ino: directory containing the base file or directory
  * @uname: UTF-16LE base name
  * @uname_len: Length of @uname in UTF-16 code units
+ * @dir_locked: caller holds the directory i_rwsem against namespace changes
  *
  * Resolve the directory entry and verify its MFT reference before returning
  * the inode.
@@ -287,8 +288,9 @@ int ntfs_stream_path_check(struct ntfs_volume *vol,
  * Return: Referenced inode on success, or ERR_PTR() on failure.
  */
 struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
-		__le16 *uname, int uname_len)
+		__le16 *uname, int uname_len, bool dir_locked)
 {
+	int report_err = 0;
 	struct ntfs_volume *vol = NTFS_SB(dir_ino->i_sb);
 	struct ntfs_name *name = NULL;
 	struct inode *inode;
@@ -304,19 +306,35 @@ struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
 		return ERR_PTR(MREF_ERR(mref));
 
 	inode = ntfs_iget(vol->sb, MREF(mref));
-	if (IS_ERR(inode))
-		return inode;
+	if (IS_ERR(inode)) {
+		if (dir_locked && PTR_ERR(inode) == -ENOENT) {
+			report_err = -EFSCORRUPTED;
+			inode = ERR_PTR(-EFSCORRUPTED);
+		}
+		goto out;
+	}
 	if (MSEQNO(mref) != NTFS_I(inode)->seq_no &&
 	    MREF(mref) != FILE_MFT) {
+		/* Unlocked dentry revalidation can race with unlink and reuse. */
+		if (dir_locked)
+			report_err = -EFSCORRUPTED;
 		iput(inode);
-		return ERR_PTR(-EIO);
+		inode = ERR_PTR(dir_locked ? -EFSCORRUPTED : -EIO);
+		goto out;
 	}
 	if (inode == dir_ino) {
 		iput(inode);
-		if (NTFS_I(dir_ino)->mft_no == FILE_root)
-			return ERR_PTR(-ENOENT);
-		return ERR_PTR(-EIO);
+		if (NTFS_I(dir_ino)->mft_no == FILE_root) {
+			inode = ERR_PTR(-ENOENT);
+		} else {
+			if (dir_locked)
+				report_err = -EFSCORRUPTED;
+			inode = ERR_PTR(dir_locked ? -EFSCORRUPTED : -EIO);
+		}
 	}
+out:
+	if (report_err)
+		ntfs_report_file_metadata_error(dir_ino, report_err);
 	return inode;
 }
 
@@ -367,7 +385,7 @@ static int ntfs_stream_d_revalidate(struct inode *dir,
 			ni->vol->upcase_len))
 		goto out;
 
-	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len);
+	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len, false);
 	if (IS_ERR(base_vi))
 		goto out;
 	if (NTFS_I(base_vi) != ni->ext.base_ntfs_ino) {
@@ -475,7 +493,7 @@ struct dentry *ntfs_lookup_stream(struct inode *dir_ino,
 	}
 
 	base_vi = ntfs_stream_lookup_inode_by_name(dir_ino, base_uname,
-			base_len);
+			base_len, true);
 	kmem_cache_free(ntfs_name_cache, base_uname);
 	if (IS_ERR(base_vi)) {
 		err = PTR_ERR(base_vi);
@@ -598,7 +616,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	bool stream_created = false;
 	int err, rollback_err;
 
-	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len);
+	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len, true);
 	if (IS_ERR(base_vi))
 		return base_vi;
 	if (!S_ISREG(base_vi->i_mode) && !S_ISDIR(base_vi->i_mode)) {
@@ -669,18 +687,21 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	else
 		err = PTR_ERR(stream_vi);
 	if (err) {
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(base_vi, -EFSCORRUPTED);
+		}
 		if (stream_created) {
 			rollback_err = ntfs_attr_remove(base_ni, AT_DATA,
 					stream_name, stream_len, &rollback_vi);
 			if (rollback_err) {
 				ntfs_error(base_ni->vol->sb,
 					"Failed to roll back named stream creation.\n");
-				if (rollback_err == -ENOMEM ||
-				    rollback_err == -EINTR ||
-				    rollback_err == -ERESTARTSYS) {
+				if (rollback_err == -ENOMEM) {
 					err = rollback_err;
 				} else {
-					NVolSetErrors(base_ni->vol);
+					ntfs_report_file_metadata_error(base_vi,
+									rollback_err);
 					NVolSetShutdown(base_ni->vol);
 					err = -EIO;
 				}
@@ -732,7 +753,7 @@ int ntfs_unlink_named_stream(struct inode *dir, struct dentry *dentry)
 	if (!path_result)
 		return -EINVAL;
 
-	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len);
+	base_vi = ntfs_stream_lookup_inode_by_name(dir, base_name, base_len, true);
 	if (IS_ERR(base_vi)) {
 		err = PTR_ERR(base_vi);
 		goto out_free;
@@ -1078,6 +1099,7 @@ static int ntfs_stream_finish_remove(struct inode *attr_vi)
 		remove_inode_hash(attr_vi);
 	} else {
 		NInoSetBeingDeleted(attr_ni);
+		ntfs_report_file_metadata_error(VFS_I(ni), err);
 		remove_inode_hash(attr_vi);
 	}
 
@@ -1315,6 +1337,10 @@ static int ntfs_stream_ioctl_get_inode(struct inode *base_vi, __le16 *sname,
 	attr_vi = ntfs_attr_iget(base_vi, AT_DATA, sname, sname_len);
 	if (IS_ERR(attr_vi)) {
 		err = PTR_ERR(attr_vi);
+		if (err == -ENOENT) {
+			err = -EFSCORRUPTED;
+			ntfs_report_file_metadata_error(base_vi, -EFSCORRUPTED);
+		}
 		attr_vi = NULL;
 		goto out_unlock;
 	}
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 18b20e7d7ff4..2df6422d102f 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -29,7 +29,7 @@ int ntfs_stream_path_names(struct ntfs_volume *vol,
 		__le16 **stream_name, int *stream_len);
 
 struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir,
-		__le16 *name, int name_len);
+		__le16 *name, int name_len, bool dir_locked);
 struct dentry *ntfs_lookup_stream(struct inode *dir, struct dentry *dentry,
 		const struct ntfs_stream_path *path);
 struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
-- 
2.51.0

