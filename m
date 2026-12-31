Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709661;
	b=A7unZ3KZ/WhVwTHZxIU+zGbXocYU2ud5y/rgX/WNXiqO6cpEK9C9DfkpvDSTG758In6v
	 vtvUQPwe9a2ky94VB76jWz8y+tC7bPUE750pL3TRs5af9EbTpCmFwLKi5kF7ai4kyGboI
	 oelzGYVz0dT8WgbMrlEWjNL2yUUmNb400d4nfKNQNEiHY3LHQgPD+cyTxr/k/fQYte5Vx
	 2NyAU1YItW2XC2jR6RoIDgcOyAptqQDsp+ynp62OD1xHfW6TP+u6ZSuUcrol8LDum4lt9
	 PGTU1IJtOSFfsdHZfvaY1KG94q1x+nHqyqV992OVElTOhf2hd9SMqiSCRNfrFAWM48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=OjQH8v4qmSzqbPY7NKKXVPdoiNPRP/Qc9LEI6IvRBas=;
	b=5TRiAdwkgkfCmzNYOPemOx5Vnb/kminZ5dz9HnuKoTC4lxHWqikPR4wZLJQ6Dvj1PsW/
	 PbJoJqp2uz6P86O2iFwRE/Gpu6ZRxLfzteJ4KwGgApM34exbH4eCz2Hs/gJ8EzP9DWk/P
	 2JVNVU+nM/m9p3PjfJs3It707aDkKMrMShRKRj/iT/Y3tw7CrUe9VpRebdhay53n1m8y6
	 SNALQxeDGGc3DwywBROfX0kGXPBqwipSUEnVpO0XYowOtREF+gvx2OCtKy3NbshLlAEhq
	 jl4zOdrCwk7zKJksks6+R7X5K6oC4jabZKRxVnDyLoam6p0NUoSsDbmKO4fRxunspdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SPgpnOnI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CF4606A683
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 09:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CF4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SPgpnOnI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so71696815e9.2
        for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 01:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709659; x=1799314459; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OjQH8v4qmSzqbPY7NKKXVPdoiNPRP/Qc9LEI6IvRBas=;
        b=SPgpnOnIe5efkHHoJU337SQhpWoVbbaxJGe2vtriuqrDtWAdMj4nc6nAa/AWFEGMO3
         y1GxvA3DvbHX8tAvI1cWOd4rN9ZMlsNMP2wZ3N5a89AlJL3OkztNnQspni3rI9wBhPXX
         AsKz0H1MFPMVJ9vviG/XdUV7q10BUPjOMRrb/cmV53v0cG1uG2Do3s7fXd+74aANXmPz
         /efNp802HJyQNucLjoYX3K9Xfeg6L7peNz5CESDTNGyaXn/HyZHcLmkCAXNKuF/ZtyiV
         Y6MhMnIgktqBeqy23mugWXFE3Aes8waY3LOvxKetLvQNPPR4ABFZ5u6AA69GAL6ZYf6s
         EyTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709659; x=1799314459;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjQH8v4qmSzqbPY7NKKXVPdoiNPRP/Qc9LEI6IvRBas=;
        b=ObnKCiNMsmK1dBX5o3wG+hAeHknVUrm6KoyXWreHKuEoWh/HJ2Z6g8G52DSnc97jgj
         7QK557OSSAczP4EmS2wC0Xj0zh29ejK2CtVUA7IL9w8fTYlIt3yKYEkkzCR3BcrE9cBK
         2QF45dBpeHkD8ucSkfDVhYqPPNZ6YfkvGSxF4lqlHJCMxT3n6Qq7uQ+lOvAOu9HFtEyt
         /ax8NFi5CrQ6dwlev4dj4R85FtraY2ogiPjwSTiEPKVrNdmM2yY6FpuZZ1g1qBUV5ans
         d/jl2AoY3FwWUtkdFsJslFgFxl8RMJ2M6z7s4/bTr9o4qRUPXg1YiX2E1qVWKSK+WpLK
         yKRw==
X-Forwarded-Encrypted: i=1; AL+hErEuxQVjoSpRMUwhDdnIEB979Jr7Kd+vRWMuCxXc7C2Hmbv1yqillGyK/y/RZxHeW1qUavlh@lists.linux.dev
X-Gm-Message-State: AB4q+uG6Dtbsa+TIoMpOOknA9ALN57HZFbQVBErKpUEYRK0iVJZmUwL1
	84LpkkWdyRCmrkEDfTqu/0bLKRbQw06VQhpFppzfx4z+Jr39mPLQJWedw23zU9+4JIM=
X-Gm-Gg: AZFdTZel9G+Qnmc6bYvTxBq24rFQxyGKMHcfQpouug5vFtycpIP0RMQae9E+2efsKtf
	V1tJ2gFuBZqIeXUGWlnFI9sFZggSfsObdBjxDJ2+teIpzxS3PHeuMud8+Wi8eeSv6Cl93fe80EV
	S1hxesDvKazTEuBqpSuMRfjUWFyPvBmBhsy6BdjHKh0SDHP/wdvOqvJ1A8uj09jnHHuDqIKgJJ4
	FbPMyD1t8rRGS1FP78k9N/3JlcPCS6uaY4831mxAbECl2cOVzjo0otju63vlxhHk1dg99pEC8mu
	cSbBXmO49m7UzAyIRGP3ZcbrV3qH5Dq9CWOUcULb8NI5v/AvRp5CMru4KNaeeoLqe8uEUkZ3H9u
	VMNfXAfjEA+Fnf5p25KA/Yu2uDSoqFkx67nkmMusnk35IVK8VrGtj02jy00ex2fd8hngJMIiTbe
	1aM5catM1begulLR4neQMZLzKP1lKNsRy17QMjEiJGLLl8QWJyLpQ9uYXKW61Z6RKod8epn5SWl
	gsB0CcTVr9RYmgBfWI0U1ZdCXr7s7Uh7Cmt5ZC/3BwX/F7sf878qxdr6No+8ixfiRCfsmppRQx5
	K6P+g8icFEuRG3lPYPTQkeYdThioz33vYlYRTXST
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id 5b1f17b1804b1-4bdcf85eba8mr397825785e9.3.1798709658975;
        Thu, 31 Dec 2026 01:34:18 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm796270675e9.11.2026.12.31.01.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:18 -0800 (PST)
Date: Thu, 31 Dec 2026 12:34:15 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: fix error code in ntfs_attr_open()
Message-ID: <azYhl65elnmzDliS@stanley.mountain>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The "err" variable is zero here because the ntfs_attr_lookup()
succeeded.  Set it to -ENOMEM when ntfs_ucsndup() fails.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 fs/ntfs/attrib.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..3207816bafd 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3313,8 +3313,10 @@ int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
 		if (a->name_length) {
 			name = ntfs_ucsndup((__le16 *)((u8 *)a + le16_to_cpu(a->name_offset)),
 					    a->name_length);
-			if (!name)
+			if (!name) {
+				err = -ENOMEM;
 				goto put_err_out;
+			}
 			newname = name;
 			name_len = a->name_length;
 		} else {
-- 
2.55.0

