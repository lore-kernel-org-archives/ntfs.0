Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870020;
	b=mDyzpx8WHvc2ml1jZXm2icXPmybjklVHi7EOtJDKq9tAoGNo//e2PNk014eg1iHXl+C/
	 XIKI9yjc9z+7OJHG22UOmgGRNh0zuB+4a6UYpWboUGIcVFPm1MbVkT4Nzr2aeznu6p4JU
	 UzaKU5ZQu2uI3IM42ghjZwz1xpVEnOuSnPXL2iXuncbGC+J7rgzSlaaOMinvu19wlSSMZ
	 sAUdV7u5sA+1WYnO4apcivYp0z/D73dbw0w13+SNdauh1uQtJ5XPvS9LcwLo/7cW2liI+
	 nB/YNaZU3W4DjWpKdVASMbmHZcjvi+Z4ugJAP/lh25nUdoJdrz2XE84AIue7dA05fCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hnG4lvNm0Ns+gtbIxw3StzWT8TsVnfetBECU2sMixm8=;
	b=pK40a2uSQWx6v8tKNBensMQUHsWG9KrZ4A35/JEy8ZlOrrCwc/36eWrw8YLD+tTKgNzf
	 40s5f8Fb6Cutg+WotwzYtSOFzSXaRFIA0dBUCzZ8bX/JP0vzsGL1bxOcvNjK+OVuCNPDw
	 UKfKZIWz06xR3o70w4PcrYUBfwVWvPjwdvPeFFLE5lT5LVvJa4gRiJusn3Iz92ZNnhCJJ
	 ox9T/nOa1LxpcfEWZADeOwyL9NxbLZoo+OCfUw6jdhYc4YblWNjMNGIR69tmgHNmU615D
	 gVle6lzo+QRzncsCP28VrFMMSuX33EY96k4wNpkHzwz7JycrM9gER00p1LyNEvX/wfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilO0aSTa;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA654606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 06:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilO0aSTa
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so6446882f8f.2
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 22:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870018; x=1799474818; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnG4lvNm0Ns+gtbIxw3StzWT8TsVnfetBECU2sMixm8=;
        b=ilO0aSTazqrByGcJTBXtAgp0JApPSJi8XO4jjQUJIeU8FsskryYRLsuaRn+ZJRvJVT
         ggylmy6NK664OzMk90l1XeAMYuY+aPTXYrI7aAdqGlFC1TI9WQGLHITUBq2Ce3HPNQBq
         YLPJhujrYvixISjvSFlZp7aRsRWRnyFf9wAj3KZ/XI2qClfG1YqlbYzHE15YRDm72VcB
         lOhRNqUNPTNUL8eGOfycixRyoXtev0ZIa24IuwzpMpWUINW/vTOmXm8vgZe74Qyury+p
         1guJFyr/QHhCdKoVpzd7ggs2TNFWM7ke5TcIyrucFHaVwQztXU6+G8V2jViYrWQQn0va
         NG/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870018; x=1799474818;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hnG4lvNm0Ns+gtbIxw3StzWT8TsVnfetBECU2sMixm8=;
        b=AVQjV5LFiWhk1EfvV6SIJAJbdU197TJX3752C4NveOhgp4X1nWOID03lQ8u9RjLxUu
         yS6Ri9l7/2zLzaZkLiz5d1gKiUL6wh1bNb+Ke75Rr48nQIUufTibaw8HrgTH2CndC+E1
         k0vmBl8la4n/H3yp1i8p5ilPKrlLp/t0EaDZDH2Oc8ZhXHB4T0WoP9vYRPR5/vdp3wd2
         im8vYlKzXoJVYM7XhKQpki/7NLPhsOyweAbuzPs5nzgDCTPW3HLrqYe5bxLzGQJ2/0mO
         dlhuO0NJRiwvPSI+AuMhRZJEZBR46pUMh4Zw/cZ4Daf2LvApHEi9zaoW0uuyiP/3DgMR
         l20g==
