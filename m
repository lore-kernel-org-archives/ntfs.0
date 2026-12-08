Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718163;
	b=lXVJZKb5OFWYtEnJ47mYU4PIDeFoQIFoko5Y1ZEWRc4Hli9sQPmw5xgV2nNMkH/Fxyxj
	 aATPf4HDR1AriXT9brQkDSOT+UUV0O/W3AdgCiPnouTgUqqkzj3CrblI71YXT1E2bFaIN
	 5ZUjYU7rHZTaSTDzBCvdt5AxGV0Sx20cAx5oG+EFtaTp8lav3dBcMYBbiW3BEgSB2vIG3
	 tA1FRY4hD7Cmhjcx7/haSRX8m4KuejhblJWtjWrVIax+TGXEZ2PxJz8h+hnbPCdE7Jt59
	 IVbNfcLpiKqSGacBWJ4v0rIl9bJxpLmH0Ho9SV8wQh1PG2L6HHcSjwz5vdb5ket2TPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718163;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jFDe54f/HaqB3wb+oZj2pWqBPmLvQg6sX25ZrcIFtNk=;
	b=slYNqrI4KS2sjqLpWH+YeloVaDyUfsUhoHi5jAlzj/Ri6SD1cvN/G2dROEItBEGFfSL3
	 j/njBqBuAYIOrvlXJyvtDj1slTYRuq94X0KCbjhU503Gs8etGMpHh1tKfWmg3mKXmaO0w
	 vqDjKuP/aUkqeYBaS3fhjoDSfxpHEHQj+UHpr+UaxFB3w8h+VxvtWbzszSaYi5eZatnaV
	 jLxRGvHhTbFdjFzFkivzSlqRw+mayGi2QqZWDPyQnZds89TXHpY+Hid8VVz3cntd1URs4
	 QHIxjeS/fMDs7HtcI8YosOk+szO2ene5EGS1Ka/OelDuZDqMzkuKhmQ93unIWFZOK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gY7ZmOGq;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0496F606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 08:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0496F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gY7ZmOGq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jF
	De54f/HaqB3wb+oZj2pWqBPmLvQg6sX25ZrcIFtNk=; b=gY7ZmOGqW3OqxB/i42
	v67UhvT5JKsMcx+SI1Q56W6bi/t5D+aSvDWIdA6kMFIxm3K+WFeZigA1gQDVu7Ne
	edCKcOHwQfPkiKHK0BcRKc8BjZYsaMTGkHjyxOG9mD7Z+vljSvbpk0H64I/z9pP2
	qosSvfPnj/ii24+nSmRoeFkv8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCX13BDvhdr3_H6JQ--.55990S2;
	Tue, 08 Dec 2026 16:22:28 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: enforce the immutable flag on writes through open files
Date: Tue,  8 Dec 2026 08:22:27 +0000
Message-Id: <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com>
References: <20261207144346.4092768-1-shawnq1@163.com> <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com>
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
X-CM-TRANSID:PCgvCgCX13BDvhdr3_H6JQ--.55990S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF1Dtr1DZr4kuF4kJrWfAFb_yoWxGw48pF
	9xK3y5KrZ2qFyjkr93Kan0gr1F9Fn7GrW7WrykG3Z5Z3Z7Gw15tF4UKr1FgF4rJry8Gw43
	ZFWYkay8ury8ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piUGYdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwRhb2sXvkS0VwAA3g

Writable file descriptions opened before FS_IMMUTABLE_FL is set can
still modify a legacy NTFS file. Check the base inode before
generic_write_checks() so zero-length writes and writes limited by
RLIMIT_FSIZE are rejected with -EPERM.

Named streams use separate inodes while their immutable state belongs to
the base inode. Check the base inode for stream mutations, including
fallocate(). Reject shared writable mappings before mmap preparation
can extend initialized_size, and keep the page-fault check for mappings
created before the flag is set.

Fixes: f09c78bd6242 ("ntfs: persist immutable in the $LINUXFLAGS EA")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---

Changes in v2:
- Rebase on ntfs-next commit dfefdcb22d581ba4606caf43720efbca72d6dd59.
- Check immutability before generic_write_checks(), covering zero-length
  writes and RLIMIT_FSIZE failures.
- Check base-inode immutability on stream mutations and reject shared
  writable mappings before mmap preparation extends initialized_size.

