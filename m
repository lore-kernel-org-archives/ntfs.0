Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045299;
	b=PqAbDWRmhvKl5Ks08EOhkC8U2fzMuFYq48IKvqckqD3gKidrmdXrczY91ylwzQ3I/oA4
	 tpLxdob2E0M4T27a3Xt4yGeGZLklRVcJsCPsMNEgnRGz8rXD9IqXbPqNvVeRP1LcL5Obm
	 NpbpRk8RGEOxt2gZW65+fie2BGX1B3bHSR4jDCjIUI72hzZMPBRSuNYZhGrXTGzsnUXBx
	 20e1GoRZOOZeWSzd+NJ0JDXPo4bfN0YUKUToBhTUvSMLP3UJoVvQN1EgQdLGRvi68uFiX
	 m1nkV9TxOiGRH8ZKkJPO3IRrcf4Y4x9JIWwaE//DsgJpJVOVS58yKXthBK1UIyVJhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
	b=1V4XKaz4SM7/pT67yDoXEEDdNkN3vbADV1Km2eYERM9+nRIWKvUKQx7fcYrfOkiLcejg
	 TYUvdiBOxNXGRfRMdv27cKiQolcjr9UOQ5FANyazOeVJGdXvy1O+l/Fc8P3Emt+bgXP20
	 KwLDjAE71Ktfk4f4Jxx1/Jd9JP+Ry94MHxsiRev3fwbCGBUcY954BiSBiq17d3HtXiNWo
	 b8zN6W6/O5BHsQtd0j494xgYSYhz3k0No6wWjw/fDPZJcWz5buAP9/X7c2YgyFDp87gNJ
	 tlQNwMIzCQOyW3JLpMNZZ1QYvLRT9GpcWkrOMjtsa/FLRkesXyLgivV3I89k9LocC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuKbKdEo;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F091F606A337
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F091F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuKbKdEo
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so3291481eec.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045298; x=1798650098; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=IuKbKdEopyWSuXm5xTnrXPy3VDmeqlGrxftnb0JapxrVqJBXb/XxBc/oGdQJ7InnGM
         AE5WYRLgVWTB4RqCARJsVQ27Jjxa9TYLZrKQ5YLW7Ml40LHCd24KBjayhOXfH3b+ckVq
         qr2r+HaJ9d3xnSADanx3P61QziR3f7SQEnxPO7HZ42vuzbQUAAtVGBuJvoq3PDS2N5eT
         XQCIaSO4A5bbyYlpe3YrpL1hRtq6GcGy/3TADs1FF4WfAWFNK9ZRxKFDZRinC24C8kXH
         GP/7c7m1/XVoAKEu9UFfDr3kHTQjLEE5tEWwQZAf5JOcxNW4sy8/4l2GKWCZIGhw89/h
         UgVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045298; x=1798650098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=QymuvdhEWnj/WenegmmNnoplBskHXRlM49D50iRp6kk+/woHbBntymnGuHT+/JwKSx
         5lIgl+YRTzqFC2BdBondLFUhpFrnvjdqZBrGatnjGmIJyrRlhWRykaw4HtuooypkuMOu
         9sY8SAcDhEs5pOKMrt3yWaPy6nl/tfSUQNcSVy9OC2TrYLj8yd4Id0cbrusXtSki3DUW
         XQIJ29Mj8llEwt+ldbMl47t/9d/A4kOXDwx7bnIevQXJCzq1ZMTFJFJ0WhmyW3vbiQFA
         lX2Bjw3GrkTQN0ZIXU7kTqenGb6QuTzZHE0VUXRN0jvxAoXGMAk5BbPXmpGgftS8KeIy
         Pk4Q==
X-Forwarded-Encrypted: i=1; AL+hErGO/2pjxSrZIJaLTEBq9B1D4tlEdUuXZz45Latz9g14IkpNSfM8bUB2M6kWLdEOe6C+pQtf@lists.linux.dev
X-Gm-Message-State: AB4q+uG6tiQhU2PNfKSZXDeFArCMiuG+3pAmbPAlw01Xs2vQXd17Lv/9
	kmuCELP/SrQ53XGfpC22LqVvtXYxAkFhlMXOnNuxR7X6TOq2HewBixcO
X-Gm-Gg: AZFdTZc6oTl8bzjT/Ru6MnpgopZ4B9vyowo1ppUpPw9xZXiTsV73tYtKQnGz6shLvvH
	swMvhdJqRcYBarLPoILA7kNeNL8RAvoM4t+zI5ti8B6KH1Iml94UXd+Sxgmp4ax1QItmuxSmo1P
	ThI82/DSzjSD0117i0ZNmnCyQIyxmZlKw6nnWI6bkTCA0Eq+zxFtDcG/32hfybu8N8GRSVxYDeU
	+lSCMJ+8AbUrHxS3mxzh6dqmBsDrsYLMQguDyAsL+1hqXB62Mhat9L6djyF44iHNxbPWbs53mUe
	cxXqILItwCZ9O650URu5pIBY7VOm9t/yRGHSPj7BNxYJuzpA/GsGXpO/FF5ypOhqrBW58AAx1Xo
	A+rUEQAup/UV7ZFKcT4y2KxlpPNeKVrhL6EANuqXAmgcYUaNj6t/LRY1LRikhURcYnfFGmkRuh0
	Q7rRvHbLofuhq9g0/kT0kInvnSWpmLe5Mc+rEE+F5CmsmahZ7aD3oQkCulFtZW0AkFtvPGDtx7b
	l5A746GmM94UCYKWvA6oU53Zb4E0G7T7WCWnxCHalAPx+gCoKAAdzSQ1jmvZFcNAuQ45RhfgBQ/
	3Gxgv6BUwhmcDSOP+kO6szZo9V+uiiCw5TxSOIFPD5Qa03Vdnc53nJKWIIbky6si05ufzt0hTl2
	e3Z4B1XbBfm3zKsM=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr8590717eec.3.1798045297836;
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43025960c88.7.2026.12.23.09.01.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:01:34 +0800
Message-ID: <20261223170134.74310-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..bbefc63 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
-- 
2.50.1 (Apple Git-155)

