Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526769;
	b=Jgd9EfKvrs0+gMdkGiBjc1pHPlRC0ibgltnFFEUh14L0QH6hjhmZUNrPZCNRoAe2gba3
	 XlaqfKtABBKHx/CcJpVi+WrNcfdPK5sDKkzVH3+vooleMg9iEo/Cinws2ohSM13WFIXQx
	 h+xMuSGVRO1rTNYQfWPdsEE+fH4Rwk5Of8ysZqaS04uTfDcvBkzuk51aCM3oNDPJIZ4J2
	 wksB+DoRgcF6ulDVDr/8KLGuluU5QUUCCvC3cVnkIGuzcQ2/qfXogz06Lj2ycjkblRa7t
	 /T9o7kc4ZwRWTvVrMdcoanfzhmaw3FnhNiMViAsgJTc6l+drpuwQsGKJkNYSX4wPznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
	b=bVWIZmEs09VnFp9FrJ26oJNW9O58cUpWzHCIo2WSnxo0ByJFgMOHC/F8AhMuCUJ8qj+/
	 fkIlDEiDzaxzO/5nS5fqwwlfkC3DnSSKOXMb8bgsqYwtykD4+rw9nGAd1THHtCyCPmwJS
	 G9wnDtm71xM1iyiPdGUs0bmsVaFkSs706tB0/AV4A35oUsy/rO5r/1S2LUA5Be/uyzNXh
	 1uhxrPMCC7qWNgPUUfzA7IFLIwDUzBrPuWilCLMe26lG0hmJ3CX0bZqnQaYr6E3lNe7jL
	 GZqOdF44cPPICBRCaIg/ZpCR5fHTYuEs1IlbqXOXzQQuOMBQZgryVp3PSqiZA5oRZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIthnjBq;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F9606A335
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790F9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIthnjBq
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4156646b3a.2
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 22:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526769; x=1799131569; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=iIthnjBq777hZaQD3RGVAkoRK+bzhQGIl19PV/af1pOKKX+uaPr8SJ1ExyW+rdGGSJ
         St6njqNepMTMvpTDfMvnEnDOH7mwz5CyZIuATMc/Qtsv8Fe9PfVyhqPwQ/Z80gQH5gRI
         Oa8uYBz3mPrcYw/z6nwV0bNo8ErizeWYM8PICKkALYkq5nQ+smKc41zdhe6CVggUpiy1
         svFG2itKqAThdGVUEdoMkdYMULIq0kAgwlVYH76X7Ixi2JYgQ8zMAmevaXysA4s0ATY3
         HCpUTWCXuKMA9Jn6JALsWfxRrJewzPXVWKodYWjLm/wABsE38YvjffxTUWxEk6DeGPxk
         POFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526769; x=1799131569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=BTjmvtBxiqBnaX+zyRk083fs+AK4PhmWJeclleIbaMZNu8KIJKH2HgwTLpkLLxDoBi
         cew4JdouJM0BtlFfnA/4TOYZsasH5LMSd/wfneyC+mjDP29tonzPd2BX5hBLyMFMxjQZ
         FPi6R+4pE430xofixCpqUf8w3JjrASbHDtACymvWCFobX7idpgYngz5MHmm5c0rKVaef
         Qm0owyX71YdiHOAoOwSG77GE1v1/koqRTEPL4gKZ08q2e7G9Hco6fKluNp7NCqyF9YQ9
         AvIS0auceI1p0FQ0iS5phc2ti3nFf6EA/oLVDSfS5gceXUl9DanZMuAbXt2BfNsDkvkp
         3QZg==
X-Forwarded-Encrypted: i=1; AL+hErHJGdQa+szECfhVsLLjs+1lDwge9YltNIbVMhyDhHK/Qo/yv+q0NBGurM30xmGLnaMVavHn@lists.linux.dev
X-Gm-Message-State: AB4q+uFsaMUFM3MHmUh+wt/6yR4JTajOqtxYwUaIbFkQLg31TI0bLtIR
	zark6zozZSg8dZ8N9PMwMF0pGpVlI4YEJLpYXZYDUcD10OSaDg4MjCuSiYs1dcSUJWk=
