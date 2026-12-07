Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654639;
	b=fsv67PH7oBQzK4gCM2qHvU9YYsqOpPErWAeBLY0gCQJdEoEYLuTi0V3Vmo4dtKvr5kxM
	 PgpXVKRNZHUyDOh8g4umCy5aHVGafLgZoUIlfHaO2GyorAnJx+MwNbOVOT2t2iyezhiwh
	 t6XCu54m/ZotsKGJCaM5gBZ0Ts3DGfcibVp2q5zNe0Q5Fqhj+QWDB6Eje9FpGJ2UeIREH
	 vzEV3z02UPwgNJm7xICPcfxJBYBcRtlkOzI1mo/1xenHzgss+/QvI0YisCdfQkhfE2knI
	 MAbTJtVJkS2My7JP424L+ANqmSwVfc6hJH5SHFjlxy65dqdRhbD5sb/US2DBu/jMqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654639;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VrlgH+n+N55XejxWTHGxtQm7XFbu4xHgsS3DLIZSeng=;
	b=c7MQFGePJdeMtL53WKtYKdNZr4n0M3fH7WmkfLCOIdrS/cMVH+GuCQT742hq7XJj+mxc
	 Z2oSmqLSjqiQKbsFfVRXkmeAaNFhp+jq2FiMNn8t4QMrwv5/nyMAywAlQCxRqG2Jt84La
	 dyBm4gkgtGUjgnCuR/q1eZ7ezzcD48clP0Li1mYso+qkJbH0joJREbh8iE/lS6FiwYPrJ
	 yHtyCgihBl02Uu5HFA2+7S1HwXirpx4a6yD3p5hhea8DIuoWif0PXDKG8BuIniLRgbUd/
	 O4dg7CdZrjF2zuSF28cuSkuTrNWIEpfwe6VfNzpcrrkQafINPFXjI3FIRArACwUbTTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gHe0sPnr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4572F606A322
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4572F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gHe0sPnr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Vr
	lgH+n+N55XejxWTHGxtQm7XFbu4xHgsS3DLIZSeng=; b=gHe0sPnr+Fp3snZptj
	41xYNnRNEZEUQMeFKt4iDei84CVg94+Qc38QG+GRo+GR6LOWFAN6uvu0wCKHMXJQ
	/EA6zOdSN1Z23qL4HXFd7/EkyK6vGPg5tOMsBAFUnYsQGESpewm5CCUeTuGowkM8
	OGhlNOfdcpRspa3Ooyv7XZegU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBn14QixhZrrvznKQ--.22032S2;
	Mon, 07 Dec 2026 22:43:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev
Subject: [PATCH] ntfs: enforce the immutable flag on writes through open files
Date: Mon,  7 Dec 2026 14:43:46 +0000
Message-Id: <20261207144346.4092768-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgBn14QixhZrrvznKQ--.22032S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF18Cw4kJr1kJr4furyUWrg_yoW5ur4rpr
	ZIkw1Yg39aqa4jkF93KF1jgayF9an7Ar4UXFyDXwnav3Z2yw10vF48try3tF18try8Xw4Y
	vF4Yk34UX3WUZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UliihUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwIaKGsWxiKgFAAA3S

Hello,

The legacy NTFS driver persists the immutable flag and rejects new writable
opens, but a writable file description opened before the flag is set can still
modify the file through ntfs_file_write_iter(). The same issue affects named
streams, whose immutable state is associated with the base inode.

Check the base inode's immutable flag in the write iterator. Also reject
subsequent shared-mapping write faults in ntfs_filemap_page_mkwrite().

A child running as uid/gid 65534 opens both a base file and a named stream
before the parent sets FS_IMMUTABLE_FL. On the unmodified kernel, pwrite()
succeeds for both files and the data remains changed after remount. With the
patch, both writes fail with EPERM and the original data remains. An ext4
control rejects the same write. A separate shared-mapping check writes after
the flag is set: the unmodified kernel accepts the write, while the patched
kernel returns SIGBUS and keeps the original data.

The trigger requires an already-open writable descriptor or a subsequent
shared-mapping write fault; it does not demonstrate that an unprivileged
process can set the immutable flag. The public Gist contains the kernel
configuration and result excerpts. The reproducer is available privately to
maintainers for review.

HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
git tree:       e278a1c710c228a94d5da930ac0404597987c57e
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           QEMU emulator version 6.2.0

Gist: https://gist.github.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53
Console output: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/74b3d0687049fd8668c05409c6455ece3d06c4c5/console-output.txt
Kernel config: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Thanks,
Shawn Shao

Fixes: f09c78bd6242 ("ntfs: persist immutable in the $LINUXFLAGS EA")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
fs/ntfs/file.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5ab0e3437d671..a01f9a4be1621 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -880,6 +880,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (ret <= 0)
 		goto out_lock;
 
+	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni)))) {
+		ret = -EPERM;
+		goto out_lock;
+	}
+
 	err = ntfs_file_modified(iocb);
 	if (err) {
 		ret = err;
@@ -987,11 +992,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
 
-- 
2.34.1

