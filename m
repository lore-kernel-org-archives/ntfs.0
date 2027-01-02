Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890625;
	b=ktj0YMfKm1dM7RKJ/JUY3YEBTRS3RRjD4lMoEpF7clpzv0AmHMQ+tLdRwVteeMSNz0Yo
	 mc3b7SOh87C2AR7RV5QVh0ehsmqD+YBdeTIfLrHy+utc7OU/2noRiBF1UbZLCy7ShVNlv
	 He+Qx23P2RQDh71TRhhfojwKNqI2BHNOgTuE17LAX09bPvTM7QqKFYNKI9ATNZ9rB5vky
	 H8e45bfBHCTtkFwCBJWt+goX/oaAZRVVblqBVuc2KAN+UjwVcfkTiY+pABDSOCgoBt+vo
	 vUWdaL7csTfG1ZX+hYHils3IQRS1+2teB0NUHVDZ7Esb3Ek97S/pZmHNVIOrnxRsPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
	b=NaTRAHVB/SUTnQYj0jUidvQIdu5GoFkRjOUuxa4Uo3Ph56NSFYjVOcDcHldUDEuX44v2
	 pUlAcdaTPxJN8IVtnHg42cCJvXlEvDtalk5SrBRZWP3lwTt3JaoIMcdQyt8pNzWful4rG
	 AvF08wgiEa3sIMP3lwXMCqHukuwjqPaOaf++77AH5pVYoD4Fvd3Evs97sLYJ6AIVIVB8E
	 Y8erFSEghjkNfcqa4xzvuCNU7Dae2VpW7OPHhmxsTJcdVf/v6qKEErHvxEnF8bJ7MgrHc
	 swsxPnLCWUZx0JB2w1DZcmTf9aOO/H80SyDQpnBR6qrkXXSapgMLYtYVIOelUB4r/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=momyz+J1;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E2F606A686
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E2F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=momyz+J1
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5603d476bc8so106736011cf.1
        for <ntfs@lists.linux.dev>; Sat, 02 Jan 2027 03:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890624; x=1799495424; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
        b=momyz+J1KCu0jZsIPvEHqnN4kOVbSwyMrz/g4dZ+MRLNRFmuRl1R/pxpatESxkfoKa
         UKn7ECR9+aBh4T1rnt+jISuulO6cNeDrFG9+lL2GPkvsg6EODRmfjWeg2uhObQexWMId
         2PeSt8j8ygFgwpnHl4C44RN+K4ViFC5FwrBSPSM+ixPJTV6P071VDxvPK4ey/rc9Oacy
         PSGDTr0e5APusOJ41MKOzftn2VBoHjIB7bIoBswkZ2MrQYfsI/TSXN/yBOA7BqDxcaeh
         jYe+E96lZA1yv94rea5D8VeLdcydh5lnicSvcUSUYs5rNkTWn8gpo5E4LJXwgaP1GYhu
         /uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890624; x=1799495424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
        b=21dD51B0H+HoZHhrmE3E4RNcwAsmSrecn1i0h+j8/A4D+pJBOy+u3WJOihoCuO6XFm
         wgp7Z7M40m3FVhKHQxcyl88v2cEWPPeu/XTm3gj+KtPpI0UanA6QG1i7ubIz8Wb7eRsn
         hoRG/fgHOMaZxxeR5qyp6twgDWyrVifR0Lfi1/YIbAOaLGQw3pHPLhRfwz2YXyp+11bd
         wsdatu392ie8ECKpcHBDAnkfuRdrH8ocUK+X9r2++DXy6B+/JBbghNvUTjC8ReXbvguS
         CO8StTyBBqI1r+NsfmbeXtTFIf4WEfHbpZtmQvsVotCibpzoig02qTkPctG0iIUYLCaH
         /dJg==
X-Forwarded-Encrypted: i=1; AL+hErGzjpJXBhXtA3JyYCNcYiyyA3gDhptaPDrHLV3jRrYcluyj2RSnyasHXDBNKjPbjCmtiVUq@lists.linux.dev
X-Gm-Message-State: AB4q+uH2CPLyJDjeTRjdEucitNwwQRsuEqwBYYzTz+0vISy1AqJTqhKS
	ijLvtig63EIz4D7iTFWv8ymbfyRNO7aSTW3NT7i6ozU4fFB3YAywSCSM
X-Gm-Gg: AZFdTZdwlYfpNk51aKQf5V+Pfo3mrcyx5RaonNbhrgc8O7bgfDcuYKS3MZhrEEFvoQU
	8q+m/A9IVIyiVWiPc9L0ThGY+5OWxYK2ZkXegpLYowXXHet7zDwNCAI9j8VsCVgg4zPnEDGvOTM
	QSzdXP93rTxB7LDYstKFjwO6Yxp7OeKePkB0UOHM2WJTuNOU1A6BlncvXcPMXH3KTHi1OkEf+XW
	+ooW5EZr75n3Iyag/9xCgEn7wSM77RBH+QWoWUIjTQ69zl0ZdBKUE7r3Ofy4Q62lZZCBe4QpfFs
	2ptQtfhzY40JQ+qDwVHS4g3nfD3v/VbLZ8PWmpF4Y5Wm62Gln4ajzwyuNXOzVP2EEVUqwDq+Tka
	wr+uv8PXYEbYOXikmFQ1y0OAjkXAgirpcUO6HvE4owRal4YSkXm1P5LB/DCBdUcL0YNlxe4iv76
	X1yjjbIEv0Sa/ooMXOXZmOBFTxMmAe55OdeKITOxDUX9zz2Oaz6bUfPhTO9bEY0O0ECve4lBZqf
	Phok9IJ/UC2nHQpTevGIEE43ToWKtCVmCFqGbLkOsCTEJvsacBRRM8EuqnVRem6+mIUN7Q6WVIT
	BOEhw3XCmOBC5xLVW5fv74pwC9N1ZVEntVBAAYFUqwysOlqxEMXOwf3bqobRot6BdZqQB5gmtRp
	lWQF+A6NSa9fb+gomUhf4m6Fw5Ma6pMz/9Lb9g2+2DjvOLVU0cyHCLHSDL0m9xh7QeYI7/l4MkF
	oA4BfC7l2XiGjViedWlTcnCQ/aUu4=
