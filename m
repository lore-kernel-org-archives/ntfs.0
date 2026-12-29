Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519980;
	b=bFQfHJYhW7Qr+pB4xOD/5LBt+oUL2g3TfetEqEKlAtA8rsXCgYg+Uay6NOZ9+TGzSJoi
	 oF2GeY6b3iJ03kDd0pqmfCoCQ4lIogOGJHrzYiYXZ7lfJBWGgOb9NzJ7kxlRGAra8sv9s
	 K9f0y92vZDSCkx0vGui/QcMpgGLA5/e/us3bW1Kdjz4Q/isT4jFsnGm3t+R1Y7V8gOyT8
	 DzFCelYiyF+LZsElMuJasJ+De2Xk0cgOuBynInuHOYHAKq/J6O+qQTRHJERMBK8h4XtKv
	 MUFHnVn/bs+1xesIgw9vl+P4+9L77A55+NCkHhJB6YPdZz+uK4ty12vXC3xwEfpcTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
	b=xfxLOOnaXzvpsfzvzZhKnGMUq4U6Ho8DH5cnEwoJjZx0zQE5L5YDwypqMCLMs4nnRCoh
	 CfbFHTLk9ZUwd6gOOxcKDqip+sQK5u1tnq+RsmTeOLuIpvEJKox+XERe8h+s22wV+WEHb
	 TpzWizJ0rbAafc8pgi4ZQH2mBaaZZcfhOVM3XXzdpji+7h9g68e3C2FAJS7WPd3P193mm
	 9KalN/+/3W1us1g6aodG0bGULU2dyk1jgkQz8AaAHnv0Sdg8m7zTcRZFnMKxMfjTtrjv3
	 LhI5YjA0UcmfdArEWFBAyCnLjVl+lsAqeFTjhOVmMkTPyq28+gpM4TtPtGrOYUI0NZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9rW+oxE;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0237606A330
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 04:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0237606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9rW+oxE
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1189183a91.2
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 20:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519979; x=1799124779; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=I9rW+oxEB5PomgA/4POy2GUs7sUJSAkqZukO5lgASEYeQqdu1kZbJ6MXvqxJu8wrax
         yNiWu3qm8DvLToNMPuvdc66EH970QpRq5ysNm/rlSfLBuStWhocYOZteHQCTZdBdhHDx
         VNmsflqvxuZXZf670RKCSceg7xBW3NY4nzg0oPgw7kWVSPHP5wZJa4Loa6M5qTRahwg1
         HVZhDYm3EbxxLEbNDmNHmyouhe41i6IieoWLN1o2YcSixyyfpstBQV+V5GFkOUaAPqcx
         gJqbsVHbTX/OfOuN0AebNjV0fWgtzfYFjvuBDZnvUFr0Q/2PZMBeJwUVFVTN3hH1XhPo
         UgfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519979; x=1799124779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=jfelYztcGSAgThAvaGR503+YAaVzKSboIl2HpycW80gOI9NOapeZYGqkoRAmVb/Vox
         l3SHyty/E8Do+b3iOm9hgcnanvMzp09ur/nWzWkD7cLzeJDj4ohpdWerXsXhPt3TeKZ5
         +1AbuUTvjHe9ja//E3hUp3YAXP0phqSGm6Squ8t7G7QavmfvtUiG6mLgeUcIXSfU4NV1
         UzxtNZ+bNFQ5A5KiOZIQcRitX/aAiAaaVeTcjMHVfHRoAmajQhvf7xn3LsjqFOuqk8gB
         YEeJ8A3AkOof2sAl9S3CLOhIsvjsEwcf3RDDDqcz9Gnhgs9RebhfOnFguMV6Wi4VC5gn
         Uk2A==
X-Forwarded-Encrypted: i=1; AL+hErHNjnSLkB6f4H8uM/5z6hR8YoPSEDsNrV+ya/OKhhs38ounEMEfg2FsmbFN290qEkW/QLwI@lists.linux.dev
X-Gm-Message-State: AB4q+uFt8xk2ghOP0MIfsvloZW/8+131uf64K34uI5ahv8MmXkT9BEZQ
	MZH8NJsg6EW1YAThH6/LGRXb4un/zpF7IjzYw5CKFG8uFs/5cJHZNIoz
X-Gm-Gg: AZFdTZfUDarBRHRJSSNHqGxrLSrKMggiF4CFdg3kT7Ls4sGzEXzLq7bMDMTRlfBcnFs
	tPyo+VUdnD/M2VAnl4kL0z7hiCUDXBMSBfRo2yZAEuMIrG7xlADqomOsro4CH4aGiHbDQsxNkxW
	+CWtKGuRjmxHsajKibXZ6aCG7d9W8bBW+6fsbuc9Ohl5MQv4KovsXmpCYd9QjgePIXXtCkwrpAM
	EtN+a4U43gWM6djaVP5Vegsh1WKpXy/4IVj58SBIiedlThHC8Bx31X9KB6XUQYBgqW0MxAQ5TVb
	WCnnOHPpOuzVVWVDx0O16BAi7EclK80H0+bWgJEMwo2rhBFn3V3hwsOKyaNfu64BD/WdLSQJo9j
	bwSMy2gAoUHdvN6blhd6PWaWA+/OKVAgwzexFD2l+0o1ziFI/ZCiKirkHHhTiPn4ljpgxKXK5+w
	xOIppISvoQr6D/JMK+qh6CGkxGDSqIND2lp9P4TECZ8nlMDYnr7+tjmq9qTAKahChuF5nNUbg+U
	u/AethIuEI0USc6OuAdmiszAYtapw8VCNwKkNhaXi+JdDMJQ7AU+hxKe4u4pL3qpYz6mtW231bm
	lYUxsaVxMibymEj9cRvOnEwQdUDdlhmBFSgK3XbJ9LIN8klQb6BE7pE/JWnSmd3QdZ8XRENFmL/
	V4+/X
X-Received: by 2002:a17:90b:4b03:b0:3bc:ab99:b051 with SMTP id 98e67ed59e1d1-3bcab99b353mr1752875a91.27.1798519979062;
        Mon, 28 Dec 2026 20:52:59 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm45607716a91.1.2026.12.28.20.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:52:58 -0800 (PST)
Date: Tue, 29 Dec 2026 13:52:55 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Message-ID: <azM8pxS2Ue2sKCIl@hyunchul-PC01>
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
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
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:43AM +0530, Wahid Khan wrote:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
