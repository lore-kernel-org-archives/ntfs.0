Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437235;
	b=PZpW5Wnb1HrBwKP/NQqgTzj3Jiu2DDTLK3e/FSvaT83rPQoP1XLZqyJC4caTEV7zenvW
	 ppTnckzW+ykX73bqoVpUJC//HWtQFv6GYFgio97sZRYf82sB0KZFTa1zlLbQv4NYcjH5E
	 JlRpDFvSo3aFqnkm8jvakqz5vP97/9G+F3ukIRa210yUE26KM4UlhNvfc00dOyseSZNst
	 ruFDKmxXbolsZrdW5X37IhkGAsGko7NRVOt91E2WrWgKNnC9WzV/O0Cp3C8vOS3B5ZyOS
	 0rgig5DmqFRWsfqepCkgzgCaHqPa5Mr1B/w/FsFwEhaQXNoh+/Qu/jrsXRvoINT+MUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
	b=uSrZ6dVkNwkEoduB9xHvKZHVWL0rbVKUTzkA8a1qzym7YfobXLLV1TVpMIKSqc/a/tMQ
	 jeYwzgarpw2wJZw2o+gruyaCrKIWlndfxEkvOn8tAWea2SMlOP61ca7UuSNEXXuV0bt1n
	 E9xIglxkknPjfaklqMDmy5K2KW8EHPbanZTt0HoVURlXfdXKpzEIbwQDIHdBmWYlGCLwG
	 a6kbrqPyM4mOWy9uHYVLHwBbr07S4VRCGI5nygIM9zYdlTqGiwOtNuZGPguHSfgtv6z0T
	 igKb5UwWhzMtIb6O9/emuVJhpqcZbfTLtykie5XEXc/RFW75M/Dr01JFnRnHB90ttqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCUTifI+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4115606A68B
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 05:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4115606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCUTifI+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso1630985eec.0
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437234; x=1799042034; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=mCUTifI+hr7OudP5ztnAYlC6PusURTLuIMkfNL6Ejvw7uPgAfMc4clnZnKIlUYFDz2
         sJs/C5hoBltUebutk6zjH7eSdJ7u761i6MpjJH9NpU9KWBui+FN+RT5BEBKKXd+cgTDF
         WEL+ru+f1dY5HpJICPOKRWfPr4AP6gaxkxmimvIfnXJlI8/lFCak1G488n81lbIaBvRy
         8shdzW39v3+l9DqQAVBAeqB2Vv8nSusNj/0Gbq7EdJA5lYKLTfNfFltFzogC5svduHwC
         boWl5ZoWYdFkM4TCqoSpDSrgxoqOLEYQ5GyHvMOKC9Lk9O3qZnVtvNj3Vzg+T3GNtlYB
         2UTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437234; x=1799042034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=SbJ4vuohhmZMXnBeLtGkmXYR609dCPiIqKxAtWih79YkNI14Po001Ie6Aw9NcGKidv
         3rmpX+H0xvvB6GKl3WOnDMD+Ccfva0hFcCfYj0s2jz6+9zkn2RtSGPTHz1+san5zpvX3
         P97cpYg77c+hWz3BY0uqLK4UOW9XSGVats3kU25R+uOIl44MJV5A1rGhYR7LsnDRmn2M
         bComwLB8YxZMDJSZQQrrRtL9rUUhAZVooRnEQDBlM44PSaXs6kP1VuBs9+E+va1YBnUP
         caODaYiyt4bHNUYo2Y2R0w+7onVFSX59xkKkcr+I/INVcHRPl458KdrhMg6zMfsBGM3S
         tSQw==
X-Forwarded-Encrypted: i=1; AL+hErFryi+I6Q7cWC7wWIt1/JfvEUwMvs5TriBVtnHI0UnZImg75gzPc1ey8fKufjVCIEGYsa2a@lists.linux.dev
X-Gm-Message-State: AB4q+uGHrgDcLQ2bLG3ZMNyW6Z9QkezGw51p5rvs/SAALHdZkZX1N54p
	pz9urmkbrbo/IPk0t565RXHep+7qO+A+mjY4fZpaUVd9EyZl8Xz8J/eW
X-Gm-Gg: AZFdTZdAJZZC8FOkf9LcBTSqpiMLBR9/9C+/Yb1lswUH6Esg0KYjAeaTN64LBE+0y0Q
	3EDfD7nZL5KlqZZQd8WxuLwQegvK+iCzAT3MsxS9BZ/X1TXSvBaUyMW8qkVlZKyHIlecsiIZo0m
	rJ4dSzdFMdJoAAU5edYENvVcOLpipIWVGg1UCnanN95ZOErmwXZ1oWDJ04mKGronBIFIT7Fik65
	yfBnZ4JoLhW4q8DOIoxKXDtsMkPiwn/xv1O/dvYlsHkFz/KhfG/gZ2gOBvscQb1bqiQRAZfthkL
	GSDMYwF199eAbaKeaU8nLpUXepTol9UE4/T+1QYiTjQMgLZYmZT7pgFLUKk5SDHukcag+GzpN3S
	35o8ODigHCU3NWSuwqunEU+AE80AXWoD62tcVcaUR+tJbv73F0HxGWGPqDmjG1xxzC/6IdXYjxD
	cahlIBJw4cZreEC9cQvWFhlVA4JUWKfQnGmtrY1Jvo5JsReUVGyFNoznYXev06568dQUhy8h9vD
	nBHvSACzZ5MeARdwRbYKiQD0l1b5y9NIhP7aTqFwOmRgqEmX5z9IJYlX6I0yyyErnbxBq30pv82
	KQft9WL1oC5Ohv/UdJX7GwHUHM5Dvm+eD3x3qCw95M59DTbYZP1yBupSqkqOevxMC6ffE0xyBAZ
	bIcVB3kygc/2H
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id 5a478bee46e88-38d3b1c36b9mr7887749eec.32.1798437233791;
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 11:23:44 +0530
Message-ID: <20261228055344.2084116-2-wahidzk0091@gmail.com>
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Sashiko, Hyunchul Lee).

 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348b..ab3cf142a00 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0