X-Gm-Gg: AZFdTZdKyGYDmD0Ar2yeRr7FT8YkdtJc/DEwQ9SqddZPnzuP/PQxWJeZbqZLhb1N2dg
	izrbflNeAYGeyFeSwuyZgv6kN11ICC0NMkwcKcsQ57JXvy/q5luAgrw3jtEzel7L+M2aOUK9aRJ
	byLLRhbo3FfEcaUbOmCBCKgP+5j8CHTzb2CgPIuDkKEZjYBebj0qVVrmz+hmPjkxMe0lBRfhBO/
	Dd1EpCreh4eRmZNqWojfvN3En5ZaFG3bckFTKrRa0LPsOEk7R09nX/6PHkX+d5pnyYryUMDteHh
	j/eYPR9wlcSiu4mkR2NnEwtLQC+uxhYnGVlwSNYJijoAdV2Kr+zzxb+SFt7GkynFDb50GcAWOSz
	wS5zJkj58dZ0nKBGqgW6eojLkf4RwKeodMJcloIkQt/dRpOXdeHAMJMNXc/9S+/XsYWgkMgQpUi
	EkqlKmzA91D05P/S9gVGzDQubDwDd0gwFsIv9AQQRdntBgusR2RUrflZbaIsAo4q+zvTMG+ySlH
	H1sUsj+vk68efP1GMHHCSaca6NsLz5fxpoyaDfGaCe/rW9x2T/J5ZCDF1NrYK35Z6P27UqLsswq
	gLfvObjf4gIdJYVwWD+QytvDggjbFJKrLaIIP0GDMJioG5jd74rWyfL5USml6Q6XN/oZWIihwVA
	8Q2n+d+q8Qqyl
X-Received: by 2002:a05:6a00:f0e:b0:8f2:44e3:c23 with SMTP id d2e1a72fcca58-8f274c0eb86mr17287917b3a.3.1798526768619;
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: free an inode's name only after it is unhashed
Date: Tue, 29 Dec 2026 12:16:01 +0530
Message-ID: <20261229064602.2823059-1-wahidzk0091@gmail.com>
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

__ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
is still hashed. A concurrent lookup of an attribute of the same base
inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
compares the freed name:

  BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
  Read of size 2 at addr ffff888005485c00 by task init/85
  Call Trace:
   ntfs_ucsncasecmp+0x188/0x1c0
   ntfs_names_are_equal+0x68/0x140
   ntfs_test_inode+0x410/0x530
   find_inode+0x1b1/0x900
   ilookup5_nowait+0x84/0xc0
   ilookup5+0xa9/0x160
   iget5_locked+0x33/0xa0
   ntfs_attr_iget+0x12e/0x2e00
   ntfs_ioctl_stream+0xeca/0x1870

  Freed by task 1:
   kfree+0x1b7/0x550
   __ntfs_clear_inode+0x1a5/0x210
   ntfs_evict_big_inode+0x201/0x10b0
   evict+0x362/0xa00
   prune_icache_sb+0x185/0x2b0

An unprivileged user with write access to one file can hit this with the
default mount options by creating and removing named streams with the
stream ioctls while inodes are reclaimed.

Free the name in ->free_inode instead, which runs after the inode is
unhashed and an RCU grace period has passed. Set name and name_len at
allocation, as ->free_inode also sees inodes that were never set up.

On ntfs-next with KASAN a reproducer reported this 663 times in one run
without the patch, and not at all in two runs with it (the
ntfs_writepages() fix was also applied in those).

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/inode.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index d9020302481..33b23d66a99 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -373,6 +373,8 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 		ni->state = 0;
 		ni->type = 0;
 		ni->mft_no = 0;
+		ni->name = NULL;
+		ni->name_len = 0;
 		return VFS_I(ni);
 	}
 	ntfs_error(sb, "Allocation of NTFS big inode structure failed.");
@@ -381,7 +383,18 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 
 void ntfs_free_big_inode(struct inode *inode)
 {
-	kmem_cache_free(ntfs_big_inode_cache, NTFS_I(inode));
+	struct ntfs_inode *ni = NTFS_I(inode);
+
+	/*
+	 * ntfs_test_inode() compares the name of an inode that is being
+	 * evicted until it is unhashed, so free it only here, after that and
+	 * an RCU grace period.
+	 */
+	if (ni->name_len && ni->name != I30 &&
+	    ni->name != reparse_index_name &&
+	    ni->name != objid_index_name)
+		kfree(ni->name);
+	kmem_cache_free(ntfs_big_inode_cache, ni);
 }
 
 static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
@@ -2451,13 +2464,6 @@ static void __ntfs_clear_inode(struct ntfs_inode *ni)
 		kvfree(ni->attr_list);
 		ni->attr_list = NULL;
 	}
-
-	if (ni->name_len && ni->name != I30 &&
-	    ni->name != reparse_index_name &&
-	    ni->name != objid_index_name) {
-		WARN_ON(!ni->name);
-		kfree(ni->name);
-	}
 }
 
 void ntfs_clear_extent_inode(struct ntfs_inode *ni)
-- 
2.53.0

