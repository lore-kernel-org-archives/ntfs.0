Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526773;
	b=3xPkoYpzwPgeB9MEff019Nff9CNXtWA+Vnend7oD288PRWYBeVn8p7zAuoWQXW9VsEpI
	 wzLWcVXvHB5Pe3R4kH+qLujRiEwjVXV8d2Bt10fcu6RJsrMWcgZcZ6c7GP0u3jjMCD1K7
	 9iVlmwi66fWzOW2HXVgBbO/Qei9USU3UxpUI2K0ZpcNs+hXaHK/NtkeClFG5D3QLk3raf
	 tGpeOJD+Mq9T04ra+a5nAbmockDXLY8zCZuZtvtKKYeJom6XBM9hS21On/5xcIINuyBBl
	 ULurZj6WXC/JxzcIpuSFVo9ZmS/LPXKwrq3DG0MPTZ4PSCHBEHI3cc20d3oo8AWfOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
	b=H2+t9I+75ViRQzpfWhdTR+2uMqZ2NUDfK+bGOOfHN8AwG5z/L4t8ejJwAPN4OUc+bz5B
	 aK41sqDYp98aacP2rFZvIHW+RfI8HOGnIuCj80X8Ft7Av5XCSI5c8oyLiiaZzymDHunCn
	 cfaSvuGFiMQoMLF3JeRHMq3dwQ9sz/emd18CHD2IXFjr7xVQGWu5UNzR0PCiyeQ/PgYEW
	 SJAsGL2uOhra5zR7KMnpHie1LN5IUjy88hNbBc62SeCcfNIbV+xd9lwV/s6RMgFPX6ZIF
	 Hp609s5l47bIn8R/0vHmFxRsmD77Epa/seWJC5kqwLX/G2GruDdJT63Rf+kMUjM/+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoVDguED;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F44606A330
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoVDguED
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3058833b3a.3
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526772; x=1799131572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=WoVDguEDsok2nedEUCBWIz5xpmluReQTkyVsL4+TiT3OFBpZDLkfX1cdJ/YpajSksC
         Cu3ghmQW7gYgPXAQumc6RTZUP1IjlYtNPbtStNYBBl8zg44Z0ODZ3XBpwXgH8j6mixbu
         P/mFZVP27RH1QnGZ7mEaOSsHNBD0EUf9PbpXx64Di/QFjmvPqE7eyE6dQoi53M5q/gQ3
         M6jEVpBSXu/kBAP20p59yt6qbMvfOcA02BPgry8a32/DlRoGhhb9XY0FeHAjSv9GXrVm
         e8y4hKKa9iJ7cZbCT5EhUbQr4J2sX1ZfVBjkIAMgEvziaGDRYS2+9FtDirmsGEksKG8F
         yUUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526772; x=1799131572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=Mt3nPaFqP0QUI37YEgmVc1rzMUHD1R+LMaYQ0/eH6mECfx1+kl+JDKHZbDmgIxF9Zf
         jsVM2z4vnsd19vUyUjfzhUxoWA8KDBW7bKsndfY8ia9IWVLsIchpuUIyWx9p89bdTuqG
         mcT8qIc1o+abKqrXB0IWH99dKLkkT4pul0ejzfujc1qYIi9qtEA8P8QWq3lUEfbZdIsP
         oOFRL+F9qj2e66hG+8/5HjqfJq1xLLVgOBvSe3z17NCBAkRiUJ1lG96HOh4qc1ZZNsq2
         5IlqiOSGmY0lDqrxaemxwHcDfKIfaDZ76ybiKeYSPrs3k4zcn5f4xDXuFb99WV5l8O4T
         KQ3A==