X-Forwarded-Encrypted: i=1; AL+hErHdsntyv+FIlA30ErKkbtKpibdB6CaSUppWLZFUCYdI1ths4HmyxBFinwbC7fY3NtlxzI6/@lists.linux.dev
X-Gm-Message-State: AB4q+uGO01zo6Jj/rirCeLXohtBZVniz6t1Xdi4VKt0kds6GrWbyjACy
	Rxz3/1NyITjZ6AKwMEkYd39tK8lQwznACACYVlrCSZDb3Qzh+pQe7viA
X-Gm-Gg: AZFdTZfrhTXcVUd0cTZZPSm0YS1CdEecuB5zs5kDjKE/a0dtpFZehnTL4IXsgHto1Kn
	pRS0jbsDnzhZ8Fkdko6G3KPSsFzkQrinHcnt+7SWYAornVMFL77ey+UIt76pcADVc/m+m6t4sxo
	6ra+drtymg0ZqwJWfJWSAVYdH3t2Pw8pIxruWZbjC0k2YrZ0XAbx+AiF2ygCnWlZzznI7pMkSOP
	ij0fBjPnJL/TmpbuhkWtIOX1xurYwe8Gr3ftpE1GGnw6/ls9x17fRBdz6xI/N5nWKP0kExceaoO
	C85gFDsJB8dv3tnsVksUIuGZWwINLCVq9bR0cnj2p6lA2HgVXVEWCmrxw+D8C8Yc8ye9EbYcgNr
	WqpzlCWo4xy3iX3gjv/8F3Dz6ZSKLtDhnmaK6IRvVkp8Nb3Pbang15pzNcvb60WwYVcV2QBmHaL
	UC72OUJ5GKZGWo67TsmQjD3iSLmBNZPrJHIUV76WRqPVsgQt7gxUjb6xN662RPDrhSj04jOc0dV
	5eB3mLJ7Udq/rEQbe/qaW6F/81xaOz5UUIePN+0u1nxxj+ZZmDtZGI5+NS1Q5inroKmpskrVUnf
	9Jst0/lcyJwMZiARVAPWe7DadAzbYeSi7r1B75V9FD+OwQ12kMDPmGNcxrFcU4/D7roOqmEX/gc
	IUQPJdpuR
X-Received: by 2002:a05:6000:2886:b0:4f1:68df:c7f6 with SMTP id ffacd0b85a97d-4f168dfc962mr26785133f8f.57.1798870017964;
        Fri, 01 Jan 2027 22:06:57 -0800 (PST)
Received: from cachyos-x8664 ([2a00:1d34:2e61:2201:2d11:237b:1eae:c38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm59931572f8f.29.2027.01.01.22.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:06:57 -0800 (PST)
From: ogunm61@gmail.com
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: mark MFT record dirty after root index truncation
Date: Sat,  2 Jan 2027 09:06:46 +0300
Message-ID: <20270102060646.8626-1-ogunm61@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ogün Mert <ogunm61@gmail.com>

When ntfs_index_rm_node() replaces an entry in the resident
$INDEX_ROOT and the size does not change, the truncate path can
return without marking the MFT record dirty, so the replacement
may never reach disk. This leaves a stale entry in the root.

Mark the record dirty after a successful truncation.

Signed-off-by: Ogün Mert <ogunm61@gmail.com>
---
 fs/ntfs/index.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed..3c5b8f5bb 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2112,10 +2112,13 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 	ntfs_ie_delete(ih, entry);
 	ntfs_ie_insert(ih, ie, entry);
 
-	if (icx->is_in_root)
+	if (icx->is_in_root) {
 		ret = ntfs_ir_truncate(icx, new_size);
-	else
+		if (!ret)
+			mark_mft_record_dirty(icx->actx->ntfs_ino);
+	} else {
 		ret = ntfs_icx_ib_write(icx);
+	}
 	if (ret)
 		goto out2;
 
-- 
2.98.0

