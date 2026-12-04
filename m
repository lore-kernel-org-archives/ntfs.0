Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363730;
	b=q183qTFU2qEr7AX2dRck9/KdzsZawzfVK1F9iEVM4pyFBajXNuqJEkaJ0nJuHfuZfdZM
	 1qoSwc9u/BXPx6Ce3M5ya7O5ZDShvZSjZ0i3GSGr3bGEH4NDVmiw03K+MXSERPqoe+Fh/
	 52hWT1HUpPcMAdzxeKZHkan+VACNRDytqM3AVB14IceCoDweyLE4+lqln4yhHrevftlAc
	 a2LgsQoM1NKkZHUbORGvYn+a6HCPKCqpJW/qn8Nhyc3pGlXqjBh4nV/ml3VhfP7BJurU7
	 8DP0JFKCzh23hTgPMFuanF3N+CtypJ9Dv1r96QzjAUhHzgVgljq3e8MWErkW1mW4CRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
	b=Uwc36eCT8G1r/OnMihedyf1wr+bw/TmcI7La/r5QiEcmv8elvM8/GiH7KCEyhJkV1YnD
	 oNwsm2PB7DiYru0C+YPX/Q+76C+21zmCIZGeBJUPVpEbgaQUKIr9UWBavi+DDLCT7TLYe
	 KkYFJu7O+6krmiNOV0EVte5EllalpJSZoPv9H4nYI1gyf2UdECK4TOiKOdCAg+bMNBTcT
	 MlwuG7Rosg5NlJMFlmHpchbP053Xm32qrboa5w8+JlS4nriyERDjRAr3+aT4m+6pS1QgC
	 SWlsmocYRRiPKn+VjNm030XLFacCVFx1iHdWoXAsJYS6FILOd3XPHlNFYicrNFmNbYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="REHQ/xsM";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BAA606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 05:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BAA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REHQ/xsM
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so373513a91.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 21:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363729; x=1796968529; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
        b=REHQ/xsMSQ+2VzZvN1kyB3dll+Rv6WPM3NVY9gLZhU2UkU2qpZJ9Djj2UQEvYDR8dh
         4u9S8xDaiwWi6oolJ5+ve0QorvoqHmKjb4Gv9I89xyCxA1MZpf6ehJr0LuzTltZFc/kV
         9efcDBSuJ9q3uo9r1KZHoHOiThLW7CsW1zd6yBz5686g8R3RtwOJSnbQaCXU5Jon41TF
         xAus6a5SqT2Zm4SfzUt22mU36kmmPiXfUWGtHR7vlGjFsi/MOdIaucBK7SGtbK/L+ZHp
         7Kgl46bSwZlHAplw7gm9UkGPX289lKnQ6CJCEumjE3CSw6o9IkNWjSbttv2uM6ryd6Sq
         c3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363729; x=1796968529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
        b=nxUfTVYRhIdK6ZJ1UeUVykZ49jcJss3hS8P+LGk3j5s8co8TUctCliKJIILiTQAgoJ
         cBL+nvvdAyfYXbYLYJmAyidgbN7wctB6GYn3fSmU5jBewBQG4tkycOzUeYy1tZc9V3zt
         rDR2ZswZrvkl8QoLJ7KlD3XS3BiV/8Z8tm06MLcRhYtBhNQuP/sW4+lkicRwLNoU3J3q
         /tXjPi+5cICpYQtwWtEjjE+QQmTym4ohlXE+boAAB/mMn5VW+bolxFkrE0m3z1mjIRS+
         KpCRFLv9j+5VLtpZTDBiTCOntHPhNFR6ac30J49rdWpQjLdNw6q8S7j6yTHEjLzoodrk
         lW9w==
X-Forwarded-Encrypted: i=1; AL+hErFVD/oR5nlVLhzVlzthSQVcMvRa9nK7uYIBfYTGgKOmJUY+HTy6Tbr4cIH66dtyoddKFsJr@lists.linux.dev
X-Gm-Message-State: APuU4Z9FNbC35sYZ/nkVAm/VC1ye/25tO6TAIKq/i5dJTyGNYBNoh4D6
	lNpPUeMROY//rqJjUQeqxIyIBDnpvqJg8yVVdf79nTCo3jB8VET2Tnl9
X-Gm-Gg: AZFdTZeRrgOyUqtIjdaZOYrWyneHmG/E5L48TExMTM/bP2gW9gutBLstbGm8j34QixE
	NEcHTR9kUlDjDhzqEY4sN0eEcW8ZPPEgOOVNv8IA/qhKQOalMOGvCr4sUm6Z1gspu7h2vvSjJHa
	PtJcbifGkSdgu6mGGHn8cNunG726YPBuiK1Mp++zoU+obkA8QNrZ6M06WW8GzeyF/Dq/ClPuRZl
	55WkrNwPAAUqQfJYJ+A+y9uhUt7T8EQryx1FSsQlSpC3d6LOIDGErvdWsJJ0GyASJqokgzlQxtL
	z6Hj099ac0tKFjXcSA94+ICzIwBDLfj4g999wFQ5jx+qsrL9UCGCZsm9ah1fWCYzrX98gzK+gc7
	O+VjrdWwrRbYBaaQQBnSiQ0PqgkQIyPCXgfF5OR7ho6np6zFdMZk8vEK4lI0GRHiIXCLcxEfW2v
	AkU5f86nTNiXfGuuNyoY3enDJnhBE/kP+81wEj/YSGRnmMr/0KAAmAd9CpPX5FDEdL0nvrdPnxs
	mgfLdSFAU417pxrgUFm6OQtKBhZTPwOruHCy5UmqVZ4MgCn5ZnH/lguAOewvCD046oPaLB8GoSP
	UsrhgtJZcT1rvF+/vWtqLzZ+6rQUZP1qiNcD3LzQ/WxlGZKVR5e/dx8AOaesZ/xKdaggMwA=
X-Received: by 2002:a17:90b:55c8:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b5e064fd47mr656671a91.57.1796363729275;
        Thu, 03 Dec 2026 21:55:29 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:27 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ntfs: treat compression blocks beyond EOF as sparse
Date: Fri,  4 Dec 2026 14:54:42 +0900
Message-ID: <20261204055442.3619912-4-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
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

nr_cbs is derived from the page range and ignores i_size, while a
compressed file is only allocated up to round_up(i_size, cb_size).

The runlist walk for such a block reaches the LCN_ENOENT terminator
and the read fails with -EIO. Every compressed file whose
round_up(i_size, cb_size) is not a multiple of PAGE_SIZE fails to read
its last page whenever PAGE_SIZE > cb_size.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index b3fb72761c6b..375c49949ce1 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -609,8 +609,15 @@ int ntfs_read_compressed_block(struct folio *folio)
 	cb_end = cb + cb_size;
 
 	rl = NULL;
-	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;
-			vcn++) {
+	vcn = start_vcn;
+	start_vcn += cb_clusters;
+	/*
+	 * A cb starting at or after EOF may be unallocated, so treat it
+	 * as sparse rather than failing the runlist lookup below.
+	 */
+	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
+		goto sparse_cb;
+	for (; vcn < start_vcn; vcn++) {
 		bool is_retry = false;
 
 		if (!rl) {
@@ -669,6 +676,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		cb_pos += vol->cluster_size;
 	}
 
+sparse_cb:
 	/* Release the lock if we took it. */
 	if (rl)
 		up_read(&ni->runlist.lock);
-- 
2.43.0