X-Forwarded-Encrypted: i=1; AL+hErFLLhxtaTqmdMdAL9JVmMWWbnUC/mcXtSuTC6N9CX4j5z5ZLDZVZ/ouEDch8V7hjbuMl72c@lists.linux.dev
X-Gm-Message-State: AB4q+uH/fVLSvJf+XwJ+fSo+uOPDKX28V/S9YyCCDnCHOHWPHx2XHJFG
	9bghkBtX5Uu/RnWaK95ZByUjnv5k8Bldu0xEYDcfMw214FCDVnV8K0EB
X-Gm-Gg: AZFdTZfp3s023FYK0/OTOqaXId+AJ4YKq30oa68pTC1+WbcXyVZnGkB1bg4BqnsSzqp
	swJteC5Rrtse2bUk1ZyearSkm8RFRs0vbV70RyHQjpmX7eD1CMp4LxT2DIokT71pQOnFyy+QmBE
	Jdii2e1Zuvdf9VJ3APOokht7mrnoWMX4KLtLcvQfp2Y1xd91zfBkdiKEUwpM1rUeBtCsA3IG+71
	eHXUVGSIVY1IoCAETVLsxKDj2WEukzC9cENGCARF6Sk9nt6/Pj6srHBRnrFpbACq8AMV7e0fzZW
	Ne5s6pcZFXbcylVVMqZEgCO8p4SQXUqYVrKijvdXVIyNznHRxFGbvFc7KG09WXiUYvhZh4yGGKN
	d1l+qYqtP0fosYrP8Q7aj4aEBrVnDdlie+JYC1p7kEGMSW+Z6mmbVJmoLjTqhDZeOqAAWPbrPeF
	S9gFwTBa//jnFZRTbDe7lQHmUS4inc3aWKawQsKg/vSV610yvsnWDLMwA6p04beOWwiTCdsJZwi
	p3FofEbRNZXmHcXxNuLiOLMei/bfJ9i/AFN9ZZnQ5CxPN603/GAWIDEOfJh78Uy/yzalzeAv/mF
	GQXgFwaP6BoHEHuZXnaPkW6h34ABZ9biklpuR3Gy7PgFz/MzR5C5Ps3R9BJ/TwSRwn4lZsgXSyZ
	en2qcRaGMvn49
X-Received: by 2002:a05:6a00:9504:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f274ddb113mr17108148b3a.60.1798526771864;
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 12:16:02 +0530
Message-ID: <20261229064602.2823059-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The instance number of a new attribute comes from the 16-bit
next_attr_instance counter of the mft record, which wraps to zero after
65536 attributes have been added to that record. The new attribute can
then get the number of one that is still there, $STANDARD_INFORMATION for
instance.

ntfs_external_attr_find() matches an attribute list entry to a record by
instance number, then fails with -EIO when the type or name differs:

  ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
  mft 0x1b, type 0x30. Unmount and run chkdsk.

The damage is on disk. After unmount and mount, writing to the file and
linking it still fail.

One unprivileged task hits this by calling link() and unlink() on a file
with a few link names, after 150000 to 200000 calls, which takes seconds.
The counter is stored on disk, so it also adds up over the life of the
file.

Skip the numbers that are in use in the record. With this, millions of
the same calls run without errors, with and without KASAN.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/attrib.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..c746e79b7a9 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,31 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 			val, val_len, ctx);
 }
 
+/*
+ * Instance numbers are 16 bits and wrap, so skip those which another attribute
+ * in this mft record still uses. @new is the attribute being given a number.
+ */
+static __le16 ntfs_attr_new_instance(struct mft_record *m,
+				     const struct attr_record *new)
+{
+	u16 instance = le16_to_cpu(m->next_attr_instance);
+	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
+	struct attr_record *a;
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END && a->length;
+	     a = (void *)a + le32_to_cpu(a->length)) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2653,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2667,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2780,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2802,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3662,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 		goto put_err_out;
 	}
 	memcpy(nctx->attr, a, le32_to_cpu(a->length));
-	nctx->attr->instance = nctx->mrec->next_attr_instance;
-	nctx->mrec->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
+	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
 	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
 	if (err) {
 		err = -EFSCORRUPTED;
-- 
2.53.0

