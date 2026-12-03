Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270778;
	b=Y+l3dfXilkY79RXlA7c9dMbqY5QTJ3NkSW40Ahq0n8WSxBG61X6a77mTe7RP25fFQMCl
	 ZqeTwwwTePyVifc12rKHjWqH1wo197g7oFwDPP4b98b2/zNzYgE5QKPQWtFoQLTxZoGFr
	 0GnLYZZDE4Ii53xTK3F5fJmlXU69cLKvBtILTSwGP2JAbk9wXKLHbtaDbzzJGexlOT60s
	 PZ/5yl+z6vN9Y7b1mmxcVkZoUEZ73VhBLaltmZiixEZDhcMOW25tVi42CZVCySiYd2/Zy
	 ariwPXQG+2JET/wZ7iZgqdAtxFRxyuAkR0BESKVLcSzIQU+2wd01bBnspxSNpIy+Exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=M5ZARDI8VH+KhT7N1rVD11Vs2naXbAQohahKN+baT70=;
	b=pfMkieusLvMat7TmvEbqZ/gOHYgQktYY8Pau/h3MH7VuMTdN7tfILELsVvlVk7etbD6Q
	 5fLOQUeGihXYskWgtoLTDewLt9f+m1xvVysZ+sTgukY4bhuRdsBjjAJ+s4Gkf6dTKE1vi
	 7IPyWX55RoDL45PyVSKhCpkuMUTN2JBE8JnCvmj7kLyMAVCe9CYAS6hQ+QtlDR+gsLO2m
	 jbWvNaT9RIpZEvo76adwacdXBKq4q44LVxxniukx4bqzpSsdac3R3T6gKTTmIwIfH+JNL
	 GnO9J8YqaH20LTyzc8dEtPitNsg2JQSScVMP/wicIIMTjV8GP6ZpXHwDM2zz73ys3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Sa/Lej6k";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19CB606A32F
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sa/Lej6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M5
	ZARDI8VH+KhT7N1rVD11Vs2naXbAQohahKN+baT70=; b=Sa/Lej6k1VqVnnAlbj
	Zv1PdL1/KMV3NNY8YBZS7hM8ArJTonFQXWV1wfEtAhErpFSnjPLyghEOS0prrUGa
	39punGgEGw1c8sXMGE8ZqIkBHEQ3O7x6ReqclH5HKySagU22n3aDBeUJUcr5anKQ
	Cli8UOeHGzWZxD/Cc1Co2YQjM=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S5;
	Thu, 03 Dec 2026 12:06:05 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 03/13] ntfs: snapshot resident data for direct reads
Date: Thu,  3 Dec 2026 12:03:42 +0800
Message-ID: <20261203040352.1161120-4-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4UWryDKFWfXr43WF4xtFb_yoW8tFykpF
	Z2kFy5GF4xXr17Wrs3KrW5ZrWF93WxKa1UWr13Gw13u3WUtw12gFWvka4Y9F1Fq3s7Aw10
	qr1Utr1xuw1UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jW9a9UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q3Ej2sQ6q1A2AAA3L

From: Baolin Liu <liubaolin@kylinos.cn>

Resident direct reads copy data to userspace while holding mrec_lock.
A user fault can acquire mmap_lock, reversing the mmap_lock ->
invalidate_lock -> mrec_lock order used by mmap and attribute operations.
Running generic/075 followed by generic/210 or generic/418 exposes this
lockdep cycle.

Copy the resident data into a temporary buffer under mrec_lock, then
release the lock before returning the direct-read mapping to iomap.
Free the snapshot in the end callback, including after failed or partial
user copies. Buffered reads retain their existing locking.

Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8970cadcd31e..8d4dc339b436 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -280,8 +280,22 @@ static int __ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 static int ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
-			srcmap, true, true);
+	struct ntfs_inode *base_ni;
+	void *data;
+	int err;
+
+	err = __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
+				      srcmap, true, true);
+	if (err || !(flags & IOMAP_DIRECT) || iomap->type != IOMAP_INLINE)
+		return err;
+
+	/* Direct reads may fault on user memory; do not hold mrec_lock. */
+	base_ni = iomap->private;
+	data = kmemdup(iomap->inline_data, iomap->length, GFP_NOFS);
+	mutex_unlock(&base_ni->mrec_lock);
+	iomap->private = NULL;
+	iomap->inline_data = data;
+	return data ? 0 : -ENOMEM;
 }
 
 static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
@@ -291,6 +305,8 @@ static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 
 	if (base_ni)
 		mutex_unlock(&base_ni->mrec_lock);
+	else if ((flags & IOMAP_DIRECT) && iomap->type == IOMAP_INLINE)
+		kfree(iomap->inline_data);
 	return written;
 }
 

