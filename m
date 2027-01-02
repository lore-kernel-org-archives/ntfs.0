Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890626;
	b=FOjpwZwJStrpEgZYHLkO1hlXrFZyice9558EsLNNdNoVaBXHw/GmW5Xes0gJHAoGvubV
	 uj8h56nKOv3uzYnFAKak31FTAnwkvANiFJbnJYBLlHuIV02AaqXbRuyMZbs2cVR2khr6r
	 bdPedJT+s5K6G3MyrWikFq2niztrp7QICQ+ivhUfeT5cLjkK+z2CxeUeLY4VEnbbjRKx9
	 MTFNfyKs+vQ+UpqOaJu+n+6NZGC1utvPccCdYN2rQ7R5hOlrKtSWGk3SxBs+EqNMHGXic
	 ENZ6AgGMeYX+/LTN0Dj1Wzr7dqh3AcI7LjcFUMvRNp2na/vgh3FZdLKihoGFCc1O9SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
	b=bGwEM/w+p6E2M/6IKqFWkF3zPu3vg7J90+dR/UgqjyTDOYYkkmv41JjqCdUElgaEEMf8
	 8/YNP99uiBsfzvfCVlR1yy1Us1Q0rGjxt9bv555+5a7suN/X4wbHKo3ybJx/KKUkPqdW6
	 RbpG2d95HVQvJEkYG6Q3+HNC3po09KQT+cQEHwJGlJjqBehR3NENSMhFxkPKdzUS+OBLk
	 58OOqL3D3NPvmckAbABQUJ85OYHbsgf4IJaIxMxM/q67Al0nY3BtqSSqEfZgVVPaNrZFI
	 9KGv7wRzGiz+EWhMjtEke/MSzJv4bLsw2SXOvCIf+efdgLc49aaBGB/6ZlFFtHEKP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eo2/WhTq";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AB9606A69B
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AB9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eo2/WhTq
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560a49573dfso58077911cf.1
        for <ntfs@lists.linux.dev>; Sat, 02 Jan 2027 03:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890625; x=1799495425; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
        b=eo2/WhTqUQU/3FsgHI83lMm0AxwtymjmV3HgFAZT7AgpZ7ye7b13k5TEPXGAUWlgke
         hsoDrRMhT+7Y1fOGjGStw7B+JBF0ZlbkKgDIB8UVkaKYhI1Zlll24mx8mqVqmsEn4A5N
         stzf/k9Gth/5GdAyCSg83zhbiOcKCTJMj+HMZm0RAEFzfGQdZYhCgDNbMqY9GIczXEu8
         G65CSahm92rthnPpBnzCURCMTxDR+ZoIOaWa8sa5D3C8qMaWpa7ndI0zg1gtcYEtAKL7
         LGK/tspiGliiVGq4etpalGt4FFMUWj7Y1i2ohHDGGzKn7QMAxLPSuiTYc4BD9HTtmD/f
         o3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890625; x=1799495425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8run+DmLaZerZf8eFHGkaDX6jtRH6Tno8l1AI/8ckBc=;
        b=CrFcaGbcSCdlMPp9fI4VMwc6lTHC55yBcoQPXMqAhKjyz5UPlUbwKJ50b7INqW/N18
         9HHLJDPG08l3zbwek5ODhM5zuhuPLPZUCvS6sRm8y4ZqwAowWuJ9d3Cw14LlJL+3dQzK
         L9H4Z3veQIVFJrRb56X57+oDRBaUnGBsh0hvdB7dx1JsldwD1Ppglfn7qSrONT20lV6+
         J3OcPd/refV/DhnwAZHES/yws5PZCR8HgvoqlvdGFOm9U7N5Wo5FBvB7YSetRjG/Y8/d
         BczmhFGEa2XyfXZdWMSQU7sNhDliWdYG7pw6rr0Djy56A30LViEkA6rajcQSjo9edrBK
         79Sw==
X-Forwarded-Encrypted: i=1; AL+hErGHkW+OO5EBUOxV00XPk0hz+Bcv6icUqsHyZVzqiMIY/S5oi/M37eYeexGCS2e/Onsy3Cby@lists.linux.dev
X-Gm-Message-State: AB4q+uHTeIRP+9UaSHt1i37gs9ZayJn5Q1Nwy3YtBfe/xCh6xchC3ZYV
	NEVg5uybuWFS+I/tD6ZQOlz4c684x7j4KPwUTxX6BslVLn/6FHbc3QqJ
