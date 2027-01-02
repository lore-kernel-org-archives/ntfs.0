Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890636;
	b=d4MxFv8jTCWarqUzAuDvMfyHOh2HbqeCGqxaORnNB9bRJhhvNkVF+kbmtCzJ9s8Cxw4B
	 U0Jkoh+m1wbVUJB3S+iilylk0Cc61l81JQbYg+nZ/ndmFWz7qxIF0Wo+QCvPKz6a2LGPY
	 r0GVBPrLV6f5/st4Y5jnSMJxuk+JVKZ3IR0UIT2oPBVLo4FRb5Xmbj/iV/yFulXgEVfhE
	 LJRkhQ3AxFGPqye/zHKeXrGXog1Ms956NUqRT/CyIxZlQOi14m1JAeDnompg6/t/pBZ5n
	 KgO9DnJPb0qpycjd+V0jOcZQqQHBWIT1nykSSqnViVra/iihtK5rd5RVJ1RKNDBalVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
	b=lDO3xFkR4vfrRMIbdoKlyIUJLhudsiAzsSuqJTQyMBl/HWGLN/n9BhmPIEfFBdrn4X39
	 /P1INI6jvwXEY3W4B8q1/Fh/DPbSz/1yCbRnMtFjm0UQCIo6/VMXdBoi0onuyNNdjGYlP
	 h2bBFTRqbQJcRDcPq50l1DyRQW61hMIHWUezpZQkrAA+TtATmkALZJ5MUrtFcBZhlFBe9
	 jJhDYAFaf/CfO1+x+rhnzjBuTVGygtDbfhsCxL4uZmWfl1ME18EcXVv0SEgnnnVZjAK6H
	 SwPBWSBT/To7Ud2SlKEBPuz9ZDjR6spNqhv3PabY5W1aTq220JDWRddq+4hhgbNUCIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3Q70Ijf;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E249606A683
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E249606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3Q70Ijf
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95460a4e78cso1139897985a.0
        for <ntfs@lists.linux.dev>; Sat, 02 Jan 2027 03:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890634; x=1799495434; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
        b=x3Q70Ijf2SsdupMlcWG0tYQpk/ZEad6xzDamCzPjjeBix2awGhXxAt0ntLg5fIC2nj
         KKMzY7qmSEEy8wpBJbGfc9w7NHQ44ZArfkwoCx1K38MasePjGXJs/iows1AGUDUTUFUr
         Zy2Kx2FZUm1r+b9k8dPTjsmQ7jiV1NileHONuVazXU+SuSDRwoQOUlaQV8K0M5zxEErg
         1lejG/U2v45ENGapw/RwAllX1FTWsuS8BuB395xxQZs/M7lIBzvsJgH7DV+kwEnm8Hnm
         LbhO+VbJ3mWxL8miq5SqyPJ7mQnK8kG8ih7pgJA220mLP6CnmYZOiPL/F7Ez7y/U++zH
         1Zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890634; x=1799495434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNIWbBQIREygjR7pxSdXlQ7lu36QlYpP0YWwd+xBlvE=;
        b=ESc552rVCpdgC9E3spWzELOZKUAsacqrpZDqcCdBMi8x6ckEXLcxschgmW/d3FsvMN
         H+1H91X1DuaX4Bu23zNYZb2rPwmVlzLqJR9JVyw+hle6ft0gFbblLgXWO1+07zbosTO9
         CQ5ZooZab4kwoji07Vp+j34e5gaNiW7U4wAjC8g/MUmlIIlgdQuim32ukXaEzqVHr7da
         TrFh7XuxhZ25y/L2turkhmnI8VCW5m8OMJNQbKJHijksNS4nAuPj6gjE7wHFKZWv9Qrj
         KJELhknAS+RpQRykpRL9YTy2TOXDrrhH2Kp8HzkdgVnhNtAN1FLaLB1d/fQ+lgkeHlbX
         fUOQ==
