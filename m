Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113678;
	b=Yy4Uctg51hreSiVUwv8DlKgfH59jpZO6XqinEpPt0og0i3yGqjS4skfLSDlMsmROn/TO
	 VhU2EVlJXcPPaUDumErwQ6Q6J+a6IGD4ARtsbp44HQFllQGXgTg+E90L5f5Aigkh/kZgb
	 HcoX69d6qxsZasO8LaIP14du8GEqiXQQYrPmfEBirAXGjr2oiyjT7OmJY6iJixMVy7u1I
	 g5gCYO0rDYhO7zz/VSF1dJO6gvoP/cTLxReFjjIgxPrT3GPH55c6wV0PKpZp6o3OtTApo
	 5r8wj4RtS71rVTc2oRv52JGR3UyO63wZ5kpouSzP0WbGtBTSYpjgtFkWGAMCt7VleDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113678;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TSSw2rtns4fc0VfH9B3251cSpWeOHr1Dj+zZHHQcGmo=;
	b=XuA66vfB9h60R/Kp3xYzTa/kANnTyEbWKM3qEq+V3rZUKTZhLgPWfk4/GBV3KNP+ZqIJ
	 61LlNb4gdcAvYIpXeGYVXSjzrMTUrvrjMlj7AIQeJeF2vyGuxcNyy325Y3QoWnHBSEsRS
	 S7Ji/CgtJrIlfZoXwjPfuyeDFLEFMXcHJrM4TGFVaAbfyz+FRLuDkMV3Zsp5GCCri1pbC
	 ZW0VrXsF+vabHdaUCOokA3sRyy7H1VK5k8r3+LDY9dbZE/Znl5MeVbZkT/FcPkv4NSLVs
	 +s3Ne1+kgVYugflztfzqWx2xac+NrNjXsgq0pElsl07nh8WtOXStJnkSKsu9mOg6EQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LDDq7+Rv;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A5F606A329
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LDDq7+Rv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TS
	Sw2rtns4fc0VfH9B3251cSpWeOHr1Dj+zZHHQcGmo=; b=LDDq7+RvsZtuU+JUYd
	fi6xv0nDc85es8Bs+5w5lju1NfO2cc8+wq7v0KwkoNp9a6rbD6Vosiru3IjEg5OG
	OuR7c1oXscyeq6XqDewlpT3xIOp+r6L04GiphqGw07x/tZx5U38SIbn56n+nylZO
	gHhKnmyZ5CdN8DjiW1Kx4e4Uc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S6;
	Tue, 01 Dec 2026 16:27:30 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 04/18] ntfs: trace folio reads, readahead and direct I/O completion
Date: Tue,  1 Dec 2026 16:27:10 +0800
Message-Id: <20261201082724.1167008-5-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
References: <20261201082724.1167008-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S6
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrWxCF18Kr13Wry5JrW5ZFb_yoW7Wr18pF
	9rWasxGws7JrnFkws3Kw45Xw4rua97WFWUtry7W34fA3WxXrnrKFW8KF10qr95t34Yyw1S
	qFs09rZ8Wa45Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piKFAJUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hK7U2sOhPJdggAA3c

From: Dandan Wu <wudandan@kylinos.cn>

Add folio read, readahead and mmap write-fault request events to relate
file I/O to page-cache activity. Record direct-write completion size
and status at the NTFS end_io callback, including its IOMAP_DIO_* flags.
The page-cache events describe requests, not successful completion.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/aops.c       |  4 +++
 fs/ntfs/file.c       |  5 +++
 fs/ntfs/ntfs_trace.h | 80 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 89 insertions(+)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index b4f77e26c2cc..b87f3977b26b 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -75,6 +75,8 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 		.ops = &ntfs_iomap_bio_read_ops,
 	};
 
+	trace_ntfs_read_folio(ni, folio_pos(folio), folio_size(folio));
+
 	/*
 	 * Only $DATA attributes can be encrypted and only unnamed $DATA
 	 * attributes can be compressed.  Index root can have the flags set but
@@ -241,6 +243,8 @@ static void ntfs_readahead(struct readahead_control *rac)
 		.rac = rac,
 	};
 
+	trace_ntfs_readahead(ni, readahead_pos(rac), readahead_length(rac));
+
 	/*
 	 * Resident files are not cached in the page cache, readahead is not
 	 * implemented for compressed files, and ntfs_read_folio() refuses
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3abe87cd4335..fa0786e60b08 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -757,6 +757,8 @@ static int ntfs_file_write_dio_end_io(struct kiocb *iocb, ssize_t size,
 {
 	struct inode *inode = file_inode(iocb->ki_filp);
 
+	trace_ntfs_dio_write_end_io(NTFS_I(inode), iocb->ki_pos, size,
+				    flags, error);
 	if (error)
 		return error;
 
@@ -1011,6 +1013,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
+	trace_ntfs_page_mkwrite(NTFS_I(inode),
+				(loff_t)vmf->pgoff << PAGE_SHIFT, PAGE_SIZE);
+
 	if (NInoWofCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 6f43ca8e274b..da864c20d49b 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -342,6 +342,86 @@ TRACE_EVENT(ntfs_cluster_free_run,
 		  __entry->lcn, __entry->length, __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_folio_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length),
+	TP_ARGS(ni, pos, length),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+		__field(size_t, length)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->pos = pos;
+		__entry->length = length;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length %zu",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->length)
+);
+
+#define DEFINE_NTFS_FOLIO_EVENT(name) \
+DEFINE_EVENT(ntfs_folio_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length), \
+	TP_ARGS(ni, pos, length))
+
+DEFINE_NTFS_FOLIO_EVENT(ntfs_read_folio);
+DEFINE_NTFS_FOLIO_EVENT(ntfs_readahead);
+DEFINE_NTFS_FOLIO_EVENT(ntfs_page_mkwrite);
+
+DECLARE_EVENT_CLASS(ntfs_io_done_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, ssize_t size, unsigned int flags,
+		 int error),
+	TP_ARGS(ni, pos, size, flags, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+		__field(ssize_t, size)
+		__field(unsigned int, flags)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->pos = pos;
+		__entry->size = size;
+		__entry->flags = flags;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld size %zd flags 0x%x error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->size, __entry->flags, __entry->error)
+);
+
+#define DEFINE_NTFS_IO_DONE_EVENT(name) \
+DEFINE_EVENT(ntfs_io_done_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, ssize_t size, unsigned int flags, \
+		 int error), \
+	TP_ARGS(ni, pos, size, flags, error))
+
+DEFINE_NTFS_IO_DONE_EVENT(ntfs_dio_write_end_io);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

