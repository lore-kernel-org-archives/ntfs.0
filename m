Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437232;
	b=Mj8lNjOsKSH+BMx1q/eG4//cx+m8nKKSNc+wBpSjRpKLqN2G1MEyple+8xYUDxKqcnw+
	 hmO/PKn81Mpeff4/Z0TxIaMJayF78qe4c4rLI3kiS3HhMJlKHnTk93yoNs9UlSiJaZdhK
	 L76vd5ewzkuXYM9wBK0YTcjfXE2dKmv14l/hR6boq9y/GYg6oy128aFmfnmG5eBohNNUK
	 ezpm405PdGdw38vbhCRVdAYCCQHN05/w3Wnbq0350ImElYpzdhNjGwbO6zXvFwoRJw3ju
	 tLKh9dsljN/wy1i20noJSl7dSRsfAkKxspA1i0AvNfA6vf2iG0rebq1S0LtEg95ieuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
	b=Ys4HP9wTEOFOptxdduw6N27Qw0NAhdyQST+kBHFLqHiTMtOFfvobDuokGytPx9OmLuT3
	 O5ezy5t3F00SdqP7QYOKCdgxA9DFpMpJiot8CYXJfI54ToUYxWfDJCiHLgC1JD61MDccK
	 3BnZ6BbGlteiR7TTpIIQ/0OFX8ggE3a3JJvBANUiMjDVDspA+VpiYga9erINukCyDpZVB
	 oNFQZBKUjWuk/Ex1Fw8DfXULMO1wKp7aFCzK/yEaI64NRgbz7CcJn9ahKC87upQDoCA1o
	 GU8PYH1VeMJAOLBNRUMDRTVu9ZJRlpVqAOjTfKi32NLE1XENwO0u5xFRJ+8Q/tk4rrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aZBhv/dX";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B0F606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 05:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZBhv/dX
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso9320406eec.0
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437231; x=1799042031; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=aZBhv/dXnJGQ+ykZBiwqwPxVnlMC2csPw/obIcwc+g2h11xoo4B31mHKPYAmlazYF5
         KhVWGvjOtqaWDOMfpEox8AwuOyend8ez6PCkR8Xyd4inmqRCH5QGTTEMrNx7pH0j6nSX
         cFzf6HXO7XzN5SJSfxDpjHQTa5IKam9D0O6hIgrOrvJKUEQJ0NuLsoWl3Gv0YfaVXpuo
         DaBR3QCW6wCML4Axqeb85tYegfHPz1A6VnGMCR4uCUWfyFE925JBdFeN5/NOM85n9dPw
         Vn0Jg0IEB/idEK6Yjhc+Yabk98dqKSjsmATi5KjdT3yQX+Zurpqlrug/EVNDnUq/+Sdz
         T9tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437231; x=1799042031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXJOF81Vyc0gUqULkYJq3kPJWktzgSSmCAyf2dLD2Po=;
        b=A1+PSXBsjSFZoGhuIaBEgmWaVZGXLuH1AKGEC4HnGA3eRgzGUfeiqemaFvCic6Z+BA
         xUIH7BOUCmLQyAsFl8jR6rDTZDmeadkukwETU2i94LmHRH5Yc82E/+J9hFrGsv7i9Bk5
         ISE2taVxa1cuSDjDrst6ebvoYholoOeyvNj2Sp33DnPcvjM9c7OVLgKZnHxhk7IrdTeO
         bUPpK3x6CpWiY4VL21bNGdtES4rXqMjykL4Q06NF8hyyoUsNhW54J0klhfOctUDZhMqS
         fjj3rBbHMVj2QjqZO1CMI0p6dfALOceiIiBrvObmzoeBsYhkBZ9E4/UC/jlkuPlLVEp2
         S0mQ==
X-Forwarded-Encrypted: i=1; AL+hErHyhoHGKFWSoXGHHvdfPrBQifj+tAPxLMt0m0FYdfMhdgu6BsAb41Kh2RPDUGtV50BzWRIr@lists.linux.dev
X-Gm-Message-State: AB4q+uE2SOpPsXcJTZ4IAk5bu4mgjszwrScrTEJtNrVsUdkfaD1//k7b
	7y/IDNnOtl+ftZ89qhk4LLMaxjAyitK2vjUluXLVL6PpErwUC5R5r1iYeSIH6BybJkQ=
X-Gm-Gg: AZFdTZd4zvArSHCgW2+znrqc5ZKZ/11L2r23iDhfcWRheW7jJYsW13uVDaw7cBsOzeX
	jXbHrzC07efPo6xm3jVuvrNpIPZZyuYp0VT6JOoMqaucqI5ypgle0vNKpBC9VwF2jbPIldlX/tA
	ME66cHxQ7cl1lzMidRv1dqMoqfWq16VFWdJRsSJNfNh4zJ0j4HalPr3Lg5y5pEC3pxE+Od8iUfw
	kOPzVU1wbezwZVDqUF+MDEFQW2ASGL+qJClmmK4wcXAYJDGIf6w9biojBcWGij2a4tgjRGsGDbW
	/TCLYHqK+CZKR0WJMVb8tudALZodA+LtLaOwTF3Pjx8XauKFKUhi5++YQzGGJ40PgUy0LVN347U
	DqMTbmdHzYtSYnD7O93j9GSzsEAeGCoB7LNdd7yUjWwuwPyCj0S1ETlWUIpMzmoULm5hhabsDL6
	McEQaw+eHz5Mj8ZQnxBpCSXTv84FRacOPj8x/DpF+haLhsB6bHOO3V7xPMvTSbkmPAZzCYSPV1L
	JAk/QNWxi5vu8uYYcHDBryOCrnHqlwiQ8RayM3OfgHxVlCbSwY58N7grPFgLkv314u1atijaZTT
	uErUr1Wlre50ofU0P4hrDlXgiUWMOpd6m/SvuSnjG7qvA9u4IHguTpOE4D/SBjr+uyfoClPkuPw
	bDj8SZxfbLsJP
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27226621eec.0.1798437230536;
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:50 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 11:23:43 +0530
Message-ID: <20261228055344.2084116-1-wahidzk0091@gmail.com>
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

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Hyunchul Lee).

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

