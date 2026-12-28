Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419587;
	b=aohW3Dg149TLA5J+Jxj8lvemgsmV3tF/1p7i7Wrb1QWZvtzsHasY4Cacfo/zO4bPYlZj
	 p3WS1B7yhaB22omv+aN+Tl+nvt0XtLwtenNQxsP7nWh0jzI59VlRzg+wBirGRWteDP+VB
	 TIjLVPGZW+b3UznKZ0VMQW+z1ZfhGqj5T70Z3bzqwqh8TXrvpJiFt1pZ3oytyYdWv86Wc
	 f//BS7smEQ79yv9/jMOD9SPU2Qwpoe1e8rLuaauZDHFJ5iHNnrTQXZ4S+z0k+2FD7vcO1
	 50oqk73kR7vv17JyXT8oGCnj4ns5vBHH46wUaGBYl/UL1xejesvSy6nNscY0MXFhsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
	b=iGLjkGdmSVepqE+tafWQnmr2fa+GlHsyM83knP0Kv+pEgov3c9pplGoYXngQMHsC+ZV1
	 d4OhXEGOm7TgUyaNR7upmvBXn0qylAy9fTyMtV4mlOOJ9DSLVzUlGn6dzAvTl01s3bYcA
	 AaFmjToYrRkGNr5Dd705ZeDUsGrFgLmOgj6dEfg+XxvLx2SqdAX7lv8W8H9fHNGFsTbto
	 q/6qFq/POfzCPIHWDHmYJcpfTqwJHiNqn/6ZmDnkwrk4+OxdGmCCFKDDlHK4b95BdFtAm
	 9gQ3W7dYr8sbvUFXp5SOErz3Uwalr7Cd+utVVeilIuEDGaJIorANXkEfpD/YbQL7XKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9emucop;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02243606A32C
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 00:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02243606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9emucop
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so7481397eec.0
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 16:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798419586; x=1799024386; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=H9emucopjRn+B4qC2eoRLvw2URjCmc3O3Wld4G933U2QRsdo+6KLZzgaQZqnihhtNz
         KZoZ7ee4hMDvL2JaA4HRcsCZLMWpGziIEJroW4oe1AUA97o7WqubOH4VvtL7mQz4aoPU
         SdldoUKPunnaITvNMxuove6v7F1pgUI3++mg0j4GRg+wCPdUiohC8lFxEu2qBWjjKBh6
         6O5eXmAMskiOEWPpNIU19TYJImF8dIM3SsfYKiV8PAqMD7xUdnMEpHWJoShbQi/Nafii
         t58cy24km+Mmh6Q1iSle/y6ziVYjUetNfZJsK/YqUCj5kaqWphR6A92hldrFMB8F/lXu
         fZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798419586; x=1799024386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=cgG9D347Qpe9ITuSnHkvTmieOD6w5sJGs2V8r3x5gu0TGYqrz/dCx1Xw6vtcQsPSCG
         EgdMlEweNe9I+QX9yAzAyqACvPfj0+XJ3TmhCCBIDwayhfxdsS+IGxtdANqkVBM3klVZ
         iYqpyiCov4IQ8gugGIkKMWVHdKgkF3M9hPUSEXerfZbBmPYXJgqSdJipGIcs6vVpfa9I
         NBh+VZPxx89a8S5FEf1aBmTFEq19Mpe70DKusy2L8q+DJuEETX6u8gb7mDQkIHcNVgHh
         Eoox8GoYUcN+KhqBC1qQX5+eJZ/Jv5vjkeNd3QYEAl1eGuIXUHFycoeJ8Yxui5kGEZxE
         tiKw==
X-Forwarded-Encrypted: i=1; AL+hErGLUigE/d0sIPScx6YTGOn79sIv9dORAZ5Ruu62cF5BL408baFrAC3XSCEOcZQrFSq0aPSD@lists.linux.dev
X-Gm-Message-State: AB4q+uGqaCm9PuDvsab9oXIB38hD2ztqioMXke/ZoWG7Gw82SHh8XKv3
	RVSHtAct40Wi5qWPR3tCiXXHpxVP9+FxLsfnMVXDYPDBxEuHhQGMnsbE