X-Forwarded-Encrypted: i=1; AL+hErFHcihxIt9Z42JDlc2FQGMblqueTv+mIggY2hnAnJtyqeS8b0mdWX8STr9i/TScPh/4avNs@lists.linux.dev
X-Gm-Message-State: AB4q+uErYXh68pqFa0AaNF/wuCndDQ5GZjWZyiNBCVi+h7hL6d5FdsBI
	6Lt1SQWqiGKecymtfsp6NCXP3HLh+bweJ4xVzrAQDhJFkGm8Jua3h3Wd
X-Gm-Gg: AZFdTZfH5Xnalf8Of6bHmR7ENv0A9NVeQkR6mM2rK++64alJeoudwDwLhKEqFYRgJ45
	6+6e+YejGNDUdPIFZQOEcgQb1pQ0fJwyUuP+XMXSfQ9ys56XvEaWEYAOnTx1rZuvdVN1icjOUvz
	k7C7x1kxXtFn/Pj3AK6CEoyaxf12eT2LvdH448kRn6t5KP8EPzmcFQZM15XPxHGXjZb1+R4GIzy
	Srl554zAoxD+ceslO5ganRh9NBGon6/ugnfjjCX6hUSo9+AM/2beKk7bteycYGJd6aEa2BHZ2im
	vaAyBJHuIp/kdodbJH2RwIGtQFPbjsU/mZ914nhyoQ5JFrfNWg14TCnzrUgRUCG92z0RHoJ8FKx
	lH350TIvnfQQnSAGV76bnXTfobU+fX4kubJSslKB/5z/Grbxo5VOlNTtFMNpxSvIbx9/bydOtRG
	Tjm/evab7scxiJjPI5+d0wC83WHS13+UM3tmi5p6zb009ljsqM+glD8BsGGUOdCliNRk/rfVSFo
	hiL4+YOhoiEZqm7NwlEtW3Dofw7DKofNBarDvBAMNQseEHPlNxkkoe8tL1jWRBZLxt25wKP9tMZ
	VmGhJfn8SkKr4H2nqzSC+87m2ZTvzsW6JIsTKhR2fFN6D0VHYArIa4y6aJ2I7Tfzx0ows6AYDqn
	D4TLq0AagaPUH4KsNLBnaLxoQ/hkHKgwe5Did/7xLq+DgluVbAY7H7S8ER511Pa+qjI/PwmQvQZ
	xdQnSV28E78AqyNv0wR6AewU8t5vU=
X-Received: by 2002:a05:620a:3908:b0:94c:b886:776c with SMTP id af79cd13be357-956248ca047mr6392659585a.0.1798890634145;
        Sat, 02 Jan 2027 03:50:34 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm3200810885a.14.2027.01.02.03.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:33 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: do not lose the error of the base mft record
Date: Sat,  2 Jan 2027 06:50:31 -0500
Message-ID: <20270102115031.3683119-1-rich.varone271@gmail.com>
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

fsync() of a file that has extent mft records can return success although
the disk refused the base mft record of the file.

__ntfs_write_inode() writes the base record and keeps the error in err.
The loop that then looks up where the extent records are on disk assigns
to the same variable, and a lookup that succeeds sets it to 0. The caller
takes the record as written.

Use a separate variable in the loop.

In a test the disk refused the base record of a file with 18 extent
records. fsync() returned success and the old date was still on the disk.
With this patch fsync() returns the error, as it already did for a file
without extent records.

An AI assistant (Claude) found this by reading the code, and wrote the
patch, the test and this text.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Released kernels have this bug, too, and the patch can be taken alone. So
it is not in my series "ntfs: lose fewer old files if the power fails
while a folder grows". I can send the test script if you want it.

 fs/ntfs/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 86c0dc22b70e..3a682be7b5d3 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3099,9 +3099,11 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 		int i;
 
 		for (i = 0; i < ni->nr_extents; i++) {
-			err = ntfs_get_block_mft_record(mft_ni,
-						   ni->ext.extent_ntfs_inos[i]);
-			if (err) {
+			struct ntfs_inode *tni = ni->ext.extent_ntfs_inos[i];
+			int ret = ntfs_get_block_mft_record(mft_ni, tni);
+
+			if (ret) {
+				err = ret;
 				mutex_unlock(&ni->extent_lock);
 				up_read(&mft_ni->runlist.lock);
 				mutex_unlock(&ni->mrec_lock);

base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.56.1

