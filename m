Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275851;
	b=OOQzth3woqciDF+ZlpPXQbyVGpb2eeLbgRAR5axOTYz95B6GtjYRG7X+EQm+FCMgDxhJ
	 be125qj/eOxLKtrw6u16ZjPtitCzXZui/82pSk+81I/OvNblhsFSxkZtFsN8crbjnkFGm
	 1pfH9D7FAeGYR25id6uEpN1KzxfCn1iqEe2WmGwGwFCz3XFoTEj+/UE/HWu3h6NrS1acR
	 fZzyKJMiMBp88PYMfY/PkD6TmZLo++Ns5brIezI4/oMePbMckAjDV0/3ll+8HV+rdK16T
	 wlriW43OhBgzrudxO2VUB6CqQMFRe634yGNJ2wAyTFjh7//9Xhl2V9g2vys1krEKp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R2cJKM2tNB9vInRO7cGHnc6xGBHADRipdNvn9K7VfO8=;
	b=kTgl6n5HKJ3opzCfUGvB6j+xTKEX2WTck6X3K+yk/+3MUWhWxVJgYsOT9GIRW6+buIk/
	 OLcwCb4xY/AuXMurdVHqdgU0I2HfXwiDA1fQvernLs7j35b3bVtkks2lFkfYsNQ0EI6c9
	 Cqo+cNg63SbaZiWByVKBgV35Hb8+wKvgo2nvoCOu5egffhswsGARO4TxSXbj6L/WLolTV
	 eEYUMbDjqX/csYIBbTW3HfmKL/grGC/hC7tDBolxGZrIwwjoIMIREXnWNsDAFI+uLQwCq
	 NVTuK6EfW1a8VGIHGvsb2sXpS48znPUX7Tk7GjcTTKBN6AbeMHajlrxnOsQYlH8uwGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYsOm9Lv;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A841606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 05:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A841606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYsOm9Lv
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso71334235ad.2
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 21:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275851; x=1796880651; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2cJKM2tNB9vInRO7cGHnc6xGBHADRipdNvn9K7VfO8=;
        b=rYsOm9LvgUTStcyPTSVCgvGJbdevASHX3See7Be8nVitDeSiMmndFM6Hf1FmbLzvB8
         sY3Uswg6UOzbywn6Pn+ukE9jf5k90GVZJioNIhkjVQEOK18PFPhfUYh/z1XiHhLmyLmc
         aY38nj5ytRAcchshkxFFOYlA2Z91nk24pD/wWZgdOSSlWdSl91kgH5z4aziqaxrZmlFi
         fH1fE/Dir22oE3JFLzo2lAleYoCxtRb9HZ/eqBw998ciLtR6fZc49pDDTF7cI4wajbJB
         0Y1Ztyjn7smjmm5KW9cMrz6mt0scZv8UmwAk7TwW4NV10yDIQS0FiOrSnB9gxEhGc8Cc
         In9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275851; x=1796880651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2cJKM2tNB9vInRO7cGHnc6xGBHADRipdNvn9K7VfO8=;
        b=d+L2xlmxo6hgP9g1dLUc2Y+J64OG6tSlpX863znZfgVyYrg255YDlf4lYN5d/RmU9b
         Px7yr15/cLIFeZ6vt5SxRqPnRgIf2Irv3xVUKJDjqVYwEiW8OjK5x2+rSEDd+JO5NYvc
         npf95UdR8Q7+iefaKUOTRkIfi4pQuzBubAXZiuT/Zbnc+l+2guW6IuV4YlDdS3iJUoXr
         zyKi49YDXTLGPKkBIxFlflHZwswJ3gAYWT6iPwxVAAymzHAo7sW1/kWLy81EtHcjY+Az
         QUY6YsKhqe+2qA392TBOcypNf1o+lMjQ862c1RbV7mkOoXNJyiWgpCjmjRUGxd4r/JS3
         QGNQ==
