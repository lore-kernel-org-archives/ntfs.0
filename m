Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370597;
	b=QE2GocRHWSARRCcfNS9ASh9rBEYx79+4u6qLnp6+RDmnSc/cp1R8J++pqNRQsjtUikQG
	 1uBQkgHKA4oH2rKhF4pr9DgDi6fQsjpYx8uZS95U7mFz0MtVFtzJ6Y6d0qyw/s/pcfd8/
	 zSbKbddkOGsvrevF5P89PCYB/zlOLQaLUrX+SRQl+c9n9Z81cBjlniPRcAkpkMI3vOWeQ
	 2YUzr2weI1NvqwIjIvmFgbiDGIORT5adMjXSzZ9wW+I8XbYJIEYNzrboKz4emlN9315O8
	 yVfonI5emLtgBCB7RgnVZFi1EmcV6pT1yeAW8DPxkn4cqTbwT0iXE7Vmnq8JTKfmw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370597;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=MWaSOh/sCiAY40JdPTk90GkDHYPLtNdn+ary0OUsPPk=;
	b=SfPOH9ZVPuOEE2jwiWB/FpMOGhQE+s5T7TCrCMZkvt0Nl7g7Px9RkPRpTgujnle/RvoB
	 blDZr3UkaKUq+3nr7q98rysez7fnCEREggXOu99lS16dKSfUpNBZHyE0PwPjDYwpMzR/a
	 y2+eSVPkTb7QaaALbBVur2LvnU/cnM3oFtqMiDtRGCWFzXNn9jvGvj8aTOcKYxu6S6sr7
	 45C4eSHakHB77jSGKgaC00kNIgJs2T0ZGXb+qqRrbdho5Ds/1el0Sn1b8HuJXusuF+ZOh
	 tWN23SBgyaRoAZknGX2nZNn7kop+cBLLuv2tF8qdQJAkzYMcx4MEUQ20qZ07xSrdRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DkLceXn9;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA00D606A337
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA00D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DkLceXn9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MW
	aSOh/sCiAY40JdPTk90GkDHYPLtNdn+ary0OUsPPk=; b=DkLceXn9pMJboXKGw+
	CUIcQXNIV30f9gPScKt/cmRg0S13cdxN4Ve7enhp6dVkkB/ArJ8Di/zVsPLbTaMd
	y2QFP8IEuJByNmRPYLqRftqpMYf/NNP+C/+kE46hOuhrkqnU1ZHTCjpzKPl+IPj6
	2eMkNsuMxkfUt9epvVi6xuLKM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4GUcBJrYj1wJw--.8797S3;
	Fri, 04 Dec 2026 15:49:42 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 01/31] ntfs: preserve synchronous buffered read errors
Date: Fri,  4 Dec 2026 15:48:54 +0800
Message-Id: <20261204074924.3927421-2-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PygvCgDHQ4GUcBJrYj1wJw--.8797S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr18Cr1kWryDGw4kAw4UCFg_yoW8ZFy5pF
	Z8Cas8Ka1xGr47uFn3tFZ8A3WS9ry8JayUXFW09w1ak3WYy3s0gas5K3WYyF1rKa4UGw1r
	Wr4rtrWqgF15AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zZjgJJUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzhagiWsScJYeRQAA31

From: Xuewen Wang <wangxuewen@kylinos.cn>

iomap_read_folio() discards errors from the mapping callback. Returning
success from ntfs_read_folio() then makes the page-cache reader report EIO
instead of the original allocation or metadata lookup error.

Capture a negative mapping result through the iomap iterator's private
pointer and return it from read_folio. Keep asynchronous completion and
partial-read handling unchanged.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/aops.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc4..d02d8dde833e 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -49,6 +49,18 @@ static const struct iomap_read_ops ntfs_iomap_bio_read_ops = {
 	.submit_read		= ntfs_iomap_bio_submit_read,
 };
 
+static int ntfs_read_folio_iomap_next(const struct iomap_iter *iter,
+				      struct iomap *iomap, struct iomap *srcmap)
+{
+	int *error = iter->private;
+	int ret;
+
+	ret = ntfs_read_iomap_next(iter, iomap, srcmap);
+	if (ret < 0)
+		*error = ret;
+	return ret;
+}
+
 /*
  * ntfs_read_folio - Read data for a folio from the device
  * @file:	open file to which the folio @folio belongs or NULL
@@ -73,6 +85,7 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 		.cur_folio = folio,
 		.ops = &ntfs_iomap_bio_read_ops,
 	};
+	int err = 0;
 
 	/*
 	 * Only $DATA attributes can be encrypted and only unnamed $DATA
@@ -104,8 +117,9 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 			return ntfs_read_compressed_block(folio);
 	}
 
-	iomap_read_folio(ntfs_read_iomap_next, &ctx, NULL);
-	return 0;
+	/* iomap_read_folio() otherwise discards synchronous mapping errors. */
+	iomap_read_folio(ntfs_read_folio_iomap_next, &ctx, &err);
+	return err;
 }
 
 /*
-- 
2.51.0

