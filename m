Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007748;
	b=Bxoo4NLFhf8xJTve8NNCb1ipi4HrenftqLdvlGltMHSXAQO6p64sxl6yY7hb6kdU/dIR
	 YjbHFzDDDd+z6KaNLqyutGaOqFdrvMySsJ8cIbcHP+ixjK1wrVtQbs5V1n8ZIUKtjRRfo
	 5he20oIfTRSbwSPkDXngsTxj+r0olw4BvfSPK0gKAAnjIXEQDuyrfAD5sqDPiOY7GXRBy
	 uPj7zVlbfiGXieZrpk11lPPUUev0dGBHP2bCcziTxefG432Bh6hHB2a8vD/u1f/nBD8n3
	 neAxt32GLf2xGNIAS8rlQ6+/LR94De795e1POmhDQtbKwQ1PguF50xEUzpnAKAYlGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
	b=SO+0TKSw3T6oGsoZpS5/0Qky9SWiiU8IUzdPjkBx9kWv2Tn9FBrCqDj8doc1azFCTxuv
	 vNgrKLIzicpA+z+CyuwkM7OuPGMSgc1VljEIosXzgf9zNoSqMN9dz/Il45r/Je2zS/eve
	 /GmGcck+a48S05eayQvP31WE6u6XXdLB3gf6PbckeRqKEVFWaTe5ljUWtaqQl69s6gMDX
	 AXl5RvxMpL5pRUZiD1pi3/CogwPJ1X0v4BlQN44Oq54yFkNL443CxlO06MU1BDjw7JKOC
	 ir3HIz+/C3ZUS4dXAwF16dXM5hGjysq0XPNLQJ4LOFShAqhrzbz4Q0GTPY0limAPfoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqswRzz1;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E45606A31C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 03:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E45606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqswRzz1
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde84cb8803so2766937a12.1
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 19:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007747; x=1796612547; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
        b=hqswRzz1yvH6vHTQOEllFeYAqNJeJXXtY23yrlTFffiXUjsdnBfvXu9QtyB/My2hgd
         eiPpwEEYHc0zxMi6257ruE/I9DScyfq883MOGu45i83kcjekdf1q0skqw8C006LFvR8W
         /IGuQCT7Z5EHunRuYePvfhZieER8Z91bdckHZ/ir0AXTZTi8DP5K82Z/m3cIS6CNhGy3
         dbQFuAL31YSNd7DN+AEntgmMcFnQ/KhEYffmPDF1omaM+qT2HLN1IfP1DrOdFpuEx6on
         NHEtOO0X18P4xfAkaAKuOf0/48Qa+IPS0rQtSf1BL6RBu1Hj8pcP+WXaZwwrRy3iVXc+
         ppNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007747; x=1796612547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
        b=QDdhLooH8Lhf9K/xnL/7LJig9DZfTLls+E664LmX/QgrcV41ulfzqEwmiB5n3YftOT
         Szuimvfx889PRPo3x0y+IGVnuvVJ1eh+p6JjrlIyEzBiiMIyyhvuNrPB2a1bANUD8eep
         /kgJPD6JGBMI1DH/SOqVEo9TnUpuMHWRGet53XYaqlTaVb7U2/OSCvZUJ2Ff5yCKaFhQ
         Xz4b2j5K9y8+tdRZQXEjM5Dg1/GgQOF2NUbgty/zNpaPJOSfFI/srybrT/nc+Mwi6LCT
         2zgRx2xcNoJShDNrHIYRXkypeWa+U58O4/84h3SzoxUNTL6TxO6mzNFkTczWJqmHe550
         op7w==
X-Forwarded-Encrypted: i=1; AL+hErH6oLOZVp3LN1nmh09hl95nFUs0WOOn/z89lwmx6XDIFq2ZhNw7BxrleNs8yLV0Q+Iz0tlP@lists.linux.dev
X-Gm-Message-State: APuU4Z+Bc+TedtxGzyUNvmqCoNc5ZOnS/SiX6nbC2UzoW8X0+hC7KsO1
	wzKifoALM+GfkhQIlnQRHlzdnwZ759xXCVzadM4pDw3DMdfxfmMwiPYg
X-Gm-Gg: AZFdTZfVfhPCvSbxeVvUWfahoJWMieMZumjKvY7aC0qxGLC79mKVnluO0euhTbLBS1Q
	ZYSDaGwkr6OuNMTncwlXzX8gDoVzxbXSelHgQIoPXTrwM+FLW/PYwA44nmvAqBZ2JbdWif1lHMx
	FZCEQW/gGOMCMQlwwrnte0IlhCxTxJLpVGfC+TIEnkCMaYBmuUl7KUSmeA1VbgNar6lsQ6aos20
	qjoUmH4XGZB7vW26At0KIWjJt+CrcfGThlfEsN33AvRtv6cRAKXUfaMthtRnpXwafTgL64xvGM8
	14W8lsPWNcIub7h2mvB235W+4d/cU7r8IrWqqeGyDOqoJrc5W0yYnJP1lx5bDjdC72S0ONYA5M8
	FrLlX5YHJbWCc/f4MBrW7B6Quu4ZhMO1oACL7rNYFVYy/gb7LhZ33dT1LdQHkB8X6/TYtOzS8IF
	v8eEICWq8gM67BCbNK+VsolZYLGZ5A/X9Z59HG6tUHVTWmtydLkIHaLjz+43lOOjU5M9BEzahK3
	ZBmjOFTLMneM5g3s0RUZgejAzt7EBO2bxV35BJX7CdQ6cF92czJZoqfV4UqaYz4gNDmpOzvMv8V
	UQs59FSlAtuAS1hCCkMBBkvDO1DKQN+2O3M3z0v91Sqm7Q==
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr30070755a91.17.1796007746850;
        Sun, 29 Nov 2026 19:02:26 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm25012012a91.1.2026.11.29.19.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:02:26 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: zero up to a page that a shared mapping makes writable
Date: Mon, 30 Nov 2026 11:02:20 +0800
Message-ID: <20261130030220.1100209-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
---
Tested in a VM on ntfs-next 8b42a85768e9, with all free space filled
with a known pattern first.  The example above, bytes of old data in
[0, 64K) after remount:

                   ntfs-next  patched
  4K clusters      0          0
  64K clusters     61440      0

The 4K written first and the bytes stored at 2M are kept in both.  A
pwrite() of one byte at 2M instead of the store gives 0 with and without
the patch.  Shared mappings made writable with mprotect(), the killed
and stalled writer cases, fsx (buffered and O_DIRECT), insert/collapse
range and the partial O_DIRECT cases give the same results with and
without the patch.  No lockdep or KASAN reports.

This only runs for a page past the initialized size.
ntfs_file_mmap_prepare() already moves it to the end of the mapping, so
that takes a file grown after mmap().

 fs/ntfs/file.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 612498b45fbb..d0da022d0860 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -993,6 +993,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1011,6 +1012,20 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
+		err = ntfs_extend_initialized_size(inode, pos, pos);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
-- 
2.43.0

