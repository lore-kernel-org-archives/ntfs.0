Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370732;
	b=RoFUQIhI51M16JF+6RQVkCNP9XkJqR/iulgiHr4JLG/rQxhNONA3xpkZ5A0FZfK0EaOB
	 wcbumN7g3p3i1Ec/oVFtcVf+drAOqfI2wd2KQy8HR8dXzADF+eUI9LCFM7FOiRK54zm35
	 ihQZMin6Cvh+LdOuDqDUKkZm9n8VvdMRyY8FxSHpItDOvysg1+5fZ0A99Odt+UpQzHUUg
	 /XxStPjLIfBMr9bbH+V7HkJmxNMUfxCrNzqcXgYaiGgu+wjLN39UW4r2/yX7idrpotfr+
	 nqFKFBuQJ35x0iY8cRJf8f7or0ubG81Pz5H5671biyraYa+aCopVcW7g6Rx50aucICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370732;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=QQ29gXbiQQiHe7hqOlozL2VHxrNgwKroVWRfi4jibns=;
	b=W9Jj+oEiu1yMNkAhbX+3R2bSg25fpBLqSCV1Mg1T43AyBr5KXdYtTAui+x+hLgtctc29
	 pJzCCsW7+vAGDe8cEjxm7Ew05OkzAFnltuwKSN1pmLGnwJ74CqOtXCd8Rgc126LHKiOq+
	 F4lfke/UfPhK7vsmt/i8uAI+3d5S1kGJFHdi/hXpvbnRd7UwH25AMK1utXFKaNDcdaSwe
	 97Pa+xPj99TyRaSd39+fxUYUE1TvlmslWs35pSLWKtBZxXxJbaossd9V5CKXBH2PfEn0j
	 N5/qoLDQKzul4WMwB1wZcqilXCbZ9Hg6ZQyb30263bq1SQDEBVY/x8uFV3nNw4gtpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n8l6iRV2;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0851606A333
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0851606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n8l6iRV2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=QQ
	29gXbiQQiHe7hqOlozL2VHxrNgwKroVWRfi4jibns=; b=n8l6iRV2fMUToHcqSC
	7B85E3dCk+q/1x29i9/zq3klBxpEYc27pp/lHfKXs10YgJzMzvaFfz5mWgIOsDAG
	OWX2k/c+Ii4+jckQqTIr6ZNShISbiuatnGLZ1Eo+QVWLcZBO4bR4VYVHZb94lqKS
	QQaLl0wLHIVPzgzYeM90Lwjyg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnV08acRJrRs_IJw--.14810S9;
	Fri, 04 Dec 2026 15:52:01 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 23/31] ntfs: report export parent reconstruction errors
Date: Fri,  4 Dec 2026 15:49:16 +0800
Message-Id: <20261204074924.3927421-24-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PigvCgCnV08acRJrRs_IJw--.14810S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFy8CryfJw18Kw1kCrW5GFg_yoW5AF13pF
	W3G3sxKrZ3JF9ruFn3tFZ8Z34Sva4fGa17Wrs3K3WS9w4ktw1q9r1fKF1jvr43KrWrJryY
	qr4qq3s8Cw4UZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_eHq9UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC7wHDrGsScSHOPQAA3b

From: Xuewen Wang <wangxuewen@kylinos.cn>

Report missing required or malformed FILE_NAME attributes during export
parent reconstruction, while continuing past malformed candidates as
before. Report an unused parent as EFSCORRUPTED only for a linked,
non-deleting child. The preceding locking fix stabilizes these checks
against rename and rmdir.

Preserve ordinary stale-handle behavior. NTFS returns EFSCORRUPTED for a
confirmed corrupt parent reference; generic open_by_handle_at() decoding
still converts that error to ESTALE.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/namei.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index f54c3d0ba2b1..4833ce7a0df3 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1924,6 +1924,7 @@ const struct inode_operations ntfs_dir_inode_ops = {
  */
 static struct dentry *ntfs_get_parent(struct dentry *child_dent)
 {
+	int report_err = 0;
 	struct inode *vi = d_inode(child_dent);
 	struct inode *parent;
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -1947,6 +1948,7 @@ static struct dentry *ntfs_get_parent(struct dentry *child_dent)
 	if (IS_ERR(ctx)) {
 		unmap_mft_record(ni);
 		err = PTR_ERR(ctx);
+		ctx = NULL;
 		goto unlock_err;
 	}
 try_next:
@@ -1955,20 +1957,27 @@ try_next:
 	if (unlikely(err)) {
 		ntfs_attr_put_search_ctx(ctx);
 		unmap_mft_record(ni);
-		if (err == -ENOENT)
+		if (err == -ENOENT && vi->i_nlink) {
+			err = -EFSCORRUPTED;
+			report_err = -EFSCORRUPTED;
 			ntfs_error(vi->i_sb,
 				   "Inode 0x%llx does not have a file name attribute.  Run chkdsk.",
 				   ni->mft_no);
+		}
 		goto unlock_err;
 	}
 	attr = ctx->attr;
-	if (unlikely(attr->non_resident))
+	if (unlikely(attr->non_resident)) {
+		report_err = -EFSCORRUPTED;
 		goto try_next;
+	}
 	fn = (struct file_name_attr *)((u8 *)attr +
 			le16_to_cpu(attr->data.resident.value_offset));
 	if (unlikely((u8 *)fn + le32_to_cpu(attr->data.resident.value_length) >
-	    (u8 *)attr + le32_to_cpu(attr->length)))
+	    (u8 *)attr + le32_to_cpu(attr->length))) {
+		report_err = -EFSCORRUPTED;
 		goto try_next;
+	}
 	/* Get the inode number of the parent directory. */
 	parent_ino = MREF_LE(fn->parent_directory);
 	/* Release the search context and the mft record of the child. */
@@ -1976,11 +1985,18 @@ try_next:
 	unmap_mft_record(ni);
 
 	parent = ntfs_iget(vi->i_sb, parent_ino);
+	if (IS_ERR(parent) && PTR_ERR(parent) == -ENOENT &&
+	    vi->i_nlink && !NInoBeingDeleted(ni)) {
+		report_err = -EFSCORRUPTED;
+		parent = ERR_PTR(-EFSCORRUPTED);
+	}
 	goto out;
 
 unlock_err:
 	parent = ERR_PTR(err);
 out:
+	if (report_err)
+		ntfs_report_file_metadata_error(vi, report_err);
 	mutex_unlock(&ni->mrec_lock);
 	return d_obtain_alias(parent);
 }
-- 
2.51.0