X-Forwarded-Encrypted: i=1; AL+hErFHagYtBMqVHbdHgqzSq1JagioVXMyLy1V6QPGkggTsqO1tec1Beo+Zza5Vso7QPStnXJmK@lists.linux.dev
X-Gm-Message-State: APuU4Z+soyPXgy+sBd69/wW/wGJbvK6fCZlFVMCq4nCBYjbLjjgNOgl+
	UnMeNYt3Wf1yit9FR5KIZ1EC9NaULS6q3BUy48tD6PlaTaBCswdWP7lQfaGBbKAc
X-Gm-Gg: AZFdTZfyo3hP8hVpxMuJ9EBl/NEvYY5gRd0rz3wqJfhByQciLD9Zvw6HVLVeZ3CPFps
	ydaN4MB5QBIrlC+f+EjOn/Eu5T6krWDdQt5uuvusI0IkbBP4puPa228xgv/pkTaJ7dngrk1fxBo
	zeHhjJnHamEJ4kj7W5gyBh0+4lkKo1gobKFfx6lamobuvzf9oS5kYGM9Vk9LVLiDgLV688e4aD/
	Na+SipOYaZSwyqWYUCi3PQkT8uaP080e3UoY2peBJMf51d45iQJED9R4YOp++XidQ6/QsDvgByJ
	qLk+gC/cIpsP8sug6IjJrjHTBsCuujMl/LR+jPU4WQd9x6FTe27Q1nrA2n2UuUArzDR9tZXkXf2
	A8l0lgOLX6GBUaD+diJSghuvBHozGtuFYRhHFdXR1D9TikhUkq8Cx9TbmCXMpQun+dcxsyG6PZ+
	BeEOpuoHXG7GfcYnTlQxn8uSENWmx0Oh5hT0hRcXxqX92px/3gxXTvAMKsaLDBfkDO/5K06j+ew
	RB4HGL53b+j5aOAeCg3k0vFIrKiWUnaY3r02Y8W2JQPCEL/iqflEk91zjoPkpHd8za47e0Xe70I
	dkaCi/pN1YNmtj55imNtGY94aDEyllnm6xffAYDeRprPcjEZASt8LkDf
X-Received: by 2002:a17:903:2b0f:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f03f20f8c5mr452950785ad.62.1796275850701;
        Wed, 02 Dec 2026 21:30:50 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm205731015ad.34.2026.12.02.21.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:30:50 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev
Subject: [PATCH 3/3] ntfs: skip remaining input when a compressed sub-block's output is full
Date: Thu,  3 Dec 2026 14:30:09 +0900
Message-ID: <20261203053010.1836576-3-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053010.1836576-1-hyc.lee@gmail.com>
References: <20261203053010.1836576-1-hyc.lee@gmail.com>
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

When a sub-block's 4 KiB output slot fills up before its compressed
input is exhausted, the leftover input is consumed one byte at a time
as tag bytes without decoding anything. Finish the sub-block as soon
as its output is full and skip straight to its end.

Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 1ebe1fe478f2..2f11206b7428 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -318,7 +318,9 @@ static int ntfs_decompress(struct page *dest_pages[], int completed_pages[],
 	/* Forward to the first tag in the sub-block. */
 	cb += 2;
 do_next_tag:
-	if (cb == cb_sb_end) {
+	if (cb == cb_sb_end || dp_addr == dp_sb_end) {
+		/* Output full: skip the sub-block's remaining input. */
+		cb = cb_sb_end;
 		/* Check if the decompressed sub-block was not full-length. */
 		if (dp_addr < dp_sb_end) {
 			int nr_bytes = do_sb_end - *dest_ofs;
@@ -351,7 +353,9 @@ static int ntfs_decompress(struct page *dest_pages[], int completed_pages[],
 		u8 *dp_back_addr;
 
 		/* Check if we are done / still in range. */
-		if (cb >= cb_sb_end || dp_addr >= dp_sb_end)
+		if (cb > cb_sb_end || dp_addr > dp_sb_end)
+			goto return_overflow;
+		if (cb == cb_sb_end || dp_addr == dp_sb_end)
 			break;
 
 		/* Determine token type and parse appropriately.*/
-- 
2.43.0