X-Gm-Gg: AZFdTZegF0DfYzJb0gdpZo8w06ZvSH+D8FszyRQEb8VotGLD/9l2y2tKmi4YNJEb1Sw
	SyIQrHKDpKwVDKQHsMCn2oh8SCgmzNVZ6SoauYo04+xLPzLA8/TSgIVd11lXea3OUedwxe4Wibe
	oX1rJhXrZJWQfcpRcMj6d2YrrP9VTn0QT1TzDUjA2nHw4KLuF5jdOFEboF2yEz3JH/KSIzN1Vc6
	SVRRuU1rZzzuor+NgLQekUDZ5gQeLjw/V18Htlyf7U82PUgsuOAt4Njx8uYw/CqwEeT6TxnwGgr
	mMWufPKBXWYallf7mMRQfUQg0k6qED57KD2fA+aUftu6n5ZEUWAFuMC+YJtUeDM3TT2CB6LjSa6
	W96D4jUSHRKfW/Z6yxktc0N0Fj78/vkCCvcr2Taz7ocTGQDuSvXGfd1+7TGCRIVBq8BkOCHPrYF
	ehtmQhSFh5cMlwTaYy0PR3zX5LsNijxYVKMG5HEyITwMZxIUzMdrgMmVVbd3RKinFeWl6yUvxFd
	n01SVgzBwNQpARlvxoOu88qPhIgDsM72sOjb70HW4Fb6cVtfm6IBKND5VnEHXpKFvtLXzICc9fX
	aCbBmF4xMzCcF03FKRC9GZdqyPE45X1crQeKKno9H4M+Kmrfu5Y1A3HspWq74I/L82eePI75+E4
	2B7/KXEy9MdVI8BdWowqxM9IF5ECWzNFRseCi8S9gXovZuNf7NwJX86o9muM5H8zUCeKd/Nnw/P
	Ff9dH0X+gqP2pD7MCbmUXkZq0J2aQ=
X-Received: by 2002:ac8:5e4e:0:b0:562:6169:e025 with SMTP id d75a77b69052e-5626169e557mr93270961cf.65.1798890625257;
        Sat, 02 Jan 2027 03:50:25 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:25 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] ntfs: return errors of the parent folder from fsync()
Date: Sat,  2 Jan 2027 06:50:19 -0500
Message-ID: <20270102115019.3681656-4-rich.varone271@gmail.com>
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

fsync() of a file or folder also writes the index and the mft record of
its parent folder, because its name is there. fsync() ignored the errors
of both writes. So it could return success for a name that is not on disk.

Return these errors. If there is more than one error, one of them is
returned. After such an error fsync() sends no flush to the drive, as
after its other errors.

If an earlier background write of the index failed, the error is returned
once: by the next fsync() of a file in that folder, if the index is still
in memory. For this, fsync() now checks the error flags of the index even
if background writeback has already cleaned it.

All this also holds for fdatasync(), O_SYNC writes and msync(). The error
can belong to the name of another file in that folder.

Not covered, as before:

 - After a refused write, a later fsync() can return success for a name
   that is not on the disk. A refused index block is not written again.
 - If a background write of the parent's mft record failed, the next
   fsync() can still return success.
 - If the parent has extent mft records, the error of its base record is
   still lost.
 - fsync() of a folder does not write the index blocks of the folder
   itself.
 - If the parent or its index inode cannot be opened, for example for lack
   of memory, the mft record of the parent is not written and there is no
   error.

Tested with the whole series in a virtual machine. The disk refused the
index blocks of a folder. Without the patches fsync() of 9 new files
returned success 9 times, and none of the 9 names was on disk. With them
it returned an error each time. It was the same for a new file and a new
subfolder when the disk refused the mft record of a small folder, which
has its names there.

An AI assistant (Claude) found this, and wrote the patch, the tests and
this text.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
For a parent folder with extent mft records, my separate patch "ntfs: do
not lose the error of the base mft record" is needed, too.

A later fsync() of a new file can return success when the disk is well
again after it refused blocks of a split index. In a test 302 of 602
names, all new ones, were then not on the disk, with and without the
patches.

Two pending patches go on top of this series with "git am -3", alone and
together: "ntfs: flush directory index allocation in ntfs_dir_fsync()" and
"[PATCH v2] ntfs: mark MFT record dirty after root index truncation". The
result compiles. I have not run it.

 fs/ntfs/dir.c  | 14 ++++++++++----
 fs/ntfs/file.c |  8 ++++++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 6106ca727215..dbb91280c9e4 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -1190,7 +1190,7 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_attr_search_ctx *ctx;
 	struct inode *parent_vi, *ia_vi;
-	int err, ret;
+	int err, ret = 0;
 	struct ntfs_attr na;
 
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
@@ -1221,9 +1221,13 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 			iput(parent_vi);
 			continue;
 		}
-		write_inode_now(ia_vi, 1);
+		err = filemap_write_and_wait(ia_vi->i_mapping);
+		if (err && !ret)
+			ret = err;
 		iput(ia_vi);
-		write_inode_now(parent_vi, 1);
+		err = write_inode_now(parent_vi, 1);
+		if (err && !ret)
+			ret = err;
 		iput(parent_vi);
 	}
 	mutex_unlock(&ni->mrec_lock);
@@ -1244,7 +1248,9 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 		write_inode_now(bmp_vi, !datasync);
 		iput(bmp_vi);
 	}
-	ret = __ntfs_write_inode(vi, 1);
+	err = __ntfs_write_inode(vi, 1);
+	if (err && !ret)
+		ret = err;
 
 	write_inode_now(vi, !datasync);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3f304f3d47de..f2fe4a9097f5 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -361,9 +361,13 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				iput(parent_vi);
 				continue;
 			}
-			write_inode_now(ia_vi, 1);
+			err = filemap_write_and_wait(ia_vi->i_mapping);
+			if (err && !ret)
+				ret = err;
 			iput(ia_vi);
-			write_inode_now(parent_vi, 1);
+			err = write_inode_now(parent_vi, 1);
+			if (err && !ret)
+				ret = err;
 			iput(parent_vi);
 		} else if (ctx->attr->non_resident) {
 			struct inode *attr_vi;
-- 
2.56.1

