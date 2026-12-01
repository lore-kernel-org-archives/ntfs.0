Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129493;
	b=GxO/8Avt2LKUg82E/oZ9PmgGeHd5BMeh+qXiqcX7zshalX2Y6L4lD8epWwebitJ0CiaP
	 SnBGUVj1b8Kpa9t1ojyoU+M+Zsbb89Ql+abLhcV8n/hXodfs09oNiHxQ5Ht8a59rANFid
	 mRYG7MB6wbx+4ve3k+xFO2Gc2dL2qCKNYFc7axF5wDEr69V38kBlTwth4B3ILn4xO+G44
	 1wQ9zbNwRcZnletWnieZoLx9EXZX2+t1OfdJimTRn243eA+HCBTK47/nPucDbYGi2zFLi
	 U3gJU4KoJ6iCgBIXj0UKlguBFWBLT0EctFtxB1GEnV597SarPID9kb8yLGPgym4MF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
	b=sO3mfzDoTkFcE1V9OaBU9pxY9vi8jDV8eFudgApn9l3cSig75KJA3hzGH1ySZcyoxC8j
	 Jcl53OX9lr/21cF+Vr01HT0n9yKl3PGQ3ZGWk2pXxWDdAxfJXKPJOZbzGTuAli/sizXWw
	 zGkVtR5IO5uZkYYY8VzkKy48KuwMLL/xxlX6v/a/tBFk7t5JMBp1hXY/A5Sghexg+8EHZ
	 xzAJuynL9hE3CkmJWzizlu+GGqNoh04DDeCKGxaLpRu51fx6Ebwhjt0bOq+UATTtexHZX
	 rGotFfHseqYX412jwXyqCX0dgwyu2GJfqE4EEdFdOfrGkvGzRyfjPUnXPbDiQ6Gybhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l0/Un3EC";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044AB606A320
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0/Un3EC
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so6191737b3a.1
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129492; x=1796734292; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
        b=l0/Un3ECUsyGwEBg9ImQM8CbSdPwoSfw/VDDxa+q3OBX9dnCBLslkrjHFdAmCm2wQg
         6NPjytTN/KA0Ishs12iMmVwrK8RTVz+nZVGN/irJRq3uRnv5FLS2qYMkmfyDIHqj0XA+
         u8mSRekimYqi6KFi4zXcbTiRW+VUf09bGT1vNwCdoYXcVsUEFF4zVHVTZ+XmXpEC9ncv
         se5ph9EHi4+o3TlzKtyUfpaWpVf6/njNlcY+jIk8LIy1pQEyZeHKQsTTddqWVFyGIB1M
         6tcq324J4H/lULUPzY3KtAfku/yBSmF+b46SK3mWrL76leyqBTa0yHjat7/+7VmvbrOr
         4bDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129492; x=1796734292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
        b=FgupHNV6w3jEnHmG2MBpppr38CDvTTAXynJFfvYBpwE0wdywC7to2PyrQqDx54195g
         3SBsGc+ht8T5z+2pa7p5Z6yGGoGbSWLrae2SG/Fgu3TLGh9XyFp4A4xERndDuRj75Fv7
         B5Vi0Uha858MgAw97D1lUodKFsAYV/6+Q/rTcRxL8EJhYDtMSGcxZzoaYIq+prnrXS/p
         cDpAFN4+AOY8vj47faBHExa6R4PGDv/LIe6Xi0g2Y6Yp0CfbPI0hPS8lHoBGoSeUZdGz
         d+zwT3im5W4IqA9UNmhIlgG9eqEBpJmEYhCyfNZ2IkDCNICGrfXU6OFusXRpcuZ7w47d
         PoTQ==
X-Forwarded-Encrypted: i=1; AL+hErFgfWocnwd8dMTWRv60tKuFgEUgySc1tNC9DuCKdJdQzbYRhEFL2FaZ9C/nsMR+fW9i1/fJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9WKFkd+CHJkM5RBqxLJHxcAuql5y4ynkRmYecT3xCX8tAKXC5B
	xSJIzITTmL7sz0MLv02/HFsNElsIAjqS8xf+gn8uwCJJMd7rqyf0DQQi
X-Gm-Gg: AZFdTZd7g7oWp22YweR9+XX/S1AS8o6442b0llJxxVWvFFW4hGi/ogoc9xmuCjs7fIk
	WcmUp9K4efA4/hsRgtQE25vNdCk96KwdH9niH62JTAAgCHPElKOuM86M4LeUJxeuo9K9B7f/ZYS
	ckUJxyvMfnUyoewpD96AJIO1SK4LeYMmns9taMbltI0nxOmtEZa+L9eeGfG11lkqMjQoHAaI9mt
	hhBosAIMgqwspyNFuQn7zVhIdWtj6h9dmdQJauQVTnYzaWomyQUcEVVDgqqS4xdd0a6cWG8NTcw
	T4d2/FiPldaZw0zMn1t6FyL7nXG4dX69civuJIIDjza3eUC82d+X2bDHera6aPl7dlzleawpHpY
	WYviBdXCAaa9YUecysCuNoD5agnrlkxZl5O+zjPPDIBfjUPTPu1PoBBUAgX/Sttw/Y0zoYefXfk
	drDxQ7Gc1UlnN0ayyWLrEHsEHd5p9q0K0+oYcY00ZpESQa4tQrTxvVdwz8XByLkyRmW5JGlADls
	o1UCW0HOG9QOPVxM2nmRgCr2euM0eAjdmNXMWS0OzPQe+TUH+CPphFp5YALjMSQuQuyEEN/PY9N
	xcFhOueFq+ntGx6TDXO3J6rlSBVEXsmMO1yMZpuBP0uRSbwYkW9XAl/8+fBNzdwArOI=
X-Received: by 2002:a05:6a20:db97:b0:3e2:b942:ef96 with SMTP id adf61e73a8af0-4014bc4e18bmr40660827637.35.1796129492096;
        Tue, 01 Dec 2026 04:51:32 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm19859992a12.9.2026.12.01.04.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:51:31 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue,  1 Dec 2026 20:51:26 +0800
Message-ID: <20261201125126.1651071-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does.  A
truncate can shrink the file between the fault and the zeroing, so have
ntfs_extend_initialized_size() check the file size under that lock, or
the initialized size ends up past the end of the file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
---
v2: check the file size under the invalidate lock, as a truncate
between the fault and the zeroing left the initialized size past the
end of the file (Baolin).  The check is in
ntfs_extend_initialized_size(), so it also covers
ntfs_file_mmap_prepare(), which reads the file size without the lock as
well; that path is not tested.

v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 329758f9d73b, with all free space filled
with a known pattern first.  The example above, bytes of old data in
[0, 64K) after remount:

                   ntfs-next  v2
  4K clusters      0          0
  64K clusters     61440      0

With a test-only msleep() before the zeroing, the store at 2M waiting
there and the file shrunk to 64K meanwhile, the store gets SIGBUS in
both versions.  After remount, v1 leaves "initialized size 2097152,
data size 65536" and the inode cannot be read; v2 leaves 65536 for
both.

Shared mappings made writable with mprotect(), the killed and stalled
writer cases, fsx (buffered and O_DIRECT), insert/collapse range and
the partial O_DIRECT cases give the same results with and without the
patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 15 +++++++++++++++
 fs/ntfs/inode.c |  9 +++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..213a867dd2a4 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1195,6 +1196,20 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
+		err = ntfs_extend_initialized_size(inode, pos, pos);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..84762691046e 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2647,10 +2647,15 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 				 const loff_t new_size)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
-- 
2.43.0

