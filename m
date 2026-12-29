Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531168;
	b=AuEt0S1n6WvqLMR2bKbNUw8cUwMC1gu+Vamd4CfBBJgQ1ko+VUcvi7p69MBP9tFgZeK9
	 25FoS2pphlzK2W5Eg+x2DDM4Y0MVsXPgY486aHR/vexzpaT0+Lt0ULqgZmpiSuIxTyR6u
	 eDwzXRlivEOx/CuuFm5/Nfkp2o0s9bB2PXbE1Qzy9bfc7mikgM0v/B2idAydoP3TNlcXd
	 NIP2EflLSe3SCxHmLzGfMU4FTgPWWkMAayGDTcnVLGuZ2fRCYEovE2l3cHz/ag9DLnG23
	 ip+hyD7klNy0c2D0sbufPd7u5sKkZy7NwJCCEQKflzGeQ4R59iXEWvJsZtE/7GhaUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531168;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=046jFYZ/otWc7ATrqwrW0pxAH1q6RD+bMey6BjYlJ2w=;
	b=ns6wDTO/19RY6Xr/X0IQB+Jf2AjhjkepjOCcPeRsNO97c878Dk5dS7E+ZgmDTCz933+G
	 fgy9/i26fRyRiy/SdXOq9Spt+BZuA2CWcAn3nSAERbQuJ4gSnDFSxY4RrzBMHi3jSjQxP
	 sCrLgO+zKrjHebXxidNGZUe3LMQr8BU7v+jhiqX1nLFTGySeeLFjfO/mcZq/ouK7DtOWD
	 s+5L24d+MPNT+Fp/3yaFnbnk3f/EpYGLMfd9NnH/VMkX8vv/v43t4KkZQAnBadnTrnIPX
	 SH4C0GHoF6Gr4mcwc2U7AyiypQ6t9mzZnQpbek9AHA9s4v4ek43Yc69ASc1bF9XeUtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK037Qw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90135606A335
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK037Qw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1F61F000E4
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531168;
	bh=046jFYZ/otWc7ATrqwrW0pxAH1q6RD+bMey6BjYlJ2w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lK037Qw3FgmaPAShyXwzDAdu7Nnf4DeHkNkP1Lsfjrbks8U/GEG4KXyhfYtayxqnR
	 3iqiXWXfeZcCHW663jrz5kgij5idxBRCRpbTYgnSr5m09VGyL261fy8JYNDnkN55K6
	 lxBNIgs7zbt4rv9B0wBVdp8fFrDRkia7e7i98vCne+ampL6b86A3B7Qa38AZ/+qwim
	 McP1hOnPViRKc3dZf/LSk55OVzx8t3+OnPSWy8RcMXncI6eSZtrjOwuRNLb5+z9RYf
	 TU+jvWPXqjVmjIuD6yAzjdyRXxF3m3obyERGCO/bflGBCifVYy3EOJpYZ9HweuCpda
	 uVcACHMWFAMCw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59fa9b695aso827669466b.0
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 23:59:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2g4bB8OacZzvVbeQth4GQwnxXBcAyS33xNijnciqBLRe3ivVZSUN4HbRkLDK0iqJJ+BxT@lists.linux.dev
X-Gm-Message-State: AB4q+uEfccSp5S0+MQ6cpxSKyRuedUPzSjXPfSkRY28XxPo+lCabdjvw
	jSQwhd6SSPwBUKcXtsSFPwMkKxGzBzGRH4RC78kzKU/SLs3npUhkbVl2MUx0XMnZqoaBJiyjGmQ
	8jUXLTunRu9uexUBuF+fpuNATAPz53RA=
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id
 a640c23a62f3a-c59ea7be98cmr1405910266b.14.1798531167053; Mon, 28 Dec 2026
 23:59:27 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 16:59:14 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9bmVtrsUwDthOx6+c==4Dc2qUpOMs6S3D2Ot-coVh8cQ@mail.gmail.com>
X-Gm-Features: Aa3M54qLul0DXdVUyX6FNgoBk-u9mR0lqHvL3rmT2iXx4NkBt3ypdKFrKEJF0-k
Message-ID: <CAKYAXd9bmVtrsUwDthOx6+c==4Dc2qUpOMs6S3D2Ot-coVh8cQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:53=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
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
> inode, so the base inode cannot lose its last one during stream writeback=
.
>
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress ru=
n
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
>
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
