Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704599;
	b=dPzL1728W+mCaRQFzo21w9vgSELELWj5DcpIjUW0dvoQN750XHL3EgdgMLysivMKoy0L
	 HQnsbOglojZtL1D6GYPSyq2rahCnKs2e9gQ7fx9GlaDeMvh5rcY/iwZVCXyAeCxOErHWd
	 8qL2bCRwwE84rKt1S+jC02sQLcEkn3XqhiDvibDEIbp4buX9KwTayM60YopJC4eRGwNW6
	 9ANNd3j0/L2bp7yj3ThoHWaHnAa966Vx1AQthVdorn3zt8OUlcscD3Kleg7n8Bb6ExqLT
	 hQm6AQDEi06+Kp7a+FcPKAJwTOnzdfiBM0OSJkb7zDW86PUTRv2F9nmvNR37cJ7Q4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DWlbFMxkMCekplNXxXZO/NzcKq9HAJZIT0r5pmCiFQ4=;
	b=ZAy921ntNrEtswDdQ6JbpVbKl8+DIcU6A3SmmtoCidPEUiIrWOqu9aj7VCynBp1Egpzh
	 kEoLjGd+hcAJ6lEZbkCFTBkJBg/GS56Q8iTWAZ9I+zelJbAcDTciTQURkl9NRe3mbvSoL
	 sY5n6a5/YlxzUNNXvpNhId+J1vFNtMf6UHP+3I3tpbcWptTaMrxCIYtsxtuBLKl6RJeVE
	 tQMRrt9s9fKI0saajrWa311sphOB4+T+3UOtzb4QjonCFQSb6YHvKDlb7v4RFYYDAKny+
	 aKWSQNOmfQFTgIYFJp30qYP1SISSueM0Wcb/oKQJkpeHwv1VEFz9OQvcYuBJlItNS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h41NYxVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6222606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h41NYxVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543741F0092B;
	Tue,  8 Dec 2026 04:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704599;
	bh=DWlbFMxkMCekplNXxXZO/NzcKq9HAJZIT0r5pmCiFQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h41NYxVIddBO6wIwTnyfXjbNdm7r3MKMG9BNrkcTEIgiHW20MebPdzRcd3R7Oj4U7
	 4PKZSvwis62Fa+xbRnSYiXfDinuq/TsSTC0vEHaKcpfgpmFHa37vos0wqIjjpjyogf
	 22/FoBtpUc+D0akqDsk2EywF0/iTjUtr0NbTWZRH6ItyAPd0uUdGCMgc4ANLsLRKVH
	 uPxEiS1MXEvaPsZpFzyECSQMfISAn6I6lC6Aq5YfY1GmgGLXWljQUrt6HnL6VtxO+j
	 6r7DI29KsnLWvQs64up4GnYfNLhGM6/EE7wdcgowh5mwpcflHt7TimDLRYUVYnuLiO
	 NI0EcW0UB7WAA==
Message-ID: <sashiko-outbox-255753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 15/16] ntfs: keep the allocation of a named stream on
 the stream inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-15-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-15-90dd30989711@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 04:36:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: Fixes tag cites 495e90fa3348 before
  ntfs_inode_is_named_stream()
--

commit f4072c51874a1e4b66db80c90063d780eb9c0dde
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: keep the allocation of a named stream on the stream inode
>
> A named stream has an inode of its own, and ntfs_read_locked_attr_inode()
> sets its i_blocks from the stream's allocated (or compressed) size, while
> the base inode's i_blocks describes the unnamed data stream.  Once the
> stream's runlist changes, though, ntfs_attr_update_meta(),
> ntfs_non_resident_attr_shrink() and the rollback in
> ntfs_non_resident_attr_expand() store the stream's size in the i_blocks
> of the base inode.  st_blocks of the stream then stays at what it was
> when the inode was read, and st_blocks of the file shows the size of its
> stream, until the inodes are read again.
>
> Reproducer: write 1 MiB into the named stream of an empty file and
> fsync it.  stat of the stream reports 0 blocks and stat of the file
> 2048, and the other way round after a remount.
>
> Set i_blocks on the stream inode for named streams.  The other
> attribute inodes keep reporting on the base inode, so a directory still
> shows the size of its index allocation.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
Should the Fixes: tag cite 48996054b706 ("ntfs: add named stream ioctls
support") instead of 495e90fa3348 ("ntfs: update attrib operations")?

ntfs_attr_update_i_blocks() calls ntfs_inode_is_named_stream(), which was
added in 48996054b706 ("ntfs: add named stream ioctls support"), with
pathname stat support added in 3f11c48d4f94 ("ntfs: add pathname access for
named streams").

With Cc: stable@vger.kernel.org, citing 495e90fa3348 ("ntfs: update attrib
operations") causes stable trees without 48996054b706 ("ntfs: add named
stream ioctls support") to pick up this patch and fail to build, since
ntfs_inode_is_named_stream() does not exist there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D15