X-Gm-Gg: AZFdTZcg5JN3cNSTMO4iMNmVyMkfZv5A+bgBLwhyh8V7CGnya4i60a5vwBL0spDRBiH
	n3b5WxFr4xD3pJQKCh5LhPhYKChawZIy8uvNAmulrvCVA6G8NGR5U5wX9qtQJ457aJQYPxVkkG5
	3HoQ8RBK0oPBmUnYxLUDEcfSPtB+kAJJYNiBCW2ExdeFcoBwxe6GHAHygSUm9rdTrBxZYQgShuR
	OGH4MYyFFuKkr/KXtGTYl2q8uf670adXSw+GfWRZHOTm6MVBYlQPrd2Xia+hGs/N/oMv92Y0wd9
	QBJp4FTYzZroC9bvU5WezZQpK6u281THc1Ya2m5DtolcnexPtDa7bs5wc7Iqf2+l7DwdK6eQREh
	Ds9YP5pNJHJj64syP9bkqwWYc9bPXvTDzMxtVkkn1dFChQ8b6vXyp+QJexc48GlkLCNiefwm3b9
	hqXImxkowM1NQhdXtEkEZ5G2aIxRjEsv/8hzWbLH7OsLXSZoNSr7yQE37TAccpcDoOGwpaCVFiX
	2uJGwJABycZx6tIOsVJyNPreh8IvTBeP+gXk0hckxF0aDKu8UuUQRS9fn96aIpySbnuVf28j6Wo
	0MSY36iqq18sBfV21jezK3CM75wnh64W07GkY1zkKUz95ulslV5T9VWxGZAUtLAR/b64WmZfdNt
	kbb+qbo6n57Xj
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr28681826eec.32.1798419585882;
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37276962eec.2.2026.12.27.16.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 06:29:39 +0530
Message-ID: <20261228005939.1991017-1-wahidzk0091@gmail.com>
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

ntfs_writepages() holds an extra inode reference while it submits bios,
so that the final iput() of an unlinked inode cannot wait for writeback
from inside that writeback.

A named stream inode is unhashed when the stream is removed. If that
happens while the flusher writes the stream back, the iput() in
ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
for the writeback that this worker is running:

  INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   inode_wait_for_writeback+0x219/0x320
   evict+0x2e1/0xa00
   iput+0x680/0xb20
   ntfs_writepages+0x2bf/0x350
   do_writepages+0x234/0x560
   __writeback_single_inode+0x128/0x1760
   writeback_sb_inodes+0x6ce/0x18d0
   wb_writeback+0x224/0x9c0
   wb_workfn+0x126/0xc80

The flusher never returns and later sync() calls block behind it. An
unprivileged user with write access to one file can trigger this with the
default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.

Don't take the extra reference for $DATA attribute inodes. If the remover
drops the last reference, evict() now waits in the remover's context and
the flusher finishes the writeback. Base inodes and index allocation
inodes keep the reference. A stream inode holds a reference on its base
inode, so the base inode cannot lose its last one during stream writeback.

Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
minute without the patch and ran three times for 120 seconds with it, and
once more with a 500 ms delay added after iomap_writepages(). A stress run
mixing stream removal with create, write and unlink of plain files was
clean. The hang also reproduces on v7.4.

Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/aops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index 9705cf18215..b03d5f647e1 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
 	/*
 	 * Prevent eviction in writeback to avoid deadlock in
 	 * ntfs_drop_big_inode().
+	 *
+	 * Not for a $DATA attribute inode: it can be unhashed while under
+	 * writeback, and then our iput() would evict it and wait for the
+	 * writeback we are running.
 	 */
-	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
+	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
+	     ni->type == AT_INDEX_ALLOCATION) &&
 	    igrab(inode))
 		need_iput = true;
 
-- 
2.53.0