Testing on x86-64 QEMU TCG, ntfs-next commit
`dfefdcb22d581ba4606caf43720efbca72d6dd59`:
- Baseline: pre-opened base and stream writes changed data; stream
  fallocate() succeeded; zero-length write returned 0; a write at
  RLIMIT_FSIZE returned -EFBIG; and a new shared writable mmap succeeded.
  The changed data remained after remount.
- Patched: base and stream writes, stream fallocate(), zero-length write,
  and the RLIMIT_FSIZE write returned -EPERM; new shared writable mappings
  were rejected with -EPERM; remount confirmed unchanged data.
- A mapping established before FS_IMMUTABLE_FL faulted with SIGBUS on the
  patched kernel; the baseline mapping modified the file.
- The ext4 control rejected the pre-opened write with -EPERM. The complete
  kernel build succeeded, and patched QEMU runs completed without warnings
  or panic.

Baolin, I rebased this on the requested ntfs-next tree. The stream mutation
helper checks the base inode while holding its MFT-record lock; fallocate()
checks it before setup and again under the inode lock. Shared writable
mappings are rejected during mmap preparation, before initialized_size can
be extended.

The immutable check now precedes generic_write_checks(), so zero-length
writes and writes rejected by RLIMIT_FSIZE return -EPERM.

Gist: https://gist.github.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53
Console output: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/0321230837bf66c6e0e3f010eef6c350e5a1bf71/console-output-v2.txt
Kernel config: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/380a7c90a15243d91801d9939a9e987b0b81c3b2/kernel-config-v2.txt

The PoCs are not included in the public Gist; I can provide them privately
for review.

Thanks for the review.
---
 fs/ntfs/file.c         | 25 +++++++++++++++++++++++--
 fs/ntfs/named_stream.c |  5 ++++-
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176..d9deae995 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1054,6 +1054,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct file *file = iocb->ki_filp;
 	struct inode *vi = file->f_mapping->host;
 	struct ntfs_inode *ni = NTFS_I(vi);
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
 	ssize_t ret;
 	ssize_t count;
@@ -1082,6 +1083,12 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	} else
 		inode_lock(vi);
 
+	/* An already-open file must not bypass a later immutable flag. */
+	if (IS_IMMUTABLE(VFS_I(base_ni))) {
+		ret = -EPERM;
+		goto out_lock;
+	}
+
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out_lock;
@@ -1175,11 +1182,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 {
 	struct inode *inode = file_inode(vmf->vma->vm_file);
+	struct ntfs_inode *ni = NTFS_I(inode);
 	struct address_space *mapping = inode->i_mapping;
-	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	bool stream = ntfs_inode_is_named_stream(ni);
 	int err;
 	vm_fault_t ret;
 
+	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
+		return VM_FAULT_SIGBUS;
+
 	if (NInoWofCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
@@ -1228,10 +1239,14 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		return -EOPNOTSUPP;
 
 	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
-		struct inode *inode = file_inode(file);
+		struct ntfs_inode *ni = NTFS_I(inode);
 		loff_t from, to;
 		int err;
 
+		/* page_mkwrite runs too late for initialized-size extension. */
+		if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
+			return -EPERM;
+
 		from = ((loff_t)desc->pgoff << PAGE_SHIFT);
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
@@ -1660,6 +1675,8 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 
 	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED))
 		return -EOPNOTSUPP;
+	if (IS_IMMUTABLE(VFS_I(base_ni)))
+		return -EPERM;
 
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni))
 		return -EOPNOTSUPP;
@@ -1680,6 +1697,10 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 		return err;
 
 	inode_lock(vi);
+	if (IS_IMMUTABLE(VFS_I(base_ni))) {
+		inode_unlock(vi);
+		return -EPERM;
+	}
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
 		inode_unlock(vi);
 		return -EOPNOTSUPP;
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a327..8788c6c44 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -799,7 +799,10 @@ int ntfs_stream_validate_for_mutation(struct inode *inode, bool nowait)
 	} else {
 		mutex_lock(&base_ni->mrec_lock);
 	}
-	err = ntfs_stream_inode_validate(inode);
+	if (IS_IMMUTABLE(VFS_I(base_ni)))
+		err = -EPERM;
+	else
+		err = ntfs_stream_inode_validate(inode);
 	mutex_unlock(&base_ni->mrec_lock);
 	return err;
 }
-- 
2.34.1