X-Received: by 2002:a05:622a:1a9b:b0:55e:ce09:a95b with SMTP id d75a77b69052e-5608f462196mr557180461cf.26.1798890623853;
        Sat, 02 Jan 2027 03:50:23 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:23 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] ntfs: write a new index block before anything leads to it
Date: Sat,  2 Jan 2027 06:50:17 -0500
Message-ID: <20270102115019.3681656-2-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102115019.3681656-1-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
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

If the power fails while a folder gets new files, some files that were in
it long before, and were safely on disk, may be impossible to open
afterwards.

When an index block is split, half of its entries move to a new block,
which is only marked dirty. The way to it begins in the mft record of the
folder, which is written with another inode, in no fixed order. If the
record is written first, it leads to a block that is not on disk yet. The
same can happen when the index root moves to a block.

Write a new block at the end of the index at once and wait for it. If
that fails, the create, link, rename or delete that needed the block now
fails, too. The index is then made shorter again, if that works, so that
the next try also writes the block at once. The mft record of a refused
new file can stay behind without a name.

Two such failures lose something else (by reading the code). A delete that
empties an index block can move the name of another file to another block.
If that needs a new block and the disk refuses it, both names are gone
from the index. A rename over a file deletes the old file first. If the
new name then needs a refused block, the old file is gone. Without the
patches the refused block is lost later, with all names in it, and the
call that needed it returns success.

This costs one synchronous write, with the mrec_lock of the folder held,
each time a new block makes the index longer. Creating 20,000 files in a
new folder does 868 such writes. At 5 ms per write (simulated) the creates
took 4.7 to 4.8 s, without the patches 0.2 to 0.3 s. With the writing at
the end it was 106 to 107 s, without the patches 102 s.

On a busy slow disk this write can wait for seconds. While the index of a
large folder went to a disk of 5 MB/s, the longest create in another
folder took 3.1 to 4.0 s, without the patches 0.1 s. Under another load it
was 2.5 s, without the patches 1.4 s. All waits that are new were for a
new index block.

Not covered:

 - A free block inside the index is only marked dirty, as before, because
   the index on disk may still need its old entries. Old files can still
   be lost if what leads to it is written first, also if the block was
   freed long ago.
 - If a later step of the split fails or the parent must be split first,
   the index stays longer. The next try then takes that block for one that
   was in use before, and only marks it dirty.
 - The old block can still be written too early after it is cut. The next
   patch is about that.
 - No flush is sent after the write. A drive with a volatile cache can
   still put the mft record on disk before the block.

The patches of this series were tested together, on ntfs-next in virtual
machines (QEMU). In one test the index grew, and the disk was checked when
the mft record of the folder was written and the index was not. Without
the patches none of the 300 old files could be found, with them all. This
patch alone does not stop the loss in the report linked below: 147 of 300
old files were missing in 2 of 25 copies of the disk, as without it.

An AI assistant (Claude) found this, and wrote the patch, the tests and
this text.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Link: https://lore.kernel.org/all/20270101230052.206241-1-rich.varone271@gmail.com/
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs/index.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index a294fb3491b7..5d4f449cdb44 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -149,6 +149,33 @@ static int ntfs_ib_write(struct ntfs_index_context *icx, struct index_block *ib)
 	return 0;
 }
 
+/*
+ * Write a new block at the end of the index at once: what leads to it can go to
+ * disk at any time after this.  A block that was in use before has to wait for
+ * the next writeback, as the index on disk can still need its old entries.
+ */
+static int ntfs_ib_write_new(struct ntfs_index_context *icx,
+			     struct index_block *ib)
+{
+	s64 pos = ntfs_ib_vcn_to_pos(icx, le64_to_cpu(ib->index_block_vcn));
+	int err;
+
+	err = ntfs_icx_ia_ensure(icx);
+	if (err)
+		return err;
+
+	icx->sync_write = pos >= i_size_read(VFS_I(icx->ia_ni));
+	err = ntfs_ib_write(icx, ib);
+	/*
+	 * Take the block off the index, or the next try treats it as one in
+	 * use.
+	 */
+	if (err && icx->sync_write && pos < i_size_read(VFS_I(icx->ia_ni)))
+		ntfs_attr_truncate(icx->ia_ni, pos);
+	icx->sync_write = false;
+	return err;
+}
+
 static int ntfs_icx_ib_write(struct ntfs_index_context *icx)
 {
 	int err;
@@ -1362,7 +1389,7 @@ static int ntfs_ib_copy_tail(struct ntfs_index_context *icx, struct index_block
 
 	dst->index.index_length = cpu_to_le32(tail_size +
 			le32_to_cpu(dst->index.entries_offset));
-	ret = ntfs_ib_write(icx, dst);
+	ret = ntfs_ib_write_new(icx, dst);
 
 	kvfree(dst);
 	return ret;
@@ -1469,7 +1496,7 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
 		goto clear_bmp;
 	}
 
-	ret = ntfs_ib_write(icx, ib);
+	ret = ntfs_ib_write_new(icx, ib);
 	if (ret)
 		goto clear_bmp;
 
-- 
2.56.1

